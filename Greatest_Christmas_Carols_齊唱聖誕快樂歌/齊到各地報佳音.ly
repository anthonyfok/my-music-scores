% For Christmas Celebration at Salesian Chinese School
% From: Greatest Christmas Carols 齊唱聖誕快樂歌 by 環星兒童合唱團
% Video: https://www.youtube.com/watch?v=PdNrG_mPjFk (18:58)
% Selected by Teresa Sin
% Typeset by Anthony Fok, 2026-11-28

% Tune: Hark! The Herald Angels Sing

\version "2.24.0"
\pointAndClickOff

\include "../AMDG/jianpu10a-afok.ly"

\header {
  title = "齊到各地報佳音"
  subtitle = "Cai4 dou3 Gok3dei6 Bou3 Gaai1jam1"
  subsubtitle = "Tune: Hark! The Herald Angels Sing"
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
  bottom-margin = 0.75\in
  left-margin = 0.6\in
  right-margin = 0.6\in
  indent = 0
  markup-system-spacing.padding = #3
  ragged-last-bottom = ##f
}

global = {
  \key es \major
  \time 4/4
  \autoBeamOff
}

melody = \relative c' {
  \global
  bes4 es es4. d8 | es4 g g( f) |
  bes4 bes bes4. as8 | g4 f g2 |

  bes,4 es es4. d8 | es4 g g( f) |
  bes4 f f4. es8 | d4 c bes2 |

  bes'4 bes bes es, | as4 g g( f) |
  bes4 bes bes es, | as4 g g( f) |

  c'4 c c bes | as4 g as2 |
  f4 g8 as bes4. es,8 | es4 f g2 |
  c4 c c bes | as4 g as2 |
  f4 g8 as bes4. es,8 | es4 f es2 |
  \bar "|."
}

jianpuMelody = {
  \omit Staff.TimeSignature \melody
}


bd = \once \override LyricText.self-alignment-X = #-0.72

verse = \lyricmode {
  %齊 到 各 地 報 佳 \bd 音， 家 家 今 宵 沾 聖 \bd 恩；
  齊 到 各 地 報 佳 \bd 音， 家 家 今 晚 沾 聖 \bd 恩；
  齊 到 各 地 唱 福 \bd 音， 詩 歌 響 遍 上 行 \bd 雲。
  祝 君 一 年 也 順 \bd 利， 祝 君 一 年 也 幸 \bd 運，
  歌 聲 清 澈 襯 樂 \bd 韻， 齊 共 慶 祝 聖 誕 歡 \bd 欣；
  祝 君 一 生 快 樂 \bd 過， 行 善 好 施 你 有 福 \bd 蔭。
}

jyutping = \lyricmode {
  \override LyricText.self-alignment-X = #-0.3
  "cai4" "dou3" "gok3" "dei6" "bou3" "gaai1" "jam1"
  %"gaa1" "gaa1" "gam1" "siu1" "zim1" "sing3" "jan1"
  "gaa1" "gaa1" "gam1" "maan2" "zim1" "sing3" "jan1"
  "cai4" "dou3" "gok3" "dei6" "coeng3" "fuk1" "jam1"
  "si1" "go1" "hoeng2" "pin3" "soeng5" "hang4" "wan4"
  "zuk1" "gwan1" "jat1" "nin4" "jaa5" "seon6" "lei6"
  "zuk1" "gwan1" "jat1" "nin4" "jaa5" "hang6" "wan6"
  "go1" "sing1" "cing1" "cit3" "can3" "ngok6" "wan5"
  "cai4" "gung6" "hing3" "zuk1" "sing3" "daan3" "fun1" "jan1"
  "zuk1" "gwan1" "jat1" "sang1" "faai3" "lok6" "gwo3"
  "hang4" "sin6" "hou3" "si1" "nei5" "jau5" "fuk1" "jam3"
}

translation = \lyricmode {
  \override LyricText.self-alignment-X = #-0.96
  "Come to all places, proclaim good news,"4*8
  "Every home tonight shares in holy grace:"4*8
  "Come to all places, sing the gospel,"4*8
  "Hymns resound up through the passing clouds."4*8
  "Wish you a smooth and prosperous year,"4*8
  "Wish you good fortune all year long,"4*8
  "Clear singing blends with musical rhyme,"4*8
  "Together celebrating Christmas joy;"4*8
  "Wish you a lifetime of happiness,"4*8
  \override LyricText.self-alignment-X = #-0.9
  "Do good and give generously, and you will be blessed."4*8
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
      \override LyricText.font-size = #-0.6
      \jyutping
    }
    \new Lyrics {
      \override LyricText.font-size = #-1.8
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
    \tempo 4 = 139
  }
}
