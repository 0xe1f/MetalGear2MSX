; Bank 3Fh at A000h. page_a000_3f maps this window. The bytes through B7FFh are 4bpp picture data (pic_4bpp).


; A000h. Looks like 4bpp bitmap rows (one palette index per nibble), 6 KiB to B7FFh. No reader found yet.
pic_4bpp:
	defb 026h,066h,066h,066h,066h,066h,066h,067h,071h,011h,011h,012h,022h,022h,023h,022h
	defb 023h,033h,022h,022h,022h,022h,021h,000h,011h,000h,000h,000h,006h,011h,042h,020h
	defb 000h,000h,066h,066h,066h,000h,012h,011h,031h,022h,022h,022h,022h,011h,011h,011h
	defb 000h,000h,000h,000h,001h,011h,088h,028h,088h,098h,08dh,0eeh,099h,0aah,0aah,09dh
	defb 0aah,0aah,0aah,0a9h,0dah,0a9h,008h,021h,011h,000h,001h,012h,022h,022h,022h,022h
	defb 026h,066h,066h,066h,066h,066h,066h,067h,077h,011h,011h,022h,022h,033h,033h,033h
	defb 033h,033h,033h,022h,022h,022h,020h,000h,001h,010h,000h,000h,000h,033h,013h,000h
	defb 000h,000h,066h,066h,066h,060h,001h,021h,003h,012h,022h,022h,021h,011h,011h,011h
	defb 000h,010h,000h,000h,000h,011h,018h,082h,088h,089h,088h,0deh,0e9h,09ah,0aah,0a9h
	defb 0aah,0aah,0aah,09dh,0aah,090h,088h,021h,010h,000h,011h,022h,022h,022h,022h,022h
	defb 026h,066h,066h,066h,066h,066h,066h,067h,077h,072h,023h,033h,033h,033h,033h,033h
	defb 033h,033h,033h,033h,022h,022h,020h,000h,001h,011h,000h,000h,003h,034h,030h,000h
	defb 000h,000h,006h,066h,066h,066h,000h,012h,010h,011h,022h,022h,011h,011h,011h,011h
	defb 001h,000h,010h,000h,000h,001h,011h,088h,022h,088h,099h,08dh,0eeh,099h,0aah,0aah
	defb 0aah,0aah,0a9h,0dah,0a9h,020h,081h,022h,000h,001h,011h,022h,022h,022h,022h,022h
	defb 022h,066h,066h,066h,066h,066h,066h,077h,077h,077h,022h,033h,033h,033h,033h,033h
	defb 033h,033h,033h,033h,032h,022h,000h,000h,000h,000h,000h,000h,000h,044h,000h,006h
	defb 000h,000h,006h,066h,066h,066h,060h,001h,022h,013h,012h,021h,011h,011h,011h,011h
	defb 010h,011h,000h,020h,011h,000h,001h,011h,082h,028h,088h,098h,0deh,0e9h,09ah,0aah
	defb 0aah,0aah,09dh,0aah,090h,028h,011h,020h,000h,011h,011h,012h,022h,022h,022h,022h
	defb 022h,066h,066h,066h,066h,066h,066h,077h,077h,077h,072h,022h,033h,033h,033h,033h
	defb 033h,033h,033h,033h,032h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 066h,000h,000h,066h,066h,060h,000h,000h,012h,020h,031h,021h,011h,012h,022h,011h
	defb 011h,010h,002h,001h,011h,010h,000h,011h,011h,082h,088h,089h,08dh,0deh,099h,0aah
	defb 0aah,0a9h,0dah,0a9h,080h,021h,012h,000h,001h,011h,011h,011h,022h,022h,022h,022h
	defb 022h,026h,066h,066h,066h,066h,067h,077h,077h,077h,066h,062h,022h,033h,033h,033h
	defb 033h,033h,033h,033h,022h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 006h,066h,000h,066h,066h,000h,000h,000h,001h,022h,001h,011h,012h,022h,022h,022h
	defb 011h,000h,020h,012h,021h,011h,000h,000h,011h,018h,022h,088h,098h,08dh,0eeh,099h
	defb 0aah,09dh,0aah,098h,008h,021h,010h,000h,011h,011h,011h,011h,022h,022h,022h,022h
	defb 022h,037h,076h,066h,066h,066h,077h,077h,077h,077h,066h,066h,022h,033h,033h,033h
	defb 033h,033h,033h,032h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,006h,060h,006h,000h,000h,000h,000h,000h,012h,010h,030h,000h,012h,022h,022h
	defb 000h,011h,002h,012h,011h,011h,000h,000h,001h,011h,082h,022h,089h,088h,0deh,0e9h
	defb 0a9h,0dah,0a9h,080h,081h,021h,000h,001h,011h,011h,011h,011h,012h,022h,022h,022h
	defb 022h,033h,077h,077h,077h,077h,077h,077h,077h,077h,066h,066h,062h,023h,033h,033h
	defb 033h,033h,032h,022h,022h,000h,000h,000h,000h,006h,060h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,003h,000h,000h,012h,022h
	defb 001h,020h,021h,011h,011h,020h,011h,010h,000h,011h,018h,082h,022h,099h,08dh,0eeh
	defb 09dh,0aah,098h,008h,021h,010h,000h,011h,011h,011h,011h,011h,012h,022h,022h,022h
	defb 023h,033h,037h,077h,077h,077h,077h,077h,077h,076h,066h,066h,062h,022h,033h,033h
	defb 033h,033h,033h,022h,020h,000h,000h,000h,006h,066h,066h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,010h,000h,000h,011h
	defb 012h,001h,022h,011h,012h,001h,016h,011h,000h,001h,011h,088h,082h,029h,098h,0deh
	defb 0eah,099h,080h,082h,021h,000h,001h,011h,011h,011h,011h,011h,012h,022h,022h,022h
	defb 033h,033h,033h,077h,077h,077h,077h,077h,077h,066h,066h,066h,066h,022h,023h,033h
	defb 033h,033h,033h,022h,010h,000h,000h,000h,006h,066h,066h,060h,000h,011h,010h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,003h,000h,000h,001h
	defb 07fh,0cch,02ah,0cch,084h,0c4h,045h,055h,054h,03bh,0cch,086h,0c3h,044h,056h,066h
	defb 065h,05ch,03ah,0cch,086h,035h,055h,066h,065h,055h,045h,039h,0cch,088h,0c3h,054h
	defb 011h,033h,036h,065h,054h,03ch,038h,0cch,088h,0c4h,011h,022h,044h,043h,036h,044h
	defb 032h,039h,0cch,087h,012h,034h,044h,033h,013h,062h,043h,038h,0cch,088h,0c1h,023h
	defb 045h,043h,032h,021h,035h,022h,038h,0cch,088h,011h,023h,054h,043h,032h,012h,0c4h
	defb 042h,037h,0cch,089h,0c1h,012h,034h,054h,033h,021h,011h,0c3h,022h,037h,0cch,089h
	defb 0c1h,023h,045h,043h,032h,021h,01ch,01ch,02ch,037h,0cch,089h,011h,023h,054h,043h
	defb 032h,011h,0cch,0cch,02ch,036h,0cch,08ah,0c1h,012h,034h,064h,033h,022h,011h,0cch
	defb 0cch,01ch,036h,0cch,08ah,0c1h,023h,045h,043h,032h,021h,01ch,0cch,0cch,01ch,036h
	defb 0cch,089h,011h,023h,064h,043h,032h,011h,0cch,0cch,0c1h,036h,0cch,08ah,0c1h,012h
	defb 034h,054h,033h,022h,011h,0cch,0cch,01ch,022h,0cch,083h,0a2h,072h,0a3h,011h,0cch
	defb 08ah,0c1h,023h,046h,043h,032h,021h,01ch,0cch,0cch,01ch,021h,0cch,081h,073h,003h
	defb 041h,081h,073h,010h,0cch,089h,011h,023h,054h,043h,032h,011h,0cch,0cch,0c1h,021h
	defb 0cch,082h,073h,041h,003h,0cch,086h,041h,0a3h,042h,0c7h,03ch,073h,00ah,0cch,08ah
	defb 0c1h,012h,034h,064h,033h,022h,011h,0cch,0cch,01ch,020h,0cch,082h,0c1h,041h,004h
	defb 0cch,088h,072h,041h,073h,022h,011h,041h,017h,03ch,008h,0cch,08ah,0c1h,013h,045h
	defb 043h,032h,021h,01ch,0cch,0cch,01ch,020h,0cch,081h,073h,003h,0cch,09bh,0c7h,031h
	defb 041h,0cch,041h,073h,0cch,0cch,0c4h,011h,073h,0c7h,027h,027h,03ch,0b2h,0b3h,0cch
	defb 011h,023h,064h,043h,032h,011h,0cch,0cch,0c1h,021h,0cch,086h,021h,0cch,0cch,073h
	defb 014h,01ch,003h,0cch,082h,041h,073h,003h,0cch,081h,041h,003h,014h,08dh,011h,041h
	defb 04ch,0c1h,011h,034h,064h,033h,022h,011h,0cch,0cch,01ch,020h,0cch,085h,0c7h,03ch
	defb 0c7h,031h,041h,006h,0cch,083h,041h,017h,03ch,005h,0cch,08dh,0b3h,0cbh,03ch,0c1h
	defb 023h,035h,043h,032h,021h,01ch,0cch,0cch,01ch,020h,0cch,084h,0c2h,01ch,014h,01ch
	defb 008h,0cch,093h,0c4h,017h,027h,03ch,073h,0cbh,031h,041h,014h,0cch,011h,023h,054h
	defb 043h,032h,011h,0cch,0cch,0c1h,021h,0cch,002h,073h,00bh,0cch,086h,0c4h,014h,011h
	defb 041h,014h,01ch,003h,0cch,089h,012h,033h,054h,033h,022h,011h,0cch,0cch,01ch,020h
	defb 0cch,083h,0c7h,041h,041h,013h,0cch,08ah,0c1h,023h,045h,043h,032h,021h,01ch,0cch
	defb 0cch,01ch,020h,0cch,082h,0c1h,01ch,00bh,0cch,082h,0c1h,011h,006h,0cch,002h,011h
	defb 088h,024h,044h,043h,032h,011h,0cch,0cch,0c1h,020h,0cch,083h,0c7h,037h,03ch,00ah
	defb 0cch,085h,0c1h,012h,022h,025h,043h,003h,0cch,08bh,013h,022h,011h,011h,033h,032h
	defb 022h,011h,0cch,0cch,01ch,01fh,0cch,084h,0c7h,024h,014h,01ch,00bh,0cch,002h,011h
	defb 089h,024h,044h,044h,042h,021h,034h,054h,043h,033h,003h,011h,085h,01ch,0cch,0cch
	defb 01ch,0b3h,01eh,0cch,083h,0c4h,01ch,073h,00dh,0cch,092h,011h,01ch,0c3h,033h,022h
	defb 013h,045h,045h,044h,044h,043h,031h,011h,0cch,0cch,0c1h,0cch,041h,00bh,0cch,083h
	defb 0b3h,0c7h,03ch,00fh,0cch,084h,073h,01ch,0cch,041h,012h,0cch,09bh,0c2h,022h,033h
	defb 045h,045h,044h,042h,01ch,0cch,0cch,01ch,0cch,0cch,073h,0c7h,03ch,0cch,0cch,073h
	defb 0cbh,03ch,0cch,0c7h,031h,041h,014h,01ch,00fh,0cch,084h,041h,0cch,0cch,01ch,00dh
	defb 0cch,002h,0c2h,081h,04ch,004h,0cch,09ah,0c2h,022h,023h,045h,042h,021h,0cch,0cch
	defb 01ch,0cch,0cch,041h,014h,011h,072h,073h,041h,014h,01ch,0c7h,022h,0a3h,0cch,0cch
	defb 0c7h,03ch,00ch,0cch,086h,0c7h,031h,0cch,0cch,0c7h,03ch,00dh,0cch,083h,0c1h,034h
	defb 02ch,006h,0cch,086h,0c2h,022h,022h,033h,01ch,0c1h,004h,0cch,08eh,073h,0cch,021h
	defb 041h,0cch,0cch,073h,014h,01ch,041h,0cch,0cch,0c4h,01ch,00ch,0cch,086h,0c4h,01ch
	defb 0cch,0cch,0c2h,01ch,018h,0cch,083h,012h,034h,041h,005h,0cch,087h,041h,037h,03ch
	defb 0cch,0cch,072h,041h,003h,0cch,085h,063h,0cch,0cch,0c7h,03ch,00ah,0cch,082h,073h
	defb 01ch,003h,0cch,081h,073h,019h,0cch,084h,0c1h,023h,044h,011h,005h,0cch,08eh,0c4h
	defb 017h,04ch,0cch,021h,0cch,0cch,0c7h,03ch,042h,0cch,0cch,0c4h,01ch,00ah,0cch,081h
	defb 041h,004h,0cch,081h,021h,010h,0cch,003h,011h,081h,01ch,006h,0cch,084h,012h,035h
	defb 044h,011h,005h,0cch,08dh,0c4h,01ch,0c7h,04ch,0cch,073h,014h,01bh,02ah,03ch,0cch
	defb 0cch,01ch,009h,0cch,081h,073h,004h,0cch,082h,0c7h,03ch,00fh,0cch,087h,0c1h,012h
	defb 022h,022h,021h,011h,011h,004h,0cch,086h,0c1h,023h,055h,044h,011h,01ch,004h,0cch
	defb 08ch,0b4h,0c4h,01ch,0cch,021h,0cch,0c4h,014h,01ch,0cch,0cch,073h,009h,0cch,081h
	defb 041h,004h,0cch,082h,0c2h,01ch,00fh,0cch,084h,0c1h,022h,012h,012h,003h,022h,002h
	defb 011h,003h,0cch,086h,011h,033h,055h,044h,041h,01ch,003h,0cch,08ch,041h,072h,0cch
	defb 0c7h,03ch,0cch,0cch,0cah,03ch,0cch,0cch,041h,008h,0cch,081h,073h,005h,0cch,081h
	defb 0a3h,010h,0cch,085h,012h,022h,031h,041h,021h,004h,022h,089h,011h,01ch,0cch,0cch
	defb 011h,033h,055h,064h,041h,003h,0cch,08ch,0c1h,021h,0cch,0c4h,01ch,0cch,0c7h,024h
	defb 01ch,0cch,0cch,0c1h,008h,0cch,081h,041h,005h,0cch,081h,021h,00fh,0cch,09eh,0c1h
	defb 012h,022h,023h,024h,024h,011h,021h,012h,022h,022h,021h,01ch,0cch,0cch,011h,013h
	defb 035h,053h,01ch,0cch,0cch,0c7h,03ch,0cch,0c1h,0cch,0cch,0c4h,011h,003h,0cch,082h
	defb 0c7h,03ch,006h,0cch,081h,073h,005h,0cch,082h,0c7h,03ch,00fh,0cch,083h,0c2h,033h
	defb 033h,003h,022h,087h,044h,021h,041h,022h,033h,032h,021h,003h,0cch,08eh,0c1h,013h
	defb 033h,031h,0cch,0cch,0c4h,01ch,0cch,0c7h,027h,02bh,02ch,0a3h,003h,0cch,082h,0c4h
	defb 01ch,006h,0cch,081h,021h,005h,0cch,082h,0c2h,01ch,00fh,0cch,08dh,023h,022h,022h
	defb 023h,033h,033h,022h,023h,024h,023h,033h,044h,054h,005h,0cch,08ch,011h,013h,0cch
	defb 0cch,0c1h,0a3h,0c7h,034h,014h,014h,01ch,041h,004h,0cch,081h,01ch,005h,0cch,082h
	defb 0c7h,03ch,005h,0cch,081h,073h,00fh,0cch,084h,0c3h,045h,055h,052h,003h,022h,08bh
	defb 034h,044h,033h,033h,034h,045h,042h,0cch,0cch,01ch,014h,004h,0cch,088h,0cbh,03ch
	defb 041h,0c4h,01ch,072h,0cch,0a4h,004h,0cch,082h,0c7h,03ch,005h,0cch,082h,0c4h,01ch
	defb 005h,0cch,081h,021h,00fh,0cch,084h,0c3h,065h,065h,022h,003h,033h,08ch,022h,021h
	defb 044h,043h,044h,054h,021h,0cch,0cch,0c2h,053h,02ch,003h,0cch,088h,0c4h,01ch,0cah
	defb 03ch,0cch,021h,0a2h,041h,004h,0cch,082h,0c2h,01ch,005h,0cch,081h,0c1h,005h,0cch
	defb 082h,0cah,03ch,00fh,0cch,08eh,0c2h,046h,065h,023h,034h,013h,033h,033h,034h,022h
	defb 014h,045h,044h,02ch,003h,0cch,081h,02ch,003h,0cch,088h,0c7h,03ch,0cch,0c2h,016h
	defb 03ch,0a3h,041h,005h,0cch,081h,073h,006h,0cch,081h,073h,005h,0cch,082h,0c2h,01ch
	defb 00eh,0cch,08fh,0c4h,05ch,026h,052h,033h,043h,032h,033h,033h,043h,044h,032h,024h
	defb 042h,01ch,007h,0cch,088h,0c4h,01ch,0cch,073h,0c4h,01ch,041h,01ch,005h,0cch,081h
	defb 021h,006h,0cch,081h,021h,004h,0cch,082h,0cah,03ch,00fh,0cch,088h,0c5h,065h,065h
	defb 022h,033h,031h,033h,033h,003h,034h,083h,043h,064h,042h,006h,0cch,086h,0c1h,017h
	defb 03ch,0cch,0cch,041h,003h,0cch,082h,0cbh,03ch,003h,0cch,082h,0c7h,03ch,006h,0cch
	defb 081h,073h,004h,0cch,082h,0c4h,01ch,00fh,0cch,08eh,0c2h,046h,065h,023h,034h,033h
	defb 023h,033h,043h,043h,034h,043h,054h,021h,006h,0cch,085h,0a3h,014h,01ch,0cch,073h
	defb 004h,0cch,082h,0c4h,01ch,003h,0cch,082h,0c4h,01ch,006h,0cch,081h,041h,003h,0cch
	defb 082h,0c7h,03ch,00fh,0cch,08fh,0c4h,05ch,026h,052h,033h,033h,023h,033h,034h,034h
	defb 033h,034h,034h,065h,03ch,004h,0cch,083h,0c6h,031h,041h,003h,0cch,081h,041h,005h
	defb 0cch,085h,0c7h,03ch,0cch,0c7h,03ch,007h,0cch,086h,0c7h,03ch,0cch,0cah,024h,01ch
	defb 00fh,0cch,08fh,0c5h,065h,065h,023h,033h,041h,032h,033h,043h,043h,033h,044h,035h
	defb 066h,04ch,004h,0cch,082h,0c4h,01ch,003h,0cch,081h,073h,006h,0cch,085h,0c4h,017h
	defb 027h,024h,01ch,007h,0cch,085h,0c4h,017h,027h,024h,01ch,010h,0cch,08fh,0c2h,046h
	defb 065h,023h,033h,032h,033h,034h,034h,033h,034h,043h,056h,066h,05ch,003h,0cch,087h
	defb 0cah,03ch,0cch,0c7h,03ch,072h,041h,007h,0cch,083h,0c4h,014h,01ch,009h,0cch,083h
	defb 0c4h,014h,01ch,010h,0cch,084h,0c4h,05ch,026h,052h,004h,033h,088h,043h,033h,033h
	defb 034h,034h,066h,066h,05ch,003h,0cch,089h,0c4h,01ch,073h,014h,011h,041h,0c9h,099h
	defb 09ch,024h,0cch,086h,0c5h,065h,065h,023h,034h,023h,005h,033h,085h,044h,035h,066h
	defb 065h,02ch,003h,0cch,08ah,0c1h,0cch,041h,0cch,0cch,019h,098h,088h,089h,099h,023h
	defb 0cch,086h,0c2h,046h,065h,023h,042h,012h,004h,033h,086h,034h,043h,056h,066h,065h
	defb 01ch,003h,0cch,086h,073h,0c7h,0cch,0cch,019h,098h,004h,088h,082h,099h,09ch,020h
	defb 0cch,087h,0c4h,05ch,026h,052h,033h,021h,014h,004h,033h,085h,044h,034h,066h,066h
	defb 051h,004h,0cch,08dh,021h,0c1h,0cch,03ch,088h,0ddh,0d8h,088h,0d9h,099h,088h,099h
	defb 09ch,01fh,0cch,087h,0c5h,065h,065h,023h,034h,011h,024h,003h,033h,086h,034h,044h
	defb 035h,066h,065h,01ch,003h,0cch,08fh,0c7h,031h,073h,0a3h,0cch,08dh,0cch,0cdh,088h
	defb 0d1h,011h,099h,088h,099h,09ch,01eh,0cch,087h,0c2h,046h,065h,023h,042h,012h,043h
	defb 003h,033h,086h,044h,043h,056h,066h,064h,01ch,003h,0cch,090h,024h,01ch,051h,041h
	defb 063h,0a4h,025h,0cch,088h,0d1h,022h,011h,099h,088h,099h,09ch,01ch,0cch,087h,0c4h
	defb 05ch,026h,052h,033h,021h,014h,003h,033h,003h,034h,002h,066h,081h,051h,003h,0cch
	defb 092h,0c7h,03ch,0cch,0cch,032h,08eh,052h,071h,06ch,088h,0d1h,022h,042h,011h,099h
	defb 088h,099h,09ch,01bh,0cch,087h,0c5h,065h,065h,023h,034h,021h,024h,003h,033h,086h
	defb 043h,034h,035h,066h,065h,01ch,003h,0cch,093h,014h,01ch,0cch,0cch,028h,0e1h,011h
	defb 04ch,051h,088h,0d1h,021h,014h,033h,011h,099h,088h,099h,09ch,01ah,0cch,094h,0c2h
	defb 046h,065h,023h,042h,012h,043h,033h,033h,034h,033h,043h,056h,066h,064h,01ch,0cch
	defb 0cch,0c7h,03ch,003h,0cch,090h,018h,0e1h,054h,0c4h,011h,08dh,012h,014h,041h,043h
	defb 022h,011h,099h,088h,099h,09ch,018h,0cch,087h,0c4h,05ch,026h,052h,033h,021h,014h
	defb 003h,033h,086h,043h,034h,034h,066h,066h,051h,003h,0cch,082h,0c2h,01ch,003h,0cch
	defb 091h,098h,0e1h,031h,011h,021h,08eh,012h,014h,033h,032h,032h,022h,011h,099h,088h
	defb 099h,09ch,017h,0cch,090h,0c5h,065h,065h,023h,034h,021h,024h,033h,033h,034h,033h
	defb 034h,035h,066h,065h,01ch,003h,0cch,081h,0a3h,003h,0cch,093h,0c1h,099h,0e1h,053h
	defb 031h,01dh,08eh,012h,05ch,061h,053h,032h,031h,032h,011h,099h,088h,099h,09ch,016h
	defb 0cch,087h,0c2h,046h,065h,023h,042h,012h,043h,004h,033h,085h,043h,056h,066h,064h
	defb 01ch,003h,0cch,081h,041h,003h,0cch,094h,0c1h,089h,08eh,011h,01dh,0d8h,0e1h,024h
	defb 033h,05ch,0c3h,0c3h,031h,043h,032h,021h,099h,088h,099h,09ch,014h,0cch,087h,0c4h
	defb 05ch,026h,052h,033h,021h,014h,004h,033h,002h,034h,002h,066h,081h,051h,004h,0cch
	defb 081h,01ch,003h,0cch,094h,0c1h,089h,098h,0eeh,0e8h,088h,0e1h,051h,013h,035h,033h
	defb 0c3h,0c5h,041h,043h,032h,011h,099h,089h,099h,014h,0cch,087h,0c5h,065h,065h,023h
	defb 034h,021h,024h,004h,033h,085h,044h,035h,066h,065h,01ch,003h,0cch,082h,0cah,03ch
	defb 003h,0cch,081h,0c8h,003h,099h,084h,098h,0eeh,012h,071h,003h,033h,08ah,053h,0c3h
	defb 014h,0c4h,023h,031h,011h,098h,099h,09ch,013h,0cch,087h,0c2h,046h,065h,023h,042h
	defb 012h,043h,003h,033h,086h,034h,043h,056h,066h,064h,01ch,003h,0cch,082h,0c4h,01ch
	defb 003h,0cch,095h,0c8h,099h,099h,098h,088h,0e1h,024h,061h,0c3h,031h,033h,033h,063h
	defb 07ch,033h,042h,022h,011h,019h,089h,099h,012h,0cch,087h,0c4h,05ch,026h,052h,033h
	defb 021h,014h,004h,033h,085h,044h,034h,066h,066h,051h,005h,0cch,099h,01ch,0cch,0cch
	defb 099h,0c8h,099h,098h,088h,0eeh,012h,044h,056h,053h,013h,031h,033h,033h,035h,033h
	defb 011h,032h,021h,011h,098h,099h,012h,0cch,087h,0c5h,065h,066h,023h,034h,021h,024h
	defb 003h,033h,002h,034h,084h,035h,066h,065h,01ch,005h,0cch,09ah,063h,0c9h,099h,099h
	defb 0c8h,099h,09eh,0eeh,011h,024h,044h,044h,043h,053h,0c4h,013h,013h,033h,033h,055h
	defb 032h,011h,011h,098h,099h,09ch,011h,0cch,087h,0c2h,046h,065h,023h,042h,012h,043h
	defb 004h,033h,085h,043h,056h,066h,064h,01ch,005h,0cch,09ah,041h,0c8h,099h,09ch,0c8h
	defb 099h,09dh,011h,022h,044h,044h,043h,033h,034h,05ch,033h,0c3h,013h,033h,032h,022h
	defb 011h,011h,019h,089h,09ch,010h,0cch,087h,0c4h,05ch,026h,052h,033h,021h,014h,003h
	defb 033h,003h,034h,002h,066h,081h,051h,006h,0cch,09ah,0c1h,07ch,011h,02ch,0cch,089h
	defb 099h,082h,044h,044h,045h,064h,033h,033h,045h,03ch,035h,013h,033h,043h,022h,022h
	defb 011h,019h,089h,09ch,010h,0cch,087h,0c5h,045h,055h,023h,034h,021h,024h,003h,033h
	defb 086h,043h,044h,035h,066h,065h,01ch,005h,0cch,09bh,0c9h,0d8h,0c1h,033h,01ch,0cch
	defb 0d8h,099h,098h,022h,044h,044h,036h,063h,033h,033h,036h,036h,0cch,041h,013h,022h
	defb 022h,011h,019h,089h,09ch,010h,0cch,090h,0c2h,044h,054h,023h,032h,012h,053h,033h
	defb 033h,034h,034h,043h,056h,066h,064h,01ch,005h,0cch,002h,09dh,092h,0c3h,05ch,052h
	defb 0cch,0cdh,089h,099h,088h,022h,043h,044h,035h,063h,033h,033h,034h,073h,051h,003h
	defb 022h,084h,011h,019h,089h,09ch,010h,0cch,086h,042h,024h,052h,033h,035h,044h,003h
	defb 033h,086h,043h,044h,034h,066h,066h,051h,005h,0cch,091h,0c9h,0d9h,0dch,0c3h,0cch
	defb 052h,01ch,0cch,0d8h,089h,099h,088h,022h,033h,033h,035h,053h,003h,033h,081h,035h
	defb 003h,022h,084h,011h,019h,089h,09ch,00fh,0cch,084h,0c2h,054h,044h,042h,006h,033h
	defb 086h,034h,044h,035h,066h,065h,01ch,005h,0cch,090h,0c9h,0d9h,0dch,011h,034h,022h
	defb 01ch,099h,0cdh,0d8h,089h,099h,088h,022h,033h,034h,004h,033h,088h,023h,022h,011h
	defb 012h,021h,018h,099h,09ch,00fh,0cch,084h,0c2h,045h,044h,023h,006h,033h,086h,044h
	defb 043h,056h,066h,064h,01ch,005h,0cch,002h,09dh,099h,0c1h,031h,012h,023h,019h,099h
	defb 01ch,0cdh,0d8h,089h,099h,088h,022h,033h,043h,033h,043h,0c3h,032h,022h,011h,011h
	defb 021h,09dh,099h,011h,0cch,083h,035h,044h,023h,005h,033h,086h,034h,044h,034h,066h
	defb 066h,051h,006h,0cch,002h,09dh,08fh,011h,013h,033h,011h,099h,081h,011h,01ch,0cdh
	defb 0d8h,089h,099h,088h,022h,033h,003h,043h,087h,0c3h,031h,021h,022h,011h,089h,099h
	defb 010h,0cch,084h,0c4h,024h,044h,023h,005h,033h,086h,044h,034h,035h,066h,065h,01ch
	defb 005h,0cch,09ch,0c9h,0d9h,08ch,0d1h,011h,011h,089h,099h,014h,0cch,011h,01ch,0cdh
	defb 0d8h,089h,099h,088h,022h,034h,0c3h,035h,053h,0c3h,031h,022h,019h,0d9h,099h,010h
	defb 0cch,084h,025h,044h,044h,023h,004h,033h,002h,034h,085h,043h,056h,066h,064h,01ch
	defb 005h,0cch,09ch,0c9h,0d9h,088h,0cch,088h,088h,099h,091h,04ch,011h,0c1h,011h,01ch
	defb 0cdh,0d8h,089h,099h,088h,022h,043h,041h,034h,052h,012h,022h,01dh,099h,09ch,010h
	defb 0cch,084h,024h,054h,044h,023h,004h,033h,086h,043h,034h,034h,066h,066h,051h,006h
	defb 0cch,089h,0c9h,0d9h,088h,088h,089h,099h,011h,011h,04ch,004h,011h,08eh,01ch,0cdh
	defb 0d8h,089h,099h,088h,0cch,013h,013h,023h,022h,021h,0d9h,099h,011h,0cch,083h,023h
	defb 054h,042h,004h,033h,087h,034h,033h,044h,035h,066h,065h,01ch,006h,0cch,09bh,0c9h
	defb 0d9h,089h,099h,091h,011h,011h,022h,026h,0c2h,01ch,011h,011h,019h,09ch,0cdh,0d8h
	defb 089h,099h,088h,022h,023h,022h,021h,01dh,099h,099h,011h,0cch,083h,0c2h,044h,042h
	defb 004h,033h,087h,043h,034h,043h,056h,066h,064h,01ch,006h,0cch,09bh,0c9h,0d9h,081h
	defb 011h,012h,013h,022h,04ch,022h,024h,0c1h,0c1h,012h,029h,099h,09ch,0cdh,0d8h,089h
	defb 099h,088h,082h,021h,018h,0d9h,099h,08ch,011h,0cch,083h,04ch,044h,042h,003h,033h
	defb 087h,034h,033h,044h,034h,066h,066h,051h,007h,0cch,09ah,0c9h,0d9h,089h,011h,013h
	defb 022h,024h,0c2h,0c2h,024h,0cch,011h,011h,029h,089h,099h,0cch,0cdh,0d8h,089h,099h
	defb 098h,088h,089h,099h,098h,011h,0cch,084h,0c2h,054h,044h,042h,004h,033h,002h,034h
	defb 084h,035h,066h,065h,01ch,007h,0cch,095h,0c9h,0d9h,089h,091h,011h,021h,014h,0c2h
	defb 022h,022h,042h,0cch,011h,012h,098h,099h,09ch,0cch,0cdh,0d8h,088h,003h,099h,082h
	defb 098h,08ch,011h,0cch,084h,0c2h,045h,044h,023h,004h,033h,002h,043h,084h,056h,066h
	defb 064h,01ch,008h,0cch,083h,09dh,098h,091h,003h,011h,08eh,06ch,022h,0c2h,05ch,011h
	defb 011h,022h,098h,099h,09ch,0cch,0cch,0cdh,0ddh,003h,088h,081h,08dh,012h,0cch,084h
	defb 0c2h,035h,044h,023h,003h,033h,003h,034h,002h,066h,081h,051h,009h,0cch,090h,09dh
	defb 098h,099h,011h,012h,021h,022h,02ch,0c2h,022h,0c2h,011h,022h,029h,089h,099h,004h
	defb 0cch,003h,0ddh,013h,0cch,084h,04ch,024h,044h,023h,003h,033h,086h,043h,034h,035h
	defb 066h,065h,01ch,009h,0cch,090h,0c9h,0d9h,089h,011h,022h,022h,026h,0c2h,02ch,026h
	defb 0c2h,01ch,022h,029h,089h,099h,019h,0cch,084h,0c2h,054h,044h,042h,005h,033h,087h
	defb 043h,056h,066h,064h,01ch,0cch,00ch,007h,0cch,084h,0c9h,0d9h,089h,092h,003h,022h
	defb 08ah,043h,0c2h,022h,02ch,0c2h,023h,033h,098h,099h,09ch,018h,0cch,084h,0c2h,045h
	defb 044h,042h,003h,033h,086h,043h,034h,034h,066h,066h,051h,00bh,0cch,090h,09dh,098h
	defb 092h,022h,022h,032h,06ch,0cch,033h,02ch,044h,043h,033h,098h,099h,09ch,018h,0cch
	defb 08dh,0c2h,035h,044h,023h,033h,033h,034h,033h,034h,035h,066h,065h,01ch,00bh,0cch
	defb 084h,09dh,098h,099h,022h,003h,033h,089h,036h,0c4h,036h,0c4h,0c3h,033h,039h,089h
	defb 099h,018h,0cch,08dh,04ch,024h,044h,023h,033h,033h,043h,033h,043h,056h,066h,064h
	defb 01ch,00bh,0cch,090h,0c9h,0d9h,089h,022h,033h,033h,036h,06ch,044h,032h,02ch,0c3h
	defb 034h,039h,089h,099h,017h,0cch,08dh,0c2h,054h,044h,042h,033h,033h,034h,033h,034h
	defb 035h,066h,066h,051h,00ch,0cch,091h,0c9h,0d9h,089h,092h,033h,033h,044h,0c5h,04ch
	defb 044h,02ch,04ch,014h,042h,098h,099h,09ch,016h,0cch,08dh,0c2h,045h,044h,042h,033h
	defb 033h,043h,033h,043h,056h,066h,065h,01ch,00dh,0cch,090h,09dh,098h,092h,033h,044h
	defb 055h,047h,0c5h,0c4h,032h,0cch,014h,042h,098h,099h,09ch,017h,0cch,08ch,035h,044h
	defb 023h,033h,034h,033h,033h,043h,056h,066h,064h,01ch,00dh,0cch,090h,09dh,098h,099h
	defb 022h,045h,056h,066h,055h,0c4h,043h,022h,034h,044h,029h,089h,099h,015h,0cch,08dh
	defb 0c2h,04ch,024h,044h,023h,033h,043h,033h,034h,035h,066h,066h,051h,00eh,0cch,090h
	defb 0c9h,0d9h,089h,024h,055h,066h,067h,0cch,055h,044h,033h,034h,044h,029h,089h,099h
	defb 015h,0cch,084h,0c2h,044h,044h,042h,004h,033h,085h,043h,056h,066h,065h,01ch,00eh
	defb 0cch,089h,0c9h,0d9h,089h,092h,045h,066h,074h,055h,06ch,004h,044h,083h,042h,098h
	defb 099h,015h,0cch,084h,024h,054h,044h,052h,003h,033h,085h,034h,035h,066h,066h,051h
	defb 010h,0cch,08fh,09dh,098h,092h,034h,056h,067h,066h,0c5h,054h,044h,033h,044h,042h
	defb 098h,099h,015h,0cch,08ch,024h,054h,045h,023h,034h,033h,033h,034h,035h,066h,065h
	defb 01ch,010h,0cch,08fh,09dh,098h,099h,026h,0cch,056h,067h,0c5h,044h,043h,033h,044h
	defb 042h,098h,099h,014h,0cch,08ch,0c2h,045h,044h,052h,033h,043h,033h,033h,043h,056h
	defb 066h,051h,011h,0cch,088h,0c9h,0d9h,089h,02ch,054h,0c5h,055h,07ch,004h,044h,083h
	defb 042h,098h,099h,014h,0cch,084h,0c2h,044h,044h,052h,003h,033h,085h,034h,035h,066h
	defb 065h,041h,011h,0cch,08fh,0c9h,0d9h,089h,092h,045h,0c3h,054h,044h,044h,055h,054h
	defb 044h,029h,089h,089h,014h,0cch,084h,023h,054h,045h,023h,003h,033h,085h,043h,056h
	defb 066h,054h,01ch,012h,0cch,08eh,09dh,098h,092h,0c4h,055h,033h,044h,055h,054h,044h
	defb 044h,029h,089h,089h,013h,0cch,084h,0c2h,034h,044h,052h,003h,033h,085h,044h,035h
	defb 066h,065h,041h,013h,0cch,086h,09dh,098h,099h,02ch,0cch,043h,004h,044h,084h,042h
	defb 029h,089h,08ch,013h,0cch,08ch,0c2h,045h,045h,023h,033h,033h,034h,033h,046h,066h
	defb 051h,01ch,013h,0cch,08eh,0c9h,0d9h,089h,025h,04ch,043h,034h,044h,044h,055h,032h
	defb 098h,09dh,09ch,013h,0cch,08bh,023h,044h,045h,023h,033h,033h,043h,045h,066h,065h
	defb 01ch,014h,0cch,08eh,0c9h,0d9h,089h,092h,0c4h,033h,033h,034h,045h,033h,029h,088h
	defb 09dh,09ch,012h,0cch,08bh,0c2h,034h,044h,052h,033h,033h,034h,034h,066h,065h,041h
	defb 016h,0cch,08ch,09dh,098h,092h,033h,034h,044h,034h,043h,022h,098h,089h,0d9h,013h
	defb 0cch,08bh,0c2h,044h,045h,023h,033h,034h,043h,046h,066h,054h,01ch,016h,0cch,08ch
	defb 09dh,098h,089h,022h,034h,034h,043h,022h,099h,088h,09dh,089h,013h,0cch,08ah,023h
	defb 044h,052h,033h,034h,043h,034h,066h,065h,011h,017h,0cch,084h,0c9h,0d9h,088h,099h
	defb 003h,022h,085h,099h,088h,089h,0d8h,09ch,012h,0cch,08ah,0c2h,034h,045h,022h,033h
	defb 043h,034h,056h,065h,041h,018h,0cch,084h,0c9h,08dh,099h,088h,003h,099h,084h,088h
	defb 089h,09dh,089h,013h,0cch,08ah,023h,044h,052h,023h,033h,032h,056h,065h,054h,01ch
	defb 019h,0cch,083h,098h,0ddh,099h,003h,088h,084h,099h,09dh,0d9h,09ch,013h,0cch,089h
	defb 024h,045h,022h,033h,032h,055h,065h,054h,011h,01ah,0cch,083h,0c9h,098h,0ddh,003h
	defb 099h,083h,0ddh,0d8h,09ch,013h,0cch,089h,0c2h,034h,052h,033h,022h,055h,066h,055h
	defb 041h,01ch,0cch,082h,0c9h,098h,003h,0ddh,082h,089h,099h,014h,0cch,089h,023h,045h
	defb 023h,022h,055h,066h,055h,041h,01ch,01dh,0cch,081h,0c9h,003h,099h,081h,09ch,014h
	defb 0cch,089h,0c2h,034h,052h,022h,055h,066h,055h,041h,01ch,037h,0cch,088h,023h,045h
	defb 022h,056h,066h,055h,041h,01ch,038h,0cch,087h,024h,055h,066h,066h,054h,031h,01ch
	defb 038h,0cch,086h,0c2h,045h,055h,054h,043h,011h,03ah,0cch,085h,024h,054h,043h,031h
	defb 01ch,03bh,0cch,083h,013h,031h,01ch,07fh,0cch,03bh,0cch,000h,0e2h,0b1h,002h,0b2h
	defb 022h,0b2h,0fah,0b1h,01ah,0b2h,03ah,0b2h,010h,01ah,010h,01ah,011h,01ah,012h,01ah
	defb 013h,019h,000h,000h,001h,001h,000h,000h,002h,000h,003h,001h,002h,000h,004h,002h
	defb 005h,001h,006h,003h,004h,002h,005h,001h,006h,003h,001h,001h,003h,001h,005h,001h
	defb 005h,001h,007h,000h,008h,003h,007h,000h,009h,004h,00ah,005h,009h,004h,00bh,002h
	defb 00ch,001h,00bh,003h,00dh,002h,00eh,001h,00dh,003h,008h,003h,00ah,005h,00ch,001h
	defb 00eh,001h,00fh,006h,010h,006h,00fh,006h,012h,014h,012h,015h,012h,014h,013h,008h
	defb 014h,008h,015h,008h,023h,016h,023h,017h,023h,018h,010h,006h,012h,015h,014h,008h
	defb 008h,014h,024h,000h,024h,001h,024h,000h,024h,000h,024h,001h,024h,000h,024h,002h
	defb 024h,001h,024h,003h,024h,002h,024h,001h,024h,003h,016h,009h,017h,00ah,018h,00bh
	defb 018h,00bh,025h,00dh,026h,00eh,027h,00fh,027h,00fh,019h,003h,01ah,00ch,01bh,00ch
	defb 01ch,00ch,01dh,003h,01eh,00ch,01fh,00ch,020h,00ch,021h,001h,022h,001h,011h,001h
	defb 011h,001h,0d2h,0b2h,0e9h,0b2h,000h,0b3h,016h,0b3h,031h,0b3h,04ch,0b3h,066h,0b3h
	defb 07eh,0b3h,090h,0b3h,0a2h,0b3h,0bch,0b3h,0d8h,0b3h,0f4h,0b3h,011h,0b4h,02dh,0b4h
	defb 049h,0b4h,056h,0b4h,063h,0b4h,07ch,0b4h,089h,0b4h,09eh,0b4h,0b3h,0b4h,0c8h,0b4h
	defb 0d6h,0b4h,0e5h,0b4h,0f4h,0b4h,004h,0b5h,01bh,0b5h,033h,0b5h,04eh,0b5h,065h,0b5h
	defb 07dh,0b5h,099h,0b5h,0b6h,0b5h,0cdh,0b5h,0aah,0b6h,0e6h,0b5h,0ebh,0b5h,0fah,0b5h
	defb 00dh,0b6h,005h,003h,08bh,00dh,00bh,00dh,00dh,003h,00bh,00bh,003h,003h,00dh,00dh
	defb 005h,04ch,007h,04eh,002h,04ch,002h,04eh,000h,004h,003h,082h,00dh,003h,004h,00dh
	defb 086h,003h,00bh,003h,003h,00dh,00dh,004h,04ch,007h,04eh,002h,04ch,003h,04eh,000h
	defb 005h,003h,084h,00dh,00bh,00bh,00dh,004h,00bh,083h,003h,00dh,00dh,005h,04ch,008h
	defb 04eh,083h,04ch,04eh,04eh,000h,004h,003h,08ch,00dh,00bh,00bh,00dh,00bh,00dh,00dh
	defb 003h,00bh,003h,00bh,00bh,004h,04ch,082h,04eh,04ch,007h,04eh,002h,04ch,081h,04eh
	defb 000h,005h,003h,086h,00dh,00bh,00bh,003h,00dh,00dh,003h,00bh,082h,003h,00dh,005h
	defb 04ch,003h,04eh,081h,04ch,004h,04eh,002h,04ch,081h,04eh,000h,004h,003h,084h,00dh
	defb 00bh,00bh,003h,003h,00dh,081h,003h,004h,00bh,004h,04ch,003h,04eh,081h,04ch,005h
	defb 04eh,002h,04ch,081h,04eh,000h,005h,003h,086h,00dh,00bh,00bh,003h,00dh,00dh,005h
	defb 00bh,005h,04ch,003h,04eh,081h,04ch,004h,04eh,002h,04ch,081h,04eh,000h,005h,003h
	defb 005h,00dh,082h,00bh,003h,004h,00dh,005h,04ch,006h,04eh,081h,04ch,004h,04eh,000h
	defb 004h,003h,005h,00dh,082h,00bh,003h,005h,00dh,004h,04ch,006h,04eh,081h,04ch,005h
	defb 04eh,000h,004h,003h,087h,00dh,00bh,00bh,00dh,00dh,009h,009h,003h,00bh,002h,009h
	defb 004h,04ch,082h,04eh,04ch,005h,04eh,003h,04ch,002h,04eh,000h,003h,003h,087h,00dh
	defb 00bh,00bh,00dh,00dh,009h,009h,003h,00bh,002h,009h,081h,00dh,003h,04ch,082h,04eh
	defb 04ch,005h,04eh,003h,04ch,003h,04eh,000h,004h,003h,08ch,00dh,00bh,00bh,00dh,003h
	defb 00dh,00dh,009h,00bh,00bh,003h,00dh,004h,04ch,004h,04eh,081h,04ch,003h,04eh,003h
	defb 04ch,081h,04eh,000h,003h,003h,08dh,00dh,00bh,00bh,00dh,003h,00dh,00dh,009h,00bh
	defb 00bh,003h,00dh,00dh,003h,04ch,004h,04eh,081h,04ch,003h,04eh,003h,04ch,002h,04eh
	defb 000h,004h,003h,084h,00dh,00bh,00bh,003h,003h,00dh,081h,009h,003h,00bh,081h,00dh
	defb 004h,04ch,003h,04eh,081h,04ch,004h,04eh,003h,04ch,081h,04eh,000h,003h,003h,084h
	defb 00dh,00bh,00bh,003h,003h,00dh,081h,009h,003h,00bh,002h,00dh,003h,04ch,003h,04eh
	defb 081h,04ch,004h,04eh,003h,04ch,002h,04eh,000h,006h,003h,004h,00dh,002h,003h,004h
	defb 00dh,006h,04ch,00ah,04eh,000h,007h,003h,004h,00dh,002h,003h,003h,00dh,007h,04ch
	defb 009h,04eh,000h,004h,003h,084h,00dh,00bh,00bh,003h,005h,00bh,083h,00dh,003h,00dh
	defb 004h,04ch,003h,04eh,081h,04ch,006h,04eh,082h,04ch,04eh,000h,004h,00dh,005h,003h
	defb 003h,00dh,002h,003h,002h,00dh,010h,04eh,000h,005h,003h,081h,00dh,003h,00bh,003h
	defb 00dh,003h,00bh,081h,00dh,005h,04ch,007h,04eh,003h,04ch,081h,04eh,000h,005h,003h
	defb 081h,00dh,003h,00bh,003h,00dh,003h,00bh,081h,00dh,005h,04ch,007h,04eh,003h,04ch
	defb 081h,04eh,000h,005h,003h,087h,00dh,00bh,00bh,00dh,00bh,00dh,003h,004h,00dh,005h
	defb 04ch,005h,04eh,081h,04bh,005h,04eh,000h,00ch,00dh,002h,003h,082h,00dh,003h,00ch
	defb 04eh,002h,04ch,002h,04eh,000h,00ch,00dh,084h,003h,00dh,00ch,00bh,00ch,04eh,084h
	defb 04ch,04eh,04bh,04eh,000h,00ch,00dh,084h,003h,00dh,00ch,00ch,00ch,04eh,084h,04ch
	defb 04eh,04bh,04bh,000h,005h,00bh,082h,00dh,003h,006h,00dh,083h,00bh,003h,00dh,005h
	defb 04ch,00bh,04eh,000h,005h,003h,08bh,00dh,00bh,00bh,00dh,00dh,00bh,00bh,00ch,00ch
	defb 00bh,00dh,005h,04ch,007h,04eh,002h,04bh,002h,04eh,000h,004h,003h,081h,00dh,003h
	defb 00bh,088h,00dh,003h,00bh,00bh,003h,003h,00dh,00dh,004h,04ch,009h,04eh,083h,04ch
	defb 04eh,04eh,000h,004h,003h,085h,00dh,00bh,003h,00bh,00bh,004h,00dh,083h,003h,00dh
	defb 00dh,004h,04ch,002h,04eh,081h,04ch,006h,04eh,083h,04ch,04eh,04eh,000h,005h,003h
	defb 081h,00bh,003h,00dh,002h,00bh,085h,003h,00dh,003h,00dh,00dh,006h,04ch,007h,04eh
	defb 083h,04ch,04eh,04eh,000h,002h,00bh,002h,003h,084h,00dh,00bh,00bh,00dh,004h,00bh
	defb 081h,003h,003h,00dh,004h,04ch,008h,04eh,081h,04ch,003h,04eh,000h,003h,00bh,087h
	defb 003h,00dh,00bh,00dh,003h,00bh,00bh,003h,00dh,083h,003h,00dh,00dh,004h,04ch,006h
	defb 04eh,086h,043h,04eh,04eh,04ch,04eh,04eh,000h,003h,00bh,08dh,003h,00dh,00bh,00bh
	defb 00dh,00bh,00dh,00bh,00dh,00dh,003h,00dh,00dh,004h,04ch,005h,04eh,081h,04bh,003h
	defb 04eh,083h,04ch,04eh,04eh,000h,004h,003h,089h,00dh,003h,00dh,00dh,003h,003h,00bh
	defb 003h,003h,003h,00dh,004h,04ch,007h,04eh,002h,04ch,003h,04eh,000h,004h,003h,084h
	defb 00dh,00bh,00bh,00dh,005h,00bh,083h,003h,00dh,00dh,004h,04ch,082h,04eh,04ch,007h
	defb 04eh,083h,04ch,04eh,04eh,000h,010h,007h,010h,048h,000h,00ah,00dh,003h,003h,083h
	defb 00dh,003h,00dh,00ah,04eh,003h,04ch,003h,04eh,000h,00ah,00dh,002h,003h,084h,00dh
	defb 00bh,00bh,00dh,00ah,04eh,002h,04ch,084h,04eh,04ch,04eh,04eh,000h,00ah,00dh,002h
	defb 003h,084h,00dh,00bh,00bh,00dh,00ah,04eh,002h,04ch,084h,04eh,04ch,04ch,04eh,000h
	defb 056h,0b6h,063h,0b6h,06ch,0b6h,075h,0b6h,07eh,0b6h,08bh,0b6h,094h,0b6h,09dh,0b6h
	defb 0aah,0b6h,0bbh,0b6h,0d3h,0b6h,0e9h,0b6h,0fch,0b6h,005h,0b7h,01bh,0b7h,030h,0b7h
	defb 041h,0b7h,050h,0b7h,062h,0b7h,076h,0b7h,084h,0b7h,09bh,0b7h,089h,0b4h,09eh,0b4h
	defb 0b3h,0b4h,0b1h,0b7h,0bch,0b7h,004h,00dh,003h,003h,004h,00dh,005h,003h,00bh,04eh
	defb 005h,04ch,000h,00ah,00dh,006h,003h,00ah,04eh,006h,04ch,000h,008h,00dh,008h,003h
	defb 009h,04eh,007h,04ch,000h,008h,00dh,008h,003h,00ah,04eh,006h,04ch,000h,006h,00dh
	defb 081h,003h,004h,00dh,005h,003h,00bh,04eh,005h,04ch,000h,007h,00dh,009h,003h,009h
	defb 04eh,007h,04ch,000h,005h,00dh,00bh,003h,007h,04eh,009h,04ch,000h,004h,00dh,005h
	defb 003h,003h,00dh,002h,003h,002h,00dh,010h,04eh,000h,008h,003h,085h,00dh,00dh,003h
	defb 00dh,00bh,003h,00dh,00bh,04eh,081h,043h,004h,04eh,000h,002h,00dh,086h,00bh,00dh
	defb 003h,00bh,00bh,00dh,008h,003h,005h,04eh,002h,04ch,081h,043h,005h,04eh,083h,04ch
	defb 04eh,04eh,000h,088h,00dh,00bh,00dh,003h,00bh,00bh,00dh,003h,003h,00dh,005h,003h
	defb 006h,04eh,081h,04bh,004h,04eh,005h,04ch,000h,005h,00dh,085h,00bh,00dh,00bh,003h
	defb 00dh,006h,003h,004h,04eh,083h,043h,04eh,04bh,009h,04eh,000h,006h,00dh,00ah,003h
	defb 009h,04eh,007h,04ch,000h,088h,00dh,00bh,00dh,003h,00bh,00bh,00dh,00dh,008h,003h
	defb 004h,04eh,002h,04ch,083h,043h,04eh,04eh,007h,04ch,000h,002h,00dh,085h,003h,00bh
	defb 00bh,00dh,003h,003h,00dh,006h,003h,005h,04eh,081h,04bh,004h,04eh,006h,04ch,000h
	defb 003h,00dh,081h,003h,003h,00bh,083h,003h,00dh,00dh,006h,003h,00bh,04eh,005h,04ch
	defb 000h,008h,003h,081h,00bh,007h,003h,005h,04ch,004h,04eh,081h,04ch,006h,04eh,000h
	defb 003h,00bh,086h,003h,00dh,00bh,00bh,003h,003h,004h,00bh,003h,00dh,004h,04ch,00ch
	defb 04eh,000h,002h,003h,088h,00dh,00bh,00bh,003h,00bh,00bh,00dh,00dh,003h,00bh,003h
	defb 00dh,002h,04ch,00eh,04eh,000h,00ah,003h,086h,00dh,00bh,00bh,003h,00dh,00bh,00ah
	defb 04ch,006h,04eh,000h,084h,00dh,003h,003h,00dh,004h,00bh,084h,003h,00bh,00bh,00ch
	defb 004h,003h,008h,04eh,003h,04ch,081h,043h,004h,04ch,000h,002h,003h,085h,00dh,00bh
	defb 00bh,00dh,003h,003h,00bh,006h,00dh,006h,04eh,002h,04ch,082h,04eh,04ch,006h,04eh
	defb 000h,083h,00bh,00dh,00dh,005h,00bh,008h,003h,010h,04eh,000h,020h,000h,000h,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
