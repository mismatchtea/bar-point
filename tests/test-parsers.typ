// tests/test-parsers.typ
// unit tests to verify ogid and gnuid conversions into normalized xgid strings

#import "helpers.typ": check-case

= parser verification

== opengammon ogid

// 1. real game pair 1 (black on roll with 2-2, 5-pt match, score 2-1)
#check-case(
  1,
  "real game pair 1",
  "23ccccfhhhjjjjj:166667888ddddoo:N0N:22:W:R:2:1:5:3",
  "XGID=-b----E-C-A-dD---cad--AAa-:0:0:-1:22:2:1:0:5:8"
)

// 2. real game pair 2 (white on bar '0', black owns 2-cube 'b1n', black on roll 3-1)
#check-case(
  2,
  "real game pair 2",
  "0llmmnnnooooo:112233446669cdg:B1N:31:W:R:0:0:3:67",
  "XGID=-ECBB----a--aa--a--c-bbbbA:1:-1:-1:31:0:0:0:3:8"
)

// 3. real game pair 3 (black has 2 on bar 'pp', white owns 2-cube 'w1n', white on roll before dice '::b:c:')
#check-case(
  3,
  "real game pair 3",
  "33fijjjkkmmnnoo:224455667788gpp:W1N::B:C:0:0:7:30",
  "XGID=bBBB-BCA-aA------bbbbbBb--:1:1:1:00:0:0:0:7:8"
)

// 4. real game pair 4 (black on bar 'p', black owns 2-cube 'b1n', white on roll 1-6)
#check-case(
  4,
  "real game pair 4",
  "33cchhiijjkkmnn:446666668888llp:B1N:16:B:R:2:0:7:21",
  "XGID=a-BAbBBBB----B---d-f-bB---:1:-1:1:16:2:0:0:7:8"
)

// 5. real game pair 5 (white on bar '0', white owns 2-cube 'w1n', white on roll 2-1)
#check-case(
  5,
  "real game pair 5",
  "011223jjjkkllmm:44556677899deio:W1N:21:B:R:1:3:5:24",
  "XGID=-a-BBBCa---aa---babbbbABBA:1:1:1:21:1:3:0:5:8"
)

// 6. malformed ogid fields fall back safely without panicking
#check-case(
  6,
  "malformed ogid scores, cube exponent and match length fall back to 0",
  "ogid=:::::bad:abc:xyz",
  "XGID=--------------------------:0:0:1:00:0:0:0:0:8"
)

== gnu backgammon gnuid

// 7. standard opening position id only (defaults to centered 1-cube, turn 1, 00 dice, 0-0)
#check-case(
  7,
  "gnuid opening position only",
  "4HPwATDgc/ABMA",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:00:0:0:0:0:8"
)

// 8. gnuid with prefix stripped
#check-case(
  8,
  "gnuid with prefix",
  "GNUID=4HPwATDgc/ABMA",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:00:0:0:0:0:8"
)

// 9. official gnubg manual match id (9-pt match, mover leads 4-2, opponent holds 2-cube, roll 5-2)
#check-case(
  9,
  "gnuid manual match id example",
  "4HPwATDgc/ABMA:QYkqASAAIAAA",
  "XGID=-b----E-C---eE---c-e----B-:1:-1:1:52:4:2:0:9:8"
)

// 10. real gnubg money game match id (centered 1-cube, roll 1-3)
#check-case(
  10,
  "gnuid money game with 1-3 roll",
  "4HPwATDgc/ABMA:cIkMAAAAAAAA",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:13:0:0:0:0:8"
)

// 11. double offered state (bit 12 double flag set -> dice field becomes d0)
#check-case(
  11,
  "gnuid double offered state",
  "4HPwATDgc/ABMA:cBkAAAAAAAAA",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:D0:0:0:0:0:8"
)

// 12. truncated gnuid position id pads safely without slicing panic
#check-case(
  12,
  "truncated short gnuid pads safely to empty board",
  "GNUID=AAAA",
  "XGID=--------------------------:0:0:1:00:0:0:0:0:8"
)
