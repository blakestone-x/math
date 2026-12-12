# Five-gap diameter supports through a right angle

Under the 17-point diameter-forest assumptions of
[batches 727](Fathom-proof-batch-2026-12-09-727utc.md) and
[734](Fathom-proof-batch-2026-12-09-734utc.md), no connected
seven-edge diameter support with **exactly five distinct gap sizes**
has total aperture \(T\le\pi/2\). Batch 734 excludes six gap sizes
in this aperture; the present certificate handles the five-gap
case. It is not a solution of Erdős–Pach #132.

After normalizing the diameter to 1, the staircase has six moves,
ordered unit directions \(V_0,\ldots,V_6\), differences
\(D_i=V_i-V_{i-1}\), positive angular gaps \(Tx_i\), and side
word \(w\) with no run of three, where \(\sum_i x_i=1\).
All same-side chords used below are nonunit, since a unit
chord between two vertices of the selected tree would create
a cycle in the diameter graph. For a switched interval the
cross chord is also nonunit: orient the sides as \(L\) at its
start and \(R\) at its end. Batch 727 gives its squared deficit
\[
 1-|C|^2=2\sum_{h<l,\,w_h=L,\,w_l=R} D_h\cdot D_l .
\]
The sum is over the interval. Distinct tangent mid-angles
differ by strictly less than \(\pi/2\), so every listed pair
has positive dot product, and the first and last moves supply
a pair. Thus a strict chain of eight chord lengths made from
these two families gives at least nine distances including 1.

## Bounds used by the comparison graph

Index lengths by two types: the sums over a consecutive portion
of the moves on one bank, and all switched intervals. A bank
chord selecting angular mass \(Tu\) has norm strictly below
\(Tu\); if its selected span is \(Tz\), tangent projection onto
the angular bisector gives norm at least \(Tu\cos(Tz/2)\).
It is at most \(2\sin(Tu/2)\) by the rearrangement bound of
[batch 731](Fathom-proof-batch-2026-12-09-731utc.md); equality
holds for a continuous run, and is strict if the selected
intervals are separated by an unselected positive gap.
This last statement follows from strict ordering of the cosine
away from the endpoints of the optimal centered arc.

Strict bank inclusion, strict containment between switched
intervals with the same starting side, and rank dominance for
one-switch chords give the comparison edges of batches 724 and
727. One-switch squared length is \(3+2\cos(s+t)-2\cos s-2\cos t\)
for the two angular run sums \(s,t\); it decreases strictly in
each positive argument when \(s+t\le\pi/2\).
Compare sufficiently separated bank sums by their upper and
lower bounds above. Also, if the normalized span of a switch
is \(v\), its norm is at least \(2\cos(Tv/2)-1\) by the bisector
argument of batch 727. Thus a bank length is smaller whenever
\[
  (11/7)u+(121/196)v^2\le1,
\]
using \(T\le\pi/2<11/7\) and \(\cos y\ge1-y^2/2\).

For refined comparisons, put
\(H_{hl}=x_h+x_l+2\sum_{h<j<l}x_j\).
The normalized dot product satisfies
\[
 .8\,x_h x_l\cos(TH_{hl}/2)
   < T^{-2}D_h\cdot D_l < x_h x_l .
\]
Indeed \(2\sin(g/2)/g\ge1-(11/14)^2/6>\sqrt{.8}\) for each
of the positive gaps \(g\), and the tangent mid-angle cosine
is positive. On a simplex of normalized gap vectors,
a lower bound on the cosine in thousandths is
\(\max(0,\lfloor1000(1-121H_{\max}^2/392)\rfloor)\),
where \(H_{\max}\) is its maximum vertex value. The code rounds
the further factor .8 down. It uses the same cosine bound for
bank spans (and the universal .707 bound).
For two cross chords subtract their shared pairs from the
two squared deficits. If the weighted lower bound for the
remaining pairs of the first dominates the upper bound for
those of the second, and a positive lower coefficient occurs,
the first squared deficit is strictly larger.
Also a bank chord is shorter than a cross chord if
\[
 (121/49)\left(u^2+2\sum_{\text{cross pairs}} x_hx_l\right)\le1,
\]
by the strict chord upper bounds and the displayed cross identity.
Both comparisons are quadratic in the normalized gaps. Test
their symmetric bilinear forms on every unordered pair of
vertices, including a repeated vertex. Nonnegativity on these
pairs implies nonnegativity throughout the simplex, by expansion
in its nonnegative barycentric weights. The simpler convex
bank-versus-cross test only needs individual vertices.

## Exhaustive domain and replay

For a fixed ordered rank vector \(a_i\), the normalized ordered
gap simplex has one vertex per rank threshold \(j\), with
coordinates \(\mathbf 1_{a_i\ge j}/\#\{i:a_i\ge j\}\).
In fact each coordinate is a sum of successive gap increments
divided by \(T\), so the threshold multiplicities times the
increments divided by \(T\) give nonnegative simplex weights
summing to one. Every actual gap is positive and the five
rank values are strictly increasing; testing the closed
simplex with weak bounds is conservative. The comparisons
themselves are strict at all actual inputs by the inequalities
above and the exact rank comparisons.

The [standalone checker](../verify/erdos132-five-gap-right-angle-741.js)
enumerates all 26 permissible words and all five-rank surjections.
For each remaining simplex it builds the strict comparison DAG
and computes its longest path. If needed it bisects along the
midpoint of an edge into two closed simplices and checks both;
their union is the original simplex. The initial vertex
coordinates have denominators dividing 60, and only dyadic
subdivisions occur. Tests are performed on integer-scaled
coordinates with a safe-integer assertion, and integer
division for cosine rounding. There are no sampled angles
and no symmetry reductions.

Out of 46,800 ordered word/rank pairs, the saturation argument
from batch 734 handles 18,576, the initial inexpensive DAG handles
27,600, and subdivision handles the remaining 624. The exact
replay certifies 2,480 terminal simplices with maximum successful
depth 13 and zero uncovered cases.