; B800h. Clears carry and returns.
clr_cy:
	or a
	ret
; B802h. Calls BDFFh, BEE1h, BF2Fh, BEF8h, BF0Eh, BF21h, BF50h, and BAD0h.
eight:
	call sub_bdffh
	call sub_bee1h
	call sub_bf2fh
	call sub_bef8h
	call sub_bf0eh
	call sub_bf21h
	call sub_bf50h
	call sub_bad0h
	call sub_b94dh
	ld a,(0ca3eh)
	and a
	jp nz,lb95bh
	ld a,007h
	call SNSMAT
	cpl
	and 010h
	jp z,lb837h
	ld hl,00001h
	ld (0ca3eh),hl
	scf
	ret
; B837h. HL is edge_id. DE is D900h. BC is cell0 and cell1.
hl_edge:
lb837h:
	ld hl,0ca41h
	ld de,0d900h
	ld bc,(0ca50h)
	ld a,000h
	push bc
	call SNSMAT
	pop bc
	cpl
	and a
	jp nz,lb8f9h
	ld a,001h
	push bc
	call SNSMAT
	pop bc
	cpl
	and 003h
	jp nz,lb91bh
	ld a,002h
	push bc
	call SNSMAT
	pop bc
	cpl
	and 0c0h
	jp nz,lb924h
	ld a,003h
	push bc
	call SNSMAT
	pop bc
	cpl
	and a
	jp nz,lb92dh
	ld a,001h
	push bc
	call SNSMAT
	pop bc
	rla
	jp nc,lb8cbh
	ld a,002h
	push bc
	call SNSMAT
	pop bc
	rra
	jp nc,lb8d4h
	ld a,009h
	push bc
	call SNSMAT
	pop bc
	cpl
	rla
	jr c,lb8b9h
	rla
	rla
	jr c,lb8b0h
	ld a,00ah
	push bc
	call SNSMAT
	pop bc
	cpl
	rra
	rra
	jr c,lb8c2h
	rra
	rra
	ret nc
	inc c
	call sub_b93ch
	ret z
	ld (hl),001h
	or a
	ret
