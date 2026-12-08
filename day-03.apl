⍝ Gotta read and pass in the data in dyalog
⍝ Make sure to handle newlines and reshape
⍝ the input to be an appropriate rectangle.

p1 ← {+/(⍵∘{s←⍵⋄+/4=,({+/,'#'=⍵[1 s;1 s]}⌺s s)⍺})¨1↓⍳≢⍵}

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
⍝    GUARD. The left hand VALUE must be a single
⍝    binary value (a scalar). If it is 1 then
⍝    return the right hand VALUE, otherwise
⍝    continue. Just like return in many other
⍝    languages.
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
⍝   split an array into rows. Inverse of MIX.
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
⍝   OUTER PRODUCT. Creates an array of the result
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
⍝ {+/(⍵∘{s←⍵⋄+/4=,({+/,'#'=⍵[1 s;1 s]}⌺s s)⍺})¨1↓⍳≢⍵}
⍝   +/ just sums up whatever is on the right.
⍝
⍝   (⍵∘{s←⍵⋄+/4=,({+/,'#'=⍵[1 s;1 s]}⌺s s)⍺}) has
⍝   and initial ⍵∘{ ... } which makes the outer ⍵
⍝   be ⍺ inside the { ... }. Since ∘ is function
⍝   currying in this case, ⍵∘{ ... } is also just
⍝   a function and we can focus on:
⍝       {s←⍵⋄+/4=,({+/,'#'=⍵[1 s;1 s]}⌺s s)⍺}
⍝   This can be split as follows:
⍝     1. s←⍵ stores the right hand argument of
⍝        composed function in s.
⍝     2. ⋄ is the diamond statement separator.
⍝     3. +/4=, sums up the occurences of the
⍝        number 4 in the flattening of whatever
⍝        appears right after it.
⍝     4. ({+/,'#'=⍵[1 s;1 s]}⌺s s) is an applica-
⍝        tion of the stencil operator ⌺, which is
⍝        further discussed below.
⍝     5. ⍺ which is the argument to the function
⍝        given by the stencil operator. Note that
⍝        this was the renamed ⍵ from the outer
⍝        { ... } function.
⍝   Thus we can focus now purely on the derived
⍝   function borne out of the stencil operator.
⍝   The right hand side of the stencil operator
⍝   is s s, and s is the right hand argument of
⍝   the composed function ⍵∘{ ... }. This means
⍝   we are generating an array with an s by s
⍝   sliding window moving along the elements of
⍝   ⍺. And the function we are executing is
⍝       {+/,'#'=⍵[1 s;1 s]}
⍝   +/ is just summing, and , is just ravel and
⍝   so is a "flat" operation, and then we are
⍝   just finding where some array is equal to
⍝   '#'. But the array we are looking at is just
⍝   the corners of the value passed in, which we
⍝   said was just the ⍺ referenced above.
⍝
⍝   ¨1↓⍳≢⍵ is applying the function we just
⍝   derived on the left to the values on the
⍝   right. ⍳ is the index generator so 1↓⍳... is
⍝   going to give a range of indices starting
⍝   from 2 (dyalog defaults to indexing at 1 but
⍝   this can be changed to 0). ≢⍵ is the number
⍝   of items in the right hand argument, and if
⍝   we assume this is a 2D array that is the
⍝   number of rows.
⍝
⍝   Bringing it all together, we are summing up
⍝   all the places 4 appears as we count the
⍝   number of #'s that appear in the corners of
⍝   a sliding window ranging across our input
⍝   as that sliding window grows from a 2 by 2
⍝   square to that of the size of the entire
⍝   input (and thus we assume it is square).
⍝   The only way for the corner count of trees
⍝   to be 4 is for all 4 corners to be trees.
⍝
⍝
⍝ {
⍝   grid ← ⍵ ⋄ dims ← ⍴⍵
⍝   squares ← ↓⍉0 1 1J1 0J1∘.×1 0J1+.×⍉↑,1↓¯1+⍳dims
⍝   trees ← 1 0J1+.×⍉↑(,⍳dims)/⍨,'#'⍷⍵
⍝   in ← {∧/∧⌿↑(0<9○⍵)(0<11○⍵)(dims[1]≥9○⍵)(dims[2]≥11○⍵)}
⍝   +/{
⍝     v ← {⍵/⍨in↑⍵}⍵+squares
⍝     0=≢v: 0
⍝     +/{~'.'∊grid[(9 11∘○)¨⍵]}¨v
⍝   }¨trees
⍝ }
⍝
⍝   ## GRID / DIMS ##
⍝
⍝   grid ← ⍵ ⋄ dims ← ⍴⍵ are two assignments, the
⍝   first of which just stores the right hand
⍝   argument in a variable grid, the second one
⍝   stores its shape in a variable named dims.
⍝
⍝   ## SQUARES ##
⍝
⍝   squares ← ↓⍉0 1 1J1 0J1∘.×1 0J1+.×⍉↑,1↓¯1+⍳dims
⍝   splits the transpose of the outer product of
⍝   the complex values 0 1 1J1 and 0J1 with the
⍝   complex values formed by all but the first
⍝   row of the indices fitting the input.
⍝
⍝   Breaking this down, ↓ will get us the rows of
⍝   the two dimensional array that follows, ⍉
⍝   will transpose whatever is on its right, and
⍝   then the seemingly magic numbers
⍝       0 1 1J1 0J1
⍝   will be used in an outer product. The outer
⍝   product will use multiplication and the right
⍝   side of the outer product is a vector of all
⍝   the different directions a square can go from
⍝   its top corner (or top left if for any that
⍝   is not rotated). Note we would double count
⍝   if we had both 0JX and XJ0 as directions. The
⍝   values from that right hand side vector are
⍝   calculated by using inner product to turn the
⍝   indices from ⍳ into complex numbers. Those
⍝   indices are generated and then manipulated
⍝   into the appropriate form by:
⍝       ⍉↑,1↓¯1+⍳dims
⍝   Since the square can be at the far corners of
⍝   the input and the input indices start at 1 1,
⍝   we need to be able to add one less than the
⍝   dimensions to that starting point. Note that
⍝   this value, squares, does not contain actual
⍝   coordinates to check but vectors to add to
⍝   a coordinate to check for a square. But the
⍝   need for such a large vector is why we have
⍝       ¯1+⍳dims
⍝   which gives 0 relative indices. 1↓ drops the
⍝   first row to avoid the aforementioned double
⍝   counting. The sequence
⍝       ⍉↑,
⍝   will give the transpose of the array formed
⍝   by just the cells of the indices. Without
⍝   transpose this gives a two column array with
⍝   one row for each index. Transpose makes this
⍝   a two row array which is then turned into
⍝   complex numbers by the inner product, as was
⍝   described above.
⍝
⍝   Some word on where the "magic" numbers
⍝       0 1 1J1 0J1
⍝   came from. These represent the directions we
⍝   use to get the vectors and are added to every
⍝   tree's index to check for squares within the
⍝   grid. Given that, they represent offsets from
⍝   each tree which we will be checked for other
⍝   trees. The first offset is 0, so we check for
⍝   the tree at the selected location. Then the
⍝   offset direction is 1 times the direction we
⍝   are investigating, represented as a complex
⍝   number. Since the real and imaginary axes are
⍝   orthogonal we go from 0, to 1, to 1 + i which
⍝   is just 1J1. This gives three corners and we
⍝   need to circle back (square back?) in the
⍝   direction we first left 0, which was 1. That
⍝   means we want to go from 0, to 1, to 1 + i,
⍝   to (1 + i) - 1 = i, or 0J1.
⍝
⍝   ## TREES ##
⍝
⍝   trees ← 1 0J1+.×⍉↑(,⍳dims)/⍨,'#'⍷⍵ is going
⍝   to find all the indices of trees in the grid.
⍝   Just like above, 1 0J1+.× will turn indices
⍝   into complex numbers. And just like above we
⍝   are using transpose (⍉), mix (↑), and ravel
⍝   (,) to get everything in the right shape for
⍝   that inner product. We are parenthesizing the
⍝   application of ravel because we want to use
⍝   replicate to filter it (/⍨) to the locations
⍝   where '#' appears: ,'#'⍷⍵. This then gives
⍝   all the locations of trees as complex values.
⍝
⍝   ## IN ##
⍝
⍝   in ← {∧/∧⌿↑(0<9○⍵)(0<11○⍵)(dims[1]≥9○⍵)(dims[2]≥11○⍵)}
⍝   This just checks whether a square has valid
⍝   bounds. The right hand side of mix (↑)
⍝   collects whether the values are non-negative
⍝   and within the dimensions of the input grid.
⍝   Where it is called ⍵ is set to a 2D array of
⍝   all possible squares from a given top or top-
⍝   left corner, thus each of the 4 items on the
⍝   right of ↑ are themselves 2D arrays and ↑
⍝   mixes them up into a 3D array. ∧⌿ reduces and
⍝   across these 4 conditions so that we have a
⍝   boolean 2D array where each row is for a some
⍝   square at the initial point and each of the
⍝   for values in a row describe whether that
⍝   corner is within bounds. ∧/ reduces and
⍝   each row giving a single boolean value about
⍝   whether a square is completely in bounds.
⍝
⍝   ## Final Computation ##
⍝   +/{
⍝     v ← {⍵/⍨in↑⍵}⍵+squares
⍝     0=≢v: 0
⍝     +/{~'.'∊grid[(9 11∘○)¨⍵]}¨v
⍝   }¨trees
⍝   This is going to add up a calculation that is
⍝   mapped all the indices of the trees. For any
⍝   given tree, the calculation finds the squares
⍝   starting at that tree that are in the grid.
⍝   That is, /⍨ is used as a filter (the binary
⍝   input version of replicate) where the filter
⍝   mask is on the right (see ⍨: Swap) and the
⍝   data to be filtered is on the left. If this
⍝   filters out all squares, then 0 is returned
⍝   by the guard 0=≢v. Otherwise, +/ sums up an
⍝   inner computation across v the collection of
⍝   in-bound squares starting from the tree ⍵.
⍝   This inner computation returns the negation
⍝   (~) of whether a non-tree '.' appears at the
⍝   corners of the square, with the corners given
⍝   by (9 11∘○)¨⍵, which converts the corners
⍝   from complex numbers to pairs of numbers,
⍝   which are indexed into grid for that final
⍝   check for the '.' character.
⍝
⍝   Bringing it all together: we save two values,
⍝   grid and dims, for later reference. We then
⍝   use dims to calculate all squares for that
⍝   grid (but not pinned to any specific tree)
⍝   and the indices of each tree -- all of which
⍝   are converted complex numbers. We build a
⍝   function, in, that tells whether a square
⍝   pinned to a tree is inside the grid. Using
⍝   all of this, we sum up the number of squares
⍝   for which each tree is a top/top-left corner
⍝   of a square with tree corners.
