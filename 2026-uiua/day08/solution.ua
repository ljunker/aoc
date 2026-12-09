AoC ~ "../lib/aoc.ua"
AoC.Save 2026 8
Input ← ↘¯ 1 &fras "input.txt"
Example ← (
  $ Seed: abcde
  $ Password start: 60
  $ Password length: 8
)
Step ← ˜⊂⇌↙⊸(⊙↘)⟜(-1)
┌─╴test
  ⍤"Step kaputt" ≍ "abcdea" Step 1 "abcde"
  ⍤"Step kaputt" ≍ "abcdeacb" Step 2 "abcdea"
  ⍤"Step kaputt" ≍ "abcdeacbedc" Step 3 "abcdeacb"
└─╴
Parse ← ⊙∩⋕°$"Seed: _\nPassword start: _\nPassword length: _"

Next     ← +1 ⟜Step
Extend   ← ∩◌⍢(⊙Next|<⊙⧻⊙◌) ⊙1
Password ← ↙⊃(⋅∘|↘⊙⋅∘-1)
# Password 60 8 Extend +60 +8 ¯1 "abcde"
Solve₁ ← Password ⊃(⋅⊙∘|˜Extend⊙(+-₁)) Parse
# Solve₁ Example
# Solve₁ Input
Len ← +⊙(÷2×⟜(+1))
# Len 5 11
StepOf ← ⌈÷2-1√+1×8+1-

Back ← -⊃(-⊙⋅∘|-2×2⋅∘) ⊃(˜Len-1|⊙⋅∘) ⊃(StepOf|⊙∘)
┌─╴test
  ⍤"Back kaputt" ≍ [0 1 4 20] [Back 5 5 Back 5 7 Back 5 8 Back 5 60]
└─╴

Trace ← ◌⍢(⟜Back|≥)
# ⊏ (≡Trace ¤5 (+59 ⇡8)) "abcde"
Solve₂ ← ⊏⊃(≡Trace⊃(¤⧻|+⊙⇡ +-1 1e14 ⋅⊙∘)|∘) Parse
Solve₂ Input
