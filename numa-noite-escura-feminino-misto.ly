\version "2.26.0"

\header {
  title = "Numa Noite Escura"
  subtitle = "(В Темную Нічку)"
  subsubtitle = "cantiga natalina"
  poet = \markup \large \bold "Versão para coro feminino/misto"
  composer = "M.: Trad. ucraniana (autor desconhecido)"
  arranger = "Adapt.: Laércio de Sousa"
  copyright = "© 2023–2026 Laercio de Sousa. Publicado sob uma licença Creative Commons BY-SA 4.0."
  tagline = "Atualizado em 24/12/2026"
}

% Pauta levemente reduzida (padrão: 20) para a partitura caber em 4 páginas.
#(set-global-staff-size 19)

\paper {
  % Fonte do texto: EB Garamond (fornecida pelo devshell via TeX Live).
  property-defaults.fonts.serif = "EB Garamond"
}

global = {
  \key fis \minor
  \numericTimeSignature
}

% Estrutura métrica: cada compasso começa sobre uma sílaba tônica; as
% sílabas átonas do início de cada verso (anacruse) fecham o compasso anterior.
% O 7/8 não tem agrupamento padrão no LilyPond: colcheias em 2+2+3.
estrutura = {
  \tempo 4 = 60
  % introdução
  \time 3/4 s1*3/4
  \time 4/4 s1
  \time 3/4 s1*3/4
  s1*3/4

  % estrofe 1
  s1*3/4
  s1*3/4
  s1*3/4
  s1*3/4
  \time 4/4 s1
  \time 2,2,3 7/8 s8*7
  \time 4/4 s1
  \time 3/4 s1*3/4
  s1*3/4
  s1*3/4
  s1*3/4
  \time 4/4 s1
  \time 2,2,3 7/8 s8*7
  \time 4/4 s1

  % refrão
  s1
  s1
  s1
  s1
  s1
  s1
  s1
  \time 2/4 s1*2/4
  s1*2/4
  \time 3/4 s1*3/4

  % estrofe 2
  s1*3/4
  s1*3/4
  s1*3/4
  s1*3/4
  \time 4/4 s1
  s1
  s1
  \time 3/4 s1*3/4
  s1*3/4
  s1*3/4
  s1*3/4
  \time 4/4 s1
  \time 2,2,3 7/8 s8*7
  \time 4/4 s1

  % refrão
  s1
  s1
  s1
  s1
  s1
  s1
  s1
  \time 2/4 s1*2/4
  s1*2/4
  \time 3/4 s1*3/4

  % estrofe 3
  s1*3/4
  s1*3/4
  s1*3/4
  s1*3/4
  \time 4/4 s1
  \time 2,2,3 7/8 s8*7
  \time 4/4 s1
  \time 3/4 s1*3/4
  s1*3/4
  s1*3/4
  s1*3/4
  \time 4/4 s1
  s1
  s1

  % refrão
  s1
  s1
  s1
  s1
  s1
  s1
  s1
  s1

  % refrão final (modulação)
  s1
  s1
  s1
  s1
  s1
  s1
  s1
  s1
  s1
  \bar "|."
}

chordNames = \chordmode {
  \global
  % introdução
  fis2.:m |
  cis1:m |
  fis8*10:m s4 |

  % estrofe 1
  s2. |
  s2. |
  s2. |
  s2. |
  e1 |
  s8*7 |
  fis2.:m s4 |
  s2. |
  s2. |
  s2. |
  s2. |
  e1 |
  s8*7 |
  fis2.:m s4 |

  % refrão
  a1 |
  b2.:m s4 |
  a1 |
  e2. s4 |
  a1 |
  b2.:m s4 |
  a1 |
  e2 |
  fis1:m s4 |

  % estrofe 2
  s2. |
  s2. |
  s2. |
  s2. |
  e1 |
  s1 |
  fis2.:m s4 |
  s2. |
  s2. |
  s2. |
  s2. |
  e1 |
  s8*7 |
  fis2.:m s4 |

  % refrão
  a1 |
  b2.:m s4 |
  a1 |
  e2. s4 |
  a1 |
  b2.:m s4 |
  a1 |
  e2 |
  fis1:m s4 |

  % estrofe 3
  s2. |
  s2. |
  s2. |
  s2. |
  e1 |
  s8*7 |
  fis2.:m s4 |
  s2. |
  s2. |
  s2. |
  s2. |
  e1 |
  s1 |
  fis2.:m s4 |

  % refrão
  a1 |
  b2.:m s4 |
  a1 |
  e2. s4 |
  a1 |
  b2.:m s4 |
  a1 |
  e2. s4 |

  % refrão final (modulação)
  b1 |
  cis2.:m s4 |
  b1 |
  fis8*5 s4. |
  b1 |
  cis2.:m s4 |
  b1 |
  fis2 s2 |
  b1 |
}

