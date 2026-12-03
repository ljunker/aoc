Numbers ← [1721 979 366 299 675 1456]

PartOne ← /×⊢ ⊏ ⊸(⊚ × ˙⊞< ⊸(⇡⧻) =2020 ˙⊞+)
# PartOne Numbers
┌─╴test
  ⍤"PartOne kaputt" ≍ 514579 PartOne Numbers
└─╴
Input ← ⊜⋕⊸≠@\n &fras "input.txt"
PartOne Input

Distinct ← ≍ ⊸◴
┌─╴test
  ⍤"Distinct kaputt" ≍ 1 Distinct [1 2 4]
  ⍤"Distinct kaputt" ≍ 0 Distinct [3 3 5]
└─╴

PartTwo ← /× ⊏ ⊸(⊢ ▽⊸≡Distinct ⊚ =2020 ⊞+ ⊸˙⊞+)
┌─╴test
  ⍤"PartTwo kaputt" ≍ 241861950 PartTwo Numbers
  ⍤"PartTwo Härtung" ≍ 276000000 PartTwo [1000 20 500 600 920]
└─╴
PartTwo Input
