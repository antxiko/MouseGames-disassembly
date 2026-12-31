; MOUSEGAM.BAS, sacado del disco (tools/basico.py). Los renglones que empiezan por ; son comentarios nuestros
; AL ARRANCAR. Lo que hace CTRL+STOP: la linea 3290, que no para nada. Y carga los dibujos y el codigo maquina en 0xB000
1000 CLEAR 100:ON STOP GOSUB 3290:STOP ON:BLOAD"MOUSEGAM.BIN

; SCREEN 1, letras de 32 columnas. &H7E pone la tabla de casillas partida en tres, como en SCREEN 2, con los colores por linea
1010 SCREEN1,2:DEFUSR=&H7E:A=USR(0):DEFINTA-Z:KEYOFF:COLOR15,1,1:CLS:WIDTH 32

; &HB000: los dibujos, a la VRAM (src/ladrillos.asm). El POKE esconde el cursor
1020 DEFUSR=&HB000:A=USR(0):POKE&HFCA9,0
1030 GOTO 2420

; CLAY SHOT
1040 CLS:CLEAR:ON STOP GOSUB 3290:STOP ON:DEFINT A-Z:A=RND(-TIME)
; los catorce registros del chip de sonido para el disparo
1050 RESTORE 1050:DATA 0,0,0,0,0,0,10,55,16,0,0,239,90,9
1060 DIMO(13):FORT=0TO13:READO(T):NEXT T
1070 LOCATE 2,1:PRINT"TRY 0    SHOT d:d    HIT 0"
; el cielo: la casilla 99 por toda la pantalla
1080 FORT=96TO511:VPOKE&H1800+T,99:NEXT T
; los arboles, dos filas de casillas alternas
1090 FORT=0TO31
1100 VPOKE6656+T,TMOD2+96
1110 VPOKE6688+T,TMOD2+128
1120 NEXTT
; la mira, en el centro
1130 X=120:Y=88
; y el suelo, la casilla 98
1140 FORT=0TO191:VPOKE&H1A40+T,98:NEXT T

; DIEZ TANDAS de dos platos
1150 TR=TR+1:IF TR=11 THEN 1520
1160 LOCATE5,1:PRINTTR
1170 LOCATE26,1:PRINTH
; cada plato sale de un lado, a una altura de la pantalla al azar
1180 X(0)=RND(1)*64:X(1)=RND(1)*64+192
1190 Y(0)=120:Y(1)=120
; el primero va a la derecha y el segundo a la izquierda
1200 VX(0)=8:VX(1)=-8
; S: si le han dado y hace cuanto; B: las dos balas, una por boton
1210 S(0)=0:S(1)=0
1220 B(0)=1:B(1)=1
; la fuerza con la que salen, en decimas de punto
1230 VY(0)=-(RND(1)*8+1)*10:VY(1)=-(RND(1)*8+1)*10
; el ruido de los dos lanzamientos, y una pausa
1240 FORI=0TO1:RESTORE1240:FORT=0TO13:READA:SOUNDT,A:NEXT T:FORT=0TO100:NEXT T,I:DATA 0,0,0,0,0,0,20,55,16,0,0,23,6,9
; UN PASO de cada plato, y entre medias se lee el raton
1250 FOR T=0 TO 1

