# Mouse Games - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Mouse Games** (Gappa & Ari, 1988) for the MSX, one MSX2 disk.

- **100 %** of the binary explained: 1,326 bytes of code and 5,996 of named data; not one byte unassigned.
- **54.2 %** of the instructions commented, 45 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The three games, with Block Baster's sixteen screens: [THE THREE GAMES](docs/THE-THREE-GAMES.md).
- The BASIC, commented: `src/mousegam.bas`. The machine code: `src/ladrillos.asm`.

The site: <https://antxiko.github.io/MouseGames-disassembly/>
(in Spanish: <https://antxiko.github.io/MouseGames-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `mousegames.dsk` (sha1 `4d0f933e...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
