# Near-tight sum cuts and exact binary shifted packing

Represent a finite set \(A\) of distinct integers as a disjoint union of \(p\) integer intervals, using binary endpoints. Write \(a_1<\cdots<a_m\) for its sorted elements, and \(L_A(q)=\sum_{j=1}^q a_j\). In a prescribed partition, color \(i\) has count \(q_i\) and sum \(s_i\), with both total equalities imposed. For a color subset \(S\), put \(q_S=\sum_{i\in S}q_i\), \(s_S=\sum_{i\in S}s_i\). Its *lower deficit* is \(\delta_S=s_S-L_A(q_S)\). The upper-deficit test is the corresponding lower-deficit test for the complement. Negative deficits are immediate obstructions. Zero-count colors can be removed after checking that their sum is zero.

**Theorem.** The following decisions are exact:
1. The prescribed problem for two colors on a \(p\)-interval pool is fixed-parameter tractable in \(p\), with an exponent in the binary input length independent of \(p\). The same holds for covering two bins from surviving shifted odd capacities, with counts unspecified and both demands lower bounds.
2. For three colors, if any proper color subset has \(0\le\delta_S\le D\), the prescribed problem is fixed-parameter tractable in \(p+D\) and binary input length. For four colors the same holds if such a subset has two colors on each side. The near-tight split can also be iterated at any color count, with a parameter-bounded number of elementary branches per split.
3. A graph that is the union of at most two paths or cycles, together with arbitrarily many isolated vertices, has an exact burning decision algorithm in polynomial time even from binary component orders and isolate count. This graph corollary concerns ordinary burning, not reveals. We count nontrivial components toward the two-component cap and reserve one ignition per isolate.

## Near a sum cut, choose only an integer partition

Fix a count \(q\) and a nonnegative deficit \(\delta\). If the selected ranks are \(b_1<\cdots<b_q\), write \(b_j=j+e_j\). These offsets are nonnegative and nondecreasing, and \(e_q\le m-q\). Because consecutive distinct integers increase by at least one,
\[
 \sum_{j=1}^q e_j\ \le\ \sum_{j=1}^q(a_{j+e_j}-a_j)=\delta .
\]
Consequently every candidate can be enumerated by the ordinary integer partitions of all numbers from 0 through \(\delta\): reverse the positive parts into nondecreasing order, pad them on the left with zeros to length \(q\), reject an excessive part or length, and test the exact displayed deficit. There is no need to expand a binary-long prefix: all but at most \(\delta\) offsets vanish, and each affected rank is found by summing interval lengths until its interval is located. The prefix sum \(L_A(q)\) is similarly computed by arithmetic-series formulas. Every surviving enumeration gives a valid subset, and the distinct offset lists give distinct subsets.

If \(r\) chosen members lie beyond the first \(q\) ranks, the same number of first-\(q\) ranks are omitted. Their contribution to the rank deficit is at least
\[
 (q+1+\cdots+q+r)-(q-r+1+\cdots+q)=r^2 .
\]
Thus only \(r\le\lfloor\sqrt{\delta}\rfloor\) elements cross in either direction. Moreover, in actual value coordinates, each removed value \(x\) and inserted value \(y\) straddle the cutoff and satisfy \(y-x\le\delta\): match this \(x,y\) together and the other removed and inserted values arbitrarily, and all other differences are positive. This localizes both kinds of changes to within \(\delta\) of the cutoff. Splitting the original pool at rank \(q\) produces a prefix and suffix each with at most \(p\) intervals, and then at most \(2\lfloor\sqrt{\delta}\rfloor\) insertions/deletions in each; hence each new pool has at most \(p+2\lfloor\sqrt{\delta}\rfloor\) intervals. All are represented using binary endpoints. The enumeration size is sharp for this exact method: without holes, if \(q,m-q\ge\delta\), every partition of \(\delta\) gives a different feasible split, since all rank increments cost exactly one.

## Exact binary leaves with succinct witnesses

