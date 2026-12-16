// examples/thumbnail.typ
// generates the typst universe preview thumbnail for bar-point v2
// compile with: typst compile --root . -f png --pages 1 --ppi 250 examples/thumbnail.typ examples/thumbnail.png

#import "../src/lib.typ": backgammon-board

#set page(
  width: auto,
  height: auto,
  margin: 0.45cm,
  fill: rgb("#f8fafc"),
)

#set text(font: "Source Code Pro", size: 9pt)

// all four boards include match scores and borne-off trays so their outer widths align identically
#grid(
  columns: 2,
  gutter: 0.45cm,
  // 1. default green theme with movement arrows (opening 6-3: 24/18 13/10)
  backgammon-board(
    id: "XGID=-b----E-C---eE---c-e----B-:0:0:1:63:0:0:0:5:8",
    borne-off: (bottom: 1, top: 0),
    moves: ((24, 18), (13, 10)),
    theme: "default-green",
    show-bg: false,
    scale: 0.72,
  ),
  // 2. tournament blue theme with match score, cube, and colour swap
  backgammon-board(
    id: "XGID=-a-B--E-B-a-dDB--b-bcb----:1:1:-1:63:2:1:0:5:8",
    borne-off: (bottom: 1, top: 0),
    moves: ((14, 9), (13, 10)),
    theme: "tournament-blue",
    swap-colours: true,
    scale: 0.72,
  ),
  // 3. royal plum theme showing bar entry
  backgammon-board(
    id: "XGID=-b----E-C---eE---c-e----B-:0:0:1:53:1:2:0:7:8",
    bar: (bottom: 1, top: 0),
    borne-off: (bottom: 1, top: 0),
    moves: ((25, 20), (13, 10)),
    theme: "royal-plum",
    scale: 0.72,
  ),
  // 4. print grayscale theme showing bearoff trays and cube ownership
  backgammon-board(
    checkers: (
      3, 2, 1, 0, 0, 0,
      0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0,
      0, 0, 0, -2, -2, -1,
    ),
    turn: 1,
    dice: (3, 1),
    cube: (value: 2, owner: 1),
    match: (score-bottom: 3, score-top: 4, length: 5, crawford: false),
    moves: ((3, 0), (1, 0)),
    theme: "print-grayscale",
    scale: 0.72,
  ),
)
