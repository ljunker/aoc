AoC ~ "../lib/aoc.ua"
AoC.Save 2026 9
Input ← ↘¯ 1 &fras "input.txt"
Example₁ ← (
  $ ...#..
  $ ......
  $ F...F.
  $ L..7..
  $ ......
  $ ...#..
)
Example₂ ← (
  $ F-7
  $ |#|
  $ L-J
)
Example₃ ← (
  $ ..........
  $ .|.F..|...
  $ ..|....-..
  $ ...L.F-..J
  $ L...#...-.
  $ .....-...|
  $ ..7#L..|..
  $ |.........
  $ ..||..-.-.
  $ ..........
)

Grid   ← ⊜∘ ⊸≠@\n
Shapes ← "|-F7LJ"
OneHot ← ≡⊞=⊙¤ ⊙Shapes
# OneHot Grid Example₁
Cands ← ↥=@. ⟜OneHot
# Cands Grid Example₁
Conn       ← [1_0_1_0 0_1_0_1 0_1_1_0 0_0_1_1 1_1_0_0 1_0_0_1]
CanConn    ← /↥×Conn
CanNotConn ← /↥×¬Conn
Empty      ← ¬≡≡/↥
Reach      ← ≡≡CanConn
NoReach    ← ↥⊃(Empty|≡≡CanNotConn)
# NoReach Cands Grid Example₁

Lower ← ⬚0↻1
Upper ← ⬚0↻¯1
Right ← ⬚0↻0_1
Left  ← ⬚0↻0_¯1

Nbr    ← ⍜(°⍉)[⊃(Upper⊏2|Right⊏3|Lower⊏0|Left⊏1)]
NbrNot ← ⍜¬Nbr

┌─╴test
  ⍤"Nbr F" ≍ [0 1 1 0] ⊏0 ⊏0 Nbr Reach Cands Grid Example₂
  ⍤"Nbr #" ≍ [0 0 0 0] ⊏1 ⊏1 Nbr Reach Cands Grid Example₂
  ⍤"NbrNot F" ≍ [1 0 0 1] ⊏0 ⊏0 NbrNot NoReach Cands Grid Example₂
  ⍤"NbrNot #" ≍ [1 1 1 1] ⊏1 ⊏1 NbrNot NoReach Cands Grid Example₂
  ⍤"NbrNot |" ≍ [0 1 0 1] ⊏0 ⊏1 NbrNot NoReach Cands Grid Example₂
└─╴
Allowed ← ≡/×+×⊙¤Conn⊙(×⊙¤¬Conn)
# Allowed [1 0 1 0] [1 1 1 1]
Round ← ×≡≡Allowed⊸⊃(Nbr Reach|NbrNot NoReach)
# /+♭=1≡≡/+⍥Round ∞ Cands Grid Example₃
Cost   ← [2 3 5 7 11 13]
Price  ← ×=1/+⟜(/+×Cost)
Factor ← ⊞+⊃(+1⇡⊢|×1000⇡⊣)△

Solve ← /+♭×⊸Factor≡≡Price ⍥Round ∞ Cands Grid
# Solve Input
┌─╴test
  ⍤"Example,1" ≍ 290521 Solve Example₁
  ⍤"Example,2" ≍ 50104 Solve Example₂
  ⍤"Example,3" ≍ 1853455 Solve Example₃
└─╴
Must   ← ¬NoReach
Around ← ⍉[⊃(Upper|Right|Lower|Left)]
C      ← ⍥Round∞ Cands Grid Example₁
Ids    ← ↯⊙⇡⟜/×↙2△
Masked ← +⊃(×1e9|Around⋅∘)¬
┌─╴test
  ⍤"Masked" ≍ [1000000001 1000000008 1000000013 6] ⊏1 ⊏1 Masked Must C Ids Must C
  ⍤"Masked" ≍ [1000000000 1 6 1000000000] ⊏0 ⊏0 Masked Must C Ids Must C
  ⍤"Masked" ≍ [1000000000 1000000004 1000000009 1000000002] ⊏3 ⊏0 Masked Must C Ids Must C
└─╴
Step ← ↧≡≡/↧⊃(Masked|⋅∘)
┌─╴test
  ⍤"Step" ≍ 6 ⊏1 ⊏1 Step Must C Ids Must C
  ⍤"Step" ≍ 3 ⊏3 ⊏0 Step Must C Ids Must C
  ⍤"Step" ≍ 1 ⊏2 ⊏0 Step Must C Ids Must C
  ⍤"Step" ≍ 0 ⊏2 ⊏0 Step Must C Step Must C Ids Must C
└─╴
Body   ← ⊃(Step ⊃(⋅∘|∘)|⋅∘)
Labels ← ⊙◌⍥Body∞⊸Ids
Pairs  ← [0_2 1_3 1_2 2_3 0_1 0_3]
Closes ← ≡≡(≡/= ⊏Pairs)Around
Amb    ← >1≡≡/+
Cut    ← ×¬×⊸⊃(Amb|Closes Labels Must)
Round₂ ← Cut ⍥Round ∞
Solve₂ ← /+♭×⊸Factor≡≡Price ⍥Round₂∞ Cands Grid
┌─╴test
  ⍤"Teil 2, Example 1" ≍ 662985 Solve₂ Example₁
  ⍤"Teil 2, Example 3" ≍ 2663193 Solve₂ Example₃
└─╴
Solve₂ Input
