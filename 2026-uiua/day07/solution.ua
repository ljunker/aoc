AoC ~ "../lib/aoc.ua"
AoC.Save 2026 7
Input ← &fras "input.txt"
Example ← (
  $ A is at 10606,13707
  $ B is +17,-161 from A
  $ C is -91,+60 from D
  $ E is at 10379,13888
  $ G is +0,-0 from H
  $ SHOVEL is between F and C
  $ F is at 9960,13817
  $ D is between E and B
)
At      ← ⊙"0"⊙"0"⊙(⊟∩⋕)°$"_ is at _,_"
From    ← ⊙(⊃(∘|∘))⊙(⊃(⋅∘|∘))⊙(⊟∩⋕)°$"_ is _,_ from _"
Between ← ⊙⊙⊙([0 0])°$"_ is between _ and _"
Parse   ← ⍣(At|From|Between)

Load  ← ⟜⊗˜⊂□"0"⊙⊟⊜(∩₃□Parse) ⊸≠@\n
Known ← = ⊃(⇡ +1|-1) ⧻
# Known⊙(◌◌) Load Example
Pos ← ↯⊟⊙⊙0⊙2+1⧻
# Pos ⊙(◌◌) Load Example

NextKnown ← ˜⊂1_0/×˜⊏
NextPos   ← ˜⊂[0_0 0_0]+÷2/+˜⊏
# NextKnown⊙◌⊸Known Load Example
# NextPos ⊙◌⊸Pos Load Example
# ⍥Round ∞ Start Load Example
Shovel ← ˜⊗□"SHOVEL"
X      ← ˜⊗□"X"
Start  ← ⊃(Shovel|Known|Pos)
Start₂ ← ⊃(X|Known|Pos)
Round  ← ⊃(NextKnown⊙⋅|NextPos⋅)
Part₁  ← ⊏(⊙⋅) ⊙(⍥Round ∞) Start Load
# Part₁ Input

Part₂ ← ⊏(⊙⋅) ⊙(⍥Round ∞) Start₂ Load
# Part₂ Input

Load₂  ← ⟜⊗⊸(◴♭)[⊙⊙∘]⊜(∩₃□Parse) ⊸≠@\n
Coeffs ← /+×[2 ¯1 ¯1]≡⊞=⊙¤ ⊃(⋅∘|⇡⧻)
# ≡⊂⊙(×2)Coeffs Load₂ Example
Origin ← ⊂⊙0_0 = ⊃(˜⊗□"0"|⇡⧻)
# Origin⊙(◌◌) Load₂ Example
Augment ← ⊂ ⊃(≡⊂⊙(×2)Coeffs|Origin)
Pivot   ← ⊢⊚ × ⊙¬ ≠0≡⊏
# Pivot 8 Augment Load₂ Example [1 0 0 0 0 0 0 0 0]
# × ≠ 0⇡9÷ ⊸(⊏0) ≡⊏ 0 Augment Load₂ Example
Factors ← ×⊃(≠⊙(⇡⧻)|÷⊸⊏)
Elim    ← -⊃(⊞×⊃(Factors ⊃(⋅∘|≡⊏⊙⋅∘)|⋅⊏)|⋅⋅∘)
# Elim 0 0 Augment Load₂ Example
# Elim 8 0 Augment Load₂ Example
Mark  ← ↥ ⊃(=⊙(⇡⧻)|⋅∘)
Inner ← ⊃(Elim ⊃(⋅∘|∘|⋅⋅∘)|Mark⊙⋅⋅∘)
Step  ← ⍣(Inner ⊃(Pivot|⊙⊙∘)|⋅⊙∘)
Solve ← ⊙◌ ∧Step ⊃(⇡-2⊣△|∘|˜↯0⊢△)
# ÷ ⊃(⊏5|↙¯2) ⊢▽ ⊸(≠0 ≡⊏ 5) Solve Augment Load₂ Example
Locate ← ÷⊃(⊏|↙¯2⋅∘) ⊃(∘|⊢▽⊸(≠0≡⊏))
# Locate 5 Solve Augment Load₂ Example
Locate ← ÷⊃(⊏|↙¯2⋅∘) ⊃(∘|⊢▽⊸(≠0≡⊏))
Part₂  ← Locate ⊃(˜⊗□"X"|Solve Augment) Load₂
Check  ← Locate ⊃(˜⊗□"SHOVEL"|Solve Augment) Load₂
# Locate 5 Solve Augment Load₂ Example
# Check Input
Part₂ Input
