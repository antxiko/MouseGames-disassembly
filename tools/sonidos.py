#!/usr/bin/env python3
"""Los ruidos: no hay musica. Los del BASIC son catorce numeros, uno por registro del chip de sonido; los de Block Baster, un pitido que se apaga solo
(`tono`, C589). Se le dan a tools/fmsynth.c, que los sintetiza.

Uso: sonidos.py CARPETA"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from maquina import CUADRO, GCC  # noqa: E402

SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = {False: (1.43, 0.90), True: (0.75, 0.90)}


def pitido(bc):
    return [bc & 255, bc >> 8, 0, 0, 0, 0, 0, 0xBE, 16, 0, 0, 0, 15, 0]


RUIDOS = {"disparo": [0, 0, 0, 0, 0, 0, 10, 55, 16, 0, 0, 239, 90, 9], "lanzar": [0, 0, 0, 0, 0, 0, 20, 55, 16, 0, 0, 23, 6, 9], "martillo": [0, 0, 27, 15, 0, 0, 18, 53, 16, 16, 16, 23, 8, 9],
          "ladrillo": pitido(200), "barra": pitido(380), "bloque": pitido(400), "techo": pitido(110), "esquina": pitido(300)}


def sintetiza(ev, cuadros, fm):
    import numpy as np
    ent, sal = (os.path.join(RAIZ, "work", "fm_%s_%d.bin" % (q, os.getpid())) for q in ("ev", "sal"))
    with open(ent, "wb") as f:
        for c, r, v in ev:
            if r < 0x100 and r > 13:
                continue
            f.write(struct.pack("<IBBBB", c // 72, r >> 8, r & 0xFF, v, 0))
    gp, gf = GANANCIA[fm]
    subprocess.check_call([EXE, ent, sal, str(int(cuadros * CUADRO / 72))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    x = np.fromfile(sal, dtype=np.int16).astype(float)
    os.remove(ent), os.remove(sal)
    return x


def mp3(x, ruta, kb):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x)) if len(x) else 0
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(kb), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())
    return os.path.getsize(ruta), pico


def compila():
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))


def main(carpeta):
    compila()
    os.makedirs(carpeta, exist_ok=True)
    for n, r in RUIDOS.items():
        s = 256 * (r[11] | r[12] << 8) / 1789772.5                      # lo que tarda en apagarse
        ev = [(0, k, v) for k, v in enumerate(r)] + ([(int(0.25 * 3579545), k, v) for k, v in enumerate(r)] if n == "lanzar" else [])
        x = sintetiza(ev, int((s + (0.4 if n == "lanzar" else 0.15)) * 60), False)
        print("%s: %.2f s, pico %d" % (n, s, mp3(x, os.path.join(carpeta, n + ".mp3"), 64)[1]))


if __name__ == "__main__":
    main(sys.argv[1])
