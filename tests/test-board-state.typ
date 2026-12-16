// tests/test-board-state.typ
// unit tests for decode-xgid, apply-overrides, compute-borne-off, compute-pips, and _infer-mover

#import "helpers.typ": check-bool
#import "/src/board-state.typ": decode-xgid, apply-overrides, compute-borne-off, compute-pips
#import "/src/draw/arrows.typ": _infer-mover

= board state verification

== default and opening decoding

#{
  let s = decode-xgid("")
  let expected-pts = (
    -2, 0, 0, 0, 0, 5,
    0, 3, 0, 0, 0, -5,
    5, 0, 0, 0, -3, 0,
    -5, 0, 0, 0, 0, 2,
  )
  check-bool(1, "empty string -> standard opening checkers", s.checkers == expected-pts)
  check-bool(2, "empty string -> zero bar and zero borne-off", s.bar == (bottom: 0, top: 0) and s.borne-off == (bottom: 0, top: 0))
  check-bool(3, "empty string -> opening pip counts (167 vs 167)", s.pips == (bottom: 167, top: 167))
  check-bool(4, "empty string -> centered 1-cube and turn 1", s.cube.value == 1 and s.cube.exp == 0 and s.cube.owner == 0 and s.turn == 1)
  check-bool(5, "empty string -> empty dice and 0-0 money match", s.dice == () and s.match == (score-bottom: 0, score-top: 0, length: 0, crawford: false))
}

== mid-game, bearoff and cube offer decoding

#{
  // legal 15-checker midgame: bottom has 12 on board + 1 on bar ('A') = 2 borne off, top has 15 on board = 0 borne off
  let s = decode-xgid("XGID=-ECBB----a--aa--a--c-bbbbA:2:-1:-1:64:3:5:1:7:8")
  check-bool(6, "midgame bar counts decoded (bottom: 1, top: 0)", s.bar == (bottom: 1, top: 0))
  check-bool(7, "midgame borne-off counts decoded (bottom: 2, top: 0)", s.borne-off == (bottom: 2, top: 0))
  check-bool(8, "midgame pip counts computed (bottom: 50, top: 88)", s.pips == (bottom: 50, top: 88))
  check-bool(9, "midgame dice decoded as (6, 4) and turn -1", s.dice == (6, 4) and s.turn == -1)
  check-bool(10, "midgame cube decoded as value 4, owner -1", s.cube.value == 4 and s.cube.exp == 2 and s.cube.owner == -1 and not s.cube.offered)
  check-bool(11, "midgame match decoded as 3-5 of 7, crawford true", s.match == (score-bottom: 3, score-top: 5, length: 7, crawford: true))
}

#{
  // bearoff: bottom has 5 left (pts 1 and 2 -> 'C', 'B'), top has 3 left (pts 21 and 22 -> 'a', 'b')
  let s = decode-xgid("XGID=-CB------------------ab---:0:0:1:53:0:0:0:0:8")
  check-bool(12, "bearoff counts computed automatically (bottom: 10, top: 12)", s.borne-off == (bottom: 10, top: 12))
  check-bool(13, "bearoff pip counts computed (bottom: 7, top: 10)", s.pips == (bottom: 7, top: 10))
}

#{
  // bottom owns 2-cube (1:1) and offers redouble to 4 ('D0') -> top (turn = -1) is deciding
  let s = decode-xgid("XGID=-b----E-C---eE---c-e----B-:1:1:-1:D0:0:0:0:0:8")
  check-bool(14, "redouble offered by bottom (offered: true, offered-by: 1, turn: -1, dice: ())", s.cube.offered and s.cube.offered-by == 1 and s.turn == -1 and s.dice == ())
}

#{
  // top owns 4-cube (2:-1) and offers redouble to 8 ('D0') -> bottom (turn = 1) is deciding
  let s = decode-xgid("XGID=-b----E-C---eE---c-e----B-:2:-1:1:D0:0:0:0:0:8")
  check-bool(15, "redouble offered by top (offered: true, offered-by: -1, turn: 1, dice: ())", s.cube.offered and s.cube.offered-by == -1 and s.turn == 1 and s.dice == ())
}