; B8B0h. Counts C down and calls B93Ch. Returns when that is Z.
dec_cg:
lb8b0h:
	dec c
	call sub_b93ch
	ret z
	ld (hl),002h
	or a
	ret
; B8B9h. Counts B down and calls B93Ch. Returns when that is Z.
dec_bg:
lb8b9h:
	dec b
	call sub_b93ch
	ret z
	ld (hl),003h
	or a
	ret
; B8C2h. Counts B up and calls B93Ch. Returns when that is Z.
inc_bg:
lb8c2h:
	inc b
	call sub_b93ch
	ret z
	ld (hl),004h
	or a
	ret
; B8CBh. The byte at CA22h compared with 8.
cp_08g:
lb8cbh:
	ld hl,0ca22h
	ld a,(hl)
	cp 008h
	ret nc
	inc (hl)
	ret
; B8D4h. The byte at CA22h of 0 takes the other path.
z_22:
lb8d4h:
	ld hl,0ca22h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ret
; B8DCh. The byte at DE compared with 87h.
cp_87:
lb8dch:
	ld a,(de)
	cp 087h
	ld hl,00501h
	jr z,lb8f5h
	cp 086h
	ld hl,00702h
	jr z,lb8f5h
	cp 08fh
	ld hl,00602h
	jr z,lb8f5h
	ld hl,00701h
