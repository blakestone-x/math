# Every repeated turn in an unequal five-cycle is transverse

December 19, 2026. Independently reconstructed internally.

For a nonround wall under the positive-radius \(C^{1,1}\) support-point and continuous global proper equal-length chord successor assumptions of [3686](../continuous-fence-successor-rigidity-3686/theorem.md), there are only finitely many period-five points whose cycles have a repeated normal turn, adjacent **or** nonadjacent. In particular, if a global exact-period-five successor has a repeated turn on every orbit then the wall is a disk. The same transversality holds locally at an unequal five-cycle whose nodes are non-isolated actual sources in a differentiable increasing extension as in [3752](../fence-periodic-stress-support-pressure-words-3752/theorem.md). There is no assertion that isolated repeated-turn cycles cannot occur.

## A three-edge identity

Consider three successive normal turns \(r,s,r\) with \(s\ne r\), at a point where the edge equations of 3752 can be differentiated. Use its notation \(b_i\ge0\) for the normal-angle derivative and \(x_i>0\) for the arclength derivative of orbit node \(i\), for \(i=0,1,2,3\). Across an edge of turn \(u\),
\[
 x_i=C_u b_i+D_u b_{i+1},\qquad
 x_{i+1}=D_u b_i+C_u b_{i+1},\qquad
 C_u+D_u=A(u),\quad D_u>0.
\]
By the outer edges,
\[
 x_1+x_2 =D_r(b_0+b_3)+C_r(b_1+b_2).
\]
By the middle edge the same sum is \(A(s)(b_1+b_2)\). In particular \(b_1+b_2>0\). Since a turn derivative is the difference of its endpoint angle derivatives, the difference of the outer turns has derivative
\[
 (b_1-b_0)-(b_3-b_2)=\frac{A(r)-A(s)}{D_r}(b_1+b_2)\ne0,
\]
using the strict decrease of \(A\). This calculation uses no winding or cycle-size restriction.

## All repeats at period five

An unequal five-cycle cannot have three equal turns by [3784](../fence-sparse-words-and-paired-rotation-3784/theorem.md), for either winding. Every nonadjacent pair at period five is separated by exactly one edge in one of the cyclic directions; if its turns are equal the intervening turn must differ, so the three-edge identity applies. An adjacent equal pair is part of the palindrome of [3960](../period-five-adjacent-palindrome-transverse-3960/theorem.md), which proves first-order splitting of both pairs in that palindrome. Thus each equality at an unequal five-cycle is transverse. Any of its nearby exact period-five points other than the marked point itself has no repeated turn: the unequal pairs stay unequal by continuity, and the finitely many equal pairs have no nearby second zero.

For the global successor of 3686, its continuous branch is in fact \(C^1\) with positive derivative by its chord implicit-function argument. The globally valid chord identities supply the differentiated edge equations directly. The period-five return set with any repeat is closed in the circle: the return equation is closed, and the comparison is a finite union over pairs of continuous turn differences. Any five-step return has least period five because five is prime and every single advance lies strictly between 0 and \(\pi\). An all-equal turn word forces a disk by 3686. If the wall is not round, each repeated point is therefore isolated in that closed set, by transversality. Compactness makes the set finite. This proves the stated disk criterion but does not prove the general fence conjecture.
