# A sharper four-gap aperture bound for Erdős–Pach #132

Under the 17-point diameter-forest and connected seven-edge
support assumptions of [batch 741](Fathom-proof-batch-2026-12-09-741utc.md),
exactly four distinct positive gap sizes are impossible when
\(T\le \tfrac32\) radians (about 85.94 degrees).
The cases of five or six gap sizes already close through \(90^\circ\)
in [741](Fathom-proof-batch-2026-12-09-741utc.md) and
[734](Fathom-proof-batch-2026-12-09-734utc.md). This does not
rule out every three-gap case or settle the full problem.

The proof uses the same strict comparison graph, the same
rank-threshold simplex, and the same subdivision rule as 741,
now restricted to four ranks. For clarity, if \(T\le t=P/Q\),
replace the upper constant \(11/7\) there by \(t\) in every
homogeneous bound. For a normalized bank mass \(u\), and a
switched span \(v\), the first separation condition becomes
\(4PQ u+P^2 v^2\le4Q^2\). The squared-deficit separation
condition becomes
\(P^2(u^2+2\sum x_hx_l)\le Q^2\), summing the switched
interval's cross pairs. At a cell the cosine lower bound in
thousandths is
\[
 \max\left(0,\left\lfloor1000(1-P^2H_{\max}^2/(8Q^2))\right\rfloor\right),
\]
with \(H_{\max}\) the vertex maximum of the relevant normalized
span. The global bank coefficient is 718/1000, valid by
\(\cos(T/2)\ge1-P^2/(8Q^2)\). The dot-product factor \(4/5\)
from 741 remains valid since the angular bound is smaller than
a right angle. All other edges and strictness arguments are unchanged.

The [exact checker](../verify/erdos132-four-gap-aperture-742.js)
certifies all 40,560 ordered four-rank word pairs. It handles
38,124 by the initial DAG and the remaining 2,436 by the refined
graph and exact dyadic subdivision. There are 9,220 certified
leaves, maximum depth 13, and no uncovered rows.
