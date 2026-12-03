Input         ← &fras "input.txt"
Parse         ← ⊜(=@#) ⊸≠@\n
Grid          ← Parse Input
Region        ← -⊸⊙△
UpperLeft     ← ↙ Region
LowerRight    ← ↙ ¯Region
LowerLeft     ← ↙ × [¯1 1] Region
UpperRight    ← ↙ × [1 ¯1] Region
AllRegions    ← ⊃(UpperLeft|UpperRight|LowerLeft|LowerRight)
Squares       ← ××× AllRegions
Count         ← /+♭ Squares
SquareLengths ← ↘¯1+1⇡⊢△
Total₁        ← /+ ≡Count ⊙¤ ⊸SquareLengths
Total₁ Grid

InputTwo ← $ .#...
           $ ....#
           $ .....
           $ #....
           $ ...#.
# Coordinates are: [[0 1] [1 4] [4 3] [3 0]]
# (0, a), (a, a+b), (a+b, b), (b, 0)
GridTest     ← Parse InputTwo
Kantenvektor ← [1 3]
# Window Size Offset GridTest
Window ← ↙⊙↘
# Offsets Kantenvektor
Offsets ← + ⊙(×[[0 0] [0 1] [1 1] [1 0]]) ×[[0 1] [1 1] [1 0] [0 0]] °⊟
# Size Kantenvektor Grid
Size ← -+°⊟⊙△
# ≡Window ¤(Size Kantenvektor GridTest) (Offsets Kantenvektor) ¤GridTest
CountVec ← /+♭/×≡Window ⊃(¤Size|Offsets|¤⋅∘)
# CountVec Kantenvektor GridTest

Valid   ← >+°⊟
Vectors ← ▽⊃(≡Valid|∘)⊸(♭₂⊞⊟+1⊸∘⇡)⊢△
Total₂  ← /+ ≡CountVec ⊙¤ ⊸Vectors
Total₂ Grid
