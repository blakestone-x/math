# A coaxial square-and-rectangle diameter matching is excluded at eight distances

**Proposition.** Suppose the four diagonals of the following square and displaced rectangle are the only diameter pairs of their eight distinct vertices. The square is \(\{(\pm1,0),(0,\pm1)\}\), and the rectangle is
\[
\{(q\pm c,\pm d)\},\qquad q>0,\quad c,d>0,\quad c^2+d^2=1.
\]
Then the eight vertices determine **at least nine distances**. In particular this geometric subtype of the 17-point Erdős–Pach diameter matching cannot occur.

The location of the rectangle's center on a square diagonal and the reflection alignment are material to this claim. More geometrically, it covers two distinct midpoint clusters of two diameter edges each, where the first cluster is a square and reflecting in the line of its diagonal through both centers preserves the endpoint set. In fact each cluster is a rectangle, being two equal diagonals through a common midpoint. The second cluster's reflection axis must be an axis joining opposite-side midpoints, as in the display, except possibly if it too is a square and the line is one of its diagonals. The latter option would repeat diameter directions and is impossible. If the two clusters share a single common center instead, all eight points are cocircular, already excluded in the 17-point problem by the [eight-cocircular theorem](../eight-circle-reductions.md).

## 1. Four radii in each cross group

All distance comparisons refer to squared distances, with diameter 2. Two disjoint diameter pairs cross properly ([Amit–Claude, Lemma 8(2)](https://hexagonmath.org/2610.00534v3)). In particular the rectangle diagonals cross the square's vertical diameter, so \(q<c\). Also the rectangle's rightmost point has horizontal separation \(1+q+c\) from \((-1,0)\), and its distance is strictly below 2, so \(q+c<1\). In particular \(qc<d\): use \(qc<c(1-c)<1-c<\sqrt{1-c^2}\).

Distances to the rectangle from the square's two horizontal endpoints have four possible squared values, indexed by \(u,v\in\{-1,1\}\):
\[
H_{u,v}=2+q^2+(2vc-2u)q-2uvc.
\]
Their increasing order is \(H_{+,+}<H_{-,-}<H_{+,-}<H_{-,+}\): the successive gaps are \(4q(1-c),4(c-q),4q(1+c)\). The vertical endpoints instead give
\[
V_{u,v}=2+q^2+2vcq-2ud.
\]
These four values are also distinct, in the order \(V_{+,-}<V_{+,+}<V_{-,-}<V_{-,+}\), since \(qc<d\). All eight are nonunit in diameter-normalized terminology (here strictly below 4).

If there are at most eight distances overall, there are at most seven non-diameter values. Thus some \(H=V\). Such an equality is linear in \(q\), as the \(q^2\)'s cancel. Its coefficient can vanish only at \(c=1/2\) (if the rectangle's horizontal signs differ). Its constant cannot vanish there, because \(c\ne d\). Hence on any physical equality chart the equation determines \(q\).

## 2. Exact chart filter

Put \(c=(1-t^2)/(1+t^2)\) and \(d=2t/(1+t^2)\), with \(0<t<1\). For each of the sixteen \(H=V\) choices solve its linear equation for \(q\) as a rational function of \(t\). There are twelve distinct charts. In addition to their cross distances, the known squared nondiameter distances are \(2,4c^2,4d^2\). Now group the eleven listed radii as rational functions in \(t\): four charts give nine distinct functions and eight give ten. If a physical specialization has at most seven values, some two functions not identically equal coincide there.

In each chart factor the nonzero numerators of every pairwise rational-function difference over \(\mathbb Q[t]\). For an irreducible factor \(P\), use the pairs whose numerators it divides as edges joining radii. At a root of \(P\) with all denominators defined, those are exactly the forced radius equalities: a second numerator vanishes at a root of \(P\) precisely if \(P\) divides it. Counting the connected components is therefore exact; factors dividing a chart denominator cannot give a physical specialization. Across all charts there are 372 chart-factor occurrences, of which 68 have at most seven components, involving only these eight distinct monic polynomials:
\[
t,\quad t-1,\quad t+1,\quad t^2+1,\quad t^2+2t-1,\quad
t^2-2t-1,\quad (1+t)^4-12t^2,\quad (1-t)^4-12t^2.
\]
The checker also verifies that the last polynomial survives only on charts with \(q=\pm c\pm d\). This is an exact symbolic filter, not a grid of parameter values.

## 3. The only possible roots are nonphysical

The linear and \(t^2+1\) factors have no root in \((0,1)\), nor does \(t^2-2t-1\). For \(t^2+2t-1=0\), one has \(c=d=1/\sqrt2\). At this value, an \(H=V\) equation after division by 2 has right-hand constant \(0\) or \(\pm2c\), and its \(q\)-coefficient is never zero and has absolute value at most \(1+2c\). So either \(q=0\), or
\[
q\ \ge\ \frac{2c}{1+2c}=2(1-c),
\]
contrary to \(0<q<1-c\).

For \(t>0\), \((1+t)^2\ge4t\), so \((1+t)^4-12t^2>0\). The polynomial \((1-t)^4-12t^2\) is strictly decreasing on \((0,1)\), and its value at \(1/5\) is negative. Its only possible root there has \(0<t<1/5\), implying \(c>12/13\), \(d<2/5\). On every surviving chart at such a root, positivity of \(q=\pm c\pm d\) gives \(q\ge c-d>1-c\) since \(2c-d>1\). This also contradicts the square's diameter bound.

Thus none of the rational charts can have seven or fewer physical non-diameter distances.

## Replay

Run `python verify.py` with SymPy. The standalone audit verifies all chart and palette-factor counts, the eight retained polynomials, and the claim about the last quartic's charts. No extension enumeration or upper bound on the frequency of any distance is used.
