#!/usr/bin/env python3
"""Llevar el juego: el raton lo mueve el guion, y en los tres juegos hay un piloto que mira en la pantalla o en la memoria donde esta cada cosa."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

BOLA_X, BOLA_Y, BARRA_X, PANTALLA, QUEDAN, BOLAS, ESPERA = 0xCC16, 0xCC18, 0xCC1A, 0xCC12, 0xCC10, 0xCC0E, 0xCC0C


class Partida(Maquina):
    def __init__(self, juego=None, **k):
        super().__init__(1, **k)
        self.corre(1300)
        self.raton()
        if juego is None:
            return
        self.clic(80)
        for _ in range(5 * juego):
            self.raton(0, 5)
            self.corre(12)
        self.clic(150)
        self.clic(60)

    def clic(self, luego=20, der=False):
        self.raton(izq=not der, der=der)
        self.corre(14)
        self.raton()
        self.corre(luego)

    def sprite(self, n):
        """(Y, X) en la tabla de sprites"""
        return self.vram[0x1B00 + 4 * n], self.vram[0x1B01 + 4 * n]

    def barra(self):
        """la barra, debajo de la bola; y sube y baja, que si no, la bola puede dar vueltas siempre por el mismo sitio"""
        d = self.lee(BOLA_X) - 14 - self.lee(BARRA_X)
        self.pasos = getattr(self, "pasos", 0) + 1
        self.raton(max(-9, min(9, d)), 0 if self.lee(BOLA_Y) > 120 else (self.pasos * 7919 >> 5) % 5 - 2)


if __name__ == "__main__":
    for j in range(3):
        m = Partida(j)
        m.corre(400)
        m.foto().save("work/p%d.png" % j)