lb8f5h:
	ld (0ca50h),hl
	ret
; B8F9h. B is 7 and C is 0.
b_07:
lb8f9h:
	push bc
	ld b,007h
	ld c,000h
lb8feh:
	rra
	jr c,lb904h
	inc c
	djnz lb8feh
lb904h:
	ld a,c
	pop bc
lb906h:
	push af
	ld a,c
	inc a
	add a,a
	add a,a
	add a,a
	add a,a
	add a,b
	call sub_b948h
	pop af
	set 7,a
	ld (de),a
	ld a,001h
	ld (hl),a
	jp lb8dch
; B91Bh. Rotates A right. Carry selects A of 8.
rra_8:
lb91bh:
	rra
	ld a,008h
	jr c,lb922h
	ld a,009h
lb922h:
	jr lb906h
; B924h. Rotates A left. Carry selects A of 0Bh.
rla_b:
lb924h:
	rla
	ld a,00bh
	jr c,lb92bh
	ld a,00ah
lb92bh:
	jr lb906h
; B92Dh. B is 7 and C is 0Ch.
b_07c:
lb92dh:
	push bc
	ld b,007h
	ld c,00ch
	rra
	jr c,lb904h
	inc c
	djnz lb8feh
	ld a,c
	pop bc
	jr lb906h
