⍝ Gotta read and pass in the data in dyalog
⍝ Make sure to handle newlines and reshape
⍝ the input to be an appropriate rectangle.

p1 ← {+/(⍵∘{s←⍵⋄+/4=,({+/,'#'=⍵[1 s;1 s]}⌺s s)⍺})¨1+⍳¯1+≢⍵}

⍝ Initial thoughts and play on p2
⍝ {9 11○⍵} complex -> position
squares ← {↓⍉0 1 1J1 0J1∘.×1 0J1+.×{(⍉⍵)/⍨≥/⍵}↑,1↓¯1+⍳⍴⍵}
trees ← {1 0J1+.×⍉↑(,⍳⍴⍵)/⍨,'#'⍷⍵}
