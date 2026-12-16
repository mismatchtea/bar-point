// tests/test-visual.typ
// visual verification showcase for bar-point v2

#import "../src/lib.typ": backgammon-board

#set page(margin: 1.5cm)
#set text(font: "Fira Sans", size: 9pt)

= bar-point v2 visual verification

== 1. default opening board (clockwise, default-green, xgid opening 3-2)
#backgammon-board(scale: 0.75)

#v(1em)

== 2. visual colour swap (`swap-colours: true` — pure colour flip, same game logic)
#backgammon-board(
  swap-colours: true,
  scale: 0.75,
)

#pagebreak()

== 3. opengammon ogid input (white on bar, black owns 2-cube, 3-1 roll, 3-pt match)
#backgammon-board(
  id: "0llmmnnnooooo:112233446669cdg:B1N:31:W:R:0:0:3:67",
  theme: "tournament-blue",
  scale: 0.75,
   match: (crawford: true),
  show-score: true,
  
)

#v(1em)

== 4. gnu backgammon gnuid input (9-pt match, 4-2 score, opponent owns 2-cube, 5-2 roll)
#backgammon-board(
  id: "4HPwATDgc/ABMA:QYkqASAAIAAA",
  theme: "woodland-brown",
  scale: 0.75,
)

#pagebreak()

== 5. one-off overrides with 6x4 quadrant array, bearoff trays, and movement arrows
#backgammon-board(
  checkers: (
    3, 2, 1, 0, 0, 0,
    0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0,
    0, 0, 0, -2, -2, -1,
  ),
  turn: 1,
  dice: (3, 1),
  cube: (value: 4, owner: 1),
  match: (score-bottom: 4, score-top: 2, length: 5, crawford: true),
  moves: ((3, 0), (1, 0)),
  theme: "high-contrast-dark",
  scale: 0.75,
)

#v(1em)

== 6. print-grayscale theme with double offered (`d0`)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:1:1:-1:D0:1:2:0:5:8",
  theme: "print-grayscale",
  scale: 0.75,
)

#pagebreak()

== 7. bottom player entering two checkers from the bar (25 -> 22, 25 -> 20)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:0:0:1:53:0:0:0:0:8",
  bar: (bottom: 2, top: 0),
  moves: ((25, 22), (25, 20)),
  theme: "default-green",
  scale: 0.75,
  show-bg: false
)

#v(1em)

== 8. top player entering from the bar (0 -> 4) and moving (13 -> 8)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:0:0:-1:54:0:0:0:0:8",
  bar: (bottom: 0, top: 1),
  moves: ((0, 4), (13, 8)),
  theme: "tournament-blue",
  scale: 0.75,
)

#pagebreak()

== 9. double-6: moving 4 checkers from a 5-checker stack (13 -> 7 x4)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:0:0:1:66:0:0:0:0:8",
  dice: (6, 6),
  moves: ((13, 7), (13, 7), (13, 7), (13, 7)),
  theme: "default-green",
  scale: 0.75,
)

#v(1em)

== 10. double-6: top player splitting 4 checkers from a 5-checker stack (12 -> 18 x2, 12 -> 24 x2)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:0:0:-1:66:0:0:0:0:8",
  dice: (6, 6),
  moves: ((12, 18), (12, 18), (12, 24), (12, 24)),
  theme: "woodland-brown",
  scale: 0.75,
)

#pagebreak()

== 11. counter-clockwise orientation (`clockwise: false`) with trays, match score, and arrows
#backgammon-board(
  checkers: (
    3, 2, 1, 0, 0, 0,
    0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0,
    0, 0, 0, -2, -2, -1,
  ),
  turn: 1,
  dice: (3, 1),
  cube: (value: 2, owner: 1),
  match: (score-bottom: 3, score-top: 2, length: 5, crawford: false),
  moves: ((3, 0), (1, 0)),
  clockwise: false,
  theme: "royal-plum",
  scale: 0.75,
)

#v(1em)

== 12. print-grayscale without background (`show-bg: false`)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:0:0:1:43:0:0:0:5:8",
  moves: ((13, 9), (13, 10)),
  theme: "print-grayscale",
  show-bg: false,
  scale: 0.75,
)

#backgammon-board(
  id: "XGID=-b------C---eE---a-b-a--BC:0:0:-1:43:0:0:0:0:8",
  scale: 0.75,
)

