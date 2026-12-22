# Quadratic lower bound for eventual tree domination of even-vertex paths

**Main theorem.** The worst-case threshold for normalized homomorphism domination of an odd-m-edge path by arbitrary trees is quadratic, not linear. In particular the previously proved general sufficient threshold \(4m^2-6m\) (repository 4209) has the correct order of growth. The lower bound is already witnessed by spiders with many 2-edge arms, one 1-edge arm, and one long arm. This is true nondomination via a necessary condition on every exact forest LP certificate, not a failure of any restricted map architecture.

Primary forest criterion: Behague–Crudele–Noel–Simbaqueba, arXiv:2305.16542v2, https://arxiv.org/html/2305.16542v2, Theorem 2.15 and Lemma 2.6. Original Conjecture 8.1 is qualitative eventual domination for each fixed even-vertex path. It was previously proved in repository 4100, with quadratic upper bound in 4105 and sharper upper in 4209. Their work and these internal proofs do not previously give the quadratic-order lower; earlier adjacent-hub lower bounds 4120 and successors were asymptotic to \(2m\). The present result resolves the order-of-growth strengthening negatively for linear and all subquadratic thresholds. The stronger spectral constant and exact source family threshold are established in §5. Targeted prior-art search completed December 22, 2026; no matching quadratic lower result found.

## 1. Source and folded target

Let \(m=2H+1\) with \(H\ge4\). Take an integer \(1\le p<\lfloor H/2\rfloor\). The source \(T\) is a spider with \(p\) arms of length two, one arm of length one, and one arm of positive integer length \(L\). Write \(E=2p+1+L\) and \(e=E/m\).

**Theorem.** If \(T\) dominates the \(m\)-edge path in normalized homomorphism density, then
\[
 E/m\ge (p+1)/2.
\]
Consequently for all sufficiently large odd \(m\), there exist nondominating trees with
\[
 E=(1/8-o(1))m^2.
\]
If \(N(m)\) denotes the least integer such that all trees with \(E\ge N(m)\) dominate the \(m\)-edge path, then \(N(m)=\Theta(m^2)\) along odd \(m\). More explicitly, \(\liminf_{m\to\infty,\;m\text{ odd}}N(m)/m^2\ge1/8\), while prior 4209 gives \(\limsup\le4\).

Proof. Suppose a domination certificate exists. By the exact forest LP criterion, there is a probability distribution on homomorphisms to the ordinary target path on vertices 0,…,m with expected load \(E/m\) on each target edge and expected occupancy at most \(E/m\) at each target vertex. Fold by reflection about midpoint: map target vertex \(i\) to \(\min(i,m-i)\). The folded graph has vertices 0,…,H, ordinary edges between consecutive levels, and a loop at H. Each ordinary folded edge has expected load \(2e\), the loop \(e\), and each folded vertex occupancy at most \(2e\). For every folded level \(i\ge1\), expected degree-incidence load is \(4e\) (including the top loop twice); hence the expected original source charge \(\deg_T-2\) at this level is nonnegative.

The hub has degree p+2, charge+p. All leaves charge −1 and all other vertices charge zero. Let \(q_i\) be the hub label distribution on folded levels, \(r_i\) the average label distribution of the p length-two leaves, \(s_i\) the length-one leaf distribution, and \(l_i\) the long-arm leaf distribution. Nonnegative charge at every folded interior \(i\ge1\) gives
\[
 p(q_i-r_i)\ge s_i+l_i\ge s_i. \tag{1}
\]
This uses the charge of every source vertex; no independence or orientation constraints are imposed. Individual length-two leaf maps may be arbitrarily different.

## 2. Two-step graph forces a single hub label

Order the folded levels instead by their two-step reach graph, ignoring self-reach:
\[
 0,\ 2,\ 4,\ \ldots,\quad\text{then the opposite parity in descending order down to }1.
\]
The middle connection is the adjacent pair H−1,H, realized by using the top loop in a two-step walk. This order is a simple path of all H+1 levels, and **exactly** describes the possible distinct endpoints of a two-step folded walk: ordinary steps give difference two, and the top loop gives just H−1↔H. Denote the order by \(\sigma(0),\ldots,\sigma(H)\), and reindex all distributions by \(\sigma\) for this section.

Any one-step folded edge, including its top loop, joins order indices k,t satisfying
\[
 k+t\in\{H,H+1\}. \tag{2}
\]
To check directly, \(\sigma^{-1}(2a)=a\) and \(\sigma^{-1}(2a+1)=H-a\) for every admissible level. An edge between 2a and 2a+1 gives sum H; an edge between 2a+1 and 2a+2 gives H+1. At H the loop gives H when H even and H+1 when H odd. These formulae also show the two-step graph's last index H is the original folded level 1.

