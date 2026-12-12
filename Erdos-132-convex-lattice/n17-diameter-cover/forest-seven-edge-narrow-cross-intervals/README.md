# Narrow seven-edge supports are impossible without eight cocircular points

Use the seventeen-point diameter-forest assumptions of the
[seven-edge gap obstruction](../forest-seven-edge-four-plus-two-last704/seven-edge-gap-obstruction.md):
at most eight distances, a subcubic diameter forest with at most ten
edges, and a selected connected seven-edge support. Let \(T\) be the
span of its sorted projective directions and put
\[
 T_*=\frac{\pi}{2}-2\arcsin\frac{1}{2\sqrt2}\quad
 (\text{about }48.59^\circ).
\]
If \(T\le T_*\), **no support with at least three gap sizes can occur**.
Two gap sizes were previously excluded at every aperture. Thus under the
additional no-eight-cocircular assumption, which excludes the
[one-gap case](../forest-monochromatic-seven-edge/README.md), every connected
seven-edge support must span **more than \(T_*\)**. Without that additional
assumption the conclusion is that a support with span at most \(T_*\)
can only be monochromatic. This does not solve the full Erdős–Pach problem.

## Opposite-side chords from any switched segment

Write \(V_0,\ldots,V_6\) for the seven unit direction vectors,
\(D_i=V_i-V_{i-1}\), and \(W_i\in\{L,R\}\) for the moving side at step \(i\).
The \(D_i\) lie in a cone of width at most \(T<\pi/2\).
As proved in [batch 724](../forest-seven-edge-narrow-gap-poset/README.md),
the same-side chords include at least
\[
 M=\max_i(c_i+\#\{j:W_i=W_j\})
\]
distinct lengths, all strictly below \(2\sin(T/2)\), where \(c_i\)
is the rank of the \(i\)-th gap starting at zero.

For any interval \([i,j]\) of moves whose first and last sides differ,
call the first side \(L\) and the last \(R\), interchanging endpoints
if needed. Taking the initial left anchor and the final right anchor
gives an actual cross chord, up to an overall sign,
\[
 C_{ij}=V_{i-1}+\sum_{i\le k\le j,\ W_k=R}D_k .
\]
When expanding the square use
\(2 V_{k-1}\cdot D_k=-|D_k|^2\) and
\(V_{k-1}=V_{i-1}+\sum_{i\le h<k}D_h\). The \(R,R\) pairs cancel,
and hence
\[
 1-|C_{ij}|^2
 =2\sum_{i\le h<k\le j,\ W_h=L,\ W_k=R}D_h\cdot D_k .
\]
Every term is positive, and the first and last moves supply a term.
Properly enlarging the interval without changing its starting side
strictly increases the deficit: a new first \(L\) pairs with the
inner final \(R\), or the inner first \(L\) pairs with a new final \(R\).
In comparisons the side named \(L\) must be the same actual side
for the two intervals.

All these cross lengths still exceed every same-side length.
For an interval spanning angle \(s\le T\), project on its angular
bisector. The first unit direction has projection \(\cos(s/2)\);
the projected directions increase to at most 1 and decrease to
\(\cos(s/2)\). The sum of any subset of their negative increments
is no smaller than \(-(1-\cos(s/2))\). Thus the cross chord has
length at least \(2\cos(s/2)-1\ge2\cos(T/2)-1\).
The aperture bound makes this at least \(2\sin(T/2)\), as required.

## The comparison graph and exact count

Use every switched interval as a node. Insert a strict comparison
from an interval to any proper containing interval with the same
starting side, as just proved. Also compare intervals with exactly
one switch. In that case the \(L\) run and \(R\) run telescope
to two directed moves with angles \(x,y\) equal to their gap sums.
Their cross length is the previous one-switch formula
\(\sqrt{1-8\sin(x/2)\sin(y/2)\cos((x+y)/2)}\),
strictly decreasing in each argument for \(x+y\le T\).
To compare sums without using numerical angles, store for each
run the number of its gaps of rank at least \(r\), for all \(r\ge0\).
Componentwise dominance of those count vectors implies scalar
dominance of the sums, by expressing the sums as linear
combinations of the strictly positive successive gap differences.
For an unordered pair of sums allow either matching, excluding
ties in both directions. All graph edges then certify strict
decrease of cross length, so the graph is acyclic. Its longest
path \(H\) contributes \(H\) distinct cross lengths, disjoint from
the same-side chords and strictly below the diameter. The total
lower bound is \(1+M+H\).

The exact checker enumerates all 26 ordered staircase words and
all surjective rank assignments. These are ordered labelings,
not independent geometries. A row survives only when the
corresponding \(M+H<8\).

| Number of distinct gaps | Ordered labelings | Survivors using adjacent switches only | Survivors using all one-switch intervals | Survivors using all cross intervals |
|---:|---:|---:|---:|---:|
| 1 | 26 | 26 | 26 | 22 |
| 2 | 1,612 | 1,484 | 588 | 32 |
| 3 | 14,040 | 3,952 | 314 | 0 |
| 4 | 40,560 | 764 | 20 | 0 |
| 5 | 46,800 | 84 | 0 | 0 |
| 6 | 18,720 | 0 | 0 | 0 |

The last column for one or two gaps is only what this bound gives,
not an assertion of realizability. Apply the earlier structural
results separately as stated above. The companion checker obtains
the table with exact combinatorial comparisons and topological
longest paths; it does not sample any angles.
