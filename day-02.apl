⍝ Data just copied into a
⍝ variable in tryapl.org

p1 ← {+/{⍵+6×0=⍵}6|('roygbv'⍳⍵)-('roygbv'⍳'r',¯1↓⍵)}
p2 ← {(+/6|2-⍨/'roygbv'⍳'rvbgyo'∩'r',⍵)+(6×+/0⌈¯1+{≢⍵}⌸'r',⍵)}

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
⍝ VALUE + VALUE
⍝   ADDITION. Adds VALUEs.
⍝
⍝ VALUE × VALUE
⍝   MULTIPLICATION. Multiplies VALUEs.
⍝
⍝ VALUE = VALUE
⍝   EQUALITY. Checks if the VALUEs are equal.
⍝
⍝ VALUE | VALUE
⍝    MODULUS. Takes the right value mod the left.
⍝
⍝ VALUE - VALUE
⍝   SUBTRACTION. Subtracts right from left.
⍝
⍝ FUNC / VALUE
⍝   REDUCE. Apply OP along the last dimension of
⍝   VALUE to get a result that has dimensionality
⍝   one less than VALUE. In this case a vector of
⍝   numbers is multiplied together into a scalar.
⍝
⍝
⍝ N FUNC / VALUE
⍝   WINDOWED REDUCE. Instead of using FUNC to
⍝   combine the last dimension down to a single
⍝   value, do the same for a sliding window along
⍝   the last dimension of size N.
⍝
⍝ VALUE ⍳ VALUE
⍝   INDEX. Gives the index of the values on right
⍝   in the value on the left. When the value is
⍝   not found, gives one above maximum index.
⍝
⍝ VALUE , VALUE
⍝   CATENATE or LAMINATE. Joins values together
⍝   along their last axis.
⍝
⍝ ¯NUMERIC_LITERAL
⍝   NEGATIVE or HIGH MINUS. Used as sign to write
⍝   negative literals.
⍝
⍝ VALUE ↓ VALUE
⍝   DROP. The left hand side gives how many values
⍝   to drop from the right hand side. If the value
⍝   is positive, drop from front, negative gives a
⍝   drop from the back.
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
⍝ VALUE ⌈ VALUE
⍝   MAXIMUM. Returns the maximum of the two values.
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
⍝   (+/6|2-⍨/'roygbv'⍳'rvbgyo'∩⍵) counts the steps
⍝   when we switch from one letter to the next. +/
⍝   will sum up all the steps, 6| makes sure that
⍝   all the steps are described by values mod 6,
⍝   and 2-⍨/ is a windowed reduction where we
⍝   examine two values and subtract the left frmo
⍝   the right. This is all being done on the value
⍝       'roygbv'⍳'rvbgyo'∩'r',⍵
⍝   which are the indices in 'roygbv' of the values
⍝   of 'rvbgyo' (and in that order) that appear in
⍝   the parameter. 'r' is prepended because that is
⍝   the starting point. The order in 'rvbgyo' is
⍝   important because this is the order that would
⍝   maximize the number of steps.
⍝
⍝   Putting that all together for this part: we
⍝   find the transitions that would actually be used,
⍝   but order them to maximize steps, subtract their
⍝   positions in the pattern 'roygbv', but make sure
⍝   the distances all make sense (are mod 6) and we
⍝   add them up.
⍝
⍝   (6×+/0⌈¯1+{≢⍵}⌸'r',⍵) counts how many steps we
⍝   get from cycling on one color. Repeating a color
⍝   always adds 6 steps, so we multiply the total
⍝   number of times we cycle at any color by 6 to
⍝   get the number of cycle steps. This is what the
⍝   6×+/ part does. 0⌈¯1+ adds negative one to the
⍝   counts, since the first instance means we moved
⍝   to that color (and this is accounted for in the
⍝   part described above) but we don't want to have
⍝   negative values added up due to this accounting
⍝   trick. {≢⍵}⌸'r',⍵ counts the number of times a
⍝   value appears in 'r',⍵ ('r' since we start at
⍝   that color).
⍝
⍝   Putting that all together for this part: Count
⍝   all the times a color is repeated (and consider
⍝   the first spot 'r') and add those up and multiply
⍝   by 6.
⍝
⍝   Bringing that all together: We add up the cycles
⍝   and the transitions to get to the final answer.
