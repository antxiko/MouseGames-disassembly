# Under the hood

## Rebuilding the disk

The disk isn't distributed. With your own in the project's root (737,280 bytes):

| File | sha1 |
|---|---|
| `mousegames.dsk` | `4d0f933e1a5be725abea8598a007df095151d7c0` |

    make              # the listing, the BASIC, the disk put together byte by byte, and the checks
    make test         # the tests (those for the game need gcc and a Japanese MSX2's ROMs)
    make web          # the pages, with Jekyll

The file that starts by itself, `AUTOEXEC.BAS`, is from the year 2000: whoever prepared the dump added it. There is another copy without it, with the same game.

| `MOUSEGAM.BIN`, the machine code | |
|---|---|
| Bytes | 7,322 |
| Code | 1,326 |
| Named data | 5,996 |
| Instructions | 609 |
| Commented | 330 (54.2%) |
| ... written by hand | 104 |
| ... automatic | 173 |

The BASIC is 230 lines, with 60 comments of ours in between, in `src/mousegam.bas`. The same bytes come back out of that text.

## Who does what

The title, the menu, *Clay Shot* and *Mole Attack* are in BASIC. *Block Baster* couldn't go that fast and is machine code, except for the line at the top.

| In `src/ladrillos.asm` | |
|---|---|
| `pon_dibujos` 0xB000 | letters, colours and sprites, to the screen |
| `ladrillos` 0xC1D7 | the whole of *Block Baster* |
| `ladrillos_paso` 0xC27E | one step of the ball |
| `ladrillos_techo_choca` 0xC3ED | the ceiling and its random shift |
| `rompe_ladrillo` 0xC4AD | erases, adds up and speeds up |
| `pon_ladrillos` 0xC5B6 | draws the current screen |
| `mueve_la_barra` 0xC623 | reads the mouse |
| `espera` 0xC6A6 | counts up to a number |

- The program **doesn't keep the bricks in memory**: it looks at the screen itself to see what is in front of the ball. The score is the same: it adds one to the digit it sees written there.
- The pace is set by `espera`, which just counts. On a faster computer the ball would go faster.
- The mole coming out is text: each pose is a single string with the orders to go down a line inside it, so the BASIC paints it in one go.

## The missing ball

The instructions say 「BALLのかずは5こ」, five balls, and the BASIC writes BALL 5. But **the game gives you four**: the first thing it does is take one away, and when it gets to zero it doesn't play it (0xC24D). We checked by letting them all drop.

## No way out

The program takes over CTRL+STOP, the keys that stop a BASIC program, and does nothing with them (line 3290).

## What we have checked

- The disk comes out identical, byte for byte, from the BASIC, the listing and the rest of the disk.
- All three played on our emulator, with an emulated mouse: the title, the menu and the games on this web. **Without touching the memory.** The autopilot does look at it, and at the screen, to see where things are.
- The autopilot got through **all sixteen screens of *Block Baster* without losing a ball**, in 54 minutes of play (`tools/partida.py`).
- We haven't tried it with a real MSX and mouse, or listened to the MP3s.
