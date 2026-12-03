⍝ The only difference is sort order.
⍝ I just loaded the data in directly
⍝ into tryapl.org after doing
⍝   < file tr $'\n' ' ' | pbcopy

p1 ← {×/3↑{⍵[⍒⍵[;2];1]}{⍺,≢⍵}⌸⍵}
p2 ← {×/3↑{⍵[⍋⍵[;2];1]}{⍺,≢⍵}⌸⍵}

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
⍝ ×
⍝   Multiplication
⍝
⍝ OP / VALUE
⍝   REDUCE. Apply OP along the last dimension of
⍝   VALUE to get a result that has dimensionality
⍝   one less than VALUE. In this case a vector of
⍝   numbers is multiplied together into a scalar.
⍝
⍝ N ↑ VALUE
⍝   TAKE. Gets the first N values (or all values 
⍝   if there aren't enough) from VALUE.
⍝
⍝ ⍒ VALUE
⍝ ⍋ VALUE
⍝   GRADE DOWN. GRADE UP. Returns indices that
⍝   would descending/ascending sort VALUE.
⍝
⍝ [ ; ; ; ... ]
⍝   INDEXING.
⍝
⍝ VALUE , VALUE
⍝   CATENATE or LAMINATE. Joins values together
⍝   along their last axis.
⍝
⍝ ≢ VALUE
⍝   TALLY. The length of VALUE.
⍝
⍝ FUNC ⌸ VALUE
⍝   KEY. Invokes FUNC with a value from VALUE on
⍝   the left and that value's indices in VALUE on
⍝   the right.
⍝
⍝
⍝ {×/3↑{⍵[⍒⍵[;2];1]}{⍺,≢⍵}⌸⍵}
⍝   ×/3↑ gives the product of the first 3 values
⍝   of whatever comes after on the right.
⍝
⍝   {⍵[⍒⍵[;2];1]} is a function that returns the
⍝   first column of whatever is on the right but
⍝   sorted by the descending order of its second
⍝   column. That is, ⍒⍵[;2] are the indices that
⍝   would sort ⍵'s second column in descending
⍝   order, and ⍵[...;1] applies that to the first
⍝   column.
⍝
⍝   {⍺,≢⍵}⌸⍵ returns a two column matrix with the
⍝   first column being the unique values of the
⍝   outer ⍵ and the second column being the count
⍝   of appearances of that value in the outer ⍵.
⍝
⍝   Bringing it together: calculate the product
⍝   of the first 3 most frequent values of the
⍝   parameter.
⍝
⍝ {×/3↑{⍵[⍋⍵[;2];1]}{⍺,≢⍵}⌸⍵}
⍝   Same as above but sorts ascending in ⍋⍵[;2]
⍝   instead of as descending with ⍒⍵[;2].

⍝ A nicer approach would be to define an operator
⍝ that takes a function to sort.

p ← {×/3↑⍺⍺{⍵[⍺⍺⍵[;2];1]}{⍺,≢⍵}⌸⍵}
p1 ← ⍒p
p2 ← ⍋p

⍝ Inside an anonymous function, ⍺⍺ and ⍵⍵ allow a
⍝ function to be passed on the left and the right
⍝ respectively to allow higher order computation.
⍝ { (⍺ ⍺⍺ ⍵) + (⍺ ⍵⍵ ⍵) } would apply values from
⍝ both sides to a left and right function and then
⍝ add the results together, for instance.