Let the intervals be \([a_j,b_j]\) with lengths \(w_j=b_j-a_j+1\), and let \(x_j\) count entries sent to the first color from interval \(j\). For any \(0\le x_j\le w_j\), its possible sums are exactly all integers between
\[
 \ell_j(x_j)=a_jx_j+x_j(x_j-1)/2,\qquad
 u_j(x_j)=b_jx_j-x_j(x_j-1)/2 .
\]
Indeed, beyond the smallest \(x_j\)-subset the excess \(g\) can be any integer in \([0,x_j(w_j-x_j)]\): use nondecreasing offsets of size \(\lfloor g/x_j\rfloor\) on the initial entries, and one larger on the last \(g\bmod x_j\) entries. When \(x_j=0\) there is just sum zero. The resulting subset is the union of at most two intervals. For fixed counts, the sum of the independent integer ranges is the whole interval \([\sum_j\ell_j,\sum_j u_j]\). A particular total in that interval is apportioned to the runs by filling their excess budgets in order, without iteration through individual integers. The set and its complement therefore have succinct interval descriptions.

For prescribed first count \(q\) and first sum \(s\), enforce \(\sum_jx_j=q\), the run bounds, and \(\sum_j\ell_j(x_j)\le s\le\sum_j u_j(x_j)\). Conditional on total agreement, the second color is determined. This is convex quadratic integer feasibility: the lower sum is convex and the upper sum is concave. To cover two bins from capacities \(f(j)=2t+2j-1\), take \(A\) to be the surviving indices and \(T=\sum_{j\in A}f(j)\). Make the first count free and use one extra integer coordinate \(s\). In addition to the same run bounds and convex inequalities impose
\[
 g_1\le (2t-1)\sum_jx_j+2s\le T-g_2.
\]
These are affine inequalities and enforce all capacity congruences by the same \(x_j,s\). Unused capacities may be assigned to either bin without losing feasibility, since each capacity is positive. This covers the shifted case with any \(t\ge0\), without slack, ratio or large-gap hypotheses.

