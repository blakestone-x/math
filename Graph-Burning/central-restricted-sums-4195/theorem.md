# A central interval in fixed-cardinality sums of an interval with holes

Let \(A=[1,n]\setminus B\), where \(h=|B|\), \(m=|A|\), and \(A=\{a_1<\cdots<a_m\}\). For \(0\le q\le m\) let
\[
 L_q=\sum_{j=1}^q a_j,\quad U_q=\sum_{j=m-q+1}^m a_j,\quad
 \Sigma_q(A)=\{\textstyle\sum_{x\in X}x:X\subseteq A,\ |X|=q\}.
\]
Put \(H=\max(h,2)\) and \(r=\lceil\log_2(H+1)\rceil\). For \(2\le q\le m-2\):
* For all \(n\), every integer in \([L_q+2048H^2,U_q-2048H^2]\) belongs to \(\Sigma_q(A)\). An empty interval asserts nothing.
* If \(n\ge64(H+r)\), the improved margin \(34Hr\) suffices. Thus for dense spans the bound is \(O((h+1)\log(h+2))\), uniformly over \(q\).
* The order \(h^2\) of the unrestricted margin is necessary. Also, given any \(q\), the gap between consecutive *attainable* sums is at most \(h+1\) (vacuous if there is only one sum). This latter statement does not assert that all gaps are near an endpoint.

For the proof, complementing a selected subset replaces \(q\) by \(m-q\) and reflects sums across the fixed total, so it suffices to consider \(q\le m/2\).

## A monotone walk of subsets

For any strictly increasing integer list \(T\), the smallest size-\(k\) subset can be transformed to the largest by repeatedly increasing a single rank by one without rank collision (for example increase the largest rank to its maximum, then the next largest, and so on). Each sum-step is at most the largest adjacent value gap in \(T\). For \(T=A\), that gap is at most \(h+1\), proving the universal gap assertion. The same walk will be used below with a specified reserve.

## Large \(q\) and dense spans

Suppose \(n\ge64(H+r)\) and \(5r\le q\le m/2\). Set \(W=16(H+r)\). There are at least \(W\) positions of \([1,n]\) strictly to the right of \(a_q\), since \(n-a_q\ge m-q\ge(n-h)/2\). In the interval \([a_q+1,a_q+W]\), greedily reserve one pair of difference each of \(1,2,4,\ldots,2^{r-1}\). Require both endpoints to have distance at least two from all original holes and all previously reserved endpoints. Within the new pair the two endpoints can be adjacent when its difference is one. For any \(\Delta\le2^{r-1}\le H\), the window offers \(W-\Delta\) possible pairs; at most \(3(h+2r)\) indices are forbidden (holes and previous endpoints together with their neighbors), so at most \(6h+12r\) pairs are spoiled. The strict bound \(W-H>6h+12r\) proves existence. After deleting the reserved endpoints from \(A\), the only new blocks of consecutive missing indices have length at most two and meet no original missing block. Thus consecutive surviving entries differ by at most \(H+1\).

Choose one endpoint from each reserved pair, and \(q-r\) entries from the rest. With the lower endpoint from each pair as baseline, the reserve offsets fill all integers from 0 to \(2^r-1\), which is at least \(H\). The monotone walk in the residual pool jumps by at most \(H+1\); adding these reserve offsets to each visited sum yields a full integer interval from its constrained minimum \(L^-\) to constrained maximum \(U^-\), where the constraint is to take exactly one endpoint from each pair. The residual count is feasible since \(q,m-q\ge r\).

For the low constrained endpoint, start from the \(q\) smallest values, none of which is reserved. Remove the largest \(r\) of these and use the \(r\) lower reserve endpoints. The former are all at least \(a_q-(r-1+h)\) and the latter all at most \(a_q+W\). Therefore
\[
 L^-\le L_q+r(W+r+h)\le L_q+34Hr,
\]
using \(r\le H\). For the high endpoint, start from the \(q\) largest values. Turn every pair with zero selected into a pair with one selected, and every pair with both selected into a pair with one selected. The number of additions and deletions are separately at most \(r\). After balancing the outstanding cardinality using nonreserve entries, the total number of replacements is at most \(r\): if the first edits were \(A_0\) additions and \(D_0\) deletions it is \(\max(A_0,D_0)\). This balancing is possible because \(0\le q-r\le m-2r\). Each replacement changes the sum by at most \(n-1\), so \(U^-\ge U_q-rn\).

Reflect the whole interval by \(x\mapsto n+1-x\) and apply the same construction, obtaining a second full interval \([L^+,U^+]\subseteq\Sigma_q(A)\) with \(L^+\le L_q+rn\) and \(U^+\ge U_q-34Hr\). The original extrema satisfy \(U_q-L_q\ge q(m-q)\), because each of the \(q\) differences between largest and smallest entries has a rank difference \(m-q\). Since \(m\ge n-h\ge(63/64)n\) and \(q\ge5r\), the width is greater than \(2rn\). Also \(34Hr\le rn\). Hence both overlap inequalities hold: \(U^-\ge L^+\) and \(U^+\ge L^-\). Their union includes the claimed central interval.

## Small \(q\) in a dense span

