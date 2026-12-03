Idx ← ⊗"roygbv"          # Buchstaben → 0..5
P₁  ← +⊃⊣(×6/+≤⊸(⊂0↘¯1)) # letzte Farbe + 6 × #(t ≤ vorherige)
P₂  ← P₁ ◿6¯⍆◿6¯         # nach (−c mod 6) sortieren, dann P₁

P₁ Idx "obbvb"
P₂ Idx "rybryb"

I ← Idx &fras "input.txt"
P₁ I
P₂ I
⊣Idx "obbvb"
×6/+≤⊸(⊂0↘¯1) Idx "obbvb"
+
