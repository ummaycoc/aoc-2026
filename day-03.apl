⍝ Gotta read and pass in the data in dyalog
⍝ Make sure to handle newlines and reshape
⍝ the input to be an appropriate rectangle.

p1 ← {+/(⍵∘{s←⍵ ⋄ +/4=,({⊂+/,'#'=⍵[1 s;1 s]}⌺s s)⍺})¨1+⍳¯1+1⌷⍴⍵}
