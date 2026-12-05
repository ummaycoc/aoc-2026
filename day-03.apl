⍝ Gotta read and pass in the data in dyalog
⍝ Make sure to handle newlines and reshape
⍝ the input to be an appropriate rectangle.

p1 ← {+/(⍵∘{s←⍵⋄+/4=,({+/,'#'=⍵[1 s;1 s]}⌺s s)⍺})¨1+⍳¯1+≢⍵}

p2 ← {
  grid ← ⍵ ⋄ dims ← ⍴⍵
  squares ← ↓⍉0 1 1J1 0J1∘.×1 0J1+.×⍉↑,1↓¯1+⍳dims
  trees ← 1 0J1+.×⍉↑(,⍳dims)/⍨,'#'⍷⍵
  in ← {∧/∧⌿↑(0<9○⍵)(0<11○⍵)(dims[1]≥9○⍵)(dims[2]≥11○⍵)}
  +/{
    v ← {⍵/⍨in↑⍵}⍵+squares
    0=≢v: 0
    +/{~'.'∊grid[(9 11∘○)¨⍵]}¨v
   }¨trees
 }
