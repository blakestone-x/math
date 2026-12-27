# All alphabet sizes: uniform extension of the lag-block synchronization theorem

Two-independent-internal-audit companion to the exact 37059B fixed-alphabet proof, SHA256 ca17aefd9fa801da4af96ed8735a1735bf93438ec8924cf877edf58521b89edd:
 paper.md
It preserves that theorem and its extensive source/Cheng citations. This is not a separate named problem solve. The parent proof and this companion passed independent internal mathematical audits. The two-step growing-alphabet companion has a separate technique; this lag-block argument in fact applies to the entire sequence of alphabet sizes.

## Statement

Replace the parent's fixed r≥2 by an arbitrary integer sequence r=r_n≥2. In the injective-row model assume only the necessary bound r≤n; in the independent-cell model there is no upper restriction. All conclusions of the parent theorem hold uniformly in this sense: along EVERY such sequence, conditional on the table, τ([n])/n converges in law and in all positive moments, in probability over the table, to sum of independent exponentials of rates binom(j,2), j≥2. Prescribed finite initial sets have joint exact holding law; arbitrary table-selected starts have the same uniform upper comparison, not a universal lower law. The proof below establishes every parameter change needed in §§2–4; §§5–8 then apply verbatim with the same deterministic uniform error bounds. No fixed-vs-growing crossover or first pair priority claim.

## 1. Parameter and query budget uniformity

Use as before
 d=ceil(20 log n/log r), A_0=4d, L=A_0+1,
 m=floor((log n)^2), P=ceil((log n)^4),
 M=ceil(100(m+2)(P+2)(A_0+6L+10)).
Since r≥2, d≥1 and d=O(log n), uniformly in r, so M=O((log n)^7). As designed, M bounds BOTH the total number of named vertices and the total number of table-cell queries, not just distinct queried cells, in every trial history under consideration (P replicas, at most m trajectories, maximum length A_0+4L, any fixed terminal pair). This includes all conditioning stages prior to the last replica. If extra deterministic padding is used to bound possible future query counts, M still exceeds the maximum. No BFS cells are revealed as part of these partial trial histories; the G event is used analytically.

For an injective row, even if r=n, a new query excludes only the destinations of the already revealed cells of its OWN row. Their number is bounded by the total number M of queried cells across the histories, which is o(n). Conditional on any exact revealed history, its destination is uniform among ≥n−M states; independence across different rows is unchanged. Thus REPLACE the denominator n−r in parent trial return estimates (§§2–4) by n−M. The independent-cell model also obeys this bound. Every trial return probability is ≤M/(n−M)=n^−1 (log n)^O(1), uniformly for all r; the exact final matching probability 1/n when one distinct source row is fully fresh is unchanged. Two fresh rows still have target pair probability ≤2/n². The factorial clean transcript probability of §4.2 is also unchanged since each source row is previously untouched.

The only remaining place where the fixed alphabet was used to make every partial history safe, and in the planted G estimate, is replaced by the following dichotomy.

## 2. Small-to-polylog alphabets: same graph-safety method

If 2≤r≤(log n)^100, define ℓ=floor((log n)/(5 log r)). For large n, ℓ≥1, and
 n^(.2)/(log n)^100≤r^ℓ≤n^(.2).
A BFS exploring all labeled outgoing arcs from vertices at distance <ℓ probes at most N=r(1+r+...+r^(ℓ−1))≤2r^ℓ≤2n^(.2), uniformly r≥2. At each query conditional probability of hitting the named BFS set is at most (N+1)/(n−r); here r≤log^100 n=o(n), so n−r~n uniformly. All outgoing labels of a row are present in BFS, and their previously queried number is ≤r. Injection restrictions after a planted transcript remain bounded by the same denominator. Therefore the union over roots of probability of two excess arcs in the exploration is O(n N^4/n²)=O(n^−1/5), uniformly. Define G exactly as in the parent.