melody = \relative c'' {
  \global
  % introdução
  r2. |
  r1 |
  r2. |
  r2 a8 b |

  % estrofe 1
  cis4 fis e8( fis) |
  cis4. r8 a8 b |
  cis4 fis e8( fis) |
  cis4 r8 cis8 \tuplet 3/2 { b16( cis b) } a8 |
  b4 b8 a8 gis4 gis |
  r8 gis8 a b a8 gis8 fis16( e) |
  fis2 r4 a8 b |
  cis4 fis e8( fis) |
  cis4. r8 a8( b) |
  cis4 fis e8( fis) |
  cis4 r8 cis8 \tuplet 3/2 { b16( cis b) } a8 |
  b4. a8 gis4 gis |
  r8 gis8 a b a8( gis8) fis16( e) |
  fis2 r4 a8 b |

  % refrão
  cis4 e8 e e4 e8 d16( cis) |
  d4. d4 r8 a8 b |
  cis4 e8 e e4.( \tuplet 3/2 { cis16 e cis) } |
  b2 r4 a8 b |
  cis4. e8 e4 e8 d16( cis) |
  d4. d4 r8 cis8( d) |
  e4. cis8 e4. cis8 |
  b2( |
  cis2) |
  r2 a8 b |

  % estrofe 2
  cis4 fis e8 fis |
  cis4. r8 a8 b |
  cis4 fis e8 fis |
  cis4 r8 cis8 \tuplet 3/2 { b16( cis b) } a8 |
  b8 b b a8 gis2 |
  r8 gis8 a b a8 gis gis fis16( e) |
  fis2 r4 a8 b |
  cis4 fis e8 fis |
  cis4. r8 a8 b |
  cis4 fis e8( fis) |
  cis4 r8 cis8 \tuplet 3/2 { b16( cis b) } a8 |
  b4 b8 a8 gis4 gis |
  r8 gis8 a b a8 gis8 fis16( e) |
  fis2 r4 a8 b |

  % refrão
  cis4 e8 e e4 e8 d16( cis) |
  d4. d4 r8 a8 b |
  cis4 e8 e e4.( \tuplet 3/2 { cis16 e cis) } |
  b2 r4 a8 b |
  cis4. e8 e4 e8 d16( cis) |
  d4. d4 r8 cis8( d) |
  e4. cis8 e4. cis8 |
  b2( |
  cis2) |
  r2 a8 b |

  % estrofe 3
  cis4 fis e8( fis) |
  cis4. r8 a8 b |
  cis4 fis e8( fis) |
  cis4 r8 cis8 \tuplet 3/2 { b16( cis b) } a8 |
  b4.( a8) gis2 |
  r8 gis8 a( b) a8 gis8 fis16( e) |
  fis2 r4 a8 b |
  cis4 fis e8 fis |
  cis4. r8 a8 b |
  cis4 fis e8 fis |
  cis4 r8 cis8 \tuplet 3/2 { b16( cis b) } a8 |
  b4.( a8) gis2 |
  r8 gis8 a b a8 gis gis fis16( e) |
  fis2 r4 a8 b |

  % refrão
  cis4 e8 e e4 e8 d16( cis) |
  d4. d4 r8 a8 b |
  cis4 e8 e e4.( \tuplet 3/2 { cis16 e cis) } |
  b2 r4 a8 b |
  cis4. e8 e4 e8 d16( cis) |
  d4. d4 r8 cis8( d) |
  e4. cis8 e4. cis8 |
  b2 r4 b8 cis |

  % refrão final (modulação)
  \key gis \minor
  dis4 fis8 fis fis4 fis8 e16( dis) |
  e4. e4 r8 b8 cis |
  dis4. fis8 fis4. \tuplet 3/2 { dis16( fis dis) } |
  cis2 r8 b8 b cis |
  dis4. fis8 fis4 fis8 e16( dis) |
  e4. e4 r8 dis8 e |
  fis4. dis8 fis4. dis8 |
  cis2( dis4 cis |
  b1)\fermata |
}

