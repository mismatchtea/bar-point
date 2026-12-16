// tests/test-xgid.typ
// unit tests to verify direct xgid normalization, empty fallbacks, and edge cases

#import "helpers.typ": check-case

= xgid normalization and fallback verification

// 1. empty string defaults to standard opening position
#check-case(
  1,
  "empty string -> standard opening position",
  "",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:00:0:0:0:0:8"
)

// 2. whitespace-only string defaults to standard opening position
#check-case(
  2,
  "whitespace-only string -> standard opening position",
  "   ",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:00:0:0:0:0:8"
)

// 3. bare 'XGID=' prefix with no body defaults to standard opening position
#check-case(
  3,
  "bare xgid= prefix -> standard opening position",
  "XGID=",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:00:0:0:0:0:8"
)

// 4. full standard xgid passes through unchanged
#check-case(
  4,
  "full standard xgid passthrough",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:31:0:0:0:0:8",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:31:0:0:0:0:8"
)

// 5. missing xgid= prefix and lowercase prefix both normalize properly
#check-case(
  5,
  "bare 26-char board without xgid= prefix",
  "-b----E-C---eE---c-e----B-:1:-1:1:64:2:3:0:7:8",
  "XGID=-b----E-C---eE---c-e----B-:1:-1:1:64:2:3:0:7:8"
)

#check-case(
  6,
  "lowercase xgid= prefix normalized to uppercase",
  "xgid=-b----E-C---eE---c-e----B-:2:1:-1:52:4:1:1:5:8",
  "XGID=-b----E-C---eE---c-e----B-:2:1:-1:52:4:1:1:5:8"
)

// 7. truncated xgid strings fill missing trailing fields with defaults
#check-case(
  7,
  "board-only xgid fills all 9 trailing defaults",
  "XGID=-b----E-C---eE---c-e----B-",
  "XGID=-b----E-C---eE---c-e----B-:0:0:1:00:0:0:0:0:8"
)

#check-case(
  8,
  "partial xgid with cube and turn only",
  "XGID=-b----E-C---eE---c-e----B-:1:1:-1",
  "XGID=-b----E-C---eE---c-e----B-:1:1:-1:00:0:0:0:0:8"
)

// 9. cube offer codes (d0 = double offered)
#check-case(
  9,
  "double offered (d0)",
  "XGID=-b----E-C---eE---c-e----B-:1:1:-1:D0:1:2:0:5:8",
  "XGID=-b----E-C---eE---c-e----B-:1:1:-1:D0:1:2:0:5:8"
)

// 10. bearoff positions (fewer than 15 checkers per side on board)
#check-case(
  10,
  "late bearoff position (bottom has 5 left, top has 3 left)",
  "XGID=-CB------------------ab---:0:0:1:53:0:0:0:0:8",
  "XGID=-CB------------------ab---:0:0:1:53:0:0:0:0:8"
)

// 11. custom max-cube value preserved (e.g. 64-cube = 2^6)
#check-case(
  11,
  "custom max-cube exponent preserved",
  "XGID=-b----E-C---eE---c-e----B-:3:1:1:11:0:0:0:0:6",
  "XGID=-b----E-C---eE---c-e----B-:3:1:1:11:0:0:0:0:6"
)
