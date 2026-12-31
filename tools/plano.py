#!/usr/bin/env python3
"""Que hay en cada tramo del disco: src/datos.txt, sin dejar un byte ni pisarse. Con --escribe lo hace; sin nada, lo comprueba."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos as M  # noqa: E402

QUE = {"MOUSEGAM.BAS": ("basic", "src/mousegam.bas"), "AUTOEXEC.BAS": ("basic", "src/autoexec.bas"), "MOUSEGAM.BIN": ("programa", "src/ladrillos.asm, se ejecuta en B000")}


def tramos():
    f, r = 512 * M.D[22], []
    r = [(0, 512, "sistema", "el arranque del disco"), (512, f, "sistema", "que grupos ocupa cada fichero"), (512 + f, f, "sistema", "la copia de lo mismo"),
         (M.RAIZ_DIR, M.DATOS - M.RAIZ_DIR, "sistema", "el directorio")]
    for n, (a, t) in M.ficheros().items():
        c, q = QUE[n]
        if n.endswith("BIN"):
            r += [(a, 7, "cabecera", "BSAVE: donde se carga")]
            a, t = a + 7, t - 7
        r.append((a, t, c, q))
    r.sort()
    o, p = [], 0
    for a, t, c, q in r + [(len(M.D), 0, "", "")]:
        while p < a:
            z = min(a, (p // 512 + 1) * 512)
            k = ("relleno", "%02X" % M.D[p]) if len(set(M.D[p:z])) == 1 else ("restos", "de algo anterior: nada lo lee")
            if o and o[-1][2:] == k:
                o[-1] = (o[-1][0], o[-1][1] + z - p) + k
            else:
                o.append((p, z - p) + k)
            p = z
        if t:
            o.append((a, t, c, q))
            p = a + t
    return o


def main(argv=()):
    mal, r = 0, tramos()
    lin = ["%03X+%03X %7d  %-8s  %s" % (a // 512, a % 512, n, c, q) for a, n, c, q in r]
    p = os.path.join(M.RAIZ, "src", "datos.txt")
    if "--escribe" in argv:
        with open(p, "w", encoding="utf-8", newline="\n") as f:
            f.write("# sector+byte, bytes, que clase de cosa y que es. Lo hace y lo comprueba tools/plano.py\n" + "\n".join(lin) + "\n")
    with open(p, encoding="utf-8") as f:
        mal += f.read().splitlines()[1:] != lin
    fin = 0
    for a, n, _, _ in r:
        mal += a != fin
        fin = a + n
    mal += fin != len(M.D)
    print("el disco: %d tramos; %s" % (len(r), "ni un byte sin decir que es" if not mal else "%d fallos" % mal))
    return mal


if __name__ == "__main__":
    sys.exit(1 if main(sys.argv[1:]) else 0)
