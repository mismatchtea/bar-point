// tests/test-theme-helpers.typ
// unit tests for invert-checker-colours and resolve-theme

#import "helpers.typ": check-bool
#import "/src/themes.typ": themes
#import "/src/theme-helpers.typ": invert-checker-colours, resolve-theme

= theme helpers verification

== invert-checker-colours

#{
  let green = themes.at("default-green")
  let swapped = invert-checker-colours(green)

  check-bool(
    1,
    "invert-checker-colours exchanges light and dark checker fills",
    swapped.light-checker == green.dark-checker and swapped.dark-checker == green.light-checker,
  )
  check-bool(
    2,
    "invert-checker-colours exchanges light and dark checker borders",
    swapped.light-border == green.dark-border and swapped.dark-border == green.light-border,
  )
  check-bool(
    3,
    "invert-checker-colours leaves non-checker colours untouched",
    swapped.bg == green.bg and swapped.dark-point == green.dark-point and swapped.light-point == green.light-point and swapped.arrow == green.arrow,
  )
  check-bool(
    4,
    "calling invert-checker-colours twice restores original palette",
    invert-checker-colours(swapped) == green,
  )
}

== resolve-theme defaults and named themes

#{
  let names = ("default-green", "tournament-blue", "woodland-brown", "high-contrast-dark", "print-grayscale", "royal-plum", "crimson-velvet")
  let required-keys = (
    "bg", "dark-point", "light-point", "text", "bar", "border",
    "light-checker", "light-border", "dark-checker", "dark-border",
    "cube-bg", "cube-text", "cube-stroke", "arrow", "font",
    "point-label-font", "point-label-size", "point-label-colour",
    "match-score-font", "match-score-size", "match-score-colour",
  )
  let all-valid = true
  for name in names {
    let p = themes.at(name)
    for k in required-keys {
      if not (k in p) { all-valid = false }
    }
  }
  check-bool(
    5,
    "all 7 built-in themes contain every required palette key",
    all-valid,
  )

  let default-res = resolve-theme()
  check-bool(
    6,
    "resolve-theme() defaults to default-green",
    default-res == themes.at("default-green"),
  )

  let blue-res = resolve-theme(theme: "tournament-blue")
  check-bool(
    7,
    "resolve-theme loads named theme tournament-blue",
    blue-res == themes.at("tournament-blue"),
  )

  let gray-res = resolve-theme(theme: "print-grayscale")
  check-bool(
    8,
    "print-grayscale text and label colours use crisp #222222 dark grey",
    gray-res.text == rgb("#222222") and gray-res.point-label-colour == rgb("#222222") and gray-res.match-score-colour == rgb("#222222"),
  )
}

== custom dictionaries, adjust-theme, font and font-colour overrides

#{
  // partial custom theme dictionary inherits missing keys from default-green
  let custom = resolve-theme(theme: (bg: rgb("#000000"), arrow: rgb("#00ff00")))
  check-bool(
    9,
    "partial custom theme dictionary merges over default-green",
    custom.bg == rgb("#000000") and custom.arrow == rgb("#00ff00") and custom.dark-point == themes.at("default-green").dark-point,
  )

  // adjust-theme overrides specific typography and point colours
  let adjusted = resolve-theme(
    theme: "woodland-brown",
    adjust-theme: (
      point-label-size: 10pt,
      point-label-colour: rgb("#ffffff"),
      match-score-size: 14pt,
    ),
  )
  check-bool(
    10,
    "adjust-theme overrides point-label and match-score properties",
    adjusted.point-label-size == 10pt and adjusted.point-label-colour == rgb("#ffffff") and adjusted.match-score-size == 14pt,
  )

  // global font parameter updates font, point-label-font and match-score-font
  let with-font = resolve-theme(theme: "default-green", font: "Inter")
  check-bool(
    11,
    "font parameter cascades to point-label-font and match-score-font",
    with-font.font == "Inter" and with-font.point-label-font == "Inter" and with-font.match-score-font == "Inter",
  )

  // explicit font inside adjust-theme takes precedence over global font cascade
  let explicit-label-font = resolve-theme(
    theme: "default-green",
    font: "Inter",
    adjust-theme: (point-label-font: "JetBrains Mono"),
  )
  check-bool(
    12,
    "adjust-theme point-label-font overrides global font cascade",
    explicit-label-font.font == "Inter" and explicit-label-font.point-label-font == "JetBrains Mono" and explicit-label-font.match-score-font == "Inter",
  )

  // global font-colour parameter updates text, point-label-colour and match-score-colour
  let with-font-col = resolve-theme(theme: "default-green", font-colour: rgb("#ffd166"))
  check-bool(
    13,
    "font-colour cascades to text, point-label-colour and match-score-colour",
    with-font-col.text == rgb("#ffd166") and with-font-col.point-label-colour == rgb("#ffd166") and with-font-col.match-score-colour == rgb("#ffd166"),
  )

  // explicit colour inside adjust-theme takes precedence over global font-colour cascade
  let explicit-label-col = resolve-theme(
    theme: "default-green",
    font-colour: rgb("#ffd166"),
    adjust-theme: (point-label-colour: rgb("#ffffff")),
  )
  check-bool(
    14,
    "adjust-theme point-label-colour overrides global font-colour cascade",
    explicit-label-col.text == rgb("#ffd166") and explicit-label-col.point-label-colour == rgb("#ffffff") and explicit-label-col.match-score-colour == rgb("#ffd166"),
  )
}

== combined adjust-theme and swap-colours

#{
  let combo = resolve-theme(
    theme: "high-contrast-dark",
    adjust-theme: (light-checker: rgb("#ff0000")),
    swap-colours: true,
  )
  check-bool(
    15,
    "swap-colours runs after adjust-theme so custom light-checker moves to dark-checker",
    combo.dark-checker == rgb("#ff0000") and combo.light-checker == themes.at("high-contrast-dark").dark-checker,
  )
}

== show-bg: false outer label contrast fallback

#{
  let no-bg-blue = resolve-theme(theme: "tournament-blue", show-bg: false)
  check-bool(
    16,
    "show-bg: false sets point-label-colour and match-score-colour to #222222 while keeping bar text light",
    no-bg-blue.point-label-colour == rgb("#222222") and no-bg-blue.match-score-colour == rgb("#222222") and no-bg-blue.text == themes.at("tournament-blue").text,
  )

  let no-bg-override = resolve-theme(
    theme: "tournament-blue",
    show-bg: false,
    adjust-theme: (point-label-colour: rgb("#ffffff"), match-score-colour: rgb("#ffd166")),
  )
  check-bool(
    17,
    "explicit adjust-theme label and score colours still win when show-bg is false",
    no-bg-override.point-label-colour == rgb("#ffffff") and no-bg-override.match-score-colour == rgb("#ffd166"),
  )
}