For \(k=1,\ldots,H\), consider the tail of this reordered path consisting of indices k,…,H. By summing (1) there,
\[
 p\big(\sum_{i\ge k}q_i-\sum_{i\ge k}r_i\big)\ge \sum_{i\ge k}s_i.
\]
The joint law of the hub and a uniformly randomly selected one of its p length-two leaves is a coupling of q and r supported on self-pairs and adjacent pairs in the reordered two-step path. Thus the difference in parentheses is the net probability crossing the unique cut from tail to prefix. This is bounded above by \(q_k\), as only order state k can cross from tail to prefix. By (2), whenever the hub has order index ≤H−k the one-edge leaf has order index ≥k. Writing \(Q_t=\sum_{i=0}^{t}q_i\), we deduce
\[
 p q_k\ge \sum_{i\ge k}s_i\ge Q_{H-k}
       \qquad (1\le k\le H). \tag{3}
\]
This is the main necessary transport inequality.

Put \(K=\lfloor H/2\rfloor\) and let \(a=Q_K\). For each \(1\le k\le K\) we have \(H-k\ge K\), and hence (3) forces \(p q_k\ge a\). Summing,
\[
 p a\ge p\sum_{k=1}^K q_k\ge K a.
\]
Since p<K, this forces a=0. In particular q_1=0; (3) at k=1 then forces \(Q_{H-1}=0\). Hence \(q_H=1\). Translating back from reordered indices, the hub is at folded level 1 with probability one.

## 3. Edge-load bottleneck, genuine nondomination

At every folded interior level other than 1, the expected positive hub charge is zero, so nonnegative charge excludes all leaves at those levels. Each length-two leaf starting from hub level1 can reach only level1 or level3 (H≥4 avoids any top-loop exception here), hence must return to level1. The length-one leaf can reach only level0 or level2, hence must be at level0. At level1 the p length-two leaves exactly cancel the hub's +p charge, so the remaining long-arm leaf cannot lie there either. As no leaf may occupy any other positive level, the long leaf is also forced to level0.

Each length-two arm returning to level1 traverses twice either edge 0–1 or edge 1–2; the length-one arm uses edge 0–1. The long arm from hub level1 to its leaf level0 must traverse edge 0–1 at least once. Thus in every map the first two folded ordinary edges together receive at least \(2p+2\) traversals. Their combined expected capacity is \(4e\). Consequently \(e\ge(p+1)/2\), proving the claimed necessary inequality.

Finally choose \(p=\lfloor H/2\rfloor-1=m/4+O(1)\) for large odd m. Let \(E_0=\lceil m(p+1)/2\rceil-1\) and \(L=E_0-2p-1\), positive for all sufficiently large m. Then \(E_0/m<(p+1)/2\); domination impossible by the preceding argument. Moreover \(E_0=(1/8+o(1))m^2\). Hence \(N(m)>E_0\). The known 4209 upper bound completes the quadratic-order statement. QED.

## 4. Stronger finite information and scope

For fixed m and p below floor(H/2), the proof forces **hub label exactly 1 and every short length-two leaf to return to it**, in every possible certificate, with both other leaves at zero. There is no restriction on L beyond positivity. The argument is a folded-capacity **necessary** condition only; no claim of sharp constant 1/8 or sufficiency at e=(p+1)/2. In particular it applies to arbitrary independent arm choices, arbitrary within-arm reversals, random hub labels, and all homomorphism distributions. As the forest LP is necessary and sufficient, its impossibility implies some finite nonempty host graph witnesses the normalized inequality's failure, without constructing the witness explicitly here.

The exact algebraic obstruction is not the prior all-root depth synchronization barrier, which had actual domination through 4147. Here the source's short arms' actual reach is intrinsically constrained, and no synchronization assumption occurs. Nor does the previous equal-size spider classification imply this result: the long-arm length here grows quadratically with m. Independent cold mathematical audit passed.


## 5. Spectral strengthening and exact finite threshold for the forcing range

The elementary p<floor(H/2) hypothesis can be replaced by
\[
 1\le p<\rho_H:=\frac{1}{2\sin(\pi/(4H-2))}.
\]
In this range, for H≥4, the exact result is
\[
 S(p,L)\succcurlyeq P_{2H+2}
 \quad\Longleftrightarrow\quad E/(2H+1)\ge(p+2)/2.
 \tag{4}
\]
Consequently \(\liminf_{m\to\infty,\;m\ {\rm odd}}N(m)/m^2\ge1/(2\pi)\), strengthening the earlier elementary 1/8 bound.

