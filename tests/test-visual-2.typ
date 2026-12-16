// tests/test-visual-2.typ
// visual verification suite using verified xgid strings from published backgammon sources

#import "../src/lib.typ": backgammon-board

#set page(margin: 1.5cm)
#set text(font: "Fira Sans", size: 9pt)

= bar-point v2 verified xgid visual suite

== 1. opening roll 6-3 (extreme gammon ctrl+shift+c / obsidian plugin docs)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:0:0:1:63:0:0:0:0:10",
  theme: "default-green",
  scale: 0.75,
)

#v(1em)

== 2. opening roll 6-5 in a 7-point match (xgid2anki cli example)
#backgammon-board(
  id: "XGID=-b----E-C---eE---c-e----B-:0:0:1:65:0:0:0:7:10",
  theme: "tournament-blue",
  scale: 0.75,
)

#pagebreak()

== 3. extreme gammon 2 manual p. 146 (3-pt match, bottom owns 2-cube, top to play 6-3)
#backgammon-board(
  id: "XGID=-a-B--E-B-a-dDB--b-bcb----:1:1:-1:63:0:0:0:3:8",
  theme: "woodland-brown",
  scale: 0.75,
)

#v(1em)

== 4. backgammon forums study position (7-pt match, before roll 00)
#backgammon-board(
  id: "XGID=---a--EbC---dE-A-c-e----A-:0:0:1:00:0:0:0:7:10",
  theme: "default-green",
  scale: 0.75,
)

#pagebreak()

== 5. early game 3-1 roll with 1 checker borne off per side (backgammon forums)
#backgammon-board(
  id: "XGID=b-------F---b-----ah----AA:1:1:1:31:0:0:0:0:10",
  theme: "tournament-blue",
  scale: 0.75,
)

#v(1em)

== 6. overflow stack test: 10 checkers on 24-pt ('j') and 8 on bar ('H') (backgammon forums)
#backgammon-board(
  id: "XGID=j-------F---b-----aa----AH:1:1:1:31:0:0:0:0:10",
  theme: "high-contrast-dark",
  scale: 0.75,
)

#pagebreak()

== 7. 7-point match trailing 0-2 with two checkers on the bar ('b') (xg study group)
#backgammon-board(
  id: "XGID=bAbB-BCAB---bB--bb-bcAA---:0:0:1:00:0:2:0:7:10",
  theme: "print-grayscale",
  scale: 0.75,
)

#v(1em)

== 8. cube action decision: top player offering double ('D') in money game (xg study group)
#backgammon-board(
  id: "XGID=-----bC-D---dD--a--bC-bbbA:0:0:-1:D:0:0:0:0:10",
  theme: "woodland-brown",
  scale: 0.75,
)

#pagebreak()

== 9. verified position #3 with movement arrows (14/9, 13/10) and stealth arrowheads
#backgammon-board(
  id: "XGID=-a-B--E-B-a-dDB--b-bcb----:1:1:-1:63:0:0:0:3:8",
  moves: ((14, 9), (13, 10)),
  arrow-mark: "stealth",
  theme: "default-green",
  scale: 0.75,
)

#v(1em)

== 10. verified position #7 with visual colour swap (`swap-colours: true`) and counter-clockwise layout
#backgammon-board(
  id: "XGID=bAbB-BCAB---bB--bb-bcAA---:0:0:1:00:0:2:0:7:10",
  swap-colours: true,
  clockwise: false,
  theme: "tournament-blue",
  show-bg: false,
  scale: 0.75,
)

#pagebreak()

== 11. full user-override test starting from example 3 xgid
#backgammon-board(
  id: "XGID=-a-B--E-B-a-dDB--b-bcb----:1:1:-1:63:0:0:0:3:8",
  checkers: (
    2, 2, 2, 1, 1, 2,
    0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0,
    -2, -2, -2, -2, -2, -1,
  ),
  bar: (bottom: 1, top: 1),
  borne-off: (bottom: 4, top: 3),
  pips: (bottom: 45, top: 52),
  turn: 1,
  dice: (2, 5),
  cube: (value: 4, owner: -1),
  match: (score-bottom: 2, score-top: 2, length: 5, crawford: true),
  moves: ((25, 20), (6, 4)),
  swap-colours: true,
  clockwise: false,
  theme: "tournament-blue",
  adjust-theme: (arrow: rgb("#ff6b6b")),
  arrow-mark: "stealth",
  scale: 0.75,
)

#v(1em)

== 12. background removed (`show-bg: false`) on default-green with auto label contrast
#backgammon-board(
  id: "XGID=-a-B--E-B-a-dDB--b-bcb----:1:1:-1:63:0:0:0:3:8",
  moves: ((14, 9), (13, 10)),
  theme: "default-green",
  show-bg: false,
  scale: 0.75,
)

#pagebreak()

== 13. background removed (`show-bg: false`) on high-contrast-dark with cube offer
#backgammon-board(
  id: "XGID=-----bC-D---dD--a--bC-bbbA:0:0:-1:D:0:0:0:0:10",
  theme: "high-contrast-dark",
  show-bg: false,
  scale: 0.75,
)

#v(1em)

== 14. background and border removed (`show-bg: false, show-border: false`) on woodland-brown
#backgammon-board(
  id: "XGID=b-------F---b-----ah----AA:1:1:1:31:0:0:0:0:10",
  theme: "woodland-brown",
  show-bg: false,
  show-border: false,
  scale: 0.75,
)
