# The sound

There is no music. Just eight noises from the PSG, the sound chip every MSX has.

| | |
|---|---|
| The clays fly out | <audio controls src="audio/lanzar.mp3"></audio> |
| The shot | <audio controls src="audio/disparo.mp3"></audio> |
| The hammer | <audio controls src="audio/martillo.mp3"></audio> |
| A brick | <audio controls src="audio/ladrillo.mp3"></audio> |
| The bat | <audio controls src="audio/barra.mp3"></audio> |
| A block that won't break | <audio controls src="audio/bloque.mp3"></audio> |
| The ceiling | <audio controls src="audio/techo.mp3"></audio> |
| A corner | <audio controls src="audio/esquina.mp3"></audio> |

The first three are made by the BASIC sending fourteen numbers to the chip. The others are a single beep that dies away by itself, at different pitches (`tono` 0xC589).

*We synthesised them from those numbers.*
