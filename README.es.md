# Mouse Games - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Mouse Games** (Gappa & Ari, 1988) para MSX, un disquete de MSX2.

- **100 %** del binario explicado: 1.326 bytes de código y 5.996 de datos con nombre; ni un byte sin asignar.
- **54,2 %** de las instrucciones comentadas, 45 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los tres juegos, con las dieciséis pantallas de Block Baster: [LOS TRES JUEGOS](docs/es/LOS-TRES-JUEGOS.md).
- El BASIC, comentado: `src/mousegam.bas`. El código máquina: `src/ladrillos.asm`.

La web: <https://antxiko.github.io/MouseGames-disassembly/es/>
(en inglés: <https://antxiko.github.io/MouseGames-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `mousegames.dsk` (sha1 `4d0f933e...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
