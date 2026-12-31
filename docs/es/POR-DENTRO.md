# Por dentro

## Rehacer el disco

El disquete no se distribuye. Con el tuyo en la raíz del proyecto (737.280 bytes):

| Fichero | sha1 |
|---|---|
| `mousegames.dsk` | `4d0f933e1a5be725abea8598a007df095151d7c0` |

    make              # el listado, el BASIC, el disco montado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

El fichero que arranca solo, `AUTOEXEC.BAS`, es del año 2000: lo puso quien preparó el volcado. Hay otra copia sin él, con el mismo juego.

| `MOUSEGAM.BIN`, el código máquina | |
|---|---|
| Bytes | 7.322 |
| Código | 1.326 |
| Datos con nombre | 5.996 |
| Instrucciones | 609 |
| Comentadas | 330 (54,2 %) |
| ... escritas a mano | 104 |
| ... automáticas | 173 |

El BASIC son 230 líneas, con 60 comentarios nuestros intercalados, en `src/mousegam.bas`. Desde ese texto se vuelven a sacar los mismos bytes.

## Quién hace qué

La portada, el menú, *Clay Shot* y *Mole Attack* están en BASIC. *Block Baster* no podía ir así de deprisa y es código máquina, salvo el letrero de arriba.

| En `src/ladrillos.asm` | |
|---|---|
| `pon_dibujos` 0xB000 | letras, colores y sprites, a la pantalla |
| `ladrillos` 0xC1D7 | *Block Baster* entero |
| `ladrillos_paso` 0xC27E | un paso de la bola |
| `ladrillos_techo_choca` 0xC3ED | el techo y su desvío al azar |
| `rompe_ladrillo` 0xC4AD | borra, suma y acelera |
| `pon_ladrillos` 0xC5B6 | dibuja la pantalla que toca |
| `mueve_la_barra` 0xC623 | lee el ratón |
| `espera` 0xC6A6 | contar hasta un número |

- El programa **no guarda los ladrillos en la memoria**: mira en la propia pantalla qué hay delante de la bola. El marcador, igual: suma uno a la cifra que ve escrita.
- El ritmo lo pone `espera`, que solo cuenta. En un ordenador más rápido, la bola iría más deprisa.
- El topo saliendo son textos: cada postura es una sola frase con las órdenes de bajar de renglón metidas dentro, y así el BASIC la pinta de una vez.

## La bola que falta

Las instrucciones dicen «BALLのかずは5こ», cinco bolas, y el BASIC escribe BALL 5. Pero **el juego da cuatro**: lo primero que hace es quitar una, y cuando llega a cero no la juega (0xC24D). Lo hemos comprobado dejándolas caer todas.

## No se puede salir

El programa se apropia de CTRL+STOP, las teclas de parar un BASIC, y no hace nada con ellas (línea 3290).

## Lo que hemos comprobado

- El disco sale igual, byte a byte, a partir del BASIC, el listado y lo demás del disco.
- Jugados los tres en nuestro emulador, con un ratón emulado: la portada, el menú y las partidas de esta web. **Sin tocar la memoria.** El piloto sí mira en ella y en la pantalla dónde está cada cosa.
- El piloto se ha pasado **las dieciséis pantallas de *Block Baster* sin perder una bola**, en 54 minutos de juego (`tools/partida.py`).
- No lo hemos probado con un MSX y un ratón de verdad, ni hemos escuchado los MP3.