On G, the number of words of length ℓ from any source to a specified target is at most ℓ+1 by the one-extra-arc property, as proved in parent §2. Hence for H of size≤M, probability of ending a length-ℓ walk in H is ≤M(ℓ+1)r^−ℓ≤n^−1/6 for all sufficiently large n, uniformly (the polynomial in log n including the factor log^100 n is swallowed by the fixed exponent margin 1/5−1/6). Since d≥20 log n/log r and ℓ≤log n/(5log r), there are at least 100 full ℓ-blocks within d. The probability of following only exposed cells of a partial table with ≤M named vertices for d successive letters is at most (n^−1/6)^100≤n^−3. Thus every such history on G is safe in the exact parent sense.

Conditional on the planted pair clean transcript of parent §4.2, the auxiliary BFS graph starts with its planted undirected tree, has at most N unplanted queried arcs per root, and the chance of one named-target hit at a new unplanted cell is at most (N+2L+3)/(n−r). Therefore the conditional G^c probability is still O(n^−1/5), uniformly r in this range. This is the only remaining use of denominator n−r. All uniform pair and multi-replica estimates now follow exactly as in §§3–4 with the n−M partial-history denominator.

## 3. Large alphabets: safety without any graph event

If r>(log n)^100, take G to be the entire table space. For each partial history covered by M, at any source vertex there are at most M already exposed outgoing labels, regardless of which row values were revealed or how the history was selected. A uniform fresh input letter belongs to those labels with conditional probability at most M/r. Since M=O(log^7 n), for sufficiently large n, M≤sqrt(r). Therefore the probability of following ONLY THE CELLS ALREADY EXPOSED IN THIS PARTIAL TABLE for d consecutive steps is bounded by
       (M/r)^d ≤ r^(−d/2) ≤ n^−10.
Indeed the word's letters are i.i.d., and at each successive source the subset of exposed labels in the fixed partial table has size≤M; iterate conditional probabilities even when the source path depends on previous letters. This safety bound is deterministic for every exact partial history. In particular all safety aborts are unnecessary (but harmless), and P(G^c)=0 both unconditionally and conditional on every planted transcript. The clean transcript lower bound in §4.2 thus holds even without a graph structural event. No full row need ever be exposed in a partial trial, so the n−M denominator remains valid at r=n for injective rows.

## 4. Uniform transfer of remainder

For all r≥2 we have d≤C log n, d² r^−d≤O(log² n)n^−20, and the acquisition failure bound is
 η_n ≤2dm M/(n−M)+m n^−3+d²r^−d
     =n^−1(log n)^O(1)
uniformly. The outward forest argument and shifted-substring equality probability r^−d depend only on the i.i.d. word and the fact that new cell returns are excluded; they are unchanged even when r grows. The multi-merge rarity after acquisition likewise uses only return counts. All replica moment/union estimates depend on m,P,M,L and n, not on the number of alphabet labels themselves; no union over words or alphabet choices is taken. The conditional planted transcript bound is O(n^−1/5) in the lower range and zero in the upper range, so the bad pair set and smoothing uniformities of §4 are unchanged. In particular (AC), (P1)–(P3), with deterministic polynomial-log constants independent of r, hold with probability 1−o(1) uniformly throughout both regimes.

The entire deterministic argument §§5–8 depends only on these estimates, L=O(log n), m/log n→∞ and the prescribed fixed-sample initial early-collision probability O_k(L²/n). The latter follows with the same clean-exploration return bound because total query count≤kL and n−M~n. Thus the deterministic upper first-exit law, anti-cluster-conditioned lower finite-sample law, full synchronization squeeze and uniform tail/moment convergence remain exactly as written. This proves the claimed all-sequences extension, conditional on parent mathematical verification.

This version is strictly broader than the literal fixed-alphabet statement of Quattropani–Sau §2 (arXiv:2204.02827), and preserves the same injective row and common-word convention. The earlier Cheng fixed binary iid pair theorem arXiv:2611.32959v1 remains prior and is explicitly credited. This extension uses its fresh-discovery mechanism, not an assertion of novelty for prior pair behavior. No separate named solve count, no formal verification or external acceptance claim.