; B93Ch. Shifts C left twice into A.
shl_c:
sub_b93ch:
	ld a,c
	add a,a
	add a,a
	add a,a
	add a,a
	add a,b
	call sub_b948h
	ld a,(de)
	inc a
	ret
; B948h. Adds A to E.
add_eg:
sub_b948h:
	add a,e
	ld e,a
	ret nc
	inc d
	ret
; B94Dh. Reads keyboard row 0Ah and tests bit 7.
row_0a:
sub_b94dh:
	ld a,00ah
	call SNSMAT
	bit 7,a
	ret nz
	ld a,001h
	ld (0e257h),a
	ret
; B95Bh. Reads keyboard row 7 and complements it.
row_07:
lb95bh:
	ld a,007h
	call SNSMAT
	cpl
	and 004h
	jp nz,lb9c4h
	ld a,(0ca3eh)
	cp 002h
	jp z,lba92h
	cp 003h
	jp z,lbaf0h
	ld a,007h
	call SNSMAT
	cpl
	and 008h
	jp nz,lba12h
	ld a,008h
	call SNSMAT
	bit 1,a
	jp z,lba80h
	xor a
	call SNSMAT
	cpl
	rra
	jp c,lb9b4h
	rra
	jp c,lb9b8h
	rra
	jp c,lb9bdh
	rra
	jp c,lb9afh
	ld a,008h
	call SNSMAT
	cpl
	rla
	rla
	ld hl,0ca3fh
	jr c,lba09h
	rla
	jr c,lba06h
	scf
	ret