verseLeadSheet = \lyricmode {
  % Letra segue aqui.
  \set stanza = "1."
  Nu -- ma noi -- te~es -- cu -- ra
  lá no céu de Be -- lém,
  sur -- giu~u -- ma~es -- tre -- la bri -- lhan -- te,
  co -- brin -- do~a ter -- ra de __ luz.

  A mais pu -- ra Vir -- gem,
  a __ Noi -- va San -- ta,
  em u -- ma gru -- ta~hu -- mil -- de,
  um fi -- lho deu __ à __ luz.
  
  % refrão
  \set stanza = "R."
  Dor -- me, dor -- me~ó Je -- sus pe -- que -- ni -- no,
  dor -- me, mi -- nha~es -- tre -- li -- nha!
  Teu des -- ti -- no, ó  meu que -- ri -- do,
  eu __ can -- to pa -- ra ti. __

  \set stanza = "2."
  Com ter -- nu -- ra~e -- la~o bei -- jou,
  e em fai -- xas o~en -- vol -- veu,
  pa -- ra __ dor -- mir o co -- lo -- cou
  e~es -- te~a -- ca -- lan -- to co -- me -- çou:
  
  Meu Fi -- lhi -- nho, cres -- ce -- rás,
  um va -- rão tu se -- rás
  e pa -- ra~o mun -- do, um di -- a,
  meu be -- be -- zi -- nho, i -- rás.
  
  % refrão
  \set stanza = "R."
  Dor -- me, dor -- me~ó Je -- sus pe -- que -- ni -- no,
  dor -- me, mi -- nha~es -- tre -- li -- nha!
  Teu des -- ti -- no, ó  meu que -- ri -- do,
  eu __ can -- to pa -- ra ti. __

  \set stanza = "3."
  O a -- mor do Se -- nhor,
  a ver -- da -- de de Deus,
  e~a fé __ ao mun -- do,
  ao teu __ po -- vo, tra -- rás.
  
  A ver -- da -- de vi -- ve -- rá,
  do pe -- ca -- do li -- vra -- rá,
  mas no __ Cal -- vá -- rio
  meu be -- be -- zi -- nho mor -- re -- rá.
  
  % refrão
  \set stanza = "R."
  Dor -- me, dor -- me~ó Je -- sus pe -- que -- ni -- no,
  dor -- me, mi -- nha~es -- tre -- li -- nha!
  Teu des -- ti -- no, ó  meu que -- ri -- do,
  eu __ can -- to pa -- ra ti.
  
  Dor -- me, dor -- me~ó Je -- sus pe -- que -- ni -- no,
  dor -- me, dor -- me, mi -- nha flor!
  O mun -- do~in -- tei -- ro, com es -- pe -- ran -- ça,
  es -- tá~o -- lhan -- do pa -- ra ti. __
}

soprano = \relative c'' {
  \global
  % introdução
  fis2.(\p |
  e2 cis4 e4 |
  fis2.)~ |
  fis2.~ |

  % estrofe 1
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1 |

  % refrão
  e1 |
  fis1 |
  e1 |
  e1 |
  e1 |
  fis1 |
  e1 |
  e2 |
  fis2~ |
  fis2. |

  % estrofe 2
  fis2.\p~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e1 |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1 |

  % refrão
  e1 |
  fis1 |
  e1 |
  e1 |
  e1 |
  fis1 |
  e1 |
  e2 |
  fis2~ |
  fis2. |

  % estrofe 3
  fis2.\p~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e1 |
  fis1 |

  % refrão
  e1 |
  fis1 |
  e1 |
  e1 |
  e1 |
  fis1 |
  e1 |
  e1 |

  % refrão final (modulação)
  \key gis \minor fis1 |
  gis1 |
  fis1 |
  fis1 |
  fis1 |
  gis1 |
  fis1 |
  fis1 |
  fis1\fermata |
}

