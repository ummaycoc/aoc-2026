⍝ Data just copied into a
⍝ variable in tryapl.org

p1 ← {+/{⍵+6×0=⍵}{6|6+{('roygbv'⍳⍵)-('roygbv'⍳'r',¯1↓⍵)}⍵} ⍵}

⍝ Just a draft on working on p2 before bed.
⍝ Gonna come back to it in the morning to see what to do next.
⍝ Count all the transitions.
6×+/{0⌈¯2+≢⍵}⌸'rroygbv',real_data
seen ← ∪real_data
⍝ Worry about empty.
'roygbv'({seen∩⍵}⍤1 1)↑'_oygbv' '__oygb' '___oyg' '____oy' '_____y'
