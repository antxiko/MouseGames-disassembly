; ==========================================================================
; Mouse Games - MOUSEGAM.BIN: los dibujos y Block Baster (se ejecuta en 0xb000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ======================================================================
; CODIGO 0xb000..0xb057  (87 bytes)
; ======================================================================


pon_dibujos:		; Lo primero que llama el BASIC: las letras, sus colores y los sprites, a la VRAM
	di			;b000
	ld hl,0b057h		;b001   ; los dibujos de las casillas: tres veces, una por tercio de pantalla
	ld de,00000h		;b004
	ld bc,00800h		;b007
	call 0005ch		;b00a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b057h		;b00d   ; los dibujos de las 256 casillas
	ld de,00800h		;b010
	ld bc,00800h		;b013
	call 0005ch		;b016   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b057h		;b019   ; los dibujos de las 256 casillas
	ld de,01000h		;b01c
	ld bc,00800h		;b01f
	call 0005ch		;b022   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b857h		;b025   ; y sus colores, otras tres
	ld de,02000h		;b028
	ld bc,00800h		;b02b
	call 0005ch		;b02e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b857h		;b031   ; los colores de las casillas
	ld de,02800h		;b034
	ld bc,00800h		;b037
	call 0005ch		;b03a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b857h		;b03d   ; los colores de las casillas
	ld de,03000h		;b040
	ld bc,00800h		;b043
	call 0005ch		;b046   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0c057h		;b049   ; los sprites, doce de 16 x 16
	ld de,03800h		;b04c
	ld bc,00180h		;b04f
	call 0005ch		;b052   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ei			;b055
	ret			;b056

; ----------------------------------------------------------------------
; DATOS letras: las 256 casillas, ocho bytes cada una
;   0xb057..0xb857  (2048 bytes)
DATA_letras:
	defb 000h,000h,0ffh,0feh,0feh,0fch,0fch,0fch,0c3h,081h,081h,081h,081h,081h,081h,081h	; b057  ................
	defb 0c3h,081h,081h,081h,081h,081h,081h,081h,000h,0ffh,0ffh,080h,080h,0c0h,0c0h,0c0h	; b067  ................
	defb 0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,0f0h,081h,0c3h,0c0h,0c0h,0ffh,0ffh,0c0h,0c0h	; b077  ................
	defb 081h,0c3h,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h	; b087  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f8h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,09fh	; b097  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h	; b0a7  ................
	defb 0f8h,0f8h,0f8h,0fch,0fch,0feh,0ffh,0ffh,09fh,09fh,09fh,0cfh,0cfh,0e7h,080h,0f8h	; b0b7  ................
	defb 0feh,0fch,0fch,0f8h,0e0h,080h,0feh,0e0h,0e0h,0e0h,0e0h,0c0h,0c0h,080h,0ffh,0ffh	; b0c7  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b0d7  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b0e7  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b0f7  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b107  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b117  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b127  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b137  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b147  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0e7h,0e7h,0e7h,0e7h,0ffh,0e7h,0e7h	; b157  ................
	defb 093h,093h,0dbh,0b7h,0ffh,0ffh,0ffh,0ffh,093h,093h,0feh,093h,093h,0feh,093h,093h	; b167  ................
	defb 083h,0d6h,0d0h,083h,0e9h,0e9h,0d6h,083h,0e2h,0a6h,0ech,0e7h,0cfh,091h,0cah,08eh	; b177  ................
	defb 0cfh,0b7h,0b7h,0cfh,0b5h,086h,08ch,08dh,0e7h,0e7h,0f7h,0efh,0ffh,0ffh,0ffh,0ffh	; b187  ................
	defb 0e7h,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0e7h,0cfh,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0cfh	; b197  ................
	defb 000h,0ffh,0efh,0abh,0c7h,0abh,0efh,0ffh,000h,0ffh,0efh,0efh,083h,0efh,0efh,0ffh	; b1a7  ................
	defb 000h,0ffh,0ffh,0ffh,09fh,09fh,0dfh,0bfh,000h,0ffh,0ffh,0ffh,083h,0ffh,0ffh,0ffh	; b1b7  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,09fh,09fh,0ffh,000h,0f9h,0f3h,0e7h,0cfh,09fh,0c0h,0ffh	; b1c7  ................
	defb 083h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,083h,0e7h,0c7h,0e7h,0e7h,0e7h,0e7h,0e7h,0c3h	; b1d7  ................
	defb 083h,0c6h,0c6h,0f3h,0c7h,09fh,0c6h,0feh,083h,0c6h,0c6h,0e3h,0f9h,0f9h,0c6h,083h	; b1e7  ................
	defb 0e3h,0d3h,0b3h,0cch,0cch,0feh,0f3h,0f3h,0feh,0c0h,0c0h,0fch,0f9h,0f9h,0c6h,083h	; b1f7  ................
	defb 083h,0c6h,0c0h,0fch,0c6h,0c6h,0c6h,083h,0feh,0c6h,0c6h,0f3h,0f3h,0e7h,0e7h,0e7h	; b207  ................
	defb 083h,0c6h,0c6h,083h,0c6h,0c6h,0c6h,083h,083h,0c6h,0c6h,0c6h,081h,0f9h,0c6h,083h	; b217  ................
	defb 0ffh,0e7h,0e7h,0ffh,0ffh,0e7h,0e7h,0ffh,0ffh,0e7h,0e7h,0ffh,0e7h,0e7h,0f7h,0efh	; b227  ................
	defb 0f3h,0e7h,0cfh,09fh,09fh,0cfh,0e7h,0f3h,0ffh,0ffh,0c3h,0ffh,0ffh,0c3h,0ffh,0ffh	; b237  ................
	defb 0cfh,0e7h,0f3h,0f9h,0f9h,0f3h,0e7h,0cfh,083h,0c6h,0c6h,0f9h,0f3h,0e7h,0ffh,0e7h	; b247  ................
	defb 0c3h,0bdh,09ah,0aah,0aah,09ch,0bfh,0c1h,083h,0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h	; b257  ................
	defb 0fch,0c6h,0c6h,0fch,0c6h,0c6h,0c6h,0fch,083h,0c6h,0c6h,0c0h,0c0h,0c6h,0c6h,083h	; b267  ................
	defb 0fch,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0fch,0feh,0c0h,0c0h,0f8h,0c0h,0c0h,0c0h,0feh	; b277  ................
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0c0h,0c0h,083h,0c6h,0c0h,0deh,0c6h,0c6h,0c6h,083h	; b287  ................
	defb 0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,0c6h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h	; b297  ................
	defb 0e1h,0f3h,0f3h,0f3h,0f3h,0cch,0cch,087h,0c6h,0cch,0d8h,0f0h,0f8h,0dch,0ceh,0c6h	; b2a7  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0feh,0c6h,0eeh,0feh,0feh,0d6h,0c6h,0c6h,0c6h	; b2b7  ................
	defb 0c6h,0e6h,0f6h,0feh,0deh,0ceh,0c6h,0c6h,083h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,083h	; b2c7  ................
	defb 0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h,0c0h,083h,0c6h,0c6h,0c6h,0feh,0c6h,0c6h,085h	; b2d7  ................
	defb 0fch,0c6h,0c6h,0c6h,0fch,0dch,0ceh,0c6h,083h,0c6h,0c0h,083h,0f9h,0f9h,0c6h,083h	; b2e7  ................
	defb 081h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,083h	; b2f7  ................
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,093h,0c7h,0efh,0c6h,0c6h,0c6h,0c6h,0d6h,0feh,0feh,093h	; b307  ................
	defb 0c6h,0eeh,083h,0c7h,0c7h,083h,0eeh,0c6h,099h,099h,099h,0c3h,0e7h,0e7h,0e7h,0e7h	; b317  ................
	defb 0feh,0f1h,0e3h,0c7h,08fh,0e0h,0c0h,0feh,0c7h,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0c7h	; b327  ................
	defb 0bdh,099h,0c3h,081h,0e7h,081h,0e7h,0e7h,0c7h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0c7h	; b337  ................
	defb 0efh,0c7h,093h,0bbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b347  ................
	defb 0ffh,0f7h,0e7h,0e7h,0c3h,081h,0bfh,081h,0ffh,0ffh,0ffh,0fdh,0f9h,0f0h,0f0h,0e0h	; b357  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b367  ................
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0c1h,080h,0e0h,0f8h,0feh,0f8h,0e0h,080h,0ffh	; b377  ................
	defb 0ffh,080h,0c0h,0c0h,0c0h,0c0h,0c3h,0c3h,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0ffh,0ffh	; b387  ................
	defb 0feh,0fch,0fch,0fch,0fch,0fch,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; b397  ................
	defb 080h,0bfh,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0ffh,0feh,0fch,0fch,0fch,0fch,0fdh,0feh	; b3a7  ................
	defb 080h,0bfh,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0ffh,0feh,0fch,0fch,0fch,0fch,0fdh,0feh	; b3b7  ................
	defb 080h,0bfh,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0ffh,0feh,0fch,0fch,0fch,0fch,0fdh,0feh	; b3c7  ................
	defb 0ffh,0f7h,0f7h,0f7h,0ffh,0bfh,0bfh,0bfh,0e0h,080h,000h,000h,000h,000h,080h,0e0h	; b3d7  ................
	defb 0ffh,0e0h,0a0h,0ffh,0f9h,0f1h,0f5h,0ffh,0ffh,0ffh,0a0h,0ffh,0f9h,0f1h,0f5h,0ffh	; b3e7  ................
	defb 09fh,0e0h,0a0h,0ffh,0f9h,0f1h,0f5h,0ffh,09fh,0e0h,0a0h,0ffh,0f9h,0f1h,0ffh,0ffh	; b3f7  ................
	defb 0f8h,0feh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b407  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b417  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,09fh,0e0h,0a0h,0ffh,0f9h,0f1h,0f5h,0ffh	; b427  ................
	defb 0feh,0feh,0fch,0fch,0f8h,0f0h,0c0h,0ffh,080h,080h,0c0h,0c0h,0e0h,0f0h,0fch,0ffh	; b437  ................
	defb 0ffh,0c0h,0f0h,0f8h,0fch,0fch,0feh,0feh,0ffh,0fch,0f0h,0e0h,0c0h,0c0h,080h,080h	; b447  ................
	defb 0ffh,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0e0h,080h,0c1h,0e0h,081h,0c3h,0f7h	; b457  ................
	defb 0feh,0feh,0fch,0fch,0f8h,0f0h,0c0h,0ffh,080h,080h,0c0h,0c0h,0e0h,0f0h,0fch,0ffh	; b467  ................
	defb 0ffh,0c0h,0f0h,0f8h,0fch,0fch,0feh,0feh,0ffh,0fch,0f0h,0e0h,0c0h,0c0h,080h,080h	; b477  ................
	defb 0bfh,0feh,0b7h,08fh,0b7h,082h,083h,0ffh,0ffh,0ffh,0efh,081h,0c3h,0a5h,0cbh,0ffh	; b487  ................
	defb 0ffh,0ffh,0ffh,0b7h,0bbh,0bbh,0dfh,0ffh,0ffh,0ffh,0e3h,0e3h,0ddh,0fdh,0f3h,0ffh	; b497  ................
	defb 0ffh,0ffh,0cfh,087h,0efh,0dfh,0a7h,0ffh,0ffh,0ffh,0efh,083h,0c5h,0abh,0cbh,0ffh	; b4a7  ................
	defb 0ffh,0ffh,0d7h,083h,0d5h,0ddh,0dbh,0ffh,0ffh,0ffh,0f7h,0a3h,095h,0f3h,0cfh,0ffh	; b4b7  ................
	defb 0ffh,0ffh,0f7h,0f1h,0c7h,0b3h,0c5h,0ffh,0ffh,0ffh,0ffh,0c3h,0fdh,0fdh,0e3h,0ffh	; b4c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,083h,0d7h,083h,0aah,0b2h,09bh,0ffh	; b4d7  ................
	defb 0ffh,084h,082h,082h,082h,090h,09fh,0ffh,0c3h,0ffh,083h,0fdh,0fdh,0fbh,0e7h,0ffh	; b4e7  ................
	defb 0c7h,0ffh,083h,0f7h,0efh,0d7h,0b9h,0ffh,0efh,083h,0edh,083h,092h,092h,09bh,0ffh	; b4f7  ................
	defb 0dfh,0dbh,0f2h,0b5h,0b5h,088h,090h,0ffh,0f7h,083h,0f7h,081h,0fbh,0bfh,0c3h,0ffh	; b507  ................
	defb 0f7h,0efh,0dfh,0bfh,0dfh,0efh,0f7h,0ffh,084h,0beh,084h,084h,084h,084h,0b7h,000h	; b517  ................
	defb 000h,0f8h,0fbh,0ffh,0ffh,080h,083h,000h,0efh,0feh,0f7h,0fbh,0fbh,080h,087h,000h	; b527  ................
	defb 080h,080h,080h,080h,088h,088h,08fh,0ffh,0f7h,0feh,0c7h,0b7h,0c7h,0f7h,08fh,000h	; b537  ................
	defb 0bbh,0bbh,0feh,0bbh,0bbh,0bfh,0c3h,000h,083h,0f7h,0efh,0feh,0dfh,0dfh,0e3h,0ffh	; b547  ................
	defb 0ffh,0ffh,0fch,0f8h,0f0h,0e0h,0e0h,0c0h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0efh	; b557  ................
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f7h,0ffh,0ffh,0c0h,0e0h,0f0h,0f8h,0f8h,0fch	; b567  ................
	defb 0c0h,080h,080h,080h,0f8h,0e0h,0e0h,0c0h,0ffh,0ffh,0ffh,0ffh,0c0h,0f0h,0f0h,0f8h	; b577  ................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0f0h,0e0h,0fch,0feh,0feh,0feh,0e0h,0f8h,0f8h,0fch	; b587  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0f8h,007h,007h,007h,007h,007h,0f0h,0f0h,0c0h	; b597  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0f0h,0f0h,0fch,0fch,0fch,0fch,0fch,0fch,0f8h,0f8h,0e0h	; b5a7  ................
	defb 0ffh,0ffh,0c0h,0bfh,0f8h,0e7h,0deh,0feh,0fch,0f8h,078h,0f8h,07ch,0feh,0feh,0feh	; b5b7  ..........x.|...
	defb 03fh,01fh,01eh,01fh,03eh,07fh,07fh,07fh,0ffh,0ffh,003h,0fdh,01fh,0e7h,07bh,07fh	; b5c7  ?...>.........{.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07dh,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5d7  ........}.......
	defb 0beh,0c1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5e7  ................
	defb 0c0h,080h,0ffh,0f0h,0e0h,0e0h,0e0h,0e0h,0fch,0feh,0fch,0f8h,0f8h,0f8h,0f8h,0f8h	; b5f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; b607  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f8h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0e0h,0e0h	; b617  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h	; b627  ................
	defb 0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0feh,0fch,0fch,0fch,0fch,0ffh,0ffh	; b637  ................
	defb 0ffh,0ffh,0fch,0f8h,0f0h,0e0h,0e0h,0c0h,0ffh,0ffh,0c0h,0e0h,0f0h,0f8h,0f8h,0fch	; b647  ................
	defb 0ffh,0ffh,0fch,0f8h,0f0h,0e0h,0e0h,0c0h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b657  ................
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0e0h,0f0h,0f8h,0f8h,0fch	; b667  ................
	defb 0c0h,080h,080h,080h,0f8h,0ffh,0ffh,0ffh,0efh,01fh,0ffh,0ffh,07fh,01fh,0cfh,0e7h	; b677  ................
	defb 0f7h,0f8h,0ffh,0ffh,0feh,0f8h,0f3h,0e7h,0fch,0feh,0feh,0feh,01fh,0ffh,0ffh,0ffh	; b687  ................
	defb 0e0h,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0dfh,077h,013h,0cbh,023h,083h,0f3h,0fch,0f8h	; b697  ........w..#....
	defb 0eeh,0c8h,0d3h,0c4h,0c1h,0cfh,03fh,01fh,007h,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,0fbh	; b6a7  ......?.........
	defb 0efh,0f3h,0fch,09fh,0e0h,0ffh,0ffh,0ffh,0f8h,0f8h,07ch,0ffh,060h,080h,000h,040h	; b6b7  ..........|.`..@
	defb 01fh,01fh,03eh,0ffh,006h,001h,000h,002h,0f7h,0cfh,03fh,0f9h,007h,0ffh,0ffh,0ffh	; b6c7  ..>.......?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,080h,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d7  .........?......
	defb 0feh,0fch,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e7  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,0c0h,0f8h,0f8h,0f8h,0f8h,0f0h,0ffh,0feh,0fch	; b6f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; b707  ................
	defb 0f8h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh	; b717  ................
	defb 0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0efh,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f7h	; b727  ................
	defb 0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b737  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0fah,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0f6h,0f9h,0ffh	; b747  ................
	defb 0bfh,0feh,0bfh,0a1h,080h,0a0h,09eh,0ffh,0dfh,0fch,0bfh,083h,082h,0fdh,0c3h,000h	; b757  ................
	defb 0ffh,0fch,0fdh,0fdh,0fdh,0fbh,0e7h,000h,000h,0feh,0f7h,0efh,0dfh,0dfh,0e3h,0ffh	; b767  ................
	defb 0bfh,0d9h,0e7h,0dfh,0bfh,0bfh,0c1h,000h,0dbh,0f2h,0bfh,084h,09ch,0dbh,0e5h,000h	; b777  ................
	defb 080h,09eh,080h,080h,080h,0a0h,09eh,000h,0bbh,083h,095h,0b2h,0b6h,0aah,0bbh,000h	; b787  ................
	defb 0bfh,0a3h,0e2h,0bdh,0b1h,0d2h,0b3h,000h,0ffh,0c7h,0abh,092h,092h,092h,09bh,0ffh	; b797  ................
	defb 004h,0beh,084h,084h,09ch,0a6h,0a5h,000h,008h,0bbh,0c6h,046h,044h,044h,038h,000h	; b7a7  ...........FDD8.
	defb 087h,0f7h,0cfh,0f7h,08ah,08ah,0b2h,000h,000h,0ffh,0dfh,0afh,088h,0fbh,0fdh,000h	; b7b7  ................
	defb 0beh,084h,0beh,084h,09ch,0a6h,09ah,000h,008h,07eh,008h,07eh,038h,04ch,0c5h,000h	; b7c7  .........~.~8L..
	defb 0e0h,0dbh,0dbh,07eh,0a4h,0a4h,0b7h,000h,020h,0fch,024h,062h,0a0h,062h,03ch,000h	; b7d7  ...~.... .$b.b<.
	defb 0b7h,083h,0b5h,0aah,0aah,092h,064h,000h,0bfh,0f8h,0bfh,0f8h,0bdh,0bdh,0c3h,000h	; b7e7  ......d.........
	defb 0b7h,0fch,0b5h,0bdh,0bbh,0dfh,0dfh,000h,0f7h,0bch,0cah,08ah,08ah,0f3h,0cfh,000h	; b7f7  ................
	defb 0efh,0efh,0e1h,0efh,087h,094h,09dh,000h,0c7h,0bbh,0bfh,0bch,0c2h,0fdh,0c3h,000h	; b807  ................
	defb 0bdh,0bdh,0bdh,0bdh,0fdh,0fbh,0e7h,0ffh,083h,0efh,0c3h,0bdh,09eh,0ddh,0e3h,0ffh	; b817  ................
	defb 0dfh,0d3h,0f4h,0dbh,09bh,0e4h,0d9h,0ffh,083h,0e7h,0c3h,0bdh,0fdh,0fdh,0c3h,000h	; b827  ................
	defb 0bfh,0a3h,0e2h,0bdh,0bdh,0c2h,0b3h,000h,0efh,0dfh,0dfh,0bfh,08fh,08ah,084h,000h	; b837  ................
	defb 000h,081h,0bdh,0bdh,0bdh,0bdh,081h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b847  ................

; ----------------------------------------------------------------------
; DATOS colores: los colores de cada linea de cada casilla
;   0xb857..0xc057  (2048 bytes)
DATA_colores:
	defb 001h,001h,011h,01bh,01bh,01bh,01bh,01bh,016h,016h,0b6h,0b6h,0b6h,0b6h,0b6h,0b6h	; b857  ................
	defb 016h,016h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,001h,011h,011h,0a1h,0a1h,0a1h,0a1h,0a1h	; b867  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,0b6h,0b6h,0fbh,0fbh,0b1h,0b1h,0fbh,0fbh	; b877  ................
	defb 0a6h,0a6h,0bah,0bah,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; b887  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0bfh	; b897  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0bah,0bah,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; b8a7  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,011h,011h,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,01ah,01ah	; b8b7  ................
	defb 0bah,0bah,0bah,0bah,0bah,0bah,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,011h,011h	; b8c7  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b8d7  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b8e7  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b8f7  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b907  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b917  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b927  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b937  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; b947  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,01fh,01fh,01fh,01fh,01fh,011h,01fh,01fh	; b957  ................
	defb 01fh,01fh,01fh,01fh,011h,011h,011h,011h,01fh,01fh,0f1h,01fh,01fh,0f1h,01fh,01fh	; b967  ................
	defb 01fh,0f1h,0f1h,01fh,01fh,01fh,0f1h,01fh,0f1h,0f1h,0f1h,01fh,01fh,01fh,0f1h,0f1h	; b977  ................
	defb 01fh,01fh,01fh,01fh,01fh,0f1h,0f1h,01fh,01fh,01fh,01fh,01fh,011h,011h,011h,011h	; b987  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b997  ................
	defb 001h,011h,01fh,01fh,01fh,01fh,01fh,011h,001h,011h,01fh,01fh,01fh,01fh,01fh,011h	; b9a7  ................
	defb 001h,011h,011h,011h,01fh,01fh,01fh,01fh,001h,011h,011h,011h,01fh,011h,011h,011h	; b9b7  ................
	defb 001h,011h,011h,011h,011h,01fh,01fh,011h,001h,01fh,01fh,01fh,01fh,01fh,0f1h,011h	; b9c7  ................
	defb 018h,081h,081h,081h,081h,081h,081h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; b9d7  ................
	defb 018h,081h,081h,018h,018h,018h,081h,081h,018h,081h,081h,018h,018h,018h,081h,018h	; b9e7  ................
	defb 018h,018h,018h,081h,081h,081h,018h,018h,081h,081h,081h,081h,018h,018h,081h,018h	; b9f7  ................
	defb 018h,081h,081h,081h,081h,081h,081h,018h,081h,081h,081h,018h,018h,018h,018h,018h	; ba07  ................
	defb 018h,081h,081h,018h,081h,081h,081h,018h,018h,081h,081h,081h,018h,018h,081h,018h	; ba17  ................
	defb 011h,01fh,01fh,011h,011h,01fh,01fh,011h,011h,01fh,01fh,011h,01fh,01fh,01fh,01fh	; ba27  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,011h,011h,01fh,011h,011h,01fh,011h,011h	; ba37  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,0f1h,0f1h,01fh,01fh,01fh,011h,01fh	; ba47  ................
	defb 01fh,01fh,0f1h,0f1h,0f1h,0f1h,01fh,01fh,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; ba57  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh	; ba67  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; ba77  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh	; ba87  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; ba97  ................
	defb 01fh,01fh,01fh,01fh,01fh,0f1h,0f1h,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; baa7  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; bab7  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh	; bac7  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh	; bad7  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h,0f1h,01fh,01fh,01fh,0f1h,01fh	; bae7  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh	; baf7  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,01fh,01fh,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh	; bb07  ................
	defb 0f1h,0f1h,01fh,01fh,01fh,01fh,0f1h,0f1h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; bb17  ................
	defb 0f1h,01fh,01fh,01fh,01fh,0f1h,0f1h,0f1h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; bb27  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; bb37  ................
	defb 01fh,01fh,01fh,01fh,011h,011h,011h,011h,011h,011h,011h,011h,0f1h,011h,011h,011h	; bb47  ................
	defb 051h,05ch,05ch,05ch,05ch,07ch,0c7h,07ch,051h,051h,051h,051h,051h,071h,071h,071h	; bb57  Q\\\\|.|QQQQQqqq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,041h,041h,041h,041h,041h,041h,041h,041h	; bb67  ........AAAAAAAA
	defb 016h,016h,016h,016h,016h,01ah,01ah,01ah,081h,081h,081h,081h,081h,081h,081h,011h	; bb77  ................
	defb 0f1h,06fh,068h,068h,068h,068h,068h,068h,0f1h,0f1h,088h,088h,088h,088h,061h,061h	; bb87  .ohhhhhh......aa
	defb 0f6h,0f6h,086h,086h,086h,086h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; bb97  ......hhhhhhhhhh
	defb 0f9h,09fh,098h,098h,098h,098h,096h,061h,091h,096h,086h,086h,086h,086h,061h,061h	; bba7  .......a......aa
	defb 0f7h,07fh,075h,075h,075h,075h,074h,041h,071h,074h,054h,054h,054h,054h,041h,041h	; bbb7  ..uuuutAqtTTTTAA
	defb 0f3h,03fh,032h,032h,032h,032h,03ch,0c1h,031h,03ch,02ch,02ch,02ch,02ch,0c1h,0c1h	; bbc7  .?2222<.1<,,,,..
	defb 011h,0c1h,0c1h,0c1h,011h,0c1h,0c1h,0c1h,0c1h,0c1h,001h,001h,001h,001h,0c1h,0c1h	; bbd7  ................
	defb 011h,0cch,0cch,0c1h,0cch,0cch,0cch,0c1h,011h,011h,0cch,0c1h,0cch,0cch,0cch,0c1h	; bbe7  ................
	defb 0cch,0cch,0cch,0c1h,0cch,0cch,0cch,011h,0cch,0cch,0cch,0c1h,0cch,0cch,011h,011h	; bbf7  ................
	defb 01ch,01ch,011h,011h,011h,011h,01ch,01ch,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; bc07  ................
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh,021h,021h,021h,021h,021h,021h,021h,021h	; bc17  ........!!!!!!!!
	defb 0f1h,0f1h,01fh,01fh,0f1h,0f1h,01fh,01fh,0cch,0cch,0cch,0c1h,0cch,0cch,0cch,0c1h	; bc27  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,0e1h,0e2h,0e2h,0e2h,0e2h,0e2h,0e2h,0e2h,0e1h	; bc37  ................
	defb 0e1h,02eh,02eh,02eh,02eh,02eh,02eh,02eh,0e1h,0e2h,0e2h,0e2h,0e2h,0e2h,0e2h,0e2h	; bc47  ................
	defb 0c1h,01ch,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,071h,071h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; bc57  ........qq......
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,021h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,021h	; bc67  .......!,,,,,,,!
	defb 021h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,021h,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; bc77  !.......!,,,,,,,
	defb 01fh,0f1h,01fh,01fh,01fh,0f1h,01fh,011h,011h,011h,01fh,01fh,01fh,01fh,01fh,011h	; bc87  ................
	defb 011h,011h,011h,01fh,01fh,01fh,01fh,011h,011h,011h,01fh,01fh,01fh,01fh,01fh,011h	; bc97  ................
	defb 011h,011h,01fh,01fh,01fh,01fh,01fh,011h,011h,011h,01fh,01fh,01fh,01fh,01fh,011h	; bca7  ................
	defb 011h,011h,01fh,01fh,01fh,01fh,01fh,011h,011h,011h,01fh,01fh,01fh,01fh,01fh,011h	; bcb7  ................
	defb 011h,011h,01fh,01fh,01fh,01fh,01fh,011h,011h,011h,011h,01fh,01fh,01fh,01fh,011h	; bcc7  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,01fh,01fh,01fh,01fh,0f1h,0f1h,01fh,011h	; bcd7  ................
	defb 011h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,011h,01fh,011h,01fh,01fh,01fh,01fh,01fh,011h	; bce7  ................
	defb 01fh,011h,01fh,01fh,01fh,01fh,01fh,011h,01fh,01fh,01fh,01fh,0f1h,0f1h,01fh,011h	; bcf7  ................
	defb 01fh,01fh,0f1h,01fh,01fh,0f1h,0f1h,011h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,011h	; bd07  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,011h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,001h	; bd17  ................
	defb 001h,0f1h,01fh,011h,011h,0f1h,01fh,001h,01fh,0f1h,01fh,01fh,01fh,0f1h,01fh,001h	; bd27  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,011h,01fh,0f1h,01fh,01fh,01fh,01fh,01fh,001h	; bd37  ................
	defb 01fh,01fh,0f1h,01fh,01fh,01fh,01fh,001h,01fh,01fh,01fh,0f1h,01fh,01fh,01fh,011h	; bd47  ................
	defb 0c1h,0c1h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,061h,061h,061h,061h,061h,061h,061h	; bd57  .........aaaaaaa
	defb 06ch,061h,061h,061h,061h,061h,061h,061h,0c1h,0c1h,06ch,06ch,06ch,06ch,06ch,06ch	; bd67  laaaaaaa..llllll
	defb 0c6h,0c6h,0c6h,0c6h,06fh,06fh,06fh,06fh,061h,061h,061h,061h,0f6h,0f6h,0f6h,0f6h	; bd77  ....ooooaaaa....
	defb 061h,061h,061h,061h,06fh,06fh,06fh,06fh,06ch,06ch,06ch,06ch,0f6h,0f6h,0f6h,0f6h	; bd87  aaaaoooollll....
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,061h,061h,061h,061h,061h,0f6h,0f6h,0f6h	; bd97  ooooooooaaaaa...
	defb 061h,061h,061h,061h,061h,06fh,06fh,06fh,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h	; bda7  aaaaaooo........
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bdb7  aaaaaaaaaaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bdc7  aaaaaaaaaaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bdd7  aaaaaaaaaaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bde7  aaaaaaaaaaaaaaaa
	defb 01fh,01fh,0f1h,0f5h,0f5h,0f5h,0f5h,0f5h,0f1h,0f1h,0f4h,054h,054h,054h,054h,054h	; bdf7  ...........TTTTT
	defb 0f1h,0f1h,0f1h,051h,051h,051h,051h,051h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h	; be07  ...QQQQQ........
	defb 051h,051h,051h,051h,051h,054h,054h,054h,051h,051h,051h,051h,051h,045h,0f5h,0f5h	; be17  QQQQQTTTQQQQQE..
	defb 051h,051h,051h,051h,051h,051h,051h,051h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; be27  QQQQQQQQ........
	defb 0f1h,0f1h,0feh,0feh,0feh,0feh,0f1h,0f1h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h,011h,011h	; be37  ................
	defb 011h,011h,016h,016h,016h,016h,016h,016h,011h,011h,061h,061h,061h,061h,061h,061h	; be47  ..........aaaaaa
	defb 0c1h,0c1h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,061h,061h,061h,061h,061h,061h,061h	; be57  .........aaaaaaa
	defb 06ch,061h,061h,061h,061h,061h,061h,061h,0c1h,0c1h,06ch,06ch,06ch,06ch,06ch,06ch	; be67  laaaaaaa..llllll
	defb 0c6h,0c6h,0c6h,0c6h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; be77  ....aaaaaaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,06ch,06ch,06ch,06ch,061h,061h,061h,061h	; be87  aaaaaaaallllaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; be97  aaaaaaaaaaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bea7  aaaaaaaaaaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,001h,0f1h	; beb7  aaaaaaaaaaaaaa..
	defb 061h,061h,061h,061h,061h,061h,001h,0f1h,061h,061h,061h,061h,061h,061h,061h,061h	; bec7  aaaaaa..aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,0f1h,0f1h,061h,061h,061h,061h,061h,061h	; bed7  aaaaaaaa..aaaaaa
	defb 0f1h,0f1h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bee7  ..aaaaaaaaaaaaaa
	defb 0f5h,0f5h,0f5h,0f5h,0f5h,0f4h,014h,014h,054h,054h,054h,054h,054h,041h,041h,041h	; bef7  ........TTTTTAAA
	defb 051h,051h,051h,051h,051h,041h,041h,041h,054h,054h,054h,054h,054h,054h,054h,054h	; bf07  QQQQQAAATTTTTTTT
	defb 054h,054h,05fh,051h,051h,051h,051h,051h,0f5h,0f5h,0f5h,051h,051h,051h,051h,051h	; bf17  TT_QQQQQ...QQQQQ
	defb 016h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bf27  .aaaaaaaaaaaaaaa
	defb 016h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; bf37  .aaaaaaaaaaaaaaa
	defb 011h,011h,011h,011h,011h,01fh,01fh,011h,011h,011h,011h,011h,01fh,01fh,01fh,011h	; bf47  ................
	defb 01fh,0f1h,01fh,01fh,0f1h,0f1h,0f1h,011h,01fh,0f1h,01fh,01fh,0f1h,01fh,01fh,061h	; bf57  ...............a
	defb 011h,0f1h,01fh,01fh,01fh,01fh,01fh,061h,0c1h,0f1h,01fh,01fh,01fh,01fh,01fh,011h	; bf67  .......a........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,061h,01fh,0f1h,01fh,0f1h,0f1h,01fh,01fh,061h	; bf77  .......a.......a
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,061h,01fh,01fh,01fh,0f1h,0f1h,0f1h,01fh,061h	; bf87  .......a.......a
	defb 01fh,01fh,0f1h,01fh,01fh,0f1h,01fh,001h,011h,01fh,01fh,0f1h,0f1h,0f1h,01fh,011h	; bf97  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h,0f1h,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; bfa7  ................
	defb 01fh,01fh,01fh,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,011h,01fh,01fh,0f1h,01fh,01fh,0f1h	; bfb7  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h	; bfc7  ................
	defb 0f1h,01fh,01fh,0f1h,0f1h,0f1h,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; bfd7  ................
	defb 01fh,01fh,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,01fh,0f1h,01fh,0f1h,01fh,01fh,01fh,0f1h	; bfe7  ................
	defb 01fh,0f1h,01fh,01fh,01fh,01fh,01fh,001h,01fh,0f1h,0f1h,0f1h,0f1h,01fh,01fh,001h	; bff7  ................
	defb 01fh,01fh,01fh,01fh,01fh,0f1h,01fh,001h,01fh,01fh,01fh,0f1h,0f1h,01fh,01fh,061h	; c007  ...............a
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,011h,01fh,01fh,01fh,01fh,0f1h,01fh,01fh,011h	; c017  ................
	defb 01fh,01fh,0f1h,01fh,01fh,0f1h,01fh,011h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,001h	; c027  ................
	defb 01fh,01fh,0f1h,01fh,01fh,0f1h,01fh,001h,01fh,01fh,01fh,01fh,01fh,0f1h,0f1h,001h	; c037  ................
	defb 001h,01dh,01dh,01dh,01dh,01dh,01dh,001h,001h,01dh,01dh,01dh,01dh,01dh,01dh,001h	; c047  ................

; ----------------------------------------------------------------------
; DATOS sprites: doce sprites de 16 x 16
;   0xc057..0xc1d7  (384 bytes)
DATA_sprites:
	defb 078h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c057  x...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c067  ................
	defb 0f0h,0f0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0f0h,0f0h	; c077  ................
	defb 00fh,00fh,003h,003h,000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,00fh,00fh	; c087  ................
	defb 001h,001h,001h,011h,005h,007h,003h,03fh,007h,047h,00dh,010h,000h,000h,000h,000h	; c097  .......?.G......
	defb 000h,020h,000h,000h,050h,0c0h,0fah,0e0h,0c0h,0e2h,090h,088h,080h,000h,080h,000h	; c0a7  . ..P...........
	defb 000h,000h,000h,021h,008h,001h,003h,00ah,001h,001h,004h,000h,020h,000h,000h,000h	; c0b7  ...!........ ...
	defb 080h,000h,008h,000h,000h,042h,020h,020h,080h,000h,042h,010h,000h,000h,080h,000h	; c0c7  .....B  ..B.....
	defb 0c0h,0f0h,07ch,07fh,03fh,03fh,01fh,01fh,00fh,00dh,004h,004h,000h,000h,000h,000h	; c0d7  ..|.??..........
	defb 000h,000h,000h,000h,0c0h,0f0h,080h,0c0h,0e0h,0f0h,0f8h,07ch,03eh,01fh,00eh,004h	; c0e7  ...........|>...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c107  ................
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; c117  ````````````````
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c127  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; c137  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; c147  ................
	defb 060h,060h,060h,060h,060h,060h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; c157  ````````........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c167  ................
	defb 060h,0f0h,0f0h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c177  `..`............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c187  ................
	defb 080h,0dfh,0ffh,0ffh,0eah,0a0h,05fh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; c197  ......_.........
	defb 000h,0ffh,0ffh,0ffh,0aah,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1a7  ................
	defb 000h,0ffh,0ffh,0ffh,0aah,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1b7  ................
	defb 001h,0fbh,0ffh,0ffh,0afh,005h,0fah,001h,000h,000h,000h,000h,000h,000h,000h,000h	; c1c7  ................

; ======================================================================
; CODIGO 0xc1d7..0xc6ae  (1239 bytes)
; ======================================================================


ladrillos:		; BLOCK BASTER entero, desde que empieza hasta GAME OVER
	ld a,015h		;c1d7   ; veintiuna filas
	ld bc,0001eh		;c1d9   ; de treinta casillas
	ld hl,0c6aeh		;c1dc   ; una fila lisa
	ld de,01861h		;c1df   ; desde la tercera
ladrillos_fondo:
	push af			;c1e2
	push bc			;c1e3
	push hl			;c1e4
	push de			;c1e5
	call 0005ch		;c1e6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;c1e9   ; la fila de abajo
	ld hl,00020h		;c1ea
	add hl,de			;c1ed
	ex de,hl			;c1ee
	pop hl			;c1ef
	pop bc			;c1f0
	pop af			;c1f1
	dec a			;c1f2
	jr nz,ladrillos_fondo		;c1f3
	ld hl,0183eh		;c1f5   ; la esquina, en blanco
	ld a,020h		;c1f8
	call 0004dh		;c1fa   ; BIOS WRTVRM - Writes data in VRAM
	ld b,01dh		;c1fd   ; el techo: 29 trozos
	ld hl,01841h		;c1ff   ; VRAM: la segunda fila
ladrillos_techo:
	ld a,067h		;c202   ; casilla del techo: devuelve la bola
	call 0004dh		;c204   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;c207
	djnz ladrillos_techo		;c208
	ld hl,01841h		;c20a   ; la esquina de la izquierda
	ld a,066h		;c20d
	call 0004dh		;c20f   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,0185eh		;c212   ; y la de la derecha
	ld a,068h		;c215
	call 0004dh		;c217   ; BIOS WRTVRM - Writes data in VRAM
	ld a,005h		;c21a   ; cinco: salen cuatro de verdad, porque lo primero que hace es quitar una
	ld (0cc0eh),a		;c21c   ; bolas
	ld a,000h		;c21f
	ld (0cc10h),a		;c221   ; ladrillos que quedan
	ld a,000h		;c224   ; por la primera pantalla
	ld (0cc12h),a		;c226   ; que pantalla
	ld a,000h		;c229
	ld (0cc14h),a		;c22b   ; no se usa
ladrillos_pantalla:		; Una pantalla nueva
	call pon_ladrillos		;c22e   ; los de esta pantalla: seis filas de catorce
ladrillos_bola:		; Otra bola
	ld a,024h		;c231   ; X de la bola: siempre sale del mismo sitio
	ld (0cc16h),a		;c233   ; X de la bola
	ld a,066h		;c236   ; y su Y
	ld (0cc18h),a		;c238   ; Y de la bola
	ld a,080h		;c23b   ; la barra, en el centro
	ld (0cc1ah),a		;c23d   ; X de la barra
	ld a,0b8h		;c240
	ld (0cc1ch),a		;c242   ; Y de la barra
	ld a,001h		;c245   ; a la derecha y hacia abajo
	ld (0cc1eh),a		;c247   ; hacia donde va la bola, de lado
	ld (0cc20h),a		;c24a   ; hacia donde va la bola, de alto
	ld a,(0cc0eh)		;c24d   ; bolas
	dec a			;c250   ; una bola menos
	ld (0cc0eh),a		;c251   ; bolas
	or a			;c254
	ret z			;c255   ; no quedan: se vuelve al BASIC
	xor a			;c256
	ld (0cc28h),a		;c257   ; acaba de romper un ladrillo
	ld (0cc2ah),a		;c25a   ; acaba de darle a la barra
	ld (0cc2bh),a		;c25d   ; acaba de rebotar en un bloque
	ld hl,01818h		;c260   ; el numero de bolas de arriba, en la propia pantalla
	call 0004ah		;c263   ; BIOS RDVRM - Reads the content of VRAM
	dec a			;c266   ; una menos
	call 0004dh		;c267   ; BIOS WRTVRM - Writes data in VRAM
	ld a,0d1h		;c26a   ; D1: sprite fuera de la pantalla
	ld hl,01b00h		;c26c   ; VRAM: el sprite de la bola
	call 0004dh		;c26f   ; BIOS WRTVRM - Writes data in VRAM
	ld bc,0ea60h		;c272   ; un segundo, mas o menos
	call espera		;c275   ; contar hasta BC: el juego va al ritmo de la maquina, sin mirar el reloj
	ld hl,004d8h		;c278   ; la espera de cada paso: cuanto mas baja, mas deprisa
	ld (0cc0ch),hl		;c27b   ; lo que se espera en cada paso
ladrillos_paso:		; UN PASO DE LA BOLA, de un punto
	ld a,(0cc10h)		;c27e   ; ladrillos que quedan
	or a			;c281   ; quedan ladrillos
	jr nz,ladrillos_mueve		;c282
	ld a,(0cc12h)		;c284   ; que pantalla
	inc a			;c287   ; pantalla superada
	ld (0cc12h),a		;c288   ; que pantalla
	cp 010h		;c28b   ; la dieciseis: se acabo el juego
	ret z			;c28d
	ld a,(0cc0eh)		;c28e   ; bolas
	inc a			;c291   ; y una bola de regalo, que se descuenta al salir
	ld (0cc0eh),a		;c292   ; bolas
	ld hl,01818h		;c295   ; VRAM: el numero de bolas
	call 0004ah		;c298   ; BIOS RDVRM - Reads the content of VRAM
	inc a			;c29b
	call 0004dh		;c29c   ; BIOS WRTVRM - Writes data in VRAM
	ld a,0d1h		;c29f
	ld hl,01b00h		;c2a1   ; VRAM: el sprite de la bola
	call 0004dh		;c2a4   ; BIOS WRTVRM - Writes data in VRAM
	ld bc,0ea60h		;c2a7
	call espera		;c2aa   ; contar hasta BC: el juego va al ritmo de la maquina, sin mirar el reloj
	jp ladrillos_pantalla		;c2ad   ; una pantalla nueva
ladrillos_mueve:
	ld bc,(0cc0ch)		;c2b0   ; lo que se espera en cada paso
	call espera		;c2b4   ; contar hasta BC: el juego va al ritmo de la maquina, sin mirar el reloj
	call mueve_la_barra		;c2b7   ; lEE EL RATON y pinta la barra
	ld a,(0cc16h)		;c2ba   ; X de la bola
	ld b,a			;c2bd
	ld a,(0cc1eh)		;c2be   ; hacia donde va la bola, de lado
	add a,b			;c2c1   ; un punto de lado
	ld (0cc16h),a		;c2c2   ; X de la bola
	ld bc,(0cc1ah)		;c2c5   ; X de la barra
	sub c			;c2c9   ; donde cae respecto a la barra
	ld (0cc22h),a		;c2ca   ; a que distancia esta de la barra, de lado
	ld a,(0cc18h)		;c2cd   ; Y de la bola
	ld b,a			;c2d0
	ld a,(0cc20h)		;c2d1   ; hacia donde va la bola, de alto
	add a,b			;c2d4   ; un punto de alto
	ld (0cc18h),a		;c2d5   ; Y de la bola
	ld bc,(0cc1ch)		;c2d8   ; Y de la barra
	sub c			;c2dc
	ld (0cc24h),a		;c2dd   ; a que distancia esta de la barra, de alto
	add a,004h		;c2e0
	cp 00ch		;c2e2   ; no esta a la altura de la barra
	jr nc,ladrillos_mira		;c2e4
	ld a,(0cc22h)		;c2e6   ; a que distancia esta de la barra, de lado
	add a,003h		;c2e9
	cp 024h		;c2eb   ; ni encima de ella
	jr nc,ladrillos_mira		;c2ed
	ld a,(0cc2ah)		;c2ef   ; acaba de darle a la barra
	or a			;c2f2   ; ya acaba de darle
	jr nz,ladrillos_mira		;c2f3
	ld a,(0cc1eh)		;c2f5   ; hacia donde va la bola, de lado
	ld b,a			;c2f8
	ld a,(0cc16h)		;c2f9   ; X de la bola
	sub b			;c2fc   ; un paso atras
	ld (0cc16h),a		;c2fd   ; X de la bola
	ld a,(0cc20h)		;c300   ; hacia donde va la bola, de alto
	ld b,a			;c303
	ld a,(0cc18h)		;c304   ; Y de la bola
	sub b			;c307
	ld (0cc18h),a		;c308   ; Y de la bola
	ld a,0ffh		;c30b   ; FF: hacia arriba, siempre
	ld (0cc20h),a		;c30d   ; hacia donde va la bola, de alto
	xor a			;c310
	ld (0cc28h),a		;c311   ; acaba de romper un ladrillo
	ld (0cc2bh),a		;c314   ; acaba de rebotar en un bloque
	ld a,001h		;c317
	ld (0cc2ah),a		;c319   ; acaba de darle a la barra
	ld bc,0017ch		;c31c   ; su tono
	call tono		;c31f   ; un pitido de tono BC, que se apaga solo
ladrillos_mira:		; Que casilla de la pantalla tiene delante
	ld hl,01800h		;c322   ; VRAM: la pantalla
	ld a,(0cc16h)		;c325   ; X de la bola
	inc a			;c328   ; de puntos a casillas
	rra			;c329
	rra			;c32a
	rra			;c32b
	and 01fh		;c32c
	ld c,a			;c32e
	ld b,000h		;c32f
	add hl,bc			;c331
	ld a,(0cc18h)		;c332   ; Y de la bola
	inc a			;c335
	rra			;c336
	rra			;c337
	rra			;c338
	and 01fh		;c339
	ld b,a			;c33b
	ld de,00020h		;c33c   ; 32 casillas por fila
ladrillos_mira_fila:
	add hl,de			;c33f
	djnz ladrillos_mira_fila		;c340
	call 0004ah		;c342   ; BIOS RDVRM - Reads the content of VRAM
	ld (0cc26h),a		;c345   ; que casilla tiene delante
	cp 070h		;c348   ; 70: el fondo liso
	jr nz,ladrillos_solido		;c34a
	xor a			;c34c
	ld (0cc2bh),a		;c34d   ; acaba de rebotar en un bloque
	jp ladrillos_pinta_bola		;c350
ladrillos_solido:		; De 71 en adelante, un bloque que no se rompe
	jr c,ladrillos_pared		;c353
	ld a,(0cc2bh)		;c355   ; acaba de rebotar en un bloque
	or a			;c358   ; si acaba de rebotar ahi, no
	jr nz,ladrillos_pared		;c359
	ld a,(0cc20h)		;c35b   ; hacia donde va la bola, de alto
	cpl			;c35e   ; al reves
	inc a			;c35f
	ld (0cc20h),a		;c360   ; hacia donde va la bola, de alto
	ld b,a			;c363
	ld a,(0cc18h)		;c364   ; Y de la bola
	add a,b			;c367
	ld (0cc18h),a		;c368   ; Y de la bola
	ld a,(0cc1eh)		;c36b   ; hacia donde va la bola, de lado
	ld b,a			;c36e
	ld a,(0cc16h)		;c36f   ; X de la bola
	sub b			;c372
	ld (0cc16h),a		;c373   ; X de la bola
	ld bc,00190h		;c376   ; su tono
	call tono		;c379   ; un pitido de tono BC, que se apaga solo
	xor a			;c37c
	ld (0cc28h),a		;c37d   ; acaba de romper un ladrillo
	ld (0cc2ah),a		;c380   ; acaba de darle a la barra
	inc a			;c383
	ld (0cc2bh),a		;c384   ; acaba de rebotar en un bloque
ladrillos_pared:
	ld a,(0cc26h)		;c387   ; que casilla tiene delante
	cp 069h		;c38a   ; 69: la pared
	jr nz,ladrillos_esquina		;c38c
	ld a,(0cc1eh)		;c38e   ; hacia donde va la bola, de lado
	cpl			;c391   ; al reves
	inc a			;c392
	ld (0cc1eh),a		;c393   ; hacia donde va la bola, de lado
	ld b,a			;c396
	ld a,(0cc16h)		;c397   ; X de la bola
	add a,b			;c39a
	ld (0cc16h),a		;c39b   ; X de la bola
	ld a,(0cc20h)		;c39e   ; hacia donde va la bola, de alto
	ld b,a			;c3a1
	ld a,(0cc18h)		;c3a2   ; Y de la bola
	sub b			;c3a5
	ld (0cc18h),a		;c3a6   ; Y de la bola
	ld bc,000c8h		;c3a9
	call tono		;c3ac   ; un pitido de tono BC, que se apaga solo
	xor a			;c3af
	ld (0cc28h),a		;c3b0   ; acaba de romper un ladrillo
	ld (0cc2ah),a		;c3b3   ; acaba de darle a la barra
	ld (0cc2bh),a		;c3b6   ; acaba de rebotar en un bloque
ladrillos_esquina:
	ld a,(0cc26h)		;c3b9   ; que casilla tiene delante
	cp 068h		;c3bc   ; 68: la esquina de la derecha
	jr nz,ladrillos_techo_choca		;c3be
	ld a,001h		;c3c0
	ld (0cc20h),a		;c3c2   ; hacia donde va la bola, de alto
	ld a,0ffh		;c3c5   ; hacia la izquierda y hacia abajo
	ld (0cc1eh),a		;c3c7   ; hacia donde va la bola, de lado
	ld b,a			;c3ca
	ld a,(0cc16h)		;c3cb   ; X de la bola
	add a,b			;c3ce
	ld (0cc16h),a		;c3cf   ; X de la bola
	ld a,(0cc20h)		;c3d2   ; hacia donde va la bola, de alto
	ld b,a			;c3d5
	ld a,(0cc18h)		;c3d6   ; Y de la bola
	sub b			;c3d9
	ld (0cc18h),a		;c3da   ; Y de la bola
	ld bc,0012ch		;c3dd
	call tono		;c3e0   ; un pitido de tono BC, que se apaga solo
	xor a			;c3e3
	ld (0cc28h),a		;c3e4   ; acaba de romper un ladrillo
	ld (0cc2ah),a		;c3e7   ; acaba de darle a la barra
	ld (0cc2bh),a		;c3ea   ; acaba de rebotar en un bloque
ladrillos_techo_choca:
	call mueve_la_barra		;c3ed   ; lEE EL RATON y pinta la barra
	ld a,(0cc26h)		;c3f0   ; que casilla tiene delante
	cp 067h		;c3f3   ; 67: el techo
	jr nz,ladrillos_esquina_izquierda		;c3f5
	ld a,(0cc20h)		;c3f7   ; hacia donde va la bola, de alto
	cpl			;c3fa   ; hacia abajo
	inc a			;c3fb
	ld (0cc20h),a		;c3fc   ; hacia donde va la bola, de alto
	ld b,a			;c3ff
	ld a,(0cc18h)		;c400   ; Y de la bola
	ld c,a			;c403
	ld a,r		;c404   ; R, que cambia solo: el azar
	and 003h		;c406   ; de cero a tres puntos mas abajo, para que no repita siempre el camino
	add a,c			;c408
	add a,b			;c409
	ld (0cc18h),a		;c40a   ; Y de la bola
	ld a,(0cc1eh)		;c40d   ; hacia donde va la bola, de lado
	ld b,a			;c410
	ld a,(0cc16h)		;c411   ; X de la bola
	sub b			;c414
	ld (0cc16h),a		;c415   ; X de la bola
	xor a			;c418
	ld (0cc28h),a		;c419   ; acaba de romper un ladrillo
	ld (0cc2ah),a		;c41c   ; acaba de darle a la barra
	ld (0cc2bh),a		;c41f   ; acaba de rebotar en un bloque
	ld bc,0006eh		;c422
	call tono		;c425   ; un pitido de tono BC, que se apaga solo
	ld hl,0005ah		;c428   ; y desde ahora va mucho mas deprisa: 90 en vez de 1.240
	ld (0cc0ch),hl		;c42b   ; lo que se espera en cada paso
ladrillos_esquina_izquierda:
	ld a,(0cc26h)		;c42e   ; que casilla tiene delante
	cp 066h		;c431   ; 66: la otra esquina
	jr nz,ladrillos_rompe		;c433
	ld a,(0cc1eh)		;c435   ; hacia donde va la bola, de lado
	cpl			;c438   ; del reves en los dos sentidos
	inc a			;c439
	ld (0cc1eh),a		;c43a   ; hacia donde va la bola, de lado
	ld a,(0cc20h)		;c43d   ; hacia donde va la bola, de alto
	cpl			;c440
	inc a			;c441
	ld (0cc20h),a		;c442   ; hacia donde va la bola, de alto
	ld b,a			;c445
	ld a,(0cc18h)		;c446   ; Y de la bola
	add a,b			;c449
	ld (0cc18h),a		;c44a   ; Y de la bola
	ld a,(0cc1eh)		;c44d   ; hacia donde va la bola, de lado
	ld b,a			;c450
	ld a,(0cc16h)		;c451   ; X de la bola
	add a,b			;c454
	ld (0cc16h),a		;c455   ; X de la bola
	xor a			;c458
	ld (0cc28h),a		;c459   ; acaba de romper un ladrillo
	ld (0cc2ah),a		;c45c   ; acaba de darle a la barra
	ld (0cc2bh),a		;c45f   ; acaba de rebotar en un bloque
	ld bc,0012ch		;c462
	call tono		;c465   ; un pitido de tono BC, que se apaga solo
ladrillos_rompe:
	ld a,(0cc28h)		;c468   ; acaba de romper un ladrillo
	or a			;c46b
	ld a,(0cc26h)		;c46c   ; que casilla tiene delante
	cp 06ah		;c46f   ; de 6A a 6E: un ladrillo
	jr c,ladrillos_sin_estrella		;c471
	cp 06fh		;c473
	jr nc,ladrillos_sin_estrella		;c475
	call rompe_ladrillo		;c477   ; lo borra de la pantalla, suma diez puntos y va mas deprisa
ladrillos_sin_estrella:
	ld a,0d0h		;c47a   ; D0: fuera de la vista
	ld hl,01b0ch		;c47c   ; VRAM: el sprite de la estrella
	call 0004dh		;c47f   ; BIOS WRTVRM - Writes data in VRAM
ladrillos_pinta_bola:
	ld a,(0cc18h)		;c482   ; Y de la bola
	cp 0bdh		;c485   ; por debajo de la barra: se ha perdido
	jp nc,ladrillos_bola		;c487
	ld a,(0cc18h)		;c48a   ; Y de la bola
	dec a			;c48d   ; un punto mas arriba, como todos los sprites
	ld hl,01b00h		;c48e   ; VRAM: el sprite de la bola
	call 0004dh		;c491   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;c494
	ld a,(0cc16h)		;c495   ; X de la bola
	call 0004dh		;c498   ; BIOS WRTVRM - Writes data in VRAM
	ld a,024h		;c49b   ; el dibujo de la bola
	inc hl			;c49d
	call 0004dh		;c49e   ; BIOS WRTVRM - Writes data in VRAM
	ld a,00fh		;c4a1   ; blanca
	inc hl			;c4a3
	call 0004dh		;c4a4   ; BIOS WRTVRM - Writes data in VRAM
	call mueve_la_barra		;c4a7   ; lEE EL RATON y pinta la barra
	jp ladrillos_paso		;c4aa   ; uN PASO DE LA BOLA, de un punto
rompe_ladrillo:		; Lo borra de la pantalla, suma diez puntos y va mas deprisa
	ld a,(0cc18h)		;c4ad   ; Y de la bola
	sub 007h		;c4b0   ; la estrella, donde estaba
	ld hl,01b0ch		;c4b2   ; VRAM: el sprite de la estrella
	call 0004dh		;c4b5   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;c4b8
	ld a,(0cc16h)		;c4b9   ; X de la bola
	sub 006h		;c4bc
	call 0004dh		;c4be   ; BIOS WRTVRM - Writes data in VRAM
	ld a,008h		;c4c1   ; su dibujo
	inc hl			;c4c3
	call 0004dh		;c4c4   ; BIOS WRTVRM - Writes data in VRAM
	ld a,008h		;c4c7   ; roja
	inc hl			;c4c9
	call 0004dh		;c4ca   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,01800h		;c4cd   ; VRAM: la pantalla
	ld a,(0cc16h)		;c4d0   ; X de la bola
	inc a			;c4d3
	rra			;c4d4
	rra			;c4d5
	rra			;c4d6
	and 01eh		;c4d7   ; los ladrillos ocupan dos casillas: a la de la izquierda
	ld c,a			;c4d9
	ld b,000h		;c4da
	add hl,bc			;c4dc
	ld a,(0cc18h)		;c4dd   ; Y de la bola
	inc a			;c4e0
	rra			;c4e1
	rra			;c4e2
	rra			;c4e3
	and 01fh		;c4e4
	ld de,00020h		;c4e6
	ld b,a			;c4e9
rompe_ladrillo_fila:
	add hl,de			;c4ea
	djnz rompe_ladrillo_fila		;c4eb
	ld a,070h		;c4ed   ; 70: el fondo
	call 0004dh		;c4ef   ; BIOS WRTVRM - Writes data in VRAM
	ld a,070h		;c4f2
	inc hl			;c4f4
	call 0004dh		;c4f5   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0cc20h)		;c4f8   ; hacia donde va la bola, de alto
	cpl			;c4fb   ; la bola, al reves
	inc a			;c4fc
	ld (0cc20h),a		;c4fd   ; hacia donde va la bola, de alto
	ld b,a			;c500
	ld a,(0cc18h)		;c501   ; Y de la bola
	add a,b			;c504
	ld (0cc18h),a		;c505   ; Y de la bola
	ld a,(0cc1eh)		;c508   ; hacia donde va la bola, de lado
	ld b,a			;c50b
	ld a,(0cc16h)		;c50c   ; X de la bola
	sub b			;c50f
	ld (0cc16h),a		;c510   ; X de la bola
	ld bc,000c8h		;c513   ; su tono
	call tono		;c516   ; un pitido de tono BC, que se apaga solo
	ld a,001h		;c519
	ld (0cc28h),a		;c51b   ; acaba de romper un ladrillo
	xor a			;c51e
	ld (0cc2ah),a		;c51f   ; acaba de darle a la barra
	ld (0cc2bh),a		;c522   ; acaba de rebotar en un bloque
	ld hl,0180fh		;c525   ; el marcador no esta en la memoria: se suma en las propias letras de la pantalla
	call 0004ah		;c528   ; BIOS RDVRM - Reads the content of VRAM
	cp 039h		;c52b   ; 9
	jr nc,suma_segunda		;c52d
	inc a			;c52f
	call 0004dh		;c530   ; BIOS WRTVRM - Writes data in VRAM
	jr ladrillo_menos		;c533
suma_segunda:
	ld a,030h		;c535   ; a cero, y me llevo una
	call 0004dh		;c537   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;c53a
	call 0004ah		;c53b   ; BIOS RDVRM - Reads the content of VRAM
	cp 039h		;c53e
	jr nc,suma_tercera		;c540
	inc a			;c542
	call 0004dh		;c543   ; BIOS WRTVRM - Writes data in VRAM
	jr ladrillo_menos		;c546
suma_tercera:
	ld a,030h		;c548
	call 0004dh		;c54a   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;c54d
	call 0004ah		;c54e   ; BIOS RDVRM - Reads the content of VRAM
	cp 039h		;c551
	jr nc,suma_cuarta		;c553
	inc a			;c555
	call 0004dh		;c556   ; BIOS WRTVRM - Writes data in VRAM
	jr ladrillo_menos		;c559
suma_cuarta:
	ld a,030h		;c55b
	call 0004dh		;c55d   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;c560
	call 0004ah		;c561   ; BIOS RDVRM - Reads the content of VRAM
	inc a			;c564
	call 0004dh		;c565   ; BIOS WRTVRM - Writes data in VRAM
ladrillo_menos:
	ld a,(0cc10h)		;c568   ; ladrillos que quedan
	dec a			;c56b   ; quedan
	ld (0cc10h),a		;c56c   ; ladrillos que quedan
	ld hl,(0cc0ch)		;c56f   ; lo que se espera en cada paso
	ld bc,0000ch		;c572   ; doce menos de espera: cada ladrillo acelera la bola
	or a			;c575
	sbc hl,bc		;c576
	ld de,00032h		;c578   ; pero de cincuenta no baja
	ld a,h			;c57b
	cp d			;c57c
	jr nz,ladrillo_menos_ya		;c57d
	ld a,l			;c57f
	cp e			;c580
	jr nc,ladrillo_menos_ya		;c581
	ld l,032h		;c583
ladrillo_menos_ya:
	ld (0cc0ch),hl		;c585   ; lo que se espera en cada paso
	ret			;c588
tono:		; Un pitido de tono BC, que se apaga solo
	push af			;c589
	push de			;c58a
	ld a,007h		;c58b   ; solo el canal A
	ld e,0beh		;c58d
	call 00093h		;c58f   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;c592
	ld e,c			;c594
	call 00093h		;c595   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;c598
	ld e,b			;c59a
	call 00093h		;c59b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;c59e   ; con envolvente
	ld e,010h		;c5a0
	call 00093h		;c5a2   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ch		;c5a5   ; lo que tarda en apagarse
	ld e,00fh		;c5a7
	call 00093h		;c5a9   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00dh		;c5ac   ; y empieza
	ld e,000h		;c5ae
	call 00093h		;c5b0   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;c5b3
	pop af			;c5b4
	ret			;c5b5
pon_ladrillos:		; Los de esta pantalla: seis filas de catorce
	ld a,(0cc12h)		;c5b6   ; que pantalla
	inc a			;c5b9
	ld b,a			;c5ba
	ld de,00054h		;c5bb   ; 84 bytes por pantalla
	ld hl,mueve_la_barra_pinta_2		;c5be   ; 84 bytes antes de la primera pantalla
pon_ladrillos_busca:
	add hl,de			;c5c1
	djnz pon_ladrillos_busca		;c5c2
	ex de,hl			;c5c4
	ld hl,018c2h		;c5c5   ; a partir de la sexta fila
	ld c,006h		;c5c8
pon_ladrillos_fila:
	ld b,00eh		;c5ca   ; catorce por fila
pon_ladrillo:
	push bc			;c5cc
	ld a,(de)			;c5cd
	cp 000h		;c5ce
	jr z,pon_ladrillo_siguiente		;c5d0   ; 0: hueco
	cp 001h		;c5d2
	jr nz,pon_solido		;c5d4   ; 1: ladrillo; 2: el que no se rompe
	ld a,c			;c5d6
	ld bc,07070h		;c5d7   ; el fondo, por si acaso
	cp 004h		;c5da
	jr c,pon_ladrillo_color		;c5dc
	sub 003h		;c5de   ; los colores se repiten cada tres filas
pon_ladrillo_color:
	cp 001h		;c5e0
	jr nz,pon_ladrillo_color_2		;c5e2
	ld b,06ah		;c5e4   ; el primer color
	ld c,06bh		;c5e6
	jr pon_ladrillo_cuenta		;c5e8
pon_ladrillo_color_2:
	cp 002h		;c5ea
	jr nz,pon_ladrillo_color_3		;c5ec
	ld b,06ch		;c5ee
	ld c,06dh		;c5f0
	jr pon_ladrillo_cuenta		;c5f2
pon_ladrillo_color_3:
	ld b,06eh		;c5f4
	ld c,06fh		;c5f6
	jr pon_ladrillo_cuenta		;c5f8
pon_solido:
	cp 002h		;c5fa
	jr nz,pon_ladrillo_siguiente		;c5fc
	ld b,0bch		;c5fe   ; los que no se rompen no cuentan
	ld c,0bdh		;c600
	jr pon_ladrillo_pinta		;c602
pon_ladrillo_cuenta:
	ld a,(0cc10h)		;c604   ; ladrillos que quedan
	inc a			;c607   ; uno mas para acabar la pantalla
	ld (0cc10h),a		;c608   ; ladrillos que quedan
pon_ladrillo_pinta:		; Dos casillas cada uno
	ld a,b			;c60b
	call 0004dh		;c60c   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;c60f
	ld a,c			;c610   ; uno, y otro al lado
	call 0004dh		;c611   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;c614
pon_ladrillo_siguiente:
	inc hl			;c615   ; cada uno ocupa dos casillas
	inc hl			;c616
	inc de			;c617
	pop bc			;c618
	djnz pon_ladrillo		;c619
	inc hl			;c61b   ; cuatro casillas hasta el principio de la fila de abajo
	inc hl			;c61c
	inc hl			;c61d
	inc hl			;c61e
	dec c			;c61f   ; seis filas
	jr nz,pon_ladrillos_fila		;c620
	ret			;c622
mueve_la_barra:		; LEE EL RATON y pinta la barra
	push af			;c623
	push bc			;c624
	push de			;c625
	push hl			;c626
	ld a,00ch		;c627   ; 12: que mire el raton de la primera toma
	call 000dbh		;c629   ; BIOS GTPAD - Returns current touch pad status
	ld a,00dh		;c62c   ; 13: lo que se ha movido de lado
	call 000dbh		;c62e   ; BIOS GTPAD - Returns current touch pad status
	ld (0cc1bh),a		;c631   ; lo que se ha movido el raton de lado
	ld a,00eh		;c634   ; 14: y de alto
	call 000dbh		;c636   ; BIOS GTPAD - Returns current touch pad status
	ld (0cc1dh),a		;c639   ; lo que se ha movido el raton de alto
	ld bc,(0cc1ah)		;c63c   ; X de la barra
	ld a,c			;c640
	add a,b			;c641
	cp 010h		;c642   ; el tope de la izquierda
	jr nc,mueve_la_barra_derecha		;c644
	ld a,010h		;c646
	jr mueve_la_barra_alto		;c648
mueve_la_barra_derecha:
	cp 0d0h		;c64a   ; y el de la derecha
	jr c,mueve_la_barra_alto		;c64c
	ld a,0d0h		;c64e
mueve_la_barra_alto:
	ld (0cc1ah),a		;c650   ; X de la barra
	ld bc,(0cc1ch)		;c653   ; Y de la barra
	ld a,c			;c657
	add a,b			;c658
	cp 088h		;c659   ; tambien se mueve de alto, entre las lineas 88h y B7h
	jr nc,mueve_la_barra_abajo		;c65b
	ld a,088h		;c65d
	jr mueve_la_barra_pinta		;c65f
mueve_la_barra_abajo:
	cp 0b7h		;c661
	jr c,mueve_la_barra_pinta		;c663
	ld a,0b7h		;c665
mueve_la_barra_pinta:
	ld (0cc1ch),a		;c667   ; Y de la barra
	ld a,(0cc1ch)		;c66a   ; Y de la barra
	dec a			;c66d
	ld ix,0cc2ch		;c66e   ; los dos sprites de la barra
	ld (ix+000h),a		;c672
	ld (ix+004h),a		;c675
mueve_la_barra_pinta_2:
	ld a,(0cc1ah)		;c678   ; X de la barra
	ld (ix+001h),a		;c67b
	add a,010h		;c67e   ; la barra son dos sprites, uno al lado del otro
	ld (ix+005h),a		;c680
	ld a,028h		;c683   ; su dibujo
	ld (ix+002h),a		;c685
	add a,004h		;c688
	ld (ix+006h),a		;c68a
	ld a,00ah		;c68d   ; amarilla
	ld (ix+003h),a		;c68f
	ld (ix+007h),a		;c692
	ld hl,0cc2ch		;c695   ; los dos, de golpe
	ld de,01b04h		;c698   ; VRAM: los sprites de la barra
	ld bc,00008h		;c69b
	call 0005ch		;c69e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;c6a1
	pop de			;c6a2
	pop bc			;c6a3
	pop af			;c6a4
	ret			;c6a5
espera:		; Contar hasta BC: el juego va al ritmo de la maquina, sin mirar el reloj
	push af			;c6a6
espera_otra:
	dec bc			;c6a7
	ld a,c			;c6a8   ; hasta cero
	or b			;c6a9
	jr nz,espera_otra		;c6aa
	pop af			;c6ac
	ret			;c6ad

; ----------------------------------------------------------------------
; DATOS fila_lisa: una fila de pared a pared
;   0xc6ae..0xc6cc  (30 bytes)
DATA_fila_lisa:
	defb 069h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; c6ae  ippppppppppppppp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,069h	; c6be  pppppppppppppi

; ----------------------------------------------------------------------
; DATOS pantalla_1: pantalla 1: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc6cc..0xc720  (84 bytes)
DATA_pantalla_1:
	defb 001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h	; c6cc  ................
	defb 001h,001h,000h,002h,002h,002h,002h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; c6dc  ................
	defb 000h,001h,001h,001h,001h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h,001h	; c6ec  ................
	defb 001h,001h,001h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c6fc  ................
	defb 001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,001h,001h,002h,002h	; c70c  ................
	defb 002h,002h,002h,001h	; c71c

; ----------------------------------------------------------------------
; DATOS pantalla_2: pantalla 2: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc720..0xc774  (84 bytes)
DATA_pantalla_2:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h	; c720  ................
	defb 002h,002h,001h,001h,002h,002h,001h,001h,002h,002h,002h,001h,001h,000h,000h,000h	; c730  ................
	defb 001h,001h,000h,000h,001h,001h,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h	; c740  ................
	defb 000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,000h,000h	; c750  ................
	defb 001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,001h,001h,002h,002h,001h,001h	; c760  ................
	defb 002h,002h,002h,001h	; c770

; ----------------------------------------------------------------------
; DATOS pantalla_3: pantalla 3: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc774..0xc7c8  (84 bytes)
DATA_pantalla_3:
	defb 001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c774  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c784  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h	; c794  ................
	defb 001h,001h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c7a4  ................
	defb 001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,001h,002h,002h,002h,002h,001h	; c7b4  ................
	defb 002h,002h,002h,002h	; c7c4

; ----------------------------------------------------------------------
; DATOS pantalla_4: pantalla 4: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc7c8..0xc81c  (84 bytes)
DATA_pantalla_4:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h	; c7c8  ................
	defb 001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,000h,000h	; c7d8  ................
	defb 001h,001h,001h,001h,001h,001h,000h,001h,001h,001h,001h,000h,000h,001h,001h,001h	; c7e8  ................
	defb 001h,001h,001h,001h,001h,000h,002h,002h,001h,000h,001h,000h,001h,000h,001h,000h	; c7f8  ................
	defb 001h,000h,001h,000h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; c808  ................
	defb 002h,002h,002h,001h	; c818

; ----------------------------------------------------------------------
; DATOS pantalla_5: pantalla 5: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc81c..0xc870  (84 bytes)
DATA_pantalla_5:
	defb 001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,002h,001h,001h,001h,001h	; c81c  ................
	defb 002h,000h,001h,001h,000h,000h,001h,001h,000h,001h,001h,001h,001h,001h,001h,000h	; c82c  ................
	defb 001h,001h,000h,000h,001h,001h,000h,002h,001h,001h,001h,001h,002h,000h,001h,001h	; c83c  ................
	defb 000h,000h,001h,001h,000h,000h,001h,001h,001h,001h,000h,000h,001h,001h,000h,000h	; c84c  ................
	defb 001h,001h,000h,000h,001h,001h,002h,002h,002h,002h,002h,002h,001h,001h,002h,002h	; c85c  ................
	defb 002h,002h,002h,002h	; c86c

; ----------------------------------------------------------------------
; DATOS pantalla_6: pantalla 6: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc870..0xc8c4  (84 bytes)
DATA_pantalla_6:
	defb 002h,001h,002h,001h,002h,001h,002h,002h,001h,002h,001h,002h,001h,002h,001h,001h	; c870  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,002h	; c880  ................
	defb 001h,002h,001h,001h,002h,001h,002h,001h,002h,001h,001h,001h,001h,001h,001h,001h	; c890  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c8a0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,002h,001h,002h,001h,002h,001h,001h,002h,001h	; c8b0  ................
	defb 002h,001h,002h,001h	; c8c0

; ----------------------------------------------------------------------
; DATOS pantalla_7: pantalla 7: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc8c4..0xc918  (84 bytes)
DATA_pantalla_7:
	defb 001h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c8c4  ................
	defb 001h,001h,002h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h	; c8d4  ................
	defb 001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h	; c8e4  ................
	defb 001h,001h,001h,002h,001h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h	; c8f4  ................
	defb 001h,001h,002h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c904  ................
	defb 001h,002h,002h,002h	; c914

; ----------------------------------------------------------------------
; DATOS pantalla_8: pantalla 8: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc918..0xc96c  (84 bytes)
DATA_pantalla_8:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h	; c918  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h	; c928  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h	; c938  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; c948  ................
	defb 001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; c958  ................
	defb 002h,002h,002h,001h	; c968

; ----------------------------------------------------------------------
; DATOS pantalla_9: pantalla 9: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc96c..0xc9c0  (84 bytes)
DATA_pantalla_9:
	defb 000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,000h,000h,001h	; c96c  ................
	defb 001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,001h,001h,001h,002h	; c97c  ................
	defb 001h,001h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,002h,002h,001h	; c98c  ................
	defb 001h,001h,001h,002h,002h,001h,001h,001h,001h,001h,001h,001h,002h,002h,001h,001h	; c99c  ................
	defb 002h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,001h	; c9ac  ................
	defb 001h,001h,001h,001h	; c9bc

; ----------------------------------------------------------------------
; DATOS pantalla_10: pantalla 10: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xc9c0..0xca14  (84 bytes)
DATA_pantalla_10:
	defb 000h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,000h,000h,002h	; c9c0  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,001h,002h,001h,002h	; c9d0  ................
	defb 002h,001h,002h,002h,001h,002h,002h,001h,002h,001h,001h,001h,000h,001h,001h,000h	; c9e0  ................
	defb 001h,001h,000h,001h,001h,000h,001h,001h,001h,001h,000h,001h,001h,000h,001h,001h	; c9f0  ................
	defb 000h,001h,001h,000h,001h,001h,001h,001h,000h,001h,001h,000h,001h,001h,000h,001h	; ca00  ................
	defb 001h,000h,001h,001h	; ca10

; ----------------------------------------------------------------------
; DATOS pantalla_11: pantalla 11: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xca14..0xca68  (84 bytes)
DATA_pantalla_11:
	defb 002h,002h,001h,001h,002h,000h,001h,001h,000h,002h,001h,001h,002h,002h,001h,001h	; ca14  ................
	defb 001h,001h,002h,000h,001h,001h,000h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; ca24  ................
	defb 002h,000h,000h,000h,000h,002h,001h,001h,001h,001h,001h,001h,001h,001h,002h,000h	; ca34  ................
	defb 000h,000h,000h,002h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h	; ca44  ................
	defb 002h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; ca54  ................
	defb 001h,001h,001h,001h	; ca64

; ----------------------------------------------------------------------
; DATOS pantalla_12: pantalla 12: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xca68..0xcabc  (84 bytes)
DATA_pantalla_12:
	defb 001h,001h,001h,001h,001h,001h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; ca68  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,000h,002h	; ca78  ................
	defb 002h,002h,000h,002h,002h,002h,002h,000h,000h,000h,000h,001h,000h,000h,001h,000h	; ca88  ................
	defb 000h,000h,000h,001h,000h,000h,001h,000h,000h,000h,000h,002h,002h,002h,002h,001h	; ca98  ................
	defb 002h,002h,002h,000h,000h,000h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h	; caa8  ................
	defb 001h,002h,002h,002h	; cab8

; ----------------------------------------------------------------------
; DATOS pantalla_13: pantalla 13: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xcabc..0xcb10  (84 bytes)
DATA_pantalla_13:
	defb 000h,000h,000h,000h,000h,002h,001h,001h,002h,000h,000h,000h,000h,000h,000h,001h	; cabc  ................
	defb 001h,001h,001h,000h,001h,001h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h	; cacc  ................
	defb 000h,002h,002h,002h,002h,001h,000h,000h,001h,000h,000h,001h,001h,001h,001h,000h	; cadc  ................
	defb 002h,002h,000h,001h,000h,000h,001h,000h,002h,000h,000h,000h,001h,002h,002h,002h	; caec  ................
	defb 002h,001h,000h,000h,001h,002h,000h,001h,001h,001h,001h,002h,002h,002h,002h,001h	; cafc  ................
	defb 001h,001h,001h,000h	; cb0c

; ----------------------------------------------------------------------
; DATOS pantalla_14: pantalla 14: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xcb10..0xcb64  (84 bytes)
DATA_pantalla_14:
	defb 002h,000h,000h,000h,001h,002h,001h,001h,002h,001h,000h,000h,000h,002h,001h,001h	; cb10  ................
	defb 002h,001h,001h,001h,000h,000h,000h,001h,000h,000h,000h,001h,001h,001h,001h,001h	; cb20  ................
	defb 001h,002h,001h,001h,002h,000h,001h,002h,001h,000h,001h,000h,002h,000h,001h,000h	; cb30  ................
	defb 000h,000h,001h,000h,001h,001h,001h,000h,001h,000h,000h,000h,001h,000h,000h,000h	; cb40  ................
	defb 001h,001h,000h,000h,000h,001h,002h,000h,000h,000h,001h,002h,001h,001h,002h,001h	; cb50  ................
	defb 000h,000h,000h,002h	; cb60

; ----------------------------------------------------------------------
; DATOS pantalla_15: pantalla 15: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xcb64..0xcbb8  (84 bytes)
DATA_pantalla_15:
	defb 001h,001h,002h,001h,001h,000h,000h,000h,000h,001h,001h,002h,001h,001h,000h,000h	; cb64  ................
	defb 000h,001h,001h,000h,001h,001h,000h,001h,001h,000h,000h,000h,000h,001h,001h,000h	; cb74  ................
	defb 000h,001h,002h,002h,001h,000h,000h,001h,001h,000h,001h,002h,002h,002h,002h,000h	; cb84  ................
	defb 001h,001h,000h,002h,002h,002h,002h,001h,001h,000h,000h,000h,001h,002h,002h,002h	; cb94  ................
	defb 002h,001h,000h,000h,000h,001h,002h,001h,002h,002h,001h,002h,002h,002h,002h,001h	; cba4  ................
	defb 002h,002h,001h,002h	; cbb4

; ----------------------------------------------------------------------
; DATOS pantalla_16: pantalla 16: seis filas de catorce; 0 nada, 1 ladrillo, 2
;   no se rompe
;   0xcbb8..0xcc0c  (84 bytes)
DATA_pantalla_16:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h	; cbb8  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h	; cbc8  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,002h	; cbd8  ................
	defb 001h,002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h	; cbe8  ................
	defb 001h,001h,001h,001h,002h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h	; cbf8  ................
	defb 002h,002h,001h,001h	; cc08

; ----------------------------------------------------------------------
; DATOS memoria: la memoria del juego
;   0xcc0c..0xcc9a  (142 bytes)
DATA_memoria:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc8c  ..............
