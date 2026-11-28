% For Christmas Celebration at Salesian Chinese School
% From: Greatest Christmas Carols 齊唱聖誕快樂歌 by 環星兒童合唱團
% Video: https://www.youtube.com/watch?v=PdNrG_mPjFk (0:00)
% Selected by Teresa Sin
% Typeset by Anthony Fok, 2026-11-28

% Tune: We Wish You a Merry Christmas

\version "2.24.0"
\pointAndClickOff

\include "../AMDG/jianpu10a-afok.ly"

\header {
  title = "聖誕快樂"
  subtitle = "Sing3daan3 Faai3lok6"
  subsubtitle = "Tune: We Wish You a Merry Christmas"
  tagline = ##f
}

\paper {
  #(set-paper-size "letter")
  myStaffSize = #23
  #(define fonts
     (make-pango-font-tree "C059, Noto Serif HK SemiBold"
                           "LilyPond Sans Serif"
                           "LilyPond Monospace"
                           (/ myStaffSize 20)))
  top-margin = 0.75\in
  bottom-margin = 1\in
  left-margin = 0.6\in
  right-margin = 0.6\in
  indent = 0
  markup-system-spacing.padding = #5
  ragged-last-bottom = ##f
}

global = {
  \key g \major
  \time 3/4
  %\autoBeamOff
}

melody = \transpose g ges { \relative c' {
  \global
  \set Timing.beamExceptions = #'()
  \set Timing.baseMoment = #(ly:make-moment 1/4)
  \set Timing.beatStructure = 1,1,1
  
  \partial 4
  d4 |
  g4 g8( a) g( fis) |
  e4 e e |
  a4 a8( b) a( g) |
  fis4 d
  \break
  d |
  b'4 b8( c) b( a) |
  g4 e d8 d |
  e4 a fis |
  g2
  \break
  d4 |
  
  g4 g g |
  fis2 fis4 |
  g4 fis e |
  d2
  \break
  a'4 |
  b4 a g |
  d'2 d,4 |
  e4 a fis |
  g2 \bar "|."
}}

jianpuMelody = {
  \omit Staff.TimeSignature \melody
}

bd = \once \override LyricText.self-alignment-X = #-0.72

verse = \lyricmode {
  齊 唱 聖 誕 快 \bd 樂， 願 天 天 都 快 \bd 樂；
  齊 祝 新 春 進 \bd 步， 人 人 健 康 愉 \bd 快！
  願 聖 誕 快 \bd 樂， 願 聖 誕 快 \bd 樂，
  祝 天 天 都 精 神 健 康 愉 \bd 快！
}

jyutping = \lyricmode {
  \override LyricText.self-alignment-X = #-0.3
  "cai4" "coeng3" "sing3" "daan3" "faai3" "lok6,"
  "jyun6" "tin1" "tin1" "dou1" "faai3" "lok6;"
  "cai4" "zuk1" "san1" "ceon1" "zeon3" "bou6,"
  "jan4" "jan4" "gin6" "hong1" "jyu4" "faai3!"
  "jyun6" "sing3" "daan3" "faai3" "lok6,"
  "jyun6" "sing3" "daan3" "faai3" "lok6,"
  "zuk1" "tin1" "tin1" "dou1" "zing1" "san4" "gin6" "hong1" "jyu4" "faai3!"
}

translation = \lyricmode {
  \override LyricText.self-alignment-X = #LEFT
  "Let's sing Merry Christmas,"4*6
  "wishing every day is happy;"4*6
  "Let's wish progress in the New Year,"4*6
  "everyone healthy and joyful!"4*6
  "Wishing a Merry Christmas,"4*6
  "wishing a Merry Christmas,"4*6
  "Wishing every day is energetic,"4*6
  "healthy, and joyful!"4*5
}

\score {
  <<
    \new JianpuStaff \with {
      \override VerticalAxisGroup.default-staff-staff-spacing =
      #'((basic-distance . 0)
         (minimum-distance . 0)
         (padding . 0.4))
      fontSize = #-2
      \override StaffSymbol.staff-space = #(magstep -1.7)
      %\override Flag.staff-space = #(magstep -2)
      %\override Flag.color = red
      %\flagStyleStacked
    }{
      \jianpuMusic { \jianpuMelody }
    }
    \new Staff {
      \clef treble
      \melody
    }
    \addlyrics {
      \override LyricText.font-size = #4
      \override LyricText.font-name = #"Noto Serif HK SemiBold"
      \verse
    }
    \addlyrics {
      \override LyricText.font-size = #0
      \jyutping
    }
    \new Lyrics {
      \override LyricText.font-size = #0
      \override LyricText.font-shape = #'italic
      \translation
    }
  >>
  \layout {
    \context {
      \Score
      % Force the "D.S." or "D.C." jump text above the staff
      \override JumpScript.direction = #UP
      % Force the "Fine" text above the staff
      \override FineScript.direction = #UP
      % Force section text (like Coda marks or labels) above the staff
      \override SectionLabel.direction = #UP
    }
  }
}

\score {
  <<
    \new Staff {
      \clef treble
      \melody
    }
    \addlyrics { \verse }
  >>
  \midi {
    \tempo 4 = 154
  }
}