Let \(2\le q<5r\), \(k=q-2\), and choose any \(k\)-subset \(F\) of \(A\). In \([1,n]\setminus(B\cup F)\) there are \(h'=h+k\) holes. For any target integer \(z\in[2h'+3,2n-2h'-1]\), there are at least \(h'+1\) pairs of distinct elements of \([1,n]\) summing to \(z\): below \(n+1\) the number is \(\lfloor(z-1)/2\rfloor\), and the upper side follows by reflection. The pairs at one sum are vertex-disjoint, so \(h'\) holes cannot hit them all. Thus for every \(F\) the full interval
\[
 \sum F+[2h'+3,2n-2h'-1]\ \subseteq\Sigma_q(A).
\]
Walk \(F\) from smallest to largest as above. Consecutive translated intervals overlap or touch since their width \(2n-4h'-4\) is at least \(h\), using \(h'\le H+5r\) and \(n\ge64(H+r)\). Their union extends from \(L_k+2h'+3\) to \(U_k+2n-2h'-1\). Since \(L_k+3\le L_q\) and \(U_k+2n-1\ge U_q\), both margins are at most \(2h'\le34Hr\). For \(k=0\) the walk has one term and the same conclusion holds.

This proves the dense-span theorem. When \(n<64(H+r)\le128H\), the width \(U_q-L_q\le q(n-q)\le n^2/4<4096H^2\) makes the stated unrestricted central interval empty. When the span is dense the \(34Hr\) margin is at most \(2048H^2\). This proves the global statement.

## Sharp order, and the necessary count restriction

Take \(A\) to consist of the even integers of \([1,4k]\), so \(h=2k\), \(m=2k\), and choose \(q=k\), \(k\ge2\). The interval endpoints are \(k(k+1)\) and \(k(3k+1)\), a width \(2k^2\). Every attainable sum is even, so an odd integer within one of their midpoint is missing at distance at least \(k^2-1=h^2/4-1\) from the nearer endpoint. Globally the theorem's order cannot be reduced. For \(q=1\) even a single hole at arbitrary distance from the interval endpoints is itself a missing target, and \(q=m-1\) has the reflected obstruction. Neither count belongs to the central-fill theorem.

This result concerns one prescribed cardinality, with an arbitrary but fixed hole list. It neither describes simultaneous partitioning into several colors nor analyzes the general variable-hole graph compiler. It supplies a sufficient central interval, not a claim that all boundary offsets are realizable.


## Searching for central certificates even with variable marked holes

Consider a shifted binary-bin instance as in the affine marked-source geometry, with fixed arena size \(n\), shift \(t\), count \(h\), and sorted hole positions \(1\le z_1<\cdots<z_h\le n\) that may themselves be affine functions of the marked variables. Put \(m=n-h\), \(S=n(n+1)/2-\sum_jz_j\), and use the margin \(C\) from this theorem (choose \(34Hr\) in the dense case). For unknown first count \(q\) and index sum \(s\), impose \(2\le q\le m-2\) and the central certificate
\[
 L_q+C\le s,\qquad L_{m-q}+C\le S-s.
\]
For each argument \(v\in\{q,m-q\}\), guess the number \(j_v\in\{0,\ldots,h\}\) of holes at or below the prefix threshold \(u_v=v+j_v\), and impose \(z_{j_v}\le u_v<z_{j_v+1}\), with the sentinels 0 and \(n+1\). Then \(L_v=u_v(u_v+1)/2-\sum_{j\le j_v}z_j\) exactly. Both displayed inequalities are convex quadratic jointly in the marked variables and \(q,s\), by using \(L_v\) just as in the [interior formulation](../interior-unequal-partitions-4192/theorem.md). Add the two affine bin-cover inequalities \(g_1\le(2t-1)q+2s\le (2t-1)m+2S-g_2\). There are only \((h+1)^2\) threshold branches and all dimensions and numbers of constraints are bounded by the hole/marked-variable parameters, so [Heinz's algorithm](https://doi.org/10.1016/j.jco.2005.04.004) finds one of these certificates in fixed-parameter bit time. Failure excludes only central certificates of these counts. Counts \(0,1,m-1,m\) can separately be treated by linear constraints (when count one, guess the position of that one used index relative to the holes), but this does not settle all near-extremal cases with variable holes. For fixed counts and holes, the near-extremal offsets excluded by the central test instead admit the finite rank-partition enumeration from the near-tight-cut theorem.

## Prior work and reproduction

[Károlyi, Balanced subset sums in dense sets of integers, Corollary 4](https://ir.cwi.nl/pub/13654/13654D.pdf), gives a band around half the total for counts close to half the set in a more permissive density regime. [Lev, On consecutive subset sums](https://www.sciencedirect.com/science/article/pii/S0012365X9880006X), addresses subset sums without the same fixed cardinality. The present bound is about the whole interval except near-extremal offsets, uniformly over each allowed prescribed cardinality. No historical priority claim is made.

Run \(\mathtt{node\ central-sums-check.cjs}\): it checks 490,484 consecutive gaps, 1,328,149 central or constrained target sums in 72 dense cases, both reserve intervals in 36 large-count cases, and 63 sharp-order examples.


**Independent internal audit.** A separate referee reconstructed the guarded reserve and two-sided overlap, the small-count pair argument, the optimal-order example and the convex variable-hole certificate against the earlier compiler. The referee reran all stated exact checks. No external peer review.
