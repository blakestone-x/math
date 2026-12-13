# Hostile review of prefix sizes and tournament variance

13 December 2026 · Checkpoint 18 · Internal mathematical review

**PASS after repair.** I reviewed the [manuscript](../Erdos-614-fifteen-vertices/variance/proof.pdf), [source](../Erdos-614-fifteen-vertices/variance/proof.tex) and [certificate](../Erdos-614-fifteen-vertices/variance/check.py). I found one overestimate in Section 05 and checked its correction in both the source and PDF. The two claimed coefficients survive. I treated the earlier walk, arc and trim, chart slack, prefix cap, paired incidence, mark and six-label reconstruction results as inputs, checking the conditions for their use here. This review does not independently certify all prior papers.

## Large incomplete charts

The initial argument used the full normalized sum $a$ in estimating the contribution of vertices with each normalized score at least $a/16$. A partial orientation only guarantees $X+Y\ge a/8$ there. With $f\le l^2/1000$ the internal edge bound on each low-degree set leaves at least half of the chart above both cutoffs. For $a>200$ the linear bound on $p_r$ gives $F_r\ge 12(12a/8-2)-2=18a-26$ on this half. Allowing $-2$ on the rest gives mean at least $(103/400)(18a-26)-1>2a$ even with the smaller combined weight. For larger $f$, $O(f/t)$ absorbs the entire deficit. The corrected argument also covers induced charts.

## Independent arithmetic and continuum check

The recorded output reproduced exactly. I separately evaluated all $1{,}040\cdot129=134{,}160$ points with rational arithmetic. For $x\le y$ the positive contribution before penalties is $0$ when $y\le r$, $x(y^2-r^2)$ when $x\le r\le y$, and $(x+y)(xy-r^2)$ when $x\ge r$. I took the minimum with the two affine caps, checked the second differences and midpoint slope, and computed the normalized trapezoid sum against the right endpoint target. The minimum margin was $4540273/12582912000>1/4000$ on $[2,2001/1000]$.

The pieces are concave away from the threshold crossings. An affine cap through a crossing bounds the left slope from below and the right slope from above at contact. A strictly lower parallel cap removes that crossing locally. Reflection is valid at the midpoint. Chords give the lower integral and monotonicity of the original score on rays transfers the lower bound throughout each interval. The outer ranges follow from the analytic minorants. The matrix, orientation, weighted tournament and variance samples are supplementary checks.

## Incidence transfer and edge estimate

In Section 03, restricting to $h$ rows above $\sqrt{k}$ gives $\sum(b_u-1)_+^2\le h(h-1)$ by common-neighbor uniqueness. Cauchy–Schwarz then gives excess at most $k$. The Lipschitz factor $2M$ and clipping at $M$ cost $2M^2 k_{\bar T}/t$ per prefix. The reversed outgoing cap pays for $(k_{\bar T}-r^2t^2)_+$ when all prefixes are summed, including empty sides. Trim uniqueness gives $k_T\le L$. The $L^3$ multiplicity and $\sum(D_x-t^3)_+=O(nd^{1/3})$ give $O(B/t^2)$ total degree error. A selected induced arrow omitted by the restricted incidence count has a removed paired head. The involution limits these to $R$, costing $O(R/t)$. Reversal supplies the other score.

For all branches $R=0$. Tournament majorization, the bounded-chart errors $O((S+F)/t)$ and the repaired large charts give $\sum m^2\le(\rho t+O(1))S+O(F+B/t)$ with $\rho=25/12$. The chart slack then forces $3B/4-\mathcal L\ge2B/(\rho t)-O(B/t^2)$. In the walk inequality the coefficient is $4/\rho=48/25$. Expanding about $D=(n/2)^{1/5}$ gives $d\le D+11/10-(48/125)D^{-1/3}+O(D^{-2/3})$. Multiplying by $n/2$ gives the negative term $-(48/25)(2^{1/15}/10)n^{14/15}$ with remainder $O(n^{13/15})$. The lower-degree case, low-degree deletions and girth reduction preserve the upper bound for general admissible graphs.

## Shared variance and scope

For the twelve-cycle estimate I checked the girth and degree restrictions and the reduction to $\eta\le16/t$. With $u=t^{4/5}$, the previous selection and mark inputs give $R=O(B/t^{1/5})$ and $\sum l^2=2B+O(B/t^{1/5})$. The six-label bound gives $Z=O(Bt^{3/5})$, so splitting at $l=u$ gives $\sum z/l\le Z/u+O(uS)=O(B/t^{1/5})$.

Completing before thinning gives cyclic count $(l^3-l)/24-V/2$. The tangent at $5l^2/16$ to the triangle lower bound gives $e\le11l^2/32-1/12-V/l+2z/l$. Pairing and reversal therefore give the coefficient $-2$ on $\sum V/l$ in the upper bound on $\sum l w_A$. I checked the Section 08 minorant on both sides of $a=2$, including the two cases for the cut point $ab/(a-1/2)$ relative to one. Its reflected triangular deficit has mean at most $b^2$.

Section 09 uses the same completion at $(l-1)/t$. The correction $2V/((l-1)t)$ differs from $2V/(lt)$ by $O(l/t)$ on bounded charts. The small-chart calculation includes $l=1$. The variance terms cancel, leaving $2\sum_{\mathcal M}(2-w_A)\ge21B/(8t)-O(B/t^{6/5})$. The mark factor $12/B$ gives $\eta\ge(63/4)d^{-1/3}-O(d^{-2/5})$. This estimate is analytic, independent of the grid, and concerns the split graph for admissible graphs of girth at least seven and mean degree at least $D$.

The guarantee tends to zero. No fixed positive fraction follows. The limsup linear coefficient stays in $[2/5,11/20]$ and the general problem remains open. External review and formal verification remain pending.
