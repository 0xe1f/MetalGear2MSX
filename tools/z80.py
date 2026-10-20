#!/usr/bin/env python3
# Copyright 2026 Akop Karapetyan
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

"""Small Z80 interpreter for running a game's own sound driver offline.

Registers and flags are exact for the documented instructions (the
undocumented flag bits 3 and 5 are not kept, and IXH/IXL/IYH/IYL are
rejected). There is no cycle counting or interrupt model: the caller calls a
routine and runs it until it returns.

The memory model is a flat 64 KiB array. Reads are plain; writes go through
``write8`` so a subclass (the mapper) can intercept them.
"""
from __future__ import annotations

S, Z, H, PV, N, C = 0x80, 0x40, 0x10, 0x04, 0x02, 0x01

_PARITY = [0] * 256
for _i in range(256):
    _PARITY[_i] = PV if bin(_i).count("1") % 2 == 0 else 0


class Z80Error(RuntimeError):
    pass


class Z80:
    def __init__(self) -> None:
        self.mem = bytearray(0x10000)
        self.r = [0] * 8  # B C D E H L (unused) A
        self.f = 0
        self.ar = [0] * 8  # alternate set
        self.af_ = 0
        self.sp = 0xFFFF
        self.pc = 0
        self.ix = 0
        self.iy = 0
        self.steps = 0
        # Prefix state for one instruction: None, 'ix' or 'iy'.
        self._pfx = None
        self._disp = None

    # -- hooks ---------------------------------------------------------------
    def write8(self, addr: int, v: int) -> None:
        self.mem[addr] = v

    def out(self, port: int, v: int) -> None:
        pass

    def inp(self, port: int) -> int:
        return 0xFF

    # -- memory --------------------------------------------------------------
    def rb(self, a: int) -> int:
        return self.mem[a & 0xFFFF]

    def rw(self, a: int) -> int:
        return self.mem[a & 0xFFFF] | (self.mem[(a + 1) & 0xFFFF] << 8)

    def wb(self, a: int, v: int) -> None:
        self.write8(a & 0xFFFF, v & 0xFF)

    def ww(self, a: int, v: int) -> None:
        self.write8(a & 0xFFFF, v & 0xFF)
        self.write8((a + 1) & 0xFFFF, (v >> 8) & 0xFF)

    def fetch(self) -> int:
        v = self.mem[self.pc]
        self.pc = (self.pc + 1) & 0xFFFF
        return v

    def fetch16(self) -> int:
        lo = self.mem[self.pc]
        hi = self.mem[(self.pc + 1) & 0xFFFF]
        self.pc = (self.pc + 2) & 0xFFFF
        return lo | (hi << 8)

    def push(self, v: int) -> None:
        self.sp = (self.sp - 2) & 0xFFFF
        self.ww(self.sp, v)

    def pop(self) -> int:
        v = self.rw(self.sp)
        self.sp = (self.sp + 2) & 0xFFFF
        return v

    # -- register pairs ------------------------------------------------------
    def bc(self) -> int:
        return (self.r[0] << 8) | self.r[1]

    def de(self) -> int:
        return (self.r[2] << 8) | self.r[3]

    def hl(self) -> int:
        return (self.r[4] << 8) | self.r[5]

    def set_bc(self, v: int) -> None:
        self.r[0] = (v >> 8) & 0xFF
        self.r[1] = v & 0xFF

    def set_de(self, v: int) -> None:
        self.r[2] = (v >> 8) & 0xFF
        self.r[3] = v & 0xFF

    def set_hl(self, v: int) -> None:
        self.r[4] = (v >> 8) & 0xFF
        self.r[5] = v & 0xFF

    def af(self) -> int:
        return (self.r[7] << 8) | self.f

    def set_af(self, v: int) -> None:
        self.r[7] = (v >> 8) & 0xFF
        self.f = v & 0xFF

    def hlx(self) -> int:
        """HL, or IX/IY under a prefix."""
        if self._pfx == "ix":
            return self.ix
        if self._pfx == "iy":
            return self.iy
        return self.hl()

    def set_hlx(self, v: int) -> None:
        v &= 0xFFFF
        if self._pfx == "ix":
            self.ix = v
        elif self._pfx == "iy":
            self.iy = v
        else:
            self.set_hl(v)

    def rp(self, p: int) -> int:
        if p == 0:
            return self.bc()
        if p == 1:
            return self.de()
        if p == 2:
            return self.hlx()
        return self.sp

    def set_rp(self, p: int, v: int) -> None:
        v &= 0xFFFF
        if p == 0:
            self.set_bc(v)
        elif p == 1:
            self.set_de(v)
        elif p == 2:
            self.set_hlx(v)
        else:
            self.sp = v

    def rp2(self, p: int) -> int:
        if p == 3:
            return self.af()
        return self.rp(p)

    def set_rp2(self, p: int, v: int) -> None:
        if p == 3:
            self.set_af(v)
        else:
            self.set_rp(p, v)

    # -- 8-bit operands ------------------------------------------------------
    def _ea(self) -> int:
        """Effective address of the (HL) operand, with (IX+d) under a prefix."""
        if self._pfx is None:
            return self.hl()
        if self._disp is None:
            d = self.fetch()
            self._disp = d - 256 if d & 0x80 else d
        base = self.ix if self._pfx == "ix" else self.iy
        return (base + self._disp) & 0xFFFF

    def get8(self, i: int, plain: bool = False) -> int:
        if i == 6:
            return self.mem[self._ea()]
        if self._pfx is not None and i in (4, 5) and not plain:
            raise Z80Error("undocumented IXH/IXL use at %04X" % (self.pc - 1))
        return self.r[i]

    def set8(self, i: int, v: int, plain: bool = False) -> None:
        if i == 6:
            self.wb(self._ea(), v)
            return
        if self._pfx is not None and i in (4, 5) and not plain:
            raise Z80Error("undocumented IXH/IXL use at %04X" % (self.pc - 1))
        self.r[i] = v & 0xFF

    # -- ALU -----------------------------------------------------------------
    def _add(self, b: int, carry: int = 0) -> None:
        a = self.r[7]
        res = a + b + carry
        f = 0
        r8 = res & 0xFF
        if r8 & 0x80:
            f |= S
        if r8 == 0:
            f |= Z
        if ((a & 0xF) + (b & 0xF) + carry) & 0x10:
            f |= H
        if (~(a ^ b) & (a ^ r8)) & 0x80:
            f |= PV
        if res & 0x100:
            f |= C
        self.f = f
        self.r[7] = r8

    def _sub(self, b: int, carry: int = 0, store: bool = True) -> None:
        a = self.r[7]
        res = a - b - carry
        f = N
        r8 = res & 0xFF
        if r8 & 0x80:
            f |= S
        if r8 == 0:
            f |= Z
        if ((a & 0xF) - (b & 0xF) - carry) & 0x10:
            f |= H
        if ((a ^ b) & (a ^ r8)) & 0x80:
            f |= PV
        if res & 0x100:
            f |= C
        self.f = f
        if store:
            self.r[7] = r8

    def _logic(self, res: int, half: int) -> None:
        res &= 0xFF
        self.f = (res & S) | (Z if res == 0 else 0) | half | _PARITY[res]
        self.r[7] = res

    def alu(self, op: int, b: int) -> None:
        if op == 0:
            self._add(b)
        elif op == 1:
            self._add(b, self.f & C)
        elif op == 2:
            self._sub(b)
        elif op == 3:
            self._sub(b, self.f & C)
        elif op == 4:
            self._logic(self.r[7] & b, H)
        elif op == 5:
            self._logic(self.r[7] ^ b, 0)
        elif op == 6:
            self._logic(self.r[7] | b, 0)
        else:
            self._sub(b, 0, False)

    def inc8(self, v: int) -> int:
        r = (v + 1) & 0xFF
        f = self.f & C
        if r & 0x80:
            f |= S
        if r == 0:
            f |= Z
        if (v & 0xF) == 0xF:
            f |= H
        if v == 0x7F:
            f |= PV
        self.f = f
        return r

    def dec8(self, v: int) -> int:
        r = (v - 1) & 0xFF
        f = (self.f & C) | N
        if r & 0x80:
            f |= S
        if r == 0:
            f |= Z
        if (v & 0xF) == 0:
            f |= H
        if v == 0x80:
            f |= PV
        self.f = f
        return r

    def add16(self, a: int, b: int) -> int:
        res = a + b
        f = self.f & (S | Z | PV)
        if ((a & 0xFFF) + (b & 0xFFF)) & 0x1000:
            f |= H
        if res & 0x10000:
            f |= C
        self.f = f
        return res & 0xFFFF

    def adc16(self, b: int) -> None:
        a = self.hl()
        c = self.f & C
        res = a + b + c
        r16 = res & 0xFFFF
        f = 0
        if r16 & 0x8000:
            f |= S
        if r16 == 0:
            f |= Z
        if ((a & 0xFFF) + (b & 0xFFF) + c) & 0x1000:
            f |= H
        if (~(a ^ b) & (a ^ r16)) & 0x8000:
            f |= PV
        if res & 0x10000:
            f |= C
        self.f = f
        self.set_hl(r16)

    def sbc16(self, b: int) -> None:
        a = self.hl()
        c = self.f & C
        res = a - b - c
        r16 = res & 0xFFFF
        f = N
        if r16 & 0x8000:
            f |= S
        if r16 == 0:
            f |= Z
        if ((a & 0xFFF) - (b & 0xFFF) - c) & 0x1000:
            f |= H
        if ((a ^ b) & (a ^ r16)) & 0x8000:
            f |= PV
        if res & 0x10000:
            f |= C
        self.f = f
        self.set_hl(r16)

    def cond(self, cc: int) -> bool:
        f = self.f
        if cc == 0:
            return not f & Z
        if cc == 1:
            return bool(f & Z)
        if cc == 2:
            return not f & C
        if cc == 3:
            return bool(f & C)
        if cc == 4:
            return not f & PV
        if cc == 5:
            return bool(f & PV)
        if cc == 6:
            return not f & S
        return bool(f & S)

    # -- rotates and shifts --------------------------------------------------
    def rot(self, kind: int, v: int) -> int:
        c_in = self.f & C
        if kind == 0:  # rlc
            c = v >> 7
            r = ((v << 1) | c) & 0xFF
        elif kind == 1:  # rrc
            c = v & 1
            r = (v >> 1) | (c << 7)
        elif kind == 2:  # rl
            c = v >> 7
            r = ((v << 1) | c_in) & 0xFF
        elif kind == 3:  # rr
            c = v & 1
            r = (v >> 1) | (c_in << 7)
        elif kind == 4:  # sla
            c = v >> 7
            r = (v << 1) & 0xFF
        elif kind == 5:  # sra
            c = v & 1
            r = (v >> 1) | (v & 0x80)
        elif kind == 6:  # sll (undocumented)
            c = v >> 7
            r = ((v << 1) | 1) & 0xFF
        else:  # srl
            c = v & 1
            r = v >> 1
        self.f = (r & S) | (Z if r == 0 else 0) | _PARITY[r] | c
        return r

    # -- execution -----------------------------------------------------------
    def step(self) -> None:
        self.steps += 1
        self._pfx = None
        self._disp = None
        op = self.fetch()
        if op == 0xDD or op == 0xFD:
            self._pfx = "ix" if op == 0xDD else "iy"
            op = self.fetch()
            while op == 0xDD or op == 0xFD:  # redundant prefix
                self._pfx = "ix" if op == 0xDD else "iy"
                op = self.fetch()
            if op == 0xED:
                self._pfx = None
        if op == 0xCB:
            self._cb()
        elif op == 0xED:
            self._ed()
        else:
            self._base(op)

    def _base(self, op: int) -> None:
        x = op >> 6
        y = (op >> 3) & 7
        z = op & 7
        p = y >> 1
        q = y & 1
        r = self.r
        if x == 1:
            if op == 0x76:
                raise Z80Error("halt at %04X" % (self.pc - 1))
            if y == 6:
                self.wb(self._ea(), self.get8(z, True))
            elif z == 6:
                r[y] = self.mem[self._ea()]
            else:
                r[y] = self.get8(z)
            return
        if x == 2:
            self.alu(y, self.get8(z))
            return
        if x == 0:
            if z == 0:
                if y == 0:
                    return
                if y == 1:
                    r[7], self.f, a, f = (self.af_ >> 8), self.af_ & 0xFF, r[7], self.f
                    self.af_ = (a << 8) | f
                    return
                d = self.fetch()
                d = d - 256 if d & 0x80 else d
                if y == 2:
                    r[0] = (r[0] - 1) & 0xFF
                    if r[0]:
                        self.pc = (self.pc + d) & 0xFFFF
                elif y == 3 or self.cond(y - 4):
                    self.pc = (self.pc + d) & 0xFFFF
            elif z == 1:
                if q == 0:
                    self.set_rp(p, self.fetch16())
                else:
                    self.set_hlx(self.add16(self.hlx(), self.rp(p)))
            elif z == 2:
                if q == 0:
                    if p == 0:
                        self.wb(self.bc(), r[7])
                    elif p == 1:
                        self.wb(self.de(), r[7])
                    elif p == 2:
                        self.ww(self.fetch16(), self.hlx())
                    else:
                        self.wb(self.fetch16(), r[7])
                else:
                    if p == 0:
                        r[7] = self.mem[self.bc()]
                    elif p == 1:
                        r[7] = self.mem[self.de()]
                    elif p == 2:
                        self.set_hlx(self.rw(self.fetch16()))
                    else:
                        r[7] = self.mem[self.fetch16()]
            elif z == 3:
                v = self.rp(p)
                self.set_rp(p, v + 1 if q == 0 else v - 1)
            elif z == 4:
                if y == 6:
                    ea = self._ea()
                    self.wb(ea, self.inc8(self.mem[ea]))
                else:
                    self.set8(y, self.inc8(self.get8(y)))
            elif z == 5:
                if y == 6:
                    ea = self._ea()
                    self.wb(ea, self.dec8(self.mem[ea]))
                else:
                    self.set8(y, self.dec8(self.get8(y)))
            elif z == 6:
                if y == 6:
                    ea = self._ea()
                    self.wb(ea, self.fetch())
                else:
                    self.set8(y, self.fetch())
            else:
                self._acc_op(y)
            return
        # x == 3
        if z == 0:
            if self.cond(y):
                self.pc = self.pop()
        elif z == 1:
            if q == 0:
                self.set_rp2(p, self.pop())
            elif p == 0:
                self.pc = self.pop()
            elif p == 1:
                r[:6], self.ar[:6] = self.ar[:6], r[:6]
            elif p == 2:
                self.pc = self.hlx()
            else:
                self.sp = self.hlx()
        elif z == 2:
            nn = self.fetch16()
            if self.cond(y):
                self.pc = nn
        elif z == 3:
            if y == 0:
                self.pc = self.fetch16()
            elif y == 2:
                self.out((r[7] << 8) | self.fetch(), r[7])
            elif y == 3:
                r[7] = self.inp((r[7] << 8) | self.fetch())
            elif y == 4:
                v = self.rw(self.sp)
                self.ww(self.sp, self.hlx())
                self.set_hlx(v)
            elif y == 5:
                d, h = self.de(), self.hl()
                self.set_de(h)
                self.set_hl(d)
            elif y in (6, 7):
                pass  # di / ei
            else:
                raise Z80Error("opcode %02X at %04X" % (op, self.pc - 1))
        elif z == 4:
            nn = self.fetch16()
            if self.cond(y):
                self.push(self.pc)
                self.pc = nn
        elif z == 5:
            if q == 0:
                self.push(self.rp2(p))
            elif p == 0:
                nn = self.fetch16()
                self.push(self.pc)
                self.pc = nn
            else:
                raise Z80Error("opcode %02X at %04X" % (op, self.pc - 1))
        elif z == 6:
            self.alu(y, self.fetch())
        else:
            self.push(self.pc)
            self.pc = y * 8

    def _acc_op(self, y: int) -> None:
        a = self.r[7]
        f = self.f
        if y == 0:  # rlca
            c = a >> 7
            self.r[7] = ((a << 1) | c) & 0xFF
            self.f = (f & (S | Z | PV)) | c
        elif y == 1:  # rrca
            c = a & 1
            self.r[7] = (a >> 1) | (c << 7)
            self.f = (f & (S | Z | PV)) | c
        elif y == 2:  # rla
            c = a >> 7
            self.r[7] = ((a << 1) | (f & C)) & 0xFF
            self.f = (f & (S | Z | PV)) | c
        elif y == 3:  # rra
            c = a & 1
            self.r[7] = (a >> 1) | ((f & C) << 7)
            self.f = (f & (S | Z | PV)) | c
        elif y == 4:  # daa
            adj = 0
            carry = f & C
            if (f & H) or (a & 0xF) > 9:
                adj |= 6
            if carry or a > 0x99:
                adj |= 0x60
                carry = C
            if f & N:
                res = (a - adj) & 0xFF
                h = H if (f & H) and (a & 0xF) < 6 else 0
            else:
                res = (a + adj) & 0xFF
                h = H if (a & 0xF) > 9 else 0
            self.r[7] = res
            self.f = (res & S) | (Z if res == 0 else 0) | h | _PARITY[res] | (f & N) | carry
        elif y == 5:  # cpl
            self.r[7] = a ^ 0xFF
            self.f = f | H | N
        elif y == 6:  # scf
            self.f = (f & (S | Z | PV)) | C
        else:  # ccf
            self.f = (f & (S | Z | PV)) | (H if f & C else 0) | (0 if f & C else C)

    def _cb(self) -> None:
        if self._pfx is not None:
            ea = self._ea()
            op = self.fetch()
            v = self.mem[ea]
            reg = op & 7
        else:
            op = self.fetch()
            reg = op & 7
            ea = None
            v = self.get8(reg)
        x = op >> 6
        y = (op >> 3) & 7
        if x == 0:
            res = self.rot(y, v)
        elif x == 1:
            f = (self.f & C) | H | (Z | PV if not v & (1 << y) else 0)
            if y == 7 and v & 0x80:
                f |= S
            self.f = f
            return
        elif x == 2:
            res = v & ~(1 << y) & 0xFF
        else:
            res = v | (1 << y)
        if ea is not None:
            self.wb(ea, res)
            if reg != 6 and x != 1:
                self.r[reg] = res  # undocumented copy; harmless
        else:
            self.set8(reg, res)

    def _ed(self) -> None:
        op = self.fetch()
        x = op >> 6
        y = (op >> 3) & 7
        z = op & 7
        p = y >> 1
        q = y & 1
        r = self.r
        if x == 1:
            if z == 0:
                v = self.inp(self.bc())
                if y != 6:
                    r[y] = v
                self.f = (self.f & C) | (v & S) | (Z if v == 0 else 0) | _PARITY[v]
            elif z == 1:
                self.out(self.bc(), 0 if y == 6 else r[y])
            elif z == 2:
                b = self.rp(p) if p != 2 else self.hl()
                if q == 0:
                    self.sbc16(b)
                else:
                    self.adc16(b)
            elif z == 3:
                nn = self.fetch16()
                if q == 0:
                    self.ww(nn, self.rp(p) if p != 2 else self.hl())
                else:
                    v = self.rw(nn)
                    if p == 2:
                        self.set_hl(v)
                    else:
                        self.set_rp(p, v)
            elif z == 4:
                a = r[7]
                r[7] = 0
                self._sub(a)
            elif z == 5:
                self.pc = self.pop()
            elif z == 6:
                pass
            else:
                if y == 0 or y == 1 or y == 2 or y == 3:
                    pass  # ld i,a / ld r,a / ld a,i / ld a,r
                else:
                    raise Z80Error("ED %02X at %04X" % (op, self.pc - 2))
            return
        if x == 2 and z <= 3 and y >= 4:
            self._block(y, z)
            return
        raise Z80Error("ED %02X at %04X" % (op, self.pc - 2))

    def _block(self, y: int, z: int) -> None:
        inc = y in (4, 6)
        rep = y >= 6
        r = self.r
        while True:
            if z == 0:  # ldi/ldd
                v = self.mem[self.hl()]
                self.wb(self.de(), v)
                step = 1 if inc else -1
                self.set_hl(self.hl() + step)
                self.set_de(self.de() + step)
                self.set_bc(self.bc() - 1)
                self.f = (self.f & (S | Z | C)) | (PV if self.bc() else 0)
                done = self.bc() == 0
            elif z == 1:  # cpi/cpd
                v = self.mem[self.hl()]
                a = r[7]
                res = (a - v) & 0xFF
                f = (self.f & C) | N | (res & S) | (Z if res == 0 else 0)
                if (a & 0xF) < (v & 0xF):
                    f |= H
                self.set_hl(self.hl() + (1 if inc else -1))
                self.set_bc(self.bc() - 1)
                if self.bc():
                    f |= PV
                self.f = f
                done = self.bc() == 0 or res == 0
            else:
                raise Z80Error("block I/O at %04X" % (self.pc - 2))
            self.steps += 1
            if not rep or done:
                return

    # -- driving -------------------------------------------------------------
    def call(self, addr: int, limit: int = 3_000_000, **regs: int) -> None:
        """Run the routine at ``addr`` until it returns.

        Keyword arguments set registers first (a, b, c, d, e, h, l)."""
        sentinel = 0x0100
        for k, v in regs.items():
            self.r["bcdehl_a".index(k)] = v & 0xFF
        self.sp = 0xF000
        self.push(sentinel)
        self.pc = addr
        n = 0
        while self.pc != sentinel:
            self.step()
            n += 1
            if n > limit:
                raise Z80Error("runaway at %04X" % self.pc)
