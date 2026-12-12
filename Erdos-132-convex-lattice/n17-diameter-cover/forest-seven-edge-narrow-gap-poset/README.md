# A distance lower bound for narrow seven-edge diameter supports

Use the [seven-edge diameter-staircase conventions](../forest-seven-edge-four-plus-two-last704/seven-edge-gap-obstruction.md).
There are six side moves \(W_i\in\{L,R\}\), with no three successive
moves all on the same side. The angular gaps \(g_i>0\) sum to \(T\);
rank the distinct gaps from zero in increasing order, and let \(c_i\)
be the rank of \(g_i\). Set
\[
 M=\max_i\big(c_i+\#\{j:W_j=W_i\}\big).
\]
At each switch \(W_i\ne W_{i+1}\), collect the sorted pair
\((\min(c_i,c_{i+1}),\max(c_i,c_{i+1}))\); call the set of distinct pairs
\(P\). Let \(H\) be the largest size of a chain in \(P\), ordered
coordinatewise.

If
\[
 T\le T_*=\frac{\pi}{2}-2\arcsin\frac{1}{2\sqrt2}
 \quad(\text{about }48.59^\circ),
\]
then the eight anchors realize at least \(1+M+H\) distinct distances.
Consequently \(M+H\ge8\) contradicts the eight-distance limit.
This is an anchor-only bound; no exterior geometry is used.

## Same-side lengths

Each move with gap \(g_i\) gives the chord length \(2\sin(g_i/2)\).
These singleton lengths increase with gap rank. On either endpoint
side, the successive displacement vectors are, with the same sign,
increments of successive unit-direction vectors. The increments
have arguments in an interval of width less than \(\pi/2\), since
\(T\le T_*<\pi/2\). Any two have positive dot product.
Start with move \(i\), then extend its contiguous same-side subpath
one move at a time until it covers that side. Each extension strictly
increases the norm. Including the \(c_i+1\) singleton ranks no larger
than its starting length yields \(M\) distinct lengths.

In fact all those same-side lengths are strictly below \(2\sin(T/2)\).
Choose the common sign of the underlying unit-direction increments
and add all missing increments of the whole staircase, including
the increments at moves on the other side. At least one increment
is omitted in any same-side chord, since both sides occur. Adding
it increases the norm by the dot-product property. The full sum
telescopes to the difference of the first and last unit directions.

## Cross lengths from switches

At neighboring opposite moves with gaps \(x,y\), the unused corner
difference of their four endpoints has length
\(\lvert 1-e^{ix}+e^{i(x+y)}\rvert\) after rotation and possibly negation.
Its square is
\[
 1-8\sin(x/2)\sin(y/2)\cos((x+y)/2).
\]
It is strictly below the unit. It decreases strictly in each gap
on the region \(x,y>0,\ x+y\le T\): for fixed \(x\), the derivative of
\(\sin(y/2)\cos((x+y)/2)\) is
\(\tfrac12\cos(x/2+y)>0\). When comparing two componentwise ordered
pairs, all intermediate coordinates are within the larger pair's
sum bound. Thus a chain gives \(H\) distinct cross lengths.

At a fixed sum \(s=x+y\), the product of the two sine factors is
at most \(\sin^2(s/4)\). Substitution gives squared cross length at least
\((2\cos(s/2)-1)^2\), so the length is at least \(2\cos(T/2)-1\).
The stated value \(T_*\) is exactly where this meets \(2\sin(T/2)\);
for smaller \(T\) it is larger. Hence the cross lengths are disjoint
from the same-side lengths. Counting the unit gives \(1+M+H\). ∎

## Exact ordered-pattern census

The checker treats all 26 ordered six-move staircase words with no
three consecutive identical letters. For each rank assignment it
computes \(M\) and tests every subset of the at most five distinct
switch-pairs for the chain property. Symmetry-related assignments
are deliberately retained, so the counts are **ordered labelings**,
not geometric realizations or distinct orbits.

| Gap multiplicities | Excluded for \(T\le T_*\) | Undecided by this bound |
| --- | ---: | ---: |
| (4,1,1) | 1,736 | 604 |
| (3,2,1) | 6,580 | 2,780 |
| (2,2,2) | 1,772 | 568 |
| (3,1,1,1) | 12,228 | 252 |
| (2,2,1,1) | 27,568 | 512 |
| (2,1,1,1,1) | 46,716 | 84 |
| (1,1,1,1,1,1) | 18,720 | 0 |

In particular, six distinct gaps are impossible in this aperture.
That special case also follows directly: the largest gap has rank
five, its side has at least two moves, and there is at least one switch.
For three distinct gaps, the bound excludes 10,088 of 14,040 ordered
labelings. Neither count makes a claim at larger apertures.