; PAD(12) lee el raton; PAD(13) y PAD(14) son lo que se ha movido
1260 A=PAD(12):X=X+PAD(13):Y=Y+PAD(14)
1270 IF X<0 THEN X=0
1280 IF Y<0 THEN Y=0
1290 IF X>239 THEN X=239
1300 IF Y>176 THEN Y=176
1310 PUTSPRITE 2,(X,Y),8,1
; se mueve; la gravedad es sumar 4 a la velocidad de caida
1320 X(T)=X(T)+VX(T):Y(T)=Y(T)+(VY(T)\10)
1330 VY(T)=VY(T)+4
; fuera de la pantalla: ya no cuenta
1340 IF X(T)<0 OR Y(T)<0 OR X(T)>247 OR Y(T)>127 THEN PUTSPRITE T,(0,192):Y(T)=128:VY(T)=1:GOTO 1400
; entero, roto un momento, o nada
1350 IF S(T)=0 THEN PUTSPRITE T,(X(T),Y(T)),15,0
1360 IF S(T)<3 AND S(T)>0 THEN PUTSPRITE T,(X(T)-4,Y(T)-4),15,3
1370 IF S(T)>2 THEN PUTSPRITE T,(0,192)
1380 IF S(T)>0 THEN S(T)=S(T)+1
1390 PUTSPRITE 3,(0,192)
; los dos en el suelo: otra tanda
1400 IF Y(0)>127 AND Y(1)>127 THEN 1150
1410 IF S(0)>10 AND S(1)>10 THEN 1150
1420 NEXT T
; un boton por bala, y vale para cualquiera de los dos platos: hay que tenerlo dentro de la mira
1430 IFSTRIG(1)THENIF X(0)-X>-6 AND X(0)-X<16 AND Y(0)-Y>0 AND Y(0)-Y<15 AND S(0)=0 AND B(0)=1THENS(0)=1:PUTSPRITE 3,(X(0)-5,Y(0)-7),8,2:GOSUB 1510:B(0)=0:H=H+1:GOTO 1250
1440 IFSTRIG(1)THENIF X(1)-X>-6 AND X(1)-X<16 AND Y(1)-Y>0 AND Y(1)-Y<15 AND S(1)=0 AND B(0)=1THENS(1)=1:PUTSPRITE 3,(X(1)-5,Y(1)-7),8,2:GOSUB 1510:B(0)=0:H=H+1:GOTO 1250
1450 IFSTRIG(3)THENIF X(0)-X>-6 AND X(0)-X<16 AND Y(0)-Y>0 AND Y(0)-Y<15 AND S(0)=0 AND B(1)=1THENS(0)=1:PUTSPRITE 3,(X(0)-5,Y(0)-7),8,2:GOSUB 1510:B(1)=0:H=H+1:GOTO 1250
1460 IFSTRIG(3)THENIF X(1)-X>-6 AND X(1)-X<16 AND Y(1)-Y>0 AND Y(1)-Y<15 AND S(1)=0 AND B(1)=1THENS(1)=1:PUTSPRITE 3,(X(1)-5,Y(1)-7),8,2:GOSUB 1510:B(1)=0:H=H+1:GOTO 1250
; y si no, bala perdida
1470 IF STRIG(1) AND B(0)=1 THEN B(0)=0:GOSUB 1510
1480 IF STRIG(3) AND B(1)=1 THEN B(1)=0:GOSUB 1510
; las balas que quedan, arriba
1490 VPOKE &H1830,32+B(0)*68:VPOKE &H1832,32+B(1)*68
1500 GOTO 1250
; el disparo: los catorce registros de golpe
1510 FORO=0TO13:SOUNDO,O(O):NEXT O:RETURN
; al acabar
1520 LOCATE 26,1:PRINTH
1530 GOSUB 1560
1540 IFA=1THEN 2600
1550 GOTO 1040

; GAME OVER, para los tres juegos: REPLAY o MENU, moviendo el raton arriba y abajo
1560 PUTSPRITE 0,(0,208):Y=0:BEEP
1570 IFSTRIG(1)THEN1570
1580 FORI=0TO7:LOCATE 8,I+8:PRINT"                ":NEXT I
1590 LOCATE12,9:PRINT"GAME OVER"
1600 LOCATE12,12:PRINT"e REPLAY"
1610 LOCATE12,14:PRINT"  MENU"
1620 A=PAD(12):Y=Y+PAD(14)
1630 IFY<0THEN Y=0
1640 IFY>30THEN Y=30
1650 IFY<15THEN LOCATE12,12:PRINT"e":LOCATE12,14:PRINT" ":A=0
1660 IFY>14THEN LOCATE12,12:PRINT" ":LOCATE12,14:PRINT"e":A=1
1670 IFSTRIG(1)THEN RETURN
1680 GOTO1620