mezzoSoprano = \relative c'' {
  \global
  % introdução
  cis2. |
  cis2 cis2 |
  cis2.~ |
  cis2.~ |

  % estrofe 1
  cis2.~ |
  cis2.~ |
  cis2.~ |
  cis2. |
  b1~ |
  b2.. |
  cis1~ |
  cis2.~ |
  cis2.~ |
  cis2.~ |
  cis2. |
  b1~ |
  b2.. |
  cis1 |

  % refrão
  cis1 |
  d1 |
  cis1 |
  b1 |
  cis1 |
  d1 |
  cis1 |
  b2 |
  cis2~ |
  cis2. |

  % estrofe 2
  cis2.~ |
  cis2.~ |
  cis2.~ |
  cis2. |
  b1~ |
  b1 |
  cis1~ |
  cis2.~ |
  cis2.~ |
  cis2.~ |
  cis2. |
  b1~ |
  b2.. |
  cis1 |

  % refrão
  cis1 |
  d1 |
  cis1 |
  b1 |
  cis1 |
  d1 |
  cis1 |
  b2 |
  cis2~ |
  cis2. |

  % estrofe 3
  cis2.~ |
  cis2.~ |
  cis2.~ |
  cis2. |
  b1~ |
  b2.. |
  cis1~ |
  cis2.~ |
  cis2.~ |
  cis2.~ |
  cis2. |
  b1~ |
  b1 |
  cis1 |

  % refrão
  cis1 |
  d1 |
  cis1 |
  b1 |
  cis1 |
  d1 |
  cis1 |
  b1 |

  % refrão final (modulação)
  \key gis \minor dis1 |
  e1 |
  dis1 |
  cis1 |
  dis1 |
  e1 |
  dis1 |
  cis1 |
  dis1\fermata |
}

alto = \relative c'' {
  \global
  % introdução
  a2.( |
  gis2 gis2 |
  a2.)~ |
  a2.~ |

  % estrofe 1
  a2.~ |
  a2.~ |
  a2.~ |
  a2. |
  gis1~ |
  gis2.. |
  a1~ |
  a2.~ |
  a2.~ |
  a2.~ |
  a2. |
  gis1~ |
  gis2.. |
  a1 |

  % refrão
  a1 |
  b1 |
  a1 |
  gis1 |
  a1 |
  b1 |
  a1 |
  gis2 |
  a2~ |
  a2. |

  % estrofe 2
  a2.~ |
  a2.~ |
  a2.~ |
  a2. |
  gis1~ |
  gis1 |
  a1~ |
  a2.~ |
  a2.~ |
  a2.~ |
  a2. |
  gis1~ |
  gis2.. |
  a1 |

  % refrão
  a1 |
  b1 |
  a1 |
  gis1 |
  a1 |
  b1 |
  a1 |
  gis2 |
  a2~ |
  a2. |

  % estrofe 3
  a2.~ |
  a2.~ |
  a2.~ |
  a2. |
  gis1~ |
  gis2.. |
  a1~ |
  a2.~ |
  a2.~ |
  a2.~ |
  a2. |
  gis1~ |
  gis1 |
  a1 |

  % refrão
  a1 |
  b1 |
  a1 |
  gis1 |
  a1 |
  b1 |
  a1 |
  gis1 |

  % refrão final (modulação)
  \key gis \minor b1 |
  cis1 |
  b1 |
  ais1 |
  b1 |
  cis1 |
  b1 |
  ais1 |
  b1\fermata |
}

tenor = \relative c {
  \global
  % introdução
  fis2.(\p |
  e2 e2 |
  fis2.)~ |
  fis2.~ |

  % estrofe 1
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1 |

  % refrão
  a1 |
  b1 |
  a1 |
  e1 |
  a1 |
  b1 |
  a1 |
  e2 |
  fis2~ |
  fis2. |

  % estrofe 2
  fis2.\p~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e1 |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1 |

  % refrão
  a1 |
  b1 |
  a1 |
  e1 |
  a1 |
  b1 |
  a1 |
  e2 |
  fis2~ |
  fis2. |

  % estrofe 3
  fis2.\p~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e1 |
  fis1 |

  % refrão
  a1 |
  b1 |
  a1 |
  e1 |
  a1 |
  b1 |
  a1 |
  e1 |

  % refrão final (modulação)
  \key gis \minor b'1 |
  cis1 |
  b1 |
  fis1 |
  b1 |
  cis1 |
  b1 |
  fis1 |
  b1\fermata |
}