The number of variables is at most \(p+1\), all coefficients have polynomially bounded binary descriptions, and the variables can be bounded by the obvious finite extrema. [Heinz's convex integer optimization theorem](https://doi.org/10.1016/j.jco.2005.04.004) gives a uniform bit-polynomial exponent, with the dimension in a parameter factor. It gives an integer point when feasible via convex optimization with a constant or affine objective. This invokes convexity of the interval formulations, not convexity of the earlier general run-endpoint constraints. The intervals in this solver have **fixed binary endpoints**; making them additional variables generally creates bilinear terms, so this does not directly eliminate variable marked holes.

## Exact near-tight branches and a mixed sufficient certificate

At a tight cut \(S\), enumerate its possible union via rank offsets, and solve the two resulting smaller prescribed-partition instances on that union and its complement. Accept exactly when some candidate admits both subpartitions. This is exact when both children have at most two colors, giving both advertised fixed-color regimes. If a child has just one color, its only checks are count and total. A choice of a tight cut does not remove any feasible assignment, because every feasible assignment realizes that designated subset's sum. There is no need to try more than one eligible cut to obtain exactness in these two regimes: in the four-color case use a balanced cut. Detecting such cuts by scanning subsets costs only a factor in the color count.

More generally one may recursively use these tight cuts with the same budget \(D\). The number of intervals along a branch is at most \(p+2(d-1)\lfloor\sqrt D\rfloor\), the depth at most \(d-1\), and the local number of candidates at most \(\sum_{a=0}^D p_{\mathbf Z}(a)\), where \(p_{\mathbf Z}\) is the ordinary partition function. This gives a bounded search tree in \(d,D\), apart from bit-polynomial work in each node and the parameter-factor binary solver at leaves. One can reject any node with a negative deficit, and accept a node that satisfies the [deterministic interior partition criterion](../interior-unequal-partitions-4192/theorem.md) after translation to the interval from its smallest to largest entry. The number of holes in that enclosing integer interval is its span size minus pool size and can be computed without expanding it. A branch with neither an applicable split nor an exact/proved leaf test is unresolved; it must not be treated as infeasible. If an interior leaf is accepted, expanding its partition uses the earlier theorem's polynomial-in-explicit-length construction, not the succinct binary witness claim.

**Strict separation from fractional feasibility, with one hole and deficit one.** For any integer \(M\ge1\), take \(A=[1,M+5]\setminus\{M+3\}\), counts \((M,2,2)\), and targets
\[
 L_A(M)+1,\quad 2M+3,\quad2M+8 .
\]
The first color has deficit one, and the unique candidate is \([1,M-1]\cup\{M+1\}\) (the empty first interval is allowed). The remaining values, relative to \(M\), are \(0,2,4,5\). No pair sums to 3, so the instance is impossible. It is fractionally feasible: keep the first color fixed and interpolate between the minimum pair of sum 2 and maximum pair of sum 9 to give the second color sum 3, with the remaining fractional mass in the third color. Thus every fractional subset inequality holds. This is an unequal-sum obstruction, not a counterexample to an equal-sum conjecture.

## Graph Burning application

Fix a horizon \(k\) and \(t\) isolates. When \(k<t\), there is no cover. Otherwise reserve the \(t\) smallest radii for isolates; exchanging with any larger radius used on an isolate can only increase coverage of its former nonisolated assignment, as in [4184](../shifted-gap-cover-regimes-4184/theorem.md). For each path or cycle of length \(g\), a set of radii covers it if and only if its total capacity \(\sum(2r+1)\) is at least \(g\): necessity is a union upper bound on individual balls, and sufficiency partitions the vertices in order into contiguous arcs or intervals of lengths at most those capacities, using ball midpoints. The standard radius cover characterization is for ordinary Graph Burning; no online claim is used. Thus with up to two nontrivial components use the binary solver on the interval of shifted radii (or a total mass test when only one exists). With a fixed marked geometry and at most two residual gaps, apply the same solver to the now-fixed surviving interval/hole list; arbitrary marked choices are not thereby eliminated.

For the graph corollary, the surviving index pool has no extra holes, so even the convex solver is unnecessary. Let \(m=k-t\). At first-bin count \(q\), the attainable capacity totals are the integer step-two interval from
\[
 M_-(q)=q(2t+q)\quad\hbox{to}\quad M_+(q)=q(2t+2m-q),
\]
with parity \(q\). Both functions are nondecreasing on \(0\le q\le m\). In each parity \(e\in\{0,1\}\), round \(g_1\) upward and \(T-g_2\) downward to numbers of parity \(e\) to form \([\alpha_e,\beta_e]\). Discard the parity if this range is empty. Binary search for the smallest \(q\) with \(M_+(q)\ge\alpha_e\) and largest \(q\) with \(M_-(q)\le\beta_e\), rejecting a missing endpoint. A \(q\) of parity \(e\) in the two-endpoint range exists exactly when that parity is feasible. This uses \(O(\log(m+1))\) arithmetic comparisons per horizon.

The optimum for the two-component-plus-isolates class follows by binary search from monotonicity, using the total vertex count as a valid upper bound when nonempty; the empty graph is terminal. Its described input is binary, so even very long components need not be explicitly generated for the decision.

## Prior work and reproduction

[Hoory–Kotlar Sections 3–5](https://arxiv.org/html/2605.06071v1#S5) supply the fractional subset inequalities and study equal-sum, small-part and growing-part directions. [4192](../interior-unequal-partitions-4192/theorem.md) gives a sufficient strong interior margin even with holes; the present cut split works at the opposite end. [4191](../bounded-run-compression-4191/theorem.md) gives a general, nonconvex bounded-dimensional certificate; its generic formulation does not give the binary convex solver. [Kobayashi–Otachi](https://doi.org/10.1007/s00453-022-00962-8) and [4182](../max-leaf-fpt-4182/theorem.md) give the graph-burning setting. [Bessy–Bonato–Janssen–Rautenbach–Roshanbin, Burning a Graph is Hard](https://doi.org/10.1016/j.dam.2017.07.016) give polynomial-time algorithms for an explicit fixed number of path components; [Tan–Teh](https://doi.org/10.1016/j.amc.2022.127574) discuss the exact ordinary two-path square-order exception. [Vertex-Weighted Graph Burning, Appendix A.3](https://arxiv.org/pdf/2612.02839#page=27) gives a separate explicit-vertex path-forest algorithm parameterized by the horizon. The distinction here is bit complexity for binary component orders and the isolate count, and the arbitrary fixed-hole convex binary criterion, not a first ordinary two-path algorithm. We do not claim an exhaustive historical-priority search, all prescribed partitions, or fully general burning with zero-weight isolates.

Run \(\mathtt{node\ check.cjs}\) for 53,946 exact rank-boundary comparisons, 5,994 binary run-sum tests, 732 three-color exhaustive comparisons and 400 one-hole obstructions. The checker enumerates small run count vectors as an independent finite comparison rather than implementing a general convex integer optimizer.


**Independent internal audit.** A separate referee independently reconstructed the binary convex solver, deficit enumeration and feasibility obstruction, checked the graph reduction and prior scope, and reran the supplied checks plus 1,852,448 no-hole shifted target-ranges. No external peer review.
