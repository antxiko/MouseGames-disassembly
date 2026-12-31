#!/usr/bin/env python3
"""Rehace el disquete: el BASIC, desde src/*.bas; el codigo maquina, del listado reensamblado; y lo demas (el sistema del disco y lo vacio:
src/datos.txt), del original. Tiene que dar el mismo sha256."""
import hashlib
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basico as B  # noqa: E402
import modulos as M  # noqa: E402

SHA = "cc1b3dfb77f63bba66ba082a073df30993d36645abc086483cc74b43860a60ea"


def main():
    d, n = bytearray(M.D), 0
    for m, (a, t, _, _) in M.MOD.items():
        with open(os.path.join(M.RAIZ, "work", m + ".out.bin"), "rb") as f:
            b = f.read()
        assert len(b) == t, m
        d[a:a + t] = b
        n += t
    for p in B.PROG:
        a, t = M.ficheros()[p + ".BAS"]
        b = B.a_bytes(B.fuente(p))
        d[a:a + t] = b
        n += len(b)
    h = hashlib.sha256(d).hexdigest()
    with open(os.path.join(M.RAIZ, "work", "rehecho.dsk"), "wb") as f:
        f.write(d)
    print("el disco: %d bytes de los listados, el resto del original: %s" % (n, "IGUAL" if h == SHA else "DISTINTO " + h))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
