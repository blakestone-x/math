# Exponential excursion separation in uniform Eulerian circuits of the Hamming cube

Complete mathematical proof, 2 January 2027; source and independent review status below.

## 1. Statement and exact prior scope

Write \(Q_d=\{0,1\}^d\), with each undirected cube edge replaced by one labelled arc in each direction. A uniformly random cyclic Eulerian circuit is a directed cyclic arc list using every arc exactly once, with lists identified only by rotation. Fix the root \(o=0^d\). Its \(d\) excursions are the segments from one visit to \(o\) to the next; their lengths in arcs are \(L_{d,1},\ldots,L_{d,d}\). Let \(L_d=\min_i L_{d,i}\), and \(J_d=\#\{i:L_{d,i}=2\}\).

David Aldous and Jiangzhen Yu, *Random Eulerian Circuits*, Open Problems in Mathematics, volume 2 (2014), printed p. 4 example (b), ask for the shortest excursion law on the bidirected Hamming cube. Their introductory note records that the more general Eulerian-circuit question dates to 1996. Actual primary PDF: https://www.stat.berkeley.edu/~aldous/Papers/aldous_eulerian.pdf . Their separate fixed-dimensional torus conjecture is not the subject of this result.

An exact and essential antecedent is the He working paper *The shortest excursion of a uniform hypercube Eulerian circuit*, WRS-P006539, v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P006539/v/1/paper.pdf . Its Theorem 1 already gives an exact finite-dimensional inclusion-exclusion for the shortest length, and Theorem 2 proves
\[
 d_{\rm TV}(\mathcal L(J_d),\operatorname{Poisson}(1))=O(d^{-1}),
 \qquad \Pr(2<L_d\le d/8)=O(d^{-1}).
\]
It follows that \(L_d\) converges on the extended half-line to \((1-e^{-1})\delta_2+e^{-1}\delta_\infty\), an exact prior result not claimed anew here. Its section 3 explicitly says that the growing-branch bound is only a lower cutoff, not a finer asymptotic scale conditional on \(J_d=0\). The new contribution is the exponential localization of *all* non-digon excursions and hence an exact logarithmic scale on that growing branch.

Let \(\log\) denote the natural logarithm. For all sufficiently large \(d\), put
\[
 K=\lceil d/\log d\rceil,\qquad D=d-K,\qquad
 T_d=\left\lfloor 2^{D}/d^5\right\rfloor .
\tag{1}
\]

**Theorem.** With probability \(1-O(d^{-1})\), every root excursion has length either exactly two or strictly greater than \(T_d\). In particular, for each fixed \(0<\delta<1\),
\[
 \Pr\big(\exists i:\ 2<L_{d,i}\le 2^{(1-\delta)d}\big)=O(d^{-1}).
\tag{2}
\]
The shortest excursion has the distributional limit
\[
 \frac{\log L_d}{d\log2}\ \xrightarrow{\mathcal D}\
 (1-e^{-1})\delta_0+e^{-1}\delta_1 .
\tag{3}
\]
More precisely, on the branch \(J_d=0\), its normalized logarithm converges in probability to one, and on the branch \(J_d>0\) its shortest length is exactly two. With probability \(1-O(d^{-1})\) *simultaneously* for all non-digon excursions,
\[
 1-\frac{K+5\log_2 d+O(1)}{d}
 < \frac{\log_2 L_{d,i}}{d}
 \le 1+\frac{\log_2 d}{d}.
\tag{4}
\]
This is a logarithmic scale result, not an identification of the true relative lengths on the scale \(2^d/d\), or on the mean excursion scale \(2^d\). In particular the limiting multiplicative law of the shortest long excursion remains open.

Alper Ferudun's recent result *Excursion Lengths in a Uniform Eulerian Circuit of the Complete Graph: Aldous's Conjecture Holds if and only if i=o(n^{3/2})*, https://eulersolve.org/papers/amr-096-0015/ , DOI https://doi.org/10.5281/zenodo.23051216 , concerns the bidirected complete graph, not the Hamming cube, and explicitly excludes this example. Our adaptive distance barrier is specific to the cube's distance layers.

## 2. Uniform circuit sampling, with conditional transition bounds

We recall the BEST last-exit construction, in the exact convention of Aldous–Yu p. 1 and WRS-P006539 appendix A. Choose a uniform spanning tree of the undirected cube, orient it toward \(o\), and independently choose a uniform order of the \(d-1\) non-tree outgoing arcs at each non-root vertex, followed by its designated tree arc. At \(o\), order all \(d\) exits uniformly. Start from \(o\) and take the next unused outgoing arc in the order on every visit.

For clarity, this produces a full rooted Eulerian list and is bijective with the tree/order data. A finite balanced directed graph cannot exhaust its exits at a non-root current endpoint because its used incoming count would be one higher than its used outgoing count. If the walk runs out of root exits before using all arcs, its unused arcs form a balanced graph; any non-root vertex with an unused exit has its last tree arc unused. Following that arc forces an unused exit at its parent, and iterating reaches the root, contradicting exhaustion of its exits. Conversely the last exits of a full tour form a tree toward the root: along a non-root last-exit arc the last-exit times strictly increase unless it arrives at the root, so no cycle can occur. The remaining orders are recovered from the tour. Each tree admits the same number of orderings. Thus every rooted arc list has the same probability. A cyclic tour has exactly \(d\) distinct rooted lists (one cut at each root departure), and so the resulting cyclic tour is uniform as well.

Write \(X_t\) for the current vertex after \(t\) arcs, \(e_t(v)\) for the number of departures from \(v\) already made by time \(t\), and
\[
 \tau=\inf\{t\ge0:\ \max_v e_t(v)\ge K\},
\tag{5}
\]
with \(K\) from (1). Reveal the entire spanning tree first, and subsequently reveal only each next stack arc when it is used. Let \(\mathcal F_t\) contain that tree and the first \(t\) arcs. Conditional on an actually observed history with \(t<\tau\), the unresolved order of each stack is uniform over the remaining non-tree exits (followed by its tree exit). This follows by elementary conditional permutation symmetry: the observed prefix only prescribes the initial portions of individual stacks and the tree, and the deterministic exploration makes no additional restriction on their unobserved suffixes.

For the current vertex \(v=X_t\neq o\), at least \(d-1-e_t(v)\ge d-K=D\) non-tree options remain. At the root at least \(d-e_t(o)\ge D+1\) exits remain. None of the last tree exits can be forced before \(\tau\). For every target \(w\), deterministic or chosen measurably from \(\mathcal F_t\), precisely \(r=\operatorname{dist}(X_t,w)\) of the \(d\) full cube exits decrease distance to \(w\). Therefore, regardless of the observed tree and all revealed arrows,
\[
 \Pr\big(\operatorname{dist}(X_{t+1},w)=r-1\mid\mathcal F_t\big)
 \le r/D\qquad(t<\tau).
\tag{6}
\]
The other distance change is exactly \(+1\), since a cube arc flips one coordinate. This is an adaptive conditional estimate, not an assertion that the walk or its distances form a homogeneous Markov chain.

## 3. A uniform adaptive gambler's ruin estimate

We prove the hitting estimates needed for (6). Assume \(D\) is sufficiently large and set \(m=\lfloor D/2\rfloor\). For \(j=0,\dots,m-1\), define
\[
 a_0=1,\qquad a_j=\prod_{i=1}^j\frac{i}{D-i}
 =\binom{D-1}{j}^{-1},
 \qquad A=\sum_{j=0}^{m-1}a_j.
\]
Put \(h(0)=1\), \(h(m)=0\), and for \(1\le r\le m-1\) set
\[
 h(r)=A^{-1}\sum_{j=r}^{m-1}a_j.
\tag{7}
\]
This is decreasing, nonnegative, and satisfies the exact harmonic identity
\[
 h(r)=\frac rD h(r-1)+\left(1-\frac rD\right)h(r+1)
 \qquad(1\le r<m),
\]
because \(h(r-1)-h(r)=a_{r-1}/A\), \(h(r)-h(r+1)=a_r/A\), and \(a_r/a_{r-1}=r/(D-r)\).

Fix a target \(w\) measurable at some initial time \(\sigma\), where \(\sigma\) is a bounded stopping time no later than the deterministic horizon \(T_d\). For a start at distance \(r\in[1,m-1]\) and \(\sigma<\tau\), stop the distance process at its first hit of \(0\) or \(m\), the cap \(\tau\), or the horizon \(T_d\), whichever comes first. By (6) and the decrease of \(h\), the stopped \(h\) process is a supermartingale. The terminal value equals one if the target is hit before reaching \(m\) and no later than the cap or horizon; otherwise it is nonnegative. Conditional on the initial history, the probability of this event is consequently at most \(h(r)\). This argument uses bounded stopping times; even if the final transition triggers the cap, it was generated from a prior time strictly below the cap and satisfies (6).

With an absolute constant \(C\), for sufficiently large \(D\),
\[
 h(1)\le C/D,\qquad h(2)\le C/D^2,\qquad
 h(m-1)\le C D\,2^{-D}.
\tag{8}
\]
Here is an explicit uniform proof. For \(j+1\le \lfloor D/4\rfloor\), the ratio \(a_{j+1}/a_j=(j+1)/(D-1-j)\le1/2\) for large \(D\). For the subsequent \(j+1\le m-1\), the ratio is at most one. Thus the sum from \(j=r\) to the end, for \(r=1,2\), is at most \(2a_r+D2^{-\lfloor D/4\rfloor+r}a_r\le3a_r\) for large \(D\). Since \(A\ge1\), this yields the first two bounds. The coefficient \(\binom{D-1}{m-1}\) is either a maximum binomial coefficient or an adjacent coefficient at least half the maximum. The maximum is at least \(2^{D-1}/D\), proving the third bound.

Now permit a start at \(r=1\) or \(2\) and ask whether the target is reached at any time up to the cap and horizon, with no restriction on intermediate distances. The initial attempt before reaching \(m\) has probability at most \(h(r)\). Any further target hit must be preceded by a down-crossing from distance \(m\) to \(m-1\), followed by hitting zero before the next return to \(m\). At every such crossing (provided it occurs before the cap) the conditional bound is at most \(h(m-1)\). There are at most \(T_d\) possible crossing times. More formally sum over deterministic times after the initial stopping time; the event of a crossing is measurable at that time, and conditional on it the stopped argument applies. The union bound gives
\[
 \Pr(\text{hit }w\text{ by }T_d\wedge\tau
      \mid\mathcal F_\sigma)
 \le h(r)+T_dh(m-1)
 \le
 \begin{cases}
 C'/d,&r=1,\\
 C'/d^2,&r=2.
 \end{cases}
\tag{9}
\]
Indeed \(D/d\to1\) and \(T_dD2^{-D}\le D/d^5=O(d^{-4})\). The same statement is valid when the process is conditioned on all its preceding history and the entire initial tree. If \(\sigma=T_d\wedge\tau\) and \(r>0\), the hit probability is zero. Thus boundary cases of the crossing argument require no further estimate.

## 4. The visit cap is exponentially unlikely before the horizon

The estimate (9) applies even when the target is a vertex newly encountered by the walk: after a first visit its label is known and remains fixed for the conditional argument.

For a vertex \(w\) reached at a stopping time \(\sigma\le T_d\wedge\tau\), consider the successive departures from it and returns to it before \(T_d\wedge\tau\). Once it departs while below the cap, the distance is one. If this departure already lands at the cap or horizon, there can be no additional return; otherwise (9) applies conditionally at its endpoint. Hence the conditional chance of an additional return before cap and horizon after each visit is at most \(C'/d\), uniformly in its history. Induction at the successive bounded stopping times of visits and departures gives
\[
 \Pr(\text{at least }K-1\text{ additional visits after }\sigma
       \text{ by }T_d\wedge\tau\mid\mathcal F_\sigma)
 \le (C'/d)^{K-1}.
\tag{10}
\]
The event here counts distinct visits separated by a departure, not occupancy at repeated clock times. No independence of visits is assumed; the bound is a product of uniform conditional estimates.

If \(\tau\le T_d\), some vertex has made \(K\) departures by time \(\tau\). It has therefore had its first visit followed by at least \(K-1\) additional visits by this time (indeed before its last departure). The time of its first visit is one of \(0,\dots,T_d\). For each deterministic time \(t\) in this range, condition on \(\mathcal F_t\) on the event that \(t\le\tau\) and that \(X_t\) is newly visited. The target is then the known vertex \(X_t\), so (10) bounds the corresponding event. Summing over first-visit times avoids any need for independence among targets, and yields
\[
 \Pr(\tau\le T_d)\le (T_d+1)(C'/d)^{K-1}.
\tag{11}
\]
Taking logarithms, the right side is at most
\[
 \exp\{D\log2+O(1)+(K-1)(\log C'-\log d)\}
 =\exp\{-(1-\log2+o(1))d\}.
\tag{12}
\]
We used \(K=d/\log d+O(1)\) and \(D/d\to1\). In particular the cap failure probability is exponentially small with an absolute positive rate for all large \(d\).

## 5. Exchangeability at the root and the exponential gap

The cube is bipartite and has no loops, so every root excursion has a positive even length. In the rooted list generated by BEST, if the first root excursion is not the digon, the first two flips occur in different coordinates. Thus at time two the current vertex has distance two from the root. For large \(d\) the cap cannot have been reached in two steps because \(K>2\). Conditional on the first two arcs and the tree, the second line of (9) bounds the chance of reaching the root by \(T_d\wedge\tau\) from that distance. Adding (12) gives the unconditional estimate
\[
 \Pr(2< L_{\rm first}\le T_d)
 \le C'/d^2+\Pr(\tau\le T_d)=O(d^{-2}).
\tag{13}
\]
We need no conditioning of the stack distribution after complete earlier excursions.

Each cyclic tour has exactly \(d\) distinct cuts at a root departure. Uniformity of rooted lists makes this cut uniform conditional on the cyclic circuit. Equivalently rotation of a rooted list to its next root departure is a bijection of rooted lists preserving their uniform law. For any set of lengths \(\mathcal B\), therefore,
\[
 \mathbb E\#\{i:L_{d,i}\in\mathcal B\}
 =d\,\Pr(L_{\rm first}\in\mathcal B).
\]
Using (13) and the elementary bound on the probability of a positive integer count proves
\[
 \Pr(\exists i:2<L_{d,i}\le T_d)=O(d^{-1}).
\tag{14}
\]
Since \(\log_2 T_d=d-K-5\log_2 d+O(1)\), this implies (2), and every excursion is trivially bounded above by the total number \(d2^d\) of arcs. This gives the simultaneous estimate (4). The stronger lower bound has loss only \(O(d/\log d)\) in the exponent.

For the shortest length, \(\sum_i L_{d,i}=d2^d\), so always \(L_d\le2^d\). When \(J_d>0\), \(L_d=2\) exactly. On \(J_d=0\) and outside the exceptional event (14), \(T_d<L_d\le2^d\). By the exact prior WRS-P006539 Theorem 2, \(\Pr(J_d=0)=e^{-1}+O(1/d)\), so the exceptional event has conditional probability \(O(1/d)\) also given \(J_d=0\). We have thus proved the claimed conditional logarithmic law and the unconditional limit (3). There is a useful quantitative interpretation: if \(I_d=\mathbf1_{\{J_d=0\}}\), then with probability \(1-O(1/d)\),
\[
 \left|\frac{\log_2 L_d}{d}-I_d\right|
 \le \frac{K+5\log_2d+O(1)}d.
\]
This pairs the exact prior digon law with the newly established exponential location of the other branch.

## 6. Optional independent check of the imported digon limit, not a novelty claim

The prior's Poisson approximation can be imported directly. Its weaker limiting assertion is also transparent from the BEST count, which verifies that the root-order convention matches our use of the prior.

For a balanced directed graph \(H\) with labelled arcs, strongly connected on its active vertices, the tree/order bijection gives the number of cyclic tours as \(t_o(H)\prod_v(q_v-1)!\), where \(q_v\) is outdegree and \(t_o\) counts rooted in-arborescences. For a prescribed set of \(s\) distinct root-neighbor digons, with fixed \(s\) and \(d>s+1\), replace each digon by a distinct labelled loop at the root. This is a bijection between tours containing the prescribed digons as complete excursions and tours of the modified graph, since expanding a loop restores the consecutive two-arc excursion. Its root degree remains \(d\), each affected neighbor degree decreases to \(d-1\), and every other degree is unchanged. Loops never occur in a rooted tree, so the tree count of the modified graph is precisely the number of undirected cube spanning trees avoiding the \(s\) specified root edges. The ratio of the cyclic-tour factorial products is \((d-1)^{-s}\). The modified graph is connected for large \(d\): e.g. a root bond deleted in coordinate \(i\) can be bypassed by the other three sides of its square using one of the at least two coordinates with intact root bonds. Thus the exact occurrence probability is
\[
 (d-1)^{-s}\Pr_{\rm UST}(\text{none of the }s\text{ root edges occurs}).
\]
By cube edge-transitivity each undirected edge occurs in the tree with probability
\((2^d-1)/(d2^{d-1})\le2/d\), since every spanning tree has \(2^d-1\) edges. The avoidance probability is between \(1-2s/d\) and one. Hence the factorial moments of \(J_d\) satisfy
\[
 \mathbb E(J_d)_s =\frac{(d)_s}{(d-1)^s}(1+O_s(d^{-1}))\longrightarrow1.
\]
This proves the Poisson(1) limit by the standard factorial-moment criterion. To see directly that no moment-indeterminacy issue arises, all fixed ordinary moments converge by the Stirling relations, higher moments give uniform integrability of lower moments and tightness, and the Poisson law is moment determinate because its exponential moment is finite near zero. The quantitative total-variation theorem remains the credited prior's stronger result; this elementary recheck is only to confirm consistent conventions.

## 7. Prior and audit status

Current public source gate: Aldous–Yu actual p4(b) and exact WRS-P006539 v1 Dec10 Theorems 1–2 and section 3 (actual PDF read). Ferudun EulerSolve AMR-096-0015 actual current paper record expressly excludes cube and torus. Fresh independent live native dual mathematical statement rankings on January 2, 2027, 17:38 UTC, AIRR 5,411 records and WRS 14,045 records: the top WRS hit was the exact partial antecedent WRS-P006539, subsequently read in full relevant passages. No other matching exponential-scale excursion theorem was identified in either catalogue. Direct independent current searches on cube Eulerian excursions returned the original Aldous–Yu question and the Ferudun complete-graph paper; no exact exponential lower gap was found. The previous Poisson result and its linear-in-\(d\) gap are expressly credited. This is not a first answer to the broad shortest-excursion question, but a sharper asymptotic theorem for its diverging branch. The director's live canonical own gate at 86a65b7e025c2cbb001e3ed6db6022f649f80d15 covered the complete relevant Combinatorics, Discrete Mathematics, Graph Theory, Probability, Statistics and Theoretical Computer Science trees. The closest own prior, Ferudun–Aldous–Yu Eulerian Excursion Joint Local Extreme Laws (25 December 2026), actual manuscript at 6816b702, is only the complete bidirected graph and expressly excludes the cube. No exact own match. The director and the combinatorics and discovery reviewers independently reconstructed and accepted the complete 18,255-byte mathematical manuscript: conditional last-exit stacks, adaptive distance domination, binomial harmonic barrier, stopping and first-visit cap union, root-cut symmetry, imported Poisson limit and optional contracted-digon check. Final changes are scope and audit status only. No external review or priority guarantee.