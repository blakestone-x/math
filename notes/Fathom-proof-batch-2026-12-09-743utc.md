# Four-gap diameter supports through a right angle

Under the 17-point diameter-forest and connected seven-edge support
hypotheses of [batch 741](Fathom-proof-batch-2026-12-09-741utc.md),
no support with exactly four distinct positive gap sizes can have
\(T\le\pi/2\). This supersedes the \(T\le3/2\) scope in
[batch 742](Fathom-proof-batch-2026-12-09-742utc.md).
Together with the earlier comparisons, four, five and six gap
sizes are all impossible through a right angle. Three gaps above
the earlier narrower bounds and the full Erdős–Pach problem
are not resolved here.

The strict comparison proof in batch 741 remains the framework:
enumerate the 26 bank words and all ordered surjective four-rank
assignments, pass to normalized gap simplices, and find a strict
chain of eight nonunit chord lengths on every closed subcell.
This forces nine distances after including the diameter.
The sole changed inequality is a sharper lower coefficient
for paired direction differences in the switched-chord deficits.

Let \(x_h\) be a normalized gap, \(t=11/7>\pi/2\), and
\(X_h=\max_{\mathrm{cell}} x_h\) (a vertex maximum).
For every actual point in the cell, the chord-length multiplier
of \(Tx_h\) is at least
\[
 \frac{\sin(Tx_h/2)}{Tx_h/2}\ge1-\frac{T^2x_h^2}{24}
 \ge1-\frac{t^2X_h^2}{24}.
\]
The last lower bound is positive, and the inequalities are
strict for positive \(Tx_h\) when compared to the rounded
lower coefficient. Use the product of these two local bounds
for \(h,l\) in place of the global \(4/5\) factor in batch 741.
The same bound for the cosine of the midpoint separation
applies. To avoid rounding errors the certificate rounds all
three factors down in thousandths and takes the product down
to thousandths as well. An edge still requires a positive
remaining lower coefficient and a nonnegative symmetric
bilinear bound on every pair of vertices. Thus it remains strictly
valid at every physical input. All other edges and safe-integer
tests are unchanged; the code increases the strength of the
lower dot estimate rather than sampling any angles.

The [standalone exact checker](../verify/erdos132-four-gap-right-angle-743.js)
handles all 40,560 ordered four-rank words, without symmetry reductions:
36,948 at the initial stage and 3,612 by the refined comparison graph
and subdivision. The replay certifies 23,508 terminal simplices with
maximum depth 13 and zero uncovered rows.
