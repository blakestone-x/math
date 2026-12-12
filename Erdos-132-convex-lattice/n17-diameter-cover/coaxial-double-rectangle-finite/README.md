# Two coaxial rectangle clusters have only finitely many eight-distance endpoint geometries

**Proposition.** Consider the eight vertices of two rectangles of circumradius one, with distinct centers on a common reflection axis joining the opposite-side midpoints of each rectangle. Assume the four rectangle diagonals are exactly the diameter pairs of these eight points. If the eight points determine at most eight distances, their configurations lie in an explicit finite set of algebraic charts modulo similarity. This separates all positive-dimensional families in this geometric subtype; the finite candidates are not excluded here.

The side-midpoint qualification is needed: if one cluster is a square and the common reflection line is its diagonal, see the separate [square-diagonal exclusion](../coaxial-square-rectangle-diameter-matching/README.md). Coincident centers would make all eight points cocircular. The current packet concerns distinct centers and no square assumption.

## 1. Sixteen nonzero rational shift charts

Use the centers \((0,0)\), \((q,0)\) with \(q>0\). The points of the two rectangles are \((\pm c,\pm d)\), \((q\pm C,\pm D)\), where \(c,d,C,D>0\) and \(c^2+d^2=C^2+D^2=1\). Distinct diameter edges cannot be parallel, since a directed diameter fixes a unique pair of support endpoints. Thus \(c\ne C\); by interchanging the clusters and reversing the horizontal axis, take \(c>C\).

The four within-rectangle squared nondiameter values are \(4c^2,4d^2,4C^2,4D^2\). The eight cross-cluster squared values, indexed by \(\sigma,\tau,\epsilon\in\{\pm1\}\), are
\[
R_{\sigma,\tau,\epsilon}
 =2+q^2+2q(\tau C-\sigma c)-2\sigma\tau cC-2\epsilon dD.
\]
All of these are below the squared diameter 4. If there are at most seven nondiameter values, two cross values coincide. If their horizontal sign pairs are the same, the two values differ by \(4dD\), impossible. Otherwise their difference is linear in \(q\) with nonzero coefficient: the changes in each sign are \(0,\pm2\) and \(c\ne C\). Therefore each physical equality solves for \(q\) rationally in the two angles.

Use tangent-half-angle parameters \(0<u<v<1\):
\[
c=\frac{1-u^2}{1+u^2},\quad d=\frac{2u}{1+u^2},\qquad
C=\frac{1-v^2}{1+v^2},\quad D=\frac{2v}{1+v^2}.
\]
The 24 possible cross equalities with nonzero linear coefficient make 17 distinct rational shift charts \(q=N/T\), one identically zero and the other sixteen potentially relevant. Clearing a common denominator \(T^2(1+u^2)^2(1+v^2)^2\) in all twelve nondiameter values preserves equality on every physical chart. Four nonzero charts have ten generically distinct scaled values, and twelve have eleven.

## 2. Every physical point needs two distinct factors

For each chart, factor the numerator differences of the generically distinct scaled values (now polynomials) over \(\mathbb Q[u,v]\). For each irreducible factor \(f\), form a graph joining two radius polynomials if their difference is divisible by \(f\). On the generic point of the algebraic curve \(f=0\) the number of different radii equals the number of connected components of that graph. Discard from consideration any \(f\) which forces a zero in the nonvanishing product
\[
uv(u-v)(1-u^2)(1-v^2)(1+u^2)(1+v^2)NT.
\]
All of those factors are nonzero at any physical solution.

The exact audit finds 42 chart-factor occurrences at which the equality graph already has at most seven components. Every such factor is one of \(u+v,\ uv-1,\ uv+1\), all disjoint from \(0<u<v<1\). Consequently at any physical solution the coincident radius differences must have at least two distinct irreducible factors vanishing: if exactly one factor vanished, every equality at that point would be an edge from that single factor's graph, which has more than seven components. Thus for each chart it suffices to consider intersections of pairs of distinct remaining factors.

Two distinct monic rational irreducible factors share no absolute component: a shared component would give its full conjugacy orbit over \(\mathbb Q\) as a common rational factor. Their zero intersection is finite by Bézout. There are 13,156 chart-local intersection clauses. The sum of their degree products is 880,024, a finite upper bound for the total projected solutions before checking reality, the interval bounds, or possible repeated projection values. The largest degree product is 196. The same degree product bounds the field degree of each angle pair, since all Galois conjugates lie in that finite intersection and the characteristic is zero. The shift is rational over the angle pair. There is no claim that any of these finite residual solutions is physical.

Combined with the [four-parameter bound](../four-disjoint-diameters-four-parameter/README.md), this supplies an exact finite subbranch with both clusters aligned by their side-midpoint axes. For a 17-point counterexample with such endpoints, extensions are finite after fixing the endpoints, by the [endpoint-spectrum result](../diameter-forest-eight-endpoint-spectrum/README.md).

## Replay

Run `python verify.py | diff -u replay.txt -` with SymPy. The audit uses only exact bivariate factorization and finite union–find counts; it needs no external classifying data and no numerical samples.
