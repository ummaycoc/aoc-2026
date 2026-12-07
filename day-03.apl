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

⍝ Description:
⍝
⍝ IDENTIFIER ← VALUE
⍝   ASSIGN. Puts VALUE to IDENTIFIER
⍝
⍝ { ... }
⍝   An anonymous function
⍝     ⍺ is the value applied on the left (if any)
⍝     ⍵ is the value on the right
⍝   thus 2 { ⍺ + ⍵ } 5 becomes 2 + 5 = 7
⍝
⍝  VALUE: VALUE
⍝    GUARD. The left hand VALUE must be binary.
⍝    If it is 1 then return the right hand VALUE,
⍝    otherwise continue. Just like return in many
⍝    other languages.
⍝
⍝ _J_
⍝   COMPLEX LITERAL. Syntax for complex numbers.
⍝
⍝ VALUE + VALUE
⍝   ADDITION. Adds VALUEs.
⍝
⍝ VALUE × VALUE
⍝   MULTIPLICATION. Multiplies VALUEs.
⍝
⍝ VALUE = VALUE
⍝   EQUALITY. Checks if the VALUEs are equal.
⍝
⍝ VALUE < VALUE
⍝   LESS THAN. Checks if the left VALUE is less
⍝   than the right VALUE.
⍝
⍝ VALUE ≥ VALUE
⍝   GREATER THAN OR EQUAL TO. Checks if the left
⍝   value is greater than or equal to the right
⍝   VALUE.
⍝
⍝ VALUE ○ VALUE
⍝   TRIG FUNCTIONS. 9 ○ is the real part of the
⍝   right VALUE and 11 ○ is the imaginary.
⍝
⍝ ~ VALUE
⍝   NOT. Negates binary VALUE.
⍝
⍝ OP / VALUE
⍝   REDUCE. Apply OP along the last dimension of
⍝   VALUE to get a result that has dimensionality
⍝   one less than VALUE. In this case a vector of
⍝   numbers is multiplied together into a scalar.
⍝
⍝ OP ⌿ VALUE
⍝   REDUCE FIRST. Just like reduce but works on
⍝   the first dimension.
⍝
⍝ FUNC ∘ FUNC
⍝ FUNC ∘ VALUE
⍝ VALUE ∘ FUNC
⍝   BESIDE or BIND. Function composition or when
⍝   used with a function and a value then the
⍝   value is curried.
⍝
⍝ VALUE , VALUE
⍝   CATENATE or LAMINATE. Joins values together
⍝   along their last axis.
⍝
⍝ ⋄
⍝   STATEMENT SEPARATOR. ; in other langs.
⍝
⍝ ¯NUMERIC_LITERAL
⍝   NEGATIVE or HIGH MINUS. Used as sign to write
⍝   negative literals.
⍝
⍝ ↓ VALUE
⍝   SPLIT. Splits VALUE into its subarrays. e.g.
⍝   split a matrix into rows. Inverse of MIX.
⍝
⍝ ↑ VALUE
⍝   MIX. VALUE should be a vector of similarly
⍝   shaped arrays. This creates a new array of
⍝   higher dimension with subarrays drawn from
⍝   VALUE. Inverse of SPLIT.
⍝
⍝ VALUE ↓ VALUE
⍝   DROP. The left VALUE gives how many values to
⍝   drop from the right hand side. If value is
⍝   positive, drop from front, if it is negative
⍝   then drop from the back.
⍝
⍝ FUNC ⍨
⍝   SWAP. Swaps the arguments of FUNC. That is,
⍝   ⍺ FUNC⍨ ⍵ is the same as ⍵ FUNC ⍺.
⍝
⍝ VALUE ∩ VALUE
⍝   INTERSECTION. Gives the intersection of left
⍝   and right values, respecting the multiplicity
⍝   the left value.
⍝
⍝ ≢ VALUE
⍝   TALLY. The length of VALUE.
⍝
⍝ , VALUE
⍝   RAVEL. Returns the array of the "major cells"
⍝   of VALUE. Similar to flat in other languages.
⍝
⍝ [ ; ; ; ... ]
⍝   INDEXING. Note that indexing as we do with
⍝   [ 1 s; 1 s ] means get the values at 1; 1 and
⍝   1; s and s; 1 and s; s.
⍝
⍝ (FUNC ⌺ VALUE) TARGET
⍝   STENCIL. Apply FUNC to a sliding window with
⍝   dimensions and movement given by VALUE. The
⍝   first row of VALUE gives the dimensions, the
⍝   second the movement. Note that the window is
⍝   filled with "zero" values (0 or space, for
⍝   instance) so that every value of TARGET is
⍝   appropriately centered (exact center for
⍝   dimensions with an odd value and centered
⍝   between otherwise).
⍝
⍝ FUNC ¨ VALUE
⍝   EACH or MAP. Maps FUNC across VALUE.
⍝
⍝ ⍳ VALUE
⍝   INDEX GENERATOR. Given dimensions VALUE,
⍝   generate the indices that would index into
⍝   an array with those dimensions.
⍝
⍝ ⍴ VALUE
⍝   SHAPE. Returns the dimensions of VALUE.
⍝
⍝ ⍉ VALUE
⍝   TRANSPOSE. Transposes the array.
⍝
⍝ LVALUE ∘.FUNC RVALUE
⍝   OUTER PRODUCT. Creates a matrix of the result
⍝   from applying FUNC to the combinations drawn
⍝   from LVALUE and RVALUE.
⍝
⍝ LVALUE LFUNC.RFUNC RVALUE
⍝   PRODUCT or INNER PRODUCT. Uses RFUNC on the
⍝   similarly indexed values of LVALUE and RVALUE
⍝   and combines the result with reducing LFUNC.
⍝
⍝ VALUE / VALUE
⍝   REPLICATE. The left values describes how many
⍝   times to replicate associated right values,
⍝   with negatives being used to signal number of
⍝   fill values (so -2 adds 2 zeros for numeric
⍝   data). A common case is a 0 / 1 array to give
⍝   a filtered result.
⍝
⍝ VALUE ⍷ VALUE
⍝   FIND. Locates the left value in the right.
⍝   Returns binary with 1 at initial position of
⍝   any found values.
⍝
⍝ VALUE ∊ VALUE
⍝   MEMBERSHIP. Returns binary result on whether
⍝   the left hand VALUEs appear in the right hand
⍝   VALUE.
⍝
⍝ VALUE ∧ VALUE
⍝   LCM / AND. Finds the lowest common multiple
⍝   of its values which also happens to be an AND
⍝   on binary values.
⍝
⍝
⍝ {+/{⍵+6×0=⍵}6|('roygbv'⍳⍵)-('roygbv'⍳'r',¯1↓⍵)
⍝   +/ just sums up whatever is on the right.
⍝
⍝   {⍵+6×0=⍵} Replaces 0s with 6s in its right
⍝   hand parameter. It finds the indices where 0
⍝   appears, giving a boolean array (1s, 0s) and
⍝   multiplies that array by 6 (so now it is 6s
⍝   and 0s) and adds that back to the parameter.
⍝
⍝   6|('roygbv'⍳⍵)-('roygbv'⍳'r',¯1↓⍵) finds the
⍝   index of the parameter in 'roygbv' and then
⍝   subtracts the index of where it appears when
⍝   the parameter is shifted one spot over with
⍝   a leading 'r' and the last character dropped.
⍝   That is, the indices of say 'bvbg' would be
⍝   compared to the indices of 'rbvb' in 'roygbv'
⍝   with the result taken mod 6.
⍝
⍝   Bringing it together: We find the differences
⍝   in the indices in the pattern 'roygbv' of
⍝   adjacent values but mod 6. Any 0 (so for the
⍝   same letter) are translated to the value 6
⍝   from zero. This is sums to the answer.
⍝
⍝ {(+/6|2-⍨/'roygbv'⍳'rvbgyo'∩'r',⍵)+(6×+/0⌈¯1+{≢⍵}⌸'r',⍵)}
⍝   (+/6|2-⍨/'roygbv'⍳'rvbgyo'∩⍵) counts the
⍝   steps when we switch from one letter to the
⍝   next. +/ will sum up all the steps, 6| makes
⍝   sure that all the steps are described by
⍝   values mod 6, and the windowed reduction 2-⍨/
