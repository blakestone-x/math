# Beyond the quarter band for cubic zero forcing

**Theorem.** For every graph with a spanning cubic factor, both the ordinary path coefficient comparison and the comparison with the endpoint-suppressed path (with any one host actor suppressed) hold for \(k\le\lfloor13n/50\rfloor\). For cubic graphs, both comparisons hold at every rank if a connected component of order at least 1,000 has a cut of size \(q<g\), where \(g\) is the component's girth and both cut shores have at least \(q\) vertices. Also, every triangle-free cubic graph with a nonsingleton three-edge cut in some component satisfies both comparisons at every rank. This does not decide cubic graphs in general, or high ranks for arbitrary supergraphs of a cubic factor.

**Shifted switching.** Use the dissociation-set growth bound, path denominator and switching of [4047](../cubic-dissociation-range-4047/theorem.md) and [4129](../cubic-quarter-growth-4129/theorem.md). Write \(j\) for the current rank, \(c=(n-4j)/2+2\) and \(s_0=\max(0,1-c)\). For \(s=s_0+t\), the 4047 switch comparing matching counts at \(s+1\) and \(s\) has denominator \(4(s+1)(s+c)\) and numerator \(3(j-2s)(j-2s-1)\). If \(s_0>0\), then \(s_0+c=1\), so the denominator is \(4(t+1)(t+s_0+1)\); otherwise it is \(4(t+1)(t+c)\). This is exactly the comparison weight law with \(j'=j-2s_0\), \(n'=n-4s_0\), and parameter \(c'=c+2s_0>0\). Its real-rootedness and variance bound therefore hold by 4047. For the utilized \(j<13n/50\), \(j'\ge0\). If there is any mass in the tail \(s\ge s_0\), conditional comparison with the shifted law follows by the decreasing ratio of counts to weights, as in 4047; if the initial tail count were zero all later counts would vanish by the switch. Scores below the tail only lower the mean. Thus the actual matching count has mean at most \(s_0+\mu\), where \(0\le\mu\le j'/2\) and
\[
 2(n+2j-8s_0-5)\mu-8\mu^2\le3j'(j'-1).
\]
The left side increases on that interval in every nontrivial application \(j'\ge2,\ j<13n/50\), since its derivative there is at least \(2(n-2j-5)>0\). When \(j'<2\), \(\mu=0\).

**Integer certificate.** For \(n<1000\), bound \(\mu\) from above on the \(10^{-6}\) grid by monotone bisection in its allowed interval, or by the first gridpoint above \(j'/2\) when no such gridpoint meets the quadratic guard. Use that bound in the 4129 growth ratio, with \(s_0\) added to it. Multiplying the successive rational lower ratios and flooring in \(10^{-20}\) units gives at least one at the 14,434 ranks beyond the inherited fifth band.

For the uniform certificate use \(B=20000,N=1000,G=10^9\); there are \(L=5200\) bins \(a/B\le j/n<b/B\) with \(b=a+1\). Define integer quantities
\[
 h=\max(0,2b-B/2),\quad l=\max(0,(2a-B/2)N-B),
 \quad A=(B+2a-8h)N-5B,\quad J=bN-2l.
\]
Then \(l/(BN)\le s_0/n\le h/B\), \(j'/n\le J/(BN)\), and the normalized coefficient \(1+2j/n-8s_0/n-5/n\) is at least \(A/(BN)\). An upper bound \(\mu/n\le q_0/G\) follows either from the unconditional \(j'/2\) upper bound or from
\[
 2\frac{A}{BN}\frac{q_0}{G}-8(q_0/G)^2\ge 3(J/(BN))^2
\]
using monotonicity if \(q_0/G<j'/(2n)\). The checker uses integer bisection with the guard when one can be found below its cap, otherwise the trivial \(j'/2\) bound. The relative growth is bounded below by
\[
 X_a=\frac{(1-5b/(2B)-h/B-q_0/G)(1-a/B)}{(1-2a/B)^2}.
\]
Use the log Taylor lower bound and early-positive/late-negative clamp from 4129. Since all early bins are included above the inherited band, appending the other late terms is conservative. For floored integer log units \(f_a\), the sampling discrepancy by the same summation by parts is at most \(V-f_{L-1}\) downward, where \(V=|f_0|+\sum_{a\ge1}|f_a-f_{a-1}|\). The checker proves \(X_a>0\) for every bin and gives \(\sum f_a=17147111802\), \(V=253183194\), \(f_{L-1}=-178745444\), with \(N\sum f_a>B(V-f_{L-1})\). Thus accumulated growth dominates the rooted failed coefficient at every asserted rank. Dissociation sets in the factor stall even in the host.

**Edge-cut consequences.** First work in a connected cubic graph. For \(q<g\) with each shore order at least \(q\), the smaller shore of order \(m\le n/2\) gives a fort of size \(\lfloor(m+q)/2\rfloor\) or less by [4119](../cubic-cyclic-small-cuts-4119/theorem.md); the lemma uses \(q<g\), not a global lower bound of five. This fort covers all ranks above the low band whenever \(q\le 2\lfloor13n/50\rfloor+3-\lfloor n/2\rfloor\). In particular \(g\le2\log_2 n\) by growing a cubic tree from a vertex (odd girth) or the two ends of an edge (even girth) to the collision-free depth. Since \(2\log_2 n\le n/50\) for \(n\ge1000\), a qualifying \(q<g\) always supplies a fort of size at most \(\lfloor13n/50\rfloor\). A nonsingleton three-edge cut in a triangle-free cubic graph has both shores at least three and \(3<g\), so its high ranks are covered by the corresponding two-fort binomial argument of 4119, even at small \(n\); its low ranks follow here. In a disconnected cubic graph all coefficients already follow from 4129.

The [integer checker](check.cjs) checks bounds by rank and bin, not a finite census of graphs. The shifted comparison, rounding, high-rank fort dependencies and exact replay were independently checked internally. See [Boyer et al.](https://arxiv.org/abs/1801.08910) and [German](https://arxiv.org/abs/2605.10836) for the general conjecture and related reductions; no full solution or external review.