; MOLE ATTACK
1690 CLS:CLEAR700:ON STOP GOSUB 3290:STOP ON:DEFINT A-Z:A=RND(-TIME)
; el sonido del martillazo
1700 RESTORE 1700:DATA 0,0,27,15,0,0,18,53,16,16,16,23,8,9
1710 DIM O(13):FOR T=0 TO 13:READ O(T):NEXT T
1720 PRINTTAB(6);"SCORE 0      TIME 20"
; la hierba: la casilla 7B
1730 FOR T=64 TO 767:VPOKE &H1800+T,&H7B:NEXT T
1740 LOCATE 14,14:PRINT"WAIT"
; los dibujos del topo saliendo: seis alturas, y otras seis con el golpe. Cada pareja de letras es una casilla
1750 DATA 7B7B7B7B7B7B7B7B7B7B7B7B7475757420202020
1760 DATA 7B7B7B7B7B7B7B7B7B7B7B7B74757574BEDADBBF
1770 DATA 7B7B7B7B7B7B7B7B7B7B7B7BA0A1A2A3A4A5A6A7
1780 DATA 7B7B7B7B7B7B7B7BA0A1A2A3A4A5A6A7A8A9AAAB
1790 DATA 7B7B7B7BA0A1A2A3A4A5A6A7A8A9AAABACADAEAF
1800 DATA A0A1A2A3A4A5A6A7A8A9AAABACADAEAFB0B1B2B3
1810 DATA 7B7B7B7B7B7B7B7B7B7B7B7B7475757420202020
1820 DATA 7B7B7B7B7B7B7B7B7B7B7B7B74757574BEDCDDBF
1830 DATA 7B7B7B7B7B7B7B7B7B7B7B7BC0C1C2C3C4C5C6C7
1840 DATA 7B7B7B7B7B7B7B7BC0C1C2C3C4C5C6C7C8C9CACB
1850 DATA 7B7B7B7BC0C1C2C3C4C5C6C7C8C9CACBCCCDCECF
1860 DATA C0C1C2C3C4C5C6C7C8C9CACBCCCDCECFD0D1D2D3

; A$: un topo entero en una sola cadena, con las ordenes de bajar un renglon y volver atras dentro
1870 DIM A$(1,5),M(1),D(11),HX(11),HY(11)
1880 FOR C=0 TO 1:FOR U=0 TO 5:READ A$:FOR T=0 TO 4:FOR I=0 TO 3
1890 A$(C,U)=A$(C,U)+CHR$(VAL("&H"+MID$(A$,T*8+I*2+1,2)))
1900 NEXT I:A$(C,U)=A$(C,U)+CHR$(31)+CHR$(29)+CHR$(29)+CHR$(29)+CHR$(29)
1910 NEXT T,U,C
1920 C$=CHR$(31)+CHR$(29)+CHR$(29)+CHR$(29)+CHR$(29)+CHR$(29)+CHR$(29)
; los doce agujeros
1930 FOR T=0 TO 11:READ HX(T),HY(T):NEXT T
1940 DATA 2,6,2,14,8,2,8,10,8,18,14,6,14,14,20,2,20,10,20,18,26,6,26,14
; lo que asoma en cada uno de los doce pasos: sube, se queda y baja
1950 FOR T=0 TO 11:READ D(T):NEXT T
1960 DATA 0,1,2,3,4,5,5,4,3,2,1,0
; pinta los agujeros
1970 FOR T=0 TO 11:LOCATE HX(T)-1,HY(T)+3
1980 PRINT "{7B}tuut{7B}"+C$+"q    v"+C$+"{7B}rssr{7B}";
1990 NEXT T:LOCATE 14,14:PRINT"{7B}{7B}{7B}{7B}"
2000 X=100:Y=100:SC=0:TI=0:TM=20

; VEINTE VECES
2010 TM=TM-1:IF TM=-1 THEN 2310 ELSE LOCATE 23,0:PRINTTM;" "
; cada tres, salen dos topos
2020 TI=TI+1:IF TI MOD 3=0 THEN M=1 ELSE M=0
2030 M(0)=12:M(1)=12:FOR T=0 TO M
; en que agujeros, al azar y sin repetir
2040 M(T)=RND(1)*12:IF M(1)=M(0) THEN 2040 ELSE NEXT T
; los doce pasos de salir y esconderse
2050 FOR T=0 TO 11:D=D(T):FOR I=0 TO 1
2060 IF M(I)=12 THEN 2180
; pinta el topo de una vez
2070 LOCATE HX(M(I)),HY(M(I)):PRINTA$(0,D);
; el raton
2080 A=PAD(12):X=X+PAD(13):Y=Y+PAD(14)
2090 IFX<8THENX=8
2100 IFY<16THENY=16
2110 IFX>239THENX=239
2120 IFY>167THENY=167
; la flecha, y el boton
2130 PUTSPRITE 0,(X,Y-1),10,4:IF STRIG(1)=0 THEN 2180
; de la flecha se saca en que agujero esta
2140 CX=X\8:CY=Y\8:CD=((CX-1)\6)MOD2
2150 L=((CX-1)\12)*5+CY\(23\(CD+2))+CD*2
; hay topo ahi y no esta ni saliendo ni escondido del todo
2160 IF STRIG(1) THEN IF M(0)=L AND T>0 AND T<11 THEN A=0:GOSUB 2190
2170 IF STRIG(1) THEN IF M(1)=L AND T>0 AND T<11 THEN A=1:GOSUB 2190
2180 NEXT I,T:GOTO 2010
; LE HA DADO: seis sprites hacen el golpe
2190 PUTSPRITE 1,(HX(L)*8+8 ,(HY(L)+5-D(T))*8-24),15,6
2200 PUTSPRITE 2,(HX(L)*8+8 ,(HY(L)+5-D(T))*8-24),1 ,5
2210 PUTSPRITE 3,(HX(L)*8+8 ,(HY(L)+5-D(T))*8-8 ),15,8
2220 PUTSPRITE 4,(HX(L)*8+8 ,(HY(L)+5-D(T))*8-8 ),1 ,7
2230 PUTSPRITE 5,(HX(L)*8+24,(HY(L)+5-D(T))*8-16),10,7
2240 PUTSPRITE 6,(HX(L)*8+6 ,(HY(L)+5-D(T))*8-16),10,7
2250 FOR I=0 TO 13:SOUND I,O(I):NEXT I
2260 LOCATE HX(L),HY(L):PRINTA$(1,D(T));
2270 FOR I=1 TO 6:PUTSPRITE I,(0,206):NEXT I
; se esconde
2280 FOR I=D(T) TO 0 STEP -1:LOCATE HX(L),HY(L):PRINTA$(1,I);:NEXT I
; cuanto antes, mas puntos: de 100 a 10
2290 M(A)=12:SC=SC+110-T*10:LOCATE11,0:PRINTSC
2300 RETURN
; al acabar
2310 GOSUB 1560
2320 IF A=1 THEN 2600
2330 CLS:PRINTTAB(6);"SCORE 0      TIME 20"
2340 FOR T=64 TO 767:VPOKE &H1800+T,&H7B:NEXT T
2350 GOTO 1970