% Baixo: o da versão masculina, mas as notas que ficariam graves demais em
% ré menor (abaixo de fá2) sobem uma oitava, em uníssono com o tenor.
bass = \relative c {
  \global
  % introdução
  fis2.( |
  cis2 cis2 |
  fis2.)~ |
  fis2.~ |

  % estrofe 1
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1 |

  % refrão
  a,1 |
  b1 |
  a1 |
  e'1 |
  a,1 |
  b1 |
  a1 |
  e'2 |
  fis2~ |
  fis2. |

  % estrofe 2
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e1 |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1 |

  % refrão
  a,1 |
  b1 |
  a1 |
  e'1 |
  a,1 |
  b1 |
  a1 |
  e'2 |
  fis2~ |
  fis2. |

  % estrofe 3
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e2.. |
  fis1~ |
  fis2.~ |
  fis2.~ |
  fis2.~ |
  fis2. |
  e1~ |
  e1 |
  fis1 |

  % refrão
  a,1 |
  b1 |
  a1 |
  e'1 |
  a,1 |
  b1 |
  a1 |
  e'1 |

  % refrão final (modulação)
  \key gis \minor b1 |
  cis1 |
  b1 |
  fis'1 |
  b,1 |
  cis1 |
  b1 |
  fis'1 |
  b,1\fermata |
}
verseChoir = \lyricmode {
  % introdução e estrofe 1
  Uuh... _ _ _ _
  % refrão 1: "Aah..." no primeiro compasso, "Uuh..." no último
  Aah... _ _ _ _ _ _ _
  Uuh...
  % estrofe 2
  _ _ _ _ _
  % refrão 2
  Aah... _ _ _ _ _ _ _
  Uuh...
  % estrofe 3
  _ _ _ _ _
  % refrão 3 (segue direto para o refrão final, sem "Uuh...")
  Aah... _ _ _ _ _ _ _
  % refrão final (modulação): "Aah..." até o fim
  Aah...
}

% Timbres MIDI do coro, acompanhando as vocalizações da letra do coro:
% "Uuh..." -> voice oohs; "Aah..." -> choir aahs. Durações em colcheias,
% conforme a \estrutura (compassos de 3/4 = 6, 4/4 = 8, 7/8 = 7, 2/4 = 4).
timbresCoro = {
  % introdução e estrofe 1: "Uuh..."
  \set Staff.midiInstrument = "voice oohs"  s8*120
  % refrão 1: "Aah..." até o último compasso
  \set Staff.midiInstrument = "choir aahs"  s8*60
  % último compasso do refrão 1 e estrofe 2: "Uuh..."
  \set Staff.midiInstrument = "voice oohs"  s8*105
  % refrão 2: "Aah..."
  \set Staff.midiInstrument = "choir aahs"  s8*60
  % último compasso do refrão 2 e estrofe 3: "Uuh..."
  \set Staff.midiInstrument = "voice oohs"  s8*105
  % refrão 3 e refrão final: "Aah..." até o fim
  \set Staff.midiInstrument = "choir aahs"  s8*136
}

leadSheetPart = <<
  \new ChordNames \chordNames
  \new Staff \with {
    midiInstrument = "violin"
    instrumentName = "Solo"
    shortInstrumentName = "S."
  } <<
    \new Voice = "melodia" << \estrutura \melody >>
  >>
  \new Lyrics \lyricsto "melodia" \verseLeadSheet
>>

choirPart = \new ChoirStaff <<
  \new Staff \with {
    midiInstrument = "voice oohs"
    instrumentName = \markup \center-column { "Soprano" "Contralto" }
    shortInstrumentName = "S./C."
  } <<
    \clef treble
    \timbresCoro
    \new Voice = "soprano" { \voiceOne \soprano }
    \new Voice = "mezzo-soprano" { \voiceTwo \mezzoSoprano }
    \new Voice = "alto" { \voiceTwo \alto }
  >>
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "soprano" \verseChoir
  \new Staff \with {
    midiInstrument = "voice oohs"
    instrumentName = \markup \center-column { "Tenor" "Baixo" }
    shortInstrumentName = "T./B."
  } <<
    \clef bass
    \timbresCoro
    \new Voice = "tenor" { \voiceOne \tenor }
    % Nos uníssonos com o tenor, o LilyPond não funde semibreves: as
    % notas do baixo se sobrepõem às do tenor, sem deslocamento. Toda nota
    % pontuada do baixo é uníssono, então os pontos dele ficam ocultos
    % para não aparecerem duplicados.
    \new Voice = "bass" \with {
      \override NoteColumn.ignore-collision = ##t
      \hide Dots
    } { \voiceTwo \bass }
  >>
>>

\score {
  % Transposição: o original está em fá sustenido menor; esta versão é
  % transposta para ré menor. Para outro tom, troque "d" pela tônica
  % desejada. A melodia, o coro e as cifras são transpostos juntos.
  \transpose fis d
  <<
    \leadSheetPart
    \choirPart
  >>
  \layout { }
  \midi {
    % As cifras não geram som no MIDI.
    \context {
      \ChordNames
      \remove "Note_performer"
    }
  }
}