; B9AFh. A is 3 and it jumps to B9BFh.
a_03g:
lb9afh:
	ld a,003h
	jp lb9bfh
; B9B4h. A is 0 and it jumps to B9BFh.
a_00g:
lb9b4h:
	xor a
	jp lb9bfh
; B9B8h. A is 1 and it jumps to B9BFh.
a_01g:
lb9b8h:
	ld a,001h
	jp lb9bfh
; B9BDh. A is 2 and it calls BB4Bh.
a_02g:
lb9bdh:
	ld a,002h
lb9bfh:
	call sub_bb4bh
	scf
	ret
; B9C4h. Writes VDP register 17h with B of 0.
vdp_17:
lb9c4h:
	ld b,000h
	ld c,017h
	call WRTVDP
	ld a,(0ca3eh)
	cp 002h
	jr nz,lb9fah
	ld bc,06201h
	call WRTVDP
	ld de,0da00h
	ld hl,0e800h
	ld bc,00020h
	ldir
	ld de,0dc00h
	ld hl,0e820h
	ld bc,00009h
	ldir
	ld hl,0c060h
	ld de,0c060h
	ld bc,04060h
	call sub_bb8ch
lb9fah:
	xor a
	ld (0ca3eh),a
	ld a,(0ca42h)
	call sub_bb4bh
	or a
	ret
