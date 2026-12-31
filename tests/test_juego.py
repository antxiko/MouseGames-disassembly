"""Lo que cuenta la web, ejecutado en nuestro emulador, con raton. Hacen falta gcc y las ROM de un MSX2 japones (tools/maquina.py)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as P  # noqa: E402


class BlockBaster(unittest.TestCase):
    def test_da_cuatro_bolas(self):
        m, v = P.Partida(2), []
        m.raton(100, 0)
        for _ in range(3000):
            m.corre(4)
            b = m.lee(P.BOLAS)
            if b not in v[-1:]:
                v.append(b)
            if b == 0:
                break
        self.assertEqual(v, [4, 3, 2, 1, 0])

    def test_el_techo_la_acelera(self):
        m = P.Partida(2)
        antes = []
        for _ in range(60000):
            m.barra()
            m.corre(2)
            antes.append(m.w(P.ESPERA))
            if antes[-1] < 200:
                break
        self.assertEqual(antes[0], 0x4D8)
        self.assertGreater(antes[-2], 200)
        self.assertLessEqual(antes[-1], 0x5A)


if __name__ == "__main__":
    unittest.main()