#{
  // single-character 'D' cube offer format from newer eXtreme Gammon builds
  let s = decode-xgid("XGID=-----bC-D---dD--a--bC-bbbA:0:0:-1:D:0:0:0:0:10")
  check-bool(16, "single-letter 'D' cube offer decoded cleanly", s.cube.offered and s.cube.offered-by == 1 and s.turn == -1 and s.dice == ())
}

#{
  // malformed dice and non-numeric or short xgid fields safely fall back instead of panicking
  let s1 = decode-xgid("XGID=-b----E-C---eE---c-e----B-:bad:oops:xyz:79:a:b:c:d:e")
  let s2 = decode-xgid("XGID=-b----E:0:0:1:XX:0:0:0:0:8")
  check-bool(17, "malformed xgid fields and out-of-range dice fall back cleanly", s1.dice == () and s1.cube.value == 1 and s1.turn == 1 and s2.dice == ())
}

== user overrides

#{
  let base = decode-xgid("")
  let custom-pts = (
    0, 0, 0, 0, 0, 3,
    0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0,
    -2, 0, 0, 0, 0, 0,
  )
  let updated = apply-overrides(
    base,
    checkers: custom-pts,
    bar: (bottom: 1),
    dice: (6, 6),
    cube: (value: 8, owner: 1),
    match: (score-bottom: 4, length: 5),
  )
  check-bool(18, "override checkers and partial bar merges cleanly", updated.bar == (bottom: 1, top: 0) and updated.checkers == custom-pts)
  check-bool(19, "override recalculates borne-off (bottom: 11, top: 13)", updated.borne-off == (bottom: 11, top: 13), detail: repr(updated.borne-off))
  check-bool(20, "override recalculates pips (bottom: 43, top: 12)", updated.pips == (bottom: 43, top: 12), detail: repr(updated.pips))
  check-bool(21, "override cube value syncs exponent (value: 8 -> exp: 3)", updated.cube.value == 8 and updated.cube.exp == 3 and updated.cube.owner == 1)
  check-bool(22, "override partial match keeps unoverridden fields", updated.match == (score-bottom: 4, score-top: 0, length: 5, crawford: false))
}

#{
  // explicit borne-off and pips overrides take precedence over auto-calculation
  let base = decode-xgid("")
  let updated = apply-overrides(base, borne-off: (bottom: 2), pips: (top: 919))
  check-bool(23, "explicit borne-off and pips overrides preserved", updated.borne-off == (bottom: 2, top: 0) and updated.pips == (bottom: 167, top: 919))
}

#{
  // cube override edge cases: clearing offered state, inferring offered-by, and value: 1
  let offered-base = decode-xgid("XGID=-b----E-C---eE---c-e----B-:1:1:-1:D0:0:0:0:0:8")
  let cleared = apply-overrides(offered-base, cube: (value: 4, owner: 1))
  check-bool(24, "overriding cube on offered xgid clears offered state", not cleared.cube.offered and cleared.cube.offered-by == 0 and cleared.cube.value == 4 and cleared.cube.owner == 1)

  let base = decode-xgid("")
  let forced-offer = apply-overrides(base, turn: -1, cube: (offered: true))
  check-bool(25, "overriding cube with offered: true infers offered-by from turn", forced-offer.cube.offered and forced-offer.cube.offered-by == 1)

  let reset-one = apply-overrides(cleared, cube: (value: 1, owner: 0))
  check-bool(26, "overriding cube with value: 1 sets exp to 0", reset-one.cube.value == 1 and reset-one.cube.exp == 0)
}

== arrow mover inference

#{
  let opening = decode-xgid("").checkers
  check-bool(27, "bottom point infers bottom mover (1)", _infer-mover(6, opening, -1) == 1)
  check-bool(28, "top point infers top mover (-1)", _infer-mover(1, opening, 1) == -1)
  check-bool(29, "bar indices 25 and 0 infer bottom (1) and top (-1)", _infer-mover(25, opening, -1) == 1 and _infer-mover(0, opening, 1) == -1)
  check-bool(30, "empty point falls back to turn", _infer-mover(3, opening, -1) == -1)
}