; BA06h. Counts the byte at HL down.
dn_hlg:
lba06h:
	dec (hl)
	jr lba0ah
; BA09h. Counts the byte at HL up. C is 17h.
up_hlg:
lba09h:
	inc (hl)
lba0ah:
	ld b,(hl)
	ld c,017h
	call WRTVDP
	scf
	ret
; BA12h. Stores 2 at CA3Eh. BC is 6301h.
st_3e:
lba12h:
	ld a,002h
	ld (0ca3eh),a
	ld bc,06301h
	call WRTVDP
	ld hl,0da00h
	ld de,0e800h
	ld bc,00020h
	ldir
	ld hl,0dc00h
	ld de,0e820h
	ld bc,00009h
	ldir
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	ld de,0dc00h
	ld hl,sat_init
	ld bc,00009h
	ldir
	ld hl,0c060h
	ld bc,04060h
	ld a,(0ca42h)
	ld d,a
	ld a,0ffh
	call sub_bbddh
	ld hl,0c868h
	call sub_ba6bh
	ld hl,0c890h
	call sub_ba6bh
	ld hl,0dc03h
	jr lbab9h
; BA6Bh. DE is 2020h and C is 0Dh. A is vram_page.
de_2020:
sub_ba6bh:
	ld de,02020h
	ld c,00dh
	ld a,(0ca42h)
	call sub_bc8ah
	ret
sat_init:
	defb 068h,0c8h,000h,000h,090h,0c8h,004h,000h,0d8h
lba80h:
	ld a,003h
	ld (0ca3eh),a
	ld a,060h
	ld (0dc10h),a
	ld (0dc11h),a
	xor a
	ld (0dc13h),a
	ret
; BA92h. Calls BCBEh and BD41h. HL is DC02h.
c_dc02:
lba92h:
	call sub_bcbeh
	call sub_bd41h
	ld hl,0dc02h
	ld de,0dc06h
	ld a,(0ca07h)
	rra
	jr c,lbab1h
	rra
	jr nc,lbacbh
	ld a,(hl)
	sub 008h
	ld (hl),a
	ld a,(de)
	sub 008h
	ld (de),a
	jr lbab9h
; BAB1h. Adds 8 to the byte at HL.
add_08g:
lbab1h:
	ld a,(hl)
	add a,008h
	ld (hl),a
	ld a,(de)
	add a,008h
	ld (de),a
lbab9h:
	ld b,001h
	push de
	ld de,0ec74h
	call sub_bceeh
	pop hl
	ld b,001h
	ld de,0ec9ch
	call sub_bceeh
lbacbh:
	call sub_bce0h
	scf
	ret
; BAD0h. E25Fh of 0 takes the other path.
z_e25f:
sub_bad0h:
	ld a,(0e25fh)
	or a
	jr z,lbae2h
	call sub_bcbeh
	ld hl,0cb03h
	ld de,0cb05h
	jp lbab9h
; BAE2h. Reads keyboard row 4 and tests bit 5.
row_04:
lbae2h:
	ld a,004h
	call SNSMAT
	bit 5,a
	ret nz
	ld a,001h
	ld (0e25fh),a
	ret
; BAF0h. Calls BCBEh and stores 18h at DC12h.
st_dc12:
lbaf0h:
	call sub_bcbeh
	ld a,018h
	ld (0dc12h),a
	call sub_bb23h
	call sub_bb0dh
	ld hl,0dc10h
	inc (hl)
	ld de,0dc11h
	call lbab9h
	ld hl,0dc10h
	dec (hl)
	ret
; BB0Dh. Counts DC13h up and masks it to 0Fh.
msk_13:
sub_bb0dh:
	ld a,(0dc13h)
	inc a
	and 00fh
	ld (0dc13h),a
	ld hl,0da40h
	ld de,0da41h
	ld (hl),a
	ld bc,0000fh
	ldir
	ret
; BB23h. Reads keyboard row 8 and complements it.
row_08:
sub_bb23h:
	ld a,008h
	call SNSMAT
	cpl
	and 0f0h
	ret z
	call sub_bb33h
	ld a,(hl)
	add a,b
	ld (hl),a
	ret
; BB33h. HL is DC10h. B is FFh.
hl_dc10:
sub_bb33h:
	ld hl,0dc10h
	ld b,0ffh
	bit 5,a
	ret nz
	ld b,001h
	bit 6,a
	ret nz
	ld hl,0dc11h
	ld b,0ffh
	bit 4,a
	ret nz
	ld b,001h
	ret
; BB4Bh. Stores A at FAF5h and shifts it left twice.
st_faf5:
sub_bb4bh:
	ld (0faf5h),a
	add a,a
	add a,a
	add a,a
	add a,a
	ld e,a
	add a,a
	ld h,a
	ld a,(0f3e1h)
	and 01fh
	or h
	ld b,a
	ld c,002h
	call sub_bb6eh
	ld a,(0f3e3h)
	and 00fh
	or e
	ld b,a
	ld c,004h
	call sub_bb6eh
	ret
; BB6Eh. A is C. The byte at 0007h plus 1 becomes the port.
out_port:
sub_bb6eh:
	ld a,c
	ex af,af'
	ld a,(00007h)
	inc a
	ld c,a
	ld a,b
	di
	out (c),a
	ex af,af'
	or 080h
	ei
	out (c),a
	ret
; BB80h. A is 2 and it calls BDDFh.
a_02p:
sub_bb80h:
	push af
lbb81h:
	ld a,002h
	call sub_bddfh
	rra
	jp c,lbb81h
	pop af
	ret
; BB8Ch. Saves BC and flips bit 0 of vram_page.
flip_pg:
sub_bb8ch:
	push bc
	ld a,(0ca42h)
	xor 001h
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	pop bc
; BB99h. Saves AF' and calls BB80h.
c_b80:
sub_bb99h:
	ex af,af'
	call sub_bb80h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,020h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	ld l,a
	and 003h
	out (c),a
	out (c),d
	xor a
	out (c),a
	out (c),e
	ld a,l
	rra
	rra
	and 003h
	out (c),a
	pop hl
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),a
	out (c),a
	out (c),a
	ld a,0d0h
	out (c),a
	ei
	ret
; BBDDh. Saves AF' and calls BB80h.
c_b80b:
sub_bbddh:
	ex af,af'
	call sub_bb80h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),d
	pop hl
	out (c),h
	cp h
	jr nz,lbc02h
	inc a
lbc02h:
	out (c),a
	xor a
	out (c),l
	cp l
	jr nz,lbc0bh
	inc a
lbc0bh:
	out (c),a
	ex af,af'
	out (c),a
	xor a
	out (c),a
	ld a,0c0h
	out (c),a
	ei
	ret
; BC19h. Saves AF' and calls BB80h.
c_b80c:
sub_bc19h:
	ex af,af'
	call sub_bb80h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	out (c),a
	pop hl
	out (c),h
	xor a
	cp h
	jr nz,lbc40h
	inc a
