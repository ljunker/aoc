# Advent-of-Code-Helfer
# Erwartet das Session-Cookie in der Umgebungsvariable AOC_SESSION

# Holt den Input eines Tages als String
# ? Jahr Tag
Input ← (
  $"GET /_/day/_/input HTTP/1.0\r\nHost: adventofcode.com\r\nCookie: session=_\r\nUser-Agent: uiua-aoc (deine@mail.de)\r\n\r\n" ⊙⊙(&var "AOC_SESSION")
  &tlsc "adventofcode.com:443"
  ⟜˜&w
  ⊙&cl ⊸(&rs ∞)
  ⍤"AoC-Request fehlgeschlagen – Session-Cookie prüfen" ⊸(≍"200" ↙3 ↘9)
  ↘⊸(+4⊢⊚⌕"\r\n\r\n")
)

# Schreibt den Input nach input.txt – aber nur, wenn die Datei noch nicht existiert
# ? Jahr Tag
Save ← ⨬(&fwa "input.txt" Input|◌◌) &fe "input.txt"
