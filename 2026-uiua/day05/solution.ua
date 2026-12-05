Example ← "[9] [*9] [/2] [1->9] [oct] [bksp]"
Input   ← &fras "input.txt"

Buttons ← ⊜(□↘¯1↘1)⊸≠@ 
# Buttons Example

Bksp   ← ⌊÷ 10
Mul    ← ×
Div    ← ⌊÷
Append ← +⊙(×10)
┌─╴test
  ⍤"Append kaputt" ≍ 9 Append 9 0
  ⍤"Append kaputt" ≍ 99 Append 9 9
  ⍤"Mul kaputt" ≍ 1353 Mul 11 123
  ⍤"Div kaputt" ≍ 16 Div 7 118
  ⍤"Bksp kaputt" ≍ 2 Bksp 26
  ⍤"Bksp kaputt" ≍ 0 Bksp 2
└─╴

Swap    ← +⊙×⊃(⊙-|=)
Replace ← ⍜(°⋕)(Swap ⊙(+@0) ⊙⊙(+@0))
# Replace Number A B
┌─╴test
  ⍤"Replace kaputt" ≍ 808 Replace 101 1 8
  ⍤"Replace kaputt" ≍ 8 Replace 0 0 8
  ⍤"Replace kaputt" ≍ 123 Replace 123 5 7
└─╴

Oct ← ⋕⊂@0+@0⇌⊥8
┌─╴test
  ⍤"Oct kaputt" ≍ 173 Oct 123
  ⍤"Oct kaputt" ≍ 11 Oct 9
  ⍤"Oct kaputt" ≍ 255 Oct 173
  ⍤"Oct kaputt" ≍ 0 Oct 0
└─╴

Press ← ⍣(
  Mul⋕ °$"*_"
| Div⋕°$"/_"
| Bksp °$"bksp"
| Replace ⊃(⋅⋅∘|⋕|⋅⋕) °$"_->_"
| Append ⋕°$"_"
| Oct °$"oct"
)
┌─╴test
  ⍤"Press kaputt" ≍ 9 Press "9" 0      # → 9
  ⍤"Press kaputt" ≍ 81 Press "*9" 9    # → 81
  ⍤"Press kaputt" ≍ 4 Press "/2" 9     # → 4
  ⍤"Press kaputt" ≍ 89 Press "1->9" 81 # → 89
  ⍤"Press kaputt" ≍ 11 Press "oct" 9   # → 11
  ⍤"Press kaputt" ≍ 2 Press "bksp" 26  # → 2
└─╴

# Round Buttons Example [0]
Round  ← ◴♭⊂⊞(⊸Press) ⊃(⋅∘|∘)
Round₂ ← ▽⊸≤9999⍆◴♭⊂⊞(⊸Press) ⊃(⋅∘|∘)
# ⍥(Round) 3 [0] Buttons Example
Solve ← /+⍥(Round) 3 [0]
# Solve Buttons Input
Solve₂ ← /+ ⍥(Round₂) ∞ [0]
Solve₂ Buttons Input
