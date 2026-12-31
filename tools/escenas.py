#!/usr/bin/env python3
"""Las escenas de la web, jugadas con el raton por un piloto, y las dieciseis pantallas de Block Baster, dibujadas con los datos del disco.
Uso: escenas.py [portada clay topo ladrillos pantallas]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos as M  # noqa: E402
from partida import Partida  # noqa: E402

SAL = "work/web/img"
HX = (2, 2, 8, 8, 8, 14, 14, 20, 20, 20, 26, 26)
HY = (6, 14, 2, 10, 18, 6, 14, 2, 10, 18, 6, 14)
COLOR = [(0, 0, 0), (0, 0, 0), (36, 219, 36), (109, 255, 109), (36, 36, 255), (73, 109, 255), (182, 36, 36), (73, 219, 255), (255, 36, 36), (255, 109, 109), (219, 219, 36), (219, 219, 146), (36, 146, 36), (219, 73, 182), (182, 182, 182), (255, 255, 255)]


def foto(m):
    return m.foto().convert("RGB").crop((0, 0, 256, 212))


def gif(f, n, ms, ultima=1000):
    o, d = [], []
    for x in f:
        x = x.quantize(32, dither=0).convert("RGB")
        if o and x.tobytes() == o[-1].tobytes():
            d[-1] += ms
        else:
            o.append(x)
            d.append(ms)
    d[-1] += ultima
    o[0].save("%s/%s.gif" % (SAL, n), save_all=True, append_images=o[1:], duration=d, loop=0, optimize=False)
    print(n, len(o), os.path.getsize("%s/%s.gif" % (SAL, n)) // 1024, "KB", flush=True)


def portada():
    foto(Partida()).save(SAL + "/portada.png")


def clay(n=420):
    m, f = Partida(0), []
    m.corre(240)
    for i in range(n):
        (y0, x0), (y1, x1), (ym, xm) = m.sprite(0), m.sprite(1), m.sprite(2)
        b = [(y, x) for y, x in ((y0, x0), (y1, x1)) if y < 100]
        if b:
            y, x = b[0]
            m.raton(x - 5 - xm, y - 7 - ym, izq=i % 5 == 4, der=i % 10 == 9)
        else:
            m.raton()
        m.corre(6)
        f.append(foto(m))
    gif(f, "clay_shot", 100)


def topos(m):
    """en que agujeros asoma uno, y cuanto"""
    o = []
    for k, (x, y) in enumerate(zip(HX, HY)):
        c = [m.vram[0x1800 + 32 * (y + j) + x + i] for j in range(5) for i in range(4)]
        n = sum(0xA0 <= v < 0xB4 for v in c)
        if n:
            o.append((n, k))
    return o


def topo(n=360):
    m, f = Partida(1), []
    m.corre(1300)
    for i in range(n):
        b = topos(m)
        ya, xa = m.sprite(0)
        if b:
            k = max(b)[1]
            m.raton(HX[k] * 8 + 12 - xa, HY[k] * 8 + 16 - ya - 1, izq=True)
        else:
            m.raton()
        m.corre(6)
        f.append(foto(m))
    gif(f, "mole_attack", 100)


def ladrillos():
    m, f = Partida(2), []
    m.corre(200)
    for i in range(2400):
        m.barra()
        m.corre(2)
        if i % 5 == 0 and i < 1100:
            f.append(foto(m))
    gif(f, "block_baster", 167)


def pantallas():
    """las dieciseis, de lo que hay en el disco"""
    from PIL import Image
    b = M.bytes_de("ladrillos")

    def casilla(im, c, x, y):
        for j in range(8):
            v, q = b[0x57 + 8 * c + j], b[0x857 + 8 * c + j]
            for i in range(8):
                im.putpixel((x + i, y + j), COLOR[q >> 4 if v >> (7 - i) & 1 else q & 15] if (q >> 4 if v >> (7 - i) & 1 else q & 15) else (0, 0, 0))
    h = Image.new("RGB", (4 * 236 - 4, 4 * 76), (0, 0, 0))
    for n in range(16):
        im = Image.new("RGB", (232, 64))
        p = b[0x16CC + 84 * n:0x16CC + 84 * n + 84]
        for y in range(8):
            for x in range(29):
                casilla(im, 0x70, 8 * x, 8 * y)
        for r in range(6):
            for c in range(14):
                v = p[14 * r + c]
                if v:
                    a = 0xBC if v == 2 else 0x6A + 2 * (r % 3 if r % 3 != 0 or True else 0)
                    if v == 1:
                        a = {6: 0x6E, 5: 0x6C, 4: 0x6A, 3: 0x6E, 2: 0x6C, 1: 0x6A}[6 - r]
                    casilla(im, a, 8 + 16 * c - 4, 8 + 8 * r)
                    casilla(im, a + 1, 16 + 16 * c - 4, 8 + 8 * r)
        h.paste(im, (n % 4 * 236, n // 4 * 76))
    h.save(SAL + "/pantallas.png")


if __name__ == "__main__":
    for q in sys.argv[1:] or ["portada", "clay", "topo", "ladrillos", "pantallas"]:
        globals()[q]()
