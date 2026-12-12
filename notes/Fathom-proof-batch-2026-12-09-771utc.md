# The binary Hankel obstruction is sharp and depends on the signed ratio

[Cora and Jeffrey Shallit](https://arxiv.org/abs/2612.10148) give the universal length-15 obstruction for two real letters. The calculation here sharpens its finite classification: length 14 is attained by exactly **eight** binary words for every two distinct positive letters, and every signed real alphabet can be classified by one scalar ratio. This does not settle the three-letter problem.

Let the letters be \(a<b\) and set \(t=a/(b-a)\), writing their symbols as 0 and 1. Up to a nonzero scalar on the matrix, each factor gives a Hankel determinant of the form \(A t+B\) with \(A,B\in\mathbb Z\). This is because the constant offset is a rank-one all-ones matrix; any multilinear term choosing more than one offset column vanishes. The coefficients follow from the determinants at offsets 0 and 1. An identically zero pencil is forbidden for every alphabet, and any other pencil vanishes at at most one ratio.

The generic surviving-word counts at lengths 1 through 15 are
\[
   2,4,6,10,14,20,20,22,24,30,24,24,16,8,0 .
\]
For a given nonexceptional ratio the eight length-14 words are
\[
\begin{gathered}
00100110100101,\quad01011001011010,\quad
01011010011010,\quad01011010011011,\\
10100101100100,\quad10100101100101,\quad
10100110100101,\quad11011001011010 .
\end{gathered}
\]

| Exceptional offsets \(t\) | Longest length | Number of longest words (per offset) |
|:---|---:|---:|
| \(0,-1\) | 2 | 1 |
| \(-1/2\) | 4 | 4 |
| \(-1/3,-2/3\) | 10 | 1 |
| \(-4/9,-5/9\) | 12 | 4 |
| \(-2/5,-3/5\) | 14 | 2 |
| \(-7/15,-8/15\) | 14 | 4 |
| \(-13/27,-14/27\) | 14 | 6 |
| every other real \(t\) | 14 | 8 |

All exceptions are nonpositive, so none affects two positive letters. For example the opposite alphabet \(\{-b,b\}\), \(b>0\), is the offset \(-1/2\); its longest examples have length four.

The [checker](../verify/hankel-binary-sharp-771.js) builds generic prefixes by testing each newly created odd suffix, then recomputes the generic counts in a separate exhaustive pass over all words of lengths up to 15. For each required pencil it cross-checks fraction-free elimination against a signed subset recurrence, including the consistency value at offset 2. Each exception is obtained by collecting the rational roots of all nonzero pencils among admissible factors and filtering the finite generic lists. Every locally valid word must be generic-admissible first, so no exceptional alphabet can have a witness outside those lists. The [replay](../verify/hankel-binary-sharp-771.out) includes a witness and count for every exceptional offset.
