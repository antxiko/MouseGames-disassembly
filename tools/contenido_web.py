#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Mouse Games'
EDITOR = 'Gappa & Ari'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/MouseGames-disassembly'
SHA1 = '4d0f933e1a5be725abea8598a007df095151d7c0'
TAM = 7322
CODIGO = 1326
DATOS = 5996
RUTINAS = 45
INSTRUCCIONES = 609
COMENTARIOS = 330


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Mouse Games</em> es un juego de Gappa & Ari de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Mouse Games</em> is a 1988 Gappa & Ari game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Mouse Games (MSX2) - desensamblado comentado',
        'claim': 'Tres juegos para estrenar el rat&oacute;n del MSX: tiro al plato, topos y romper ladrillos. Todo cabe en '
                 '<b>230 l&iacute;neas de BASIC y un kilobyte y pico de c&oacute;digo m&aacute;quina</b>, y aqu&iacute; '
                 'est&aacute; explicado entero, con <b>las diecis&eacute;is pantallas</b> de ladrillos y <b>la bola que promete '
                 'y no te da</b>.',
        'ficha': ['<b>Gappa &amp; Ari</b>',
                  '<b>1988</b>',
                  '<b>Un disquete</b>',
                  '<b>MSX2 con rat&oacute;n</b>',
                  'Volcado <b>4d0f933e...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer el disco</b> o de <b>jugarlo '
                 'con el rat&oacute;n</b> en un emulador nuestro.'},
 'en': {'titulo': 'Mouse Games (MSX2) - commented disassembly',
        'claim': "Three games to try out the MSX's mouse: clay shooting, moles and brick breaking. It all fits in <b>230 lines "
                 'of BASIC and a little over a kilobyte of machine code</b>, explained here in full, with the <b>sixteen brick '
                 'screens</b> and <b>the ball it promises and never gives you</b>.',
        'ficha': ['<b>Gappa &amp; Ari</b>',
                  '<b>1988</b>',
                  '<b>One disk</b>',
                  '<b>MSX2 with a mouse</b>',
                  'Dump <b>4d0f933e...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the disk</b> '
                 'or <b>playing it with the mouse</b> on an emulator of ours.'}}

PAGINAS = [[('THE-THREE-GAMES.html',
   'LOS-TRES-JUEGOS.html',
   'The three games',
   'Los tres juegos',
   'how each one is played, and the sixteen screens',
   'c&oacute;mo se juega a cada uno, y las diecis&eacute;is pantallas')],
 [('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'the eight noises', 'los ocho ruidos')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the mouse, the BASIC, the missing ball and the checks',
   'el rat&oacute;n, el BASIC, la bola que falta y las comprobaciones')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