**Spectral forcing.** In sigma order, inequality (3) for k=1,…,H−1 implies \(p q'\ge M q'\) entrywise with \(q'=(q_1,\ldots,q_{H-1})\) and symmetric nonnegative matrix \(M_{kj}=1_{k+j\le H}\). M is irreducible because row/column 1 are all ones. Let n=H−1. We have \((M^2)_{ij}=n+1-\max(i,j)\), hence reversal of rows and columns turns M² into the matrix \(C_{ij}=\min(i,j)\). Its inverse is tridiagonal: diagonal entries 2 except last entry 1, and adjacent off-diagonals −1, as seen by factoring C=DD^T with D lower triangular of ones. Its eigenvectors have entries \(\sin(j\theta)\), j=1,…,n, with eigenvalues \(2-2\cos\theta\), where the left boundary is y_0=0 and right boundary y_{n+1}=y_n. Thus \(\theta=(2k-1)\pi/(2n+1)\), k=1,…,n, giving n distinct eigenvalues, verifying the full spectrum. The smallest inverse eigenvalue is \(4\sin^2(\pi/(4n+2))\). Therefore \(\rho(M)=\sqrt{\lambda_{\max}(C)}=1/(2\sin(\pi/(4H-2)))=\rho_H\). Multiply \(p q'\ge Mq'\) by a strictly positive left Perron eigenvector. If p<rho_H, then q'=0. In (3), k=1 now gives Q_{H-1}=0, so q0=0 and q_H=1. This is exactly the earlier forced folded hub1 conclusion, under the sharper hypothesis.

**Exact necessity.** As before, all length-two leaves return to folded1, the length-one leaf and length-L leaf are forced to folded0. For L≥3, any walk from1 to0 uses at least three traversals of the first two ordinary edges together: if it reaches2 it crosses 1–2 at least twice and 0–1 at least once; otherwise all L of its traversals are on 0–1. Adding the 2p+1 short-arm traversals gives 2p+4, so 4e≥2p+4, proving necessity in (4). If L≤2, then E≤2p+3<m (indeed p<rho_H≤H−1 by row sums, hence p≤H−2), and no dominance follows by a host consisting of one edge and arbitrarily many isolated vertices: normalized density per edge is proportional to a power n^{−1−1/e(F)} on any nontrivial tree F. Thus E<m is necessarily excluded, and (4)'s edge ratio guard also fails.

**Exact sufficiency.** Suppose \(e\ge(p+2)/2\). For H≥4 and p≥1, this implies \(L=E-2p-1\ge m-1\) (the weakest p=1 gives L≥3m/2−3≥m−1 for m≥4). Construct folded maps as follows. Fix hub1 and short leaf0. Independently map each length-two arm by 1→0→1 or 1→2→1 with equal probability. The expected short loads are p+1 on edge0–1 and p on edge1–2. The long arm makes the sweep 1→H→0, adding one top-loop traversal if L is even and none if odd. The base walk has length \(2H-1+j\), where j=1 for even L and j=0 for odd L; this is at most L and has the correct parity. It visits every ordinary edge and the top vertex, with ordinary loads one on the first edge and two on all others. Combined expected loads on edges0 and1 are both p+2, on subsequent ordinary edges two, and top loop j. These are at most 2e (ordinary) and e (loop). Every interior charge is exactly zero, and the bottom charge is −2, safe since e≥1. The remaining spare long-arm length is nonnegative even. The sum of missing folded edge capacities equals this spare length. If positive, sample one folded edge with probability proportional to its deficit, and put all spare on it by backtracking on the sweep at that edge, or by repeated top loops if that edge was selected. The sweep visits every relevant edge and the top vertex, and vertex charges do not change because intermediate source degrees are two. This exactly meets all folded capacities in expectation. If spare zero, all deficits already vanish. Any folded map lifts along the source tree uniquely from either original lift of a chosen root, since reflection is a two-sheet path cover with the top loop corresponding to central edge; taking both lifts fairly gives original edge and occupancy certificate. This proves (4).

**Asymptotic constant.** For odd m=2H+1→∞ choose integer \(p=\lceil\rho_H\rceil-1\sim m/\pi\) (strictly smaller even if rho_H happens integral), and \(E_0=\lceil m(p+2)/2\rceil-1\) with L=E_0−2p−1 positive. By (4) this source does not dominate, and E0/m²→1/(2π). Prior upper remains 4m²−6m. No claim of optimal global constant; exact threshold only for this forcing range of p. Independent cold proof audit also passed for this spectral refinement and the exact spider family threshold.

Prior gate renewal: targeted December22 searches for the primary Behague et al. problem, even-path threshold, quadratic/linear tree domination, and spider lower bounds found original arXiv:2305.16542v2 and no matching published quadratic lower bound. Secondary MathDB problem entry still lists the qualitative conjecture as unresolved; not relied on as proof of novelty. Original authors' question is qualitative; the new statement is the optimal quadratic order and exact obstruction family, complementing the earlier internal quadratic upper proof.