; BLOCK BASTER: lo pone en marcha el BASIC, y de lo demas se encarga el codigo maquina
2360 CLS:CLEAR100:ON STOP GOSUB 3290:STOP ON:DEFINT A-Z:A=RND(-TIME)
2370 PRINTTAB(6);"SCORE 00000  BALL 5"

; &HC1D7: el juego entero (src/ladrillos.asm)
2380 DEFUSR=&HC1D7:A=USR(0)
2390 GOSUB 1560
2400 IF A=1 THEN 2600
2410 GOTO 2360
; LA PORTADA, hecha con casillas
2420 CLS:CLEAR:DEFINT A-Z
2430 PRINT" エカオエカオ エカカカオ エオ エオ エカカカオ エカカカオ  キコリルコラ キクヨケラ キラ キラ キクヨヨユ キクヨヨユ  キクケクケラ キラ キラ キラ キラ キリカカオ キリカオ
2440 PRINT" キラヤユキラ キラ キラ キラ キラ ヤヨヨケラ キクヨユ   キラ  キラ キリカルラ キリカルラ エカカルラ キリカカオ  ヤユ  ヤユ ヤヨヨヨユ ヤヨヨヨユ ヤヨヨヨユ ヤヨヨヨユ
2450 PRINT
2460 PRINT" エカカカオ エカカカオ エカオエカオ エカカカオ エカカカオ  キクヨヨユ キクヨケラ キコリルコラ キクヨヨユ キクヨヨユ  キラエカオ キリカルラ キクケクケラ キリカオ  キリカカオ
2470 PRINT" キラヤケラ キクヨケラ キラヤユキラ キクヨユ  ヤヨヨケラ  キリカルラ キラ キラ キラ  キラ キリカカオ エカカルラ  ヤヨヨヨユ ヤユ ヤユ ヤユ  ヤユ ヤヨヨヨユ ヤヨヨヨユ
; el raton dibujado
2480 FOR T=0 TO 3:FOR I=0 TO 3:VPOKE &H19CE+I+T*32,I+T*4:NEXT I,T
2490 LOCATE 9,15:PRINT"MOUSE":LOCATE 18,15:PRINT"GAMES"
; los puntos de las letras japonesas (゛) van en el renglon de encima
2500 LOCATE 5,18:PRINT"             ゛    ゛ "
2510 LOCATE 5,19:PRINT"このGAMEは,MOUSEてしかあそへません."
2520 LOCATE 7,21:PRINT"(C)1988 GAPPA & ARI"
2530 LOCATE 5,23:PRINT"[PUSH TRIGGER OF MOUSE]";
; los corchetes de PUSH TRIGGER parpadean
2540 VPOKE &H1AFB,32
2550 VPOKE &H1AE5,32
2560 IF STRIG(1) THEN 2600
2570 VPOKE &H1AFB,93
2580 VPOKE &H1AE5,91
2590 GOTO 2540
; EL MENU
2600 IF STRIG(1) THEN 2600
2610 CLS:FOR T=0 TO 31:PUTSPRITE T,(0,208):NEXT T
2620 LOCATE9,1:PRINT"エカカカカカカカカカカオ
2630 LOCATE9,2:PRINT"キ          ラ
2640 LOCATE9,3:PRINT"キ   MENU   ラ
2650 LOCATE9,4:PRINT"キ          ラ
2660 LOCATE9,5:PRINT"ヤヨヨヨヨヨヨヨヨヨヨユ
2670 LOCATE8,9 :PRINT"eCLAY SHOT"
2680 LOCATE9,11:PRINT"MOLE ATTACK
2690 LOCATE9,13:PRINT"BLOCK BASTER
; se elige moviendo el raton arriba y abajo
2700 Y=0:CY=0
2710 FOR T=9 TO 17 STEP 2:LOCATE 8,T:IF CY*2+9<>T THEN PRINT" "
2720 NEXT T:LOCATE 8,CY*2+9:PRINT"e"
2730 IF STRIG(1) THEN ON CY+1 GOTO 2780,2950,3120
2740 A=PAD(12):Y=Y+PAD(14)
2750 IF Y<0 THEN Y=0
2760 IF Y>71 THEN Y=71
2770 CY=Y\24:GOTO 2710

