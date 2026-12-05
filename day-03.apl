⍝ Gotta read and pass in the data in dyalog
⍝ Make sure to handle newlines and reshape
⍝ the input to be an appropriate rectangle.

p1 ← {+/(⍵∘{s←⍵⋄+/4=,({+/,'#'=⍵[1 s;1 s]}⌺s s)⍺})¨1+⍳¯1+≢⍵}

⍝ "Working" but blows up workspace on real data
⍝ Need to condense.
 p2←{
     g←⍵
     d←⍴⍵
     s←↓⍉0 1 1J1 0J1∘.×1 0J1+.×⍉↑,1↓¯1+⍳d
     t←1 0J1+.×⍉↑(,⍳d)/⍨,'#'⍷⍵
     b←{∧/∧⌿↑(0<9○⍵)(0<11○⍵)(d[1]≥9○⍵)(d[2]≥11○⍵)}
     m←{~'.'∊g[(9 11∘○)¨⍵]}
     +/m¨{⍵/⍨b↑⍵},s∘.+t
 }
