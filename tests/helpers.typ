// tests/helpers.typ
// shared test assertion helpers for rendering pass and fail results

#import "/src/parsers.typ": to-xgid

// compare actual vs expected string from to-xgid and render result
#let check-case(num, name, input, expected) = {
  let actual = to-xgid(input)
  if actual == expected [
    #text(fill: rgb("#16a34a"), weight: "bold")[pass (#num):] #name \
    `in:  ` #raw(input) \
    `out: ` #raw(actual) \
    #v(0.5em)
  ] else [
    #text(fill: rgb("#dc2626"), weight: "bold")[FAIL (#num):] #name (len got #actual.len() vs exp #expected.len()) \
    `in:  ` #raw(input) \
    `got: ` #raw(actual) \
    `exp: ` #raw(expected) \
    #v(0.5em)
  ]
}

// evaluate a boolean condition and render result
#let check-bool(num, name, cond, detail: "") = {
  if cond [
    #text(fill: rgb("#16a34a"), weight: "bold")[pass (#num):] #name \
    #v(0.4em)
  ] else [
    #text(fill: rgb("#dc2626"), weight: "bold")[FAIL (#num):] #name #if detail != "" [ — #detail ] \
    #v(0.4em)
  ]
}