lbc40h:
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),l
	out (c),a
	ld a,070h
	out (c),a
	ei
	ret
; BC51h. Saves AF' and calls BB80h.
c_b80d:
sub_bc51h:
	ex af,af'
	call sub_bb80h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	out (c),a
	pop hl
	out (c),h
	xor a
	cp h
	jr nz,lbc78h
	inc a
lbc78h:
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),l
	inc a
	out (c),a
	ld a,070h
	out (c),a
	ei
	ret
; BC8Ah. B is E and it calls BCA6h.
b_frome:
sub_bc8ah:
	ld b,e
	call sub_bca6h
	ld b,d
	call sub_bcb2h
	push hl
	push af
	ld a,l
	add a,e
	ld l,a
	ld b,d
	pop af
	call sub_bcb2h
	pop hl
	push af
	ld a,h
	add a,d
	ld h,a
	ld b,e
	pop af
	jp sub_bca6h
; BCA6h. Saves AF, HL, DE, and BC, then calls BC51h.
sav_4:
sub_bca6h:
	push af
	push hl
	push de
	push bc
	call sub_bc51h
	pop bc
	pop de
	pop hl
	pop af
	ret
; BCB2h. Saves AF, HL, DE, and BC, then calls BC19h.
sav_19:
sub_bcb2h:
	push af
	push hl
	push de
	push bc
	call sub_bc19h
	pop bc
	pop de
	pop hl
	pop af
	ret
; BCBEh. Bit 2 of sat_color selects the F000h or F400h sprite tables.
sat_flip:
sub_bcbeh:
	ld hl,(0ca0ch)
	bit 2,h
	ld hl,0f600h
	ld de,0f400h
	ld bc,0e705h
	jr z,lbcd6h
	ld hl,0f200h
	ld de,0f000h
	ld b,0efh
lbcd6h:
	ld (0ca0eh),hl
	ld (0ca0ch),de
	jp sub_bb6eh
; BCE0h. Copies 280h bytes from sprite_color to sat_color.
spr_280:
sub_bce0h:
	ld hl,0da00h
	ld de,(0ca0ch)
	ld bc,00280h
	xor a
	jp lbda0h
; BCEEh. Walks B bytes. Each nibble is passed to BD06h.
two_nib:
sub_bceeh:
	ld c,000h
lbcf0h:
	dec b
	jr nz,lbcf5h
	ld c,0ffh
lbcf5h:
	inc b
	ld a,(hl)
	rra
	rra
	rra
	rra
	call sub_bd06h
	ld a,(hl)
	call sub_bd06h
	dec hl
	djnz lbcf0h
	ret
; BD06h. A zero nibble leaves C. Any other sets C to FFh, then calls BD16h and adds 8 to D.
nib_d:
sub_bd06h:
	and 00fh
	jr z,lbd0ch
	ld c,0ffh
lbd0ch:
	inc a
	and c
	call sub_bd16h
	ld a,d
	add a,008h
	ld d,a
	ret
; BD16h. BC is 0808h. vram_page of 0 selects A of 3, otherwise 7.
box_pg:
sub_bd16h:
	push bc
	push hl
	push de
	call sub_bd30h
	ld bc,00808h
	ld a,(0ca42h)
	and a
	ld a,003h
	jr z,lbd29h
	ld a,007h
lbd29h:
	call sub_bb99h
	pop de
	pop hl
	pop bc
	ret
; BD30h. The low 5 bits of A times 8 are H. The high 3 bits shifted right twice are L.
xy_a:
sub_bd30h:
	ld c,000h
	ld b,a
	and 01fh
	add a,a
	add a,a
	add a,a
	ld h,a
	ld a,b
	and 0e0h
	rrca
	rrca
	add a,c
	ld l,a
	ret
; BD41h. Reads the direction keys into input and the function keys into func.
read_keys:
sub_bd41h:
	call sub_bd59h
	call sub_bd4fh
	call sub_bd80h
	ld hl,0ca0ah
	jr lbd52h
; BD4Fh. HL is input. Stores A there and the rising edge at input_edge.
st_edge:
sub_bd4fh:
	ld hl,0ca08h
lbd52h:
	ld c,(hl)
	ld (hl),a
	xor c
	and (hl)
	dec hl
	ld (hl),a
	ret
; BD59h. Builds input from keyboard rows 4 and 8: directions, space, and M.
key_dir:
sub_bd59h:
	ld a,004h
	call SNSMAT
	cpl
	rlca
	rlca
	rlca
	and 020h
	ld e,a
	ld a,008h
	call SNSMAT
	cpl
	rrca
	rrca
	ld b,a
	and 004h
	or e
	ld c,a
	ld a,b
	rrca
	rrca
	ld b,a
	and 018h
	or c
	ld c,a
	ld a,b
	rrca
	and 003h
	or c
	ret
; BD80h. Builds func from rows 6 and 7: F1 through F5, and Return.
key_fn:
sub_bd80h:
	ld a,006h
	call SNSMAT
	cpl
	and 0e0h
	ld e,a
	ld a,007h
	call SNSMAT
	cpl
	ld b,a
	and 003h
	or e
	rlca
	rlca
	rlca
	ld e,a
	ld a,b
	and 080h
	rrca
	rrca
	or e
	and 03fh
	ret
; BDA0h. Sets the VDP write address and sends BC bytes to the data port.
vram_ot:
lbda0h:
	call sub_bb80h
	ex de,hl
	call sub_bdb6h
	call sub_bdd7h
	ex af,af'
	ld a,(00007h)
	ld c,a
	ex af,af'
lbdb0h:
	otir
	dec a
	jr nz,lbdb0h
	ret
; BDB6h. Sets the VDP write address from HL.
set_vram:
sub_bdb6h:
	push bc
	rra
	ld a,(00007h)
	inc a
	ld c,a
	ld a,h
	rla
	rla
	rla
	and 007h
	di
	out (c),a
	ld a,08eh
	out (c),a
	ld a,l
	out (c),a
	ld a,h
	and 03fh
	or 040h
	out (c),a
	pop bc
	ei
	ret
; BDD7h. When C is 0, A is B. Otherwise A is B plus 1 and B becomes C.
bc_adj:
sub_bdd7h:
	ex de,hl
	ld a,c
	or a
	ld a,b
	ld b,c
	ret z
	inc a
	ret
; BDDFh. Reads VDP status register A, then selects status register 0.
rd_st:
sub_bddfh:
	push bc
	push hl
	ld hl,(00006h)
	inc h
	inc l
	ld c,h
	di
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	push af
	xor a
	ld c,h
	out (c),a
	ld a,08fh
	out (c),a
	pop af
	pop hl
	pop bc
	ei
	ret
; BDFFh. The Z key copies C4h bytes to D600h and stores 1 at CA61h.
key_z:
sub_bdffh:
	ld a,005h
	call SNSMAT
	cpl
	and 080h
	ret z
	call sub_be11h
	ld a,001h
	ld (0ca61h),a
	ret
sub_be11h:
	ld hl,tab_d600
	ld de,0d600h
	ld bc,000c4h
	ldir
	ret
tab_d600:
	defb 001h,099h,009h,000h,001h,099h,009h,000h,001h,099h,009h,000h,000h,000h,000h,000h
	defb 001h,099h,009h,000h,001h,099h,009h,000h,001h,099h,009h,000h,001h,099h,009h,000h
	defb 001h,001h,000h,000h,001h,099h,009h,000h,001h,010h,000h,000h,001h,001h,000h,000h
	defb 000h,000h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h
	defb 001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h
	defb 001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h
	defb 001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h
	defb 001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h
	defb 001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h
	defb 001h,001h,000h,000h,001h,010h,000h,000h,001h,010h,000h,000h,001h,010h,000h,000h
	defb 001h,099h,000h,000h
; BEE1h. The X key fills 30h bytes at D678h with 1.
key_x:
sub_bee1h:
	ld a,005h
	call SNSMAT
	cpl
	and 020h
	ret z
	ld hl,0d678h
	ld de,0d679h
	ld (hl),001h
	ld bc,0002fh
	ldir
	ret
; BEF8h. INS stores 1 at CA3Ch. DEL stores 0.
ins_del:
sub_bef8h:
	ld a,008h
	call SNSMAT
	cpl
	rra
	rra
	rra
	ld c,001h
	jr c,lbf09h
	rra
	ret nc
	ld c,000h
lbf09h:
	ld a,c
	ld (0ca3ch),a
	ret
; BF0Eh. Backspace stores 2 at D430h and sets bit 4 of D7D1h.
key_bs:
sub_bf0eh:
	ld a,007h
	call SNSMAT
	bit 5,a
	ret nz
	ld a,002h
	ld (0d430h),a
	ld hl,0d7d1h
	set 4,(hl)
	ret
; BF21h. The T key stores 1 at CA8Eh.
key_t:
sub_bf21h:
	ld a,005h
	call SNSMAT
	bit 1,a
	ret nz
	ld a,001h
	ld (0ca8eh),a
	ret
; BF2Fh. The R key writes the three pairs at D6B4h, D6B8h, and D6BCh.
key_r:
sub_bf2fh:
	ld a,004h
	call SNSMAT
	bit 7,a
	ret nz
	ld hl,0d6b4h
	ld (hl),001h
	inc hl
	ld (hl),020h
	ld hl,0d6b8h
	ld (hl),001h
	inc hl
	ld (hl),040h
	ld hl,0d6bch
	ld (hl),001h
	inc hl
	ld (hl),060h
	ret
; BF50h. The = key clears 20h bytes at D700h and stores 1 at CAAFh.
key_eq:
sub_bf50h:
	ld a,001h
	call SNSMAT
	bit 3,a
	ret nz
	ld hl,0d700h
	ld de,0d701h
	ld (hl),000h
	ld bc,0001fh
	ldir
	ld a,001h
	ld (0caafh),a
	ret
	defs 149,0ffh
