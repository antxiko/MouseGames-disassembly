# El sonido

No hay música. Son ocho ruidos del PSG, el chip de sonido de todos los MSX.

| | |
|---|---|
| Salen los platos | <audio controls src="../audio/lanzar.mp3"></audio> |
| El disparo | <audio controls src="../audio/disparo.mp3"></audio> |
| El martillazo | <audio controls src="../audio/martillo.mp3"></audio> |
| Un ladrillo | <audio controls src="../audio/ladrillo.mp3"></audio> |
| La barra | <audio controls src="../audio/barra.mp3"></audio> |
| Un bloque que no se rompe | <audio controls src="../audio/bloque.mp3"></audio> |
| El techo | <audio controls src="../audio/techo.mp3"></audio> |
| Una esquina | <audio controls src="../audio/esquina.mp3"></audio> |

Los tres primeros los hace el BASIC mandando catorce números al chip. Los otros son un solo pitido que se apaga solo, con distinto tono (`tono` 0xC589).

*Los hemos sintetizado a partir de esos números.*