; INSTRUCCIONES de Clay Shot
2780 IF STRIG(1) THEN 2780
2790 CLS:PRINT
2800 PRINT"*********** CLAY SHOT **********"
2810 PRINT:PRINT
2820 PRINT"                  ゛        ゛
2830 PRINT"  これは,まと(CLAY)を しゃけきする GAMEてす.
2840 PRINT"       ゛                   ゛
2850 PRINT" まとにしょうしゅんをあわせ,TRIGGERをおしてくたさい.
2860 PRINT"                      ゛ ゛
2870 PRINT"  1TRYにつき,たまを 2はつ うつことか てきます.
2880 PRINT"           ゛  ゛ ゛  ゜ ゛
2890 PRINT" TRIGGERの みき,ひたりて 1はつすつたまをうてます.
2900 PRINT"           ゛ ゜       ゛   ゛
2910 PRINT"    まとの すこしせんほうを ねらうのか こつてす.
2920 PRINT:PRINT
2930 PRINT"     PUSH TRIGGER TO START
2940 IF STRIG(1) OR STRIG(3) THEN 1040 ELSE 2940

; INSTRUCCIONES de Mole Attack
2950 IF STRIG(1) THEN 2950
2960 CLS:PRINT
2970 PRINT"********** MOLE ATTACK *********"
2980 PRINT:PRINT
2990 PRINT"            ゛        ゛
3000 PRINT"       これは,もくらたたきGAMEてす.
3010 PRINT"     ゛    ゛
3020 PRINT"    もくらに,やしるしを あわせ,TRIGGERの
3030 PRINT"    ゛       ゛        ゛ ゛
3040 PRINT"   みきを おすと,もくらを たたくことか てきます.
3050 PRINT"                 ゛
3060 PRINT"     はやくたたくと,とくてんか たかくなります.
3070 PRINT"                        ゛
3080 PRINT"    20SETたたいたら,GAME OVERてす.
3090 PRINT:PRINT
3100 PRINT"     PUSH TRIGGER TO START
3110 IF STRIG(1) OR STRIG(3) THEN 1690 ELSE 3110

; INSTRUCCIONES de Block Baster
3120 IF STRIG(1) THEN 3120
3130 CLS:PRINT
3140 PRINT"********* BLOCK BASTER *********"
3150 PRINT:PRINT
3160 PRINT"               ゛      ゛
3170 PRINT"     これは,BLOCKくすしのGAMEてす.
3180 PRINT
3190 PRINT"       BARをあやつってBALLをうちかえし,
3200 PRINT"                ゛   ゛
3210 PRINT"         BLOCKをくすしてくたさい.
3220 PRINT"         ゛
3230 PRINT"    BALLのかすは5こ,16めんを CLEARすると
3240 PRINT"                    ゛
3250 PRINT"           GAME OVERてす.
3260 PRINT:PRINT
3270 PRINT"     PUSH TRIGGER TO START
3280 IF STRIG(1) OR STRIG(3) THEN 2360 ELSE 3280

; CTRL+STOP: se vuelve a armar y sigue el juego. No hay manera de salir
3290 STOP ON:RETURN
