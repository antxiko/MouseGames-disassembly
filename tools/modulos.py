#!/usr/bin/env python3
"""El programa en codigo maquina del disco: MOUSEGAM.BIN, que el BASIC carga en 0xB000. Lo demas del juego es BASIC (tools/basico.py).

Uso:  modulos.py            traza y escribe work/dibujos_y_ladrillos.{bin,blocks,trace.json}
      modulos.py org TROZO  donde se ejecuta; titulo TROZO, la cabecera del listado"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import z80trace as Z  # noqa: E402

with open(os.path.join(RAIZ, "mousegames.dsk"), "rb") as _f:
    D = _f.read()
S = 512
W = lambda a: D[a] | D[a + 1] << 8  # noqa: E731
RAIZ_DIR = (W(14) + D[16] * W(22)) * S                                  # donde esta el directorio del disco
DATOS = RAIZ_DIR + W(17) * 32
GRUPO = D[13] * S


def ficheros():
    """{nombre: (donde empieza, bytes)}; en este disco cada uno va seguido, sin saltos"""
    o = {}
    for i in range(W(17)):
        e = D[RAIZ_DIR + 32 * i:RAIZ_DIR + 32 * i + 32]
        if e[0] not in (0, 0xE5):
            o[e[:8].decode().strip() + "." + e[8:11].decode().strip()] = (DATOS + ((e[26] | e[27] << 8) - 2) * GRUPO, int.from_bytes(e[28:32], "little"))
    return o


_a, _n = ficheros()["MOUSEGAM.BIN"]
# nombre: (donde empieza en el disco, cuanto ocupa, ORG, entradas): sin los siete bytes de cabecera de BSAVE
MOD = {"ladrillos": (_a + 7, _n - 7, 0xB000, (0xB000, 0xC1D7))}


def bytes_de(m):
    a, n, _, _ = MOD[m]
    return D[a:a + n]


def traza(m, extra=()):
    t = Z.Tracer(bytes_de(m), MOD[m][2], nocode=[], saltos={}, ajenos=set())
    t.trace(sorted(set(MOD[m][3]) | set(extra)))
    t.tablas = {}
    return t


def todo():
    return {m: traza(m) for m in MOD}


def main(argv):
    if argv[1:2] == ["org"]:
        print("%#x" % MOD[argv[2]][2])
        return
    if argv[1:2] == ["titulo"]:
        print("Mouse Games - MOUSEGAM.BIN: los dibujos y Block Baster (se ejecuta en %#x)" % MOD[argv[2]][2])
        return
    for m, t in todo().items():
        r = t.report()
        print("%-10s org %04X  codigo %5d (%4.1f %%)  instrucciones %5d  ciegos %d" % (m, MOD[m][2], r["code_bytes"], 100 * r["coverage"], r["instructions"], r["blind_jumps"]))
        pre = os.path.join(RAIZ, "work", m)
        with open(pre + ".bin", "wb") as f:
            f.write(bytes_de(m))
        bl = t.blocks()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind], params=[], externos=[[a, b] for a, b in t.externos], blocks=[[k, a, b] for k, a, b in bl]), f, indent=1)


if __name__ == "__main__":
    main(sys.argv)
