"""Lo que dicen los listados y la web, comprobado contra el disco. Sin numpy ni PIL ni emulador."""
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basico as B  # noqa: E402
import modulos as M  # noqa: E402
import plano as PL  # noqa: E402

with open(os.path.join(RAIZ, "src", "ladrillos.asm"), encoding="utf-8") as _f:
    ASM = _f.read()


class LosListados(unittest.TestCase):
    def test_los_bytes_de_datos_son_los_del_disco(self):
        b, org, n = M.bytes_de("ladrillos"), 0xB000, 0
        for tipo, vals, a in re.findall(r"(?m)^\tdef([bw]) ([^;]+?)\s*; ([0-9a-f]{4})", ASM):
            x = b"".join(int(v[:-1], 16).to_bytes(1 if tipo == "b" else 2, "little") for v in vals.split(","))
            a = int(a, 16) - org
            self.assertEqual(x, b[a:a + len(x)], hex(a + org))
            n += 1
        self.assertGreater(n, 300)

    def test_al_menos_el_40_por_ciento(self):
        i = re.findall(r"(?m)^\t(?!def|org)([^;]+);([0-9a-f]{4})(.*)$", ASM)
        self.assertGreaterEqual(sum(";" in x[2] for x in i) / len(i), 0.40)

    def test_el_basic_vuelve_a_dar_sus_bytes(self):
        for n in B.PROG:
            self.assertEqual(B.a_bytes(B.fuente(n)), B.disco(n), n)


class ElDisco(unittest.TestCase):
    def test_ni_un_byte_sin_explicar(self):
        self.assertEqual(PL.main(), 0)

    def test_no_nombra_a_compile(self):
        self.assertNotIn(b"COMPILE", M.D.upper())
        self.assertIn(b"(C)1988 GAPPA & ARI", M.D)

    def test_las_dieciseis_pantallas(self):
        b = M.bytes_de("ladrillos")
        for n in range(16):
            p = b[0x16CC + 84 * n:0x16CC + 84 * n + 84]
            self.assertTrue(set(p) <= {0, 1, 2} and 1 in p, n)
        self.assertEqual(b[0x16CC:0x16CC + 84 * 16].count(1), 797)

    def test_prometen_cinco(self):
        t = dict(B.a_texto(B.disco("MOUSEGAM"))[0])
        self.assertIn("5こ", t[3230])
        self.assertIn("BALL 5", t[2370])
        self.assertEqual(t[3290], "STOP ON:RETURN")


if __name__ == "__main__":
    unittest.main()
