AoC ~ "../lib/aoc.ua"
AoC.Save 2026 6
Input ← &fras "input.txt"

Example ← (
  $ 7-8
  $ 6-9,8
  $ 1-4,6
  $ 5-7,6,2
  $ 9-2,4
  $ 3-1
  $ 8-3
)
Line   ← ≡⊟¤⋕⊙(⊜⋕ ⊸≠@,) °$"_-_"
Edges  ← /◇⊂⊜(□Line)⊸≠@\n
Adj    ← ↥⊸⍉ °⊚
Degree ← /+
Inner  ← =4
Outer  ← >0
M      ← Adj Edges Input
Mask₁  ← Inner Degree M
Mask₂  ← Inner Degree × Mask₁ M
Mask₃  ← Inner Degree × Mask₂ M
Peel   ← Inner Degree ×
Part₁  ← ⊚⍢(Peel)(>1/+) Mask₁ M

GrowMask ← = 4 ⇡⧻ M
Grow     ← ↥ ⟜(Outer Degree ×)
Reach₀   ← GrowMask
Reach₁   ← Grow Reach₀ M
Reach₂   ← Grow Reach₁ M
# /+[¬Reach₀ ¬Reach₁ ¬Reach₂]
Step ← ⊃(Grow ⊙⋅∘|+¬)

Side    ← √ /+ >0 Degree
Rounds  ← ×2 -1 Side
Corners ← ⊚=2 Degree
Start₀  ← = ⊢Corners M ⇡⧻M
Dist    ← ◌⍥Step Rounds M =⇡⧻M ⊙(0 M)
C₀      ← ⊢ Corners M
C₁      ← ⊢▽=(-1 Side M) ⊏ Corners M Dist C₀ Corners M
D₀      ← Dist C₀
D₁      ← Dist C₁
X       ← ÷2 -D₁ +D₀ -1 Side M
Y       ← -X D₀

G ← ⍉ [X Y]
- ¤⊏ 1 G ⊏ 2_3 G
P ← [47_30 29_59 56_35]
- ¤⊏ 0 P ⊏ 1_2 P
+⊏0 P ¯- ⊏1 G ⊏2026 G
