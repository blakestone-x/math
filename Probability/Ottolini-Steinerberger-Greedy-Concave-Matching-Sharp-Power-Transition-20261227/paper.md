# Closest-pair greedy random assignment: sharp deterministic approximation transition and correct critical one-dimensional rate

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. No external acceptance or priority certification. This addresses the explicit expected-rate question of Ottolini and Steinerberger and identifies a sharp deterministic approximation law, with a distinct critical optimal-assignment lower bound and a prior-aware normalization correction.

## 1. Exact sources and priority

Andrea Ottolini and Stefan Steinerberger, *Greedy matching in optimal transport with concave cost*, Annales Fennici Mathematici 50 (2025), 549–562, DOI 10.54330/AFM.173113, arXiv:2307.03140v2, https://arxiv.org/pdf/2307.03140#page=5 . Their §2.3 following Corollary 1 explicitly proposes E Greedy_p(X,Y) ≤ C_p n^{1−p} for iid uniform samples on [0,1] and all 0<p<1/2, while their proved sharp bound covers only p<1/4. They also suggest pointwise near-optimality, but their §2.6 precise random comparative greedy-versus-Dyck crossover question is separate and not solved below. Theorem 1 compares greedy p-cost with linear optimal cost, not optimal p-cost. Their own proof uses a basic residual matching exchange for linear cost, which we credit; the critical snowflake invariant and power potential below yield an exact pointwise nonlinear-cost comparison.

Classical worst-case prior: Edward M. Reingold and Robert E. Tarjan, *On a greedy heuristic for complete matching*, SIAM J. Comput. 10 (1981), 676–681, DOI10.1137/0210050, full primary https://web.eecs.umich.edu/~pettie/matching/Reingold-Tarjan-greedy-metric-perfect-matching-approximation.pdf . Their ordinary metric p=1 sharp order and alternating-cycle/recurrent line adversary are prior. Our balanced interval examples are that classical construction with a power cost and a strict-gap perturbation. The p=1 endpoint of the displayed theorem below recovers their power-of-two sharp formula with 2n total points; no novelty claim there. See also Houry–Bao–Zhao–Yamada, *Fast 1-Wasserstein Distance Approximations Using Greedy Strategies*, AISTATS 2024, Appendix Proposition B, https://proceedings.mlr.press/v238/houry24a/houry24a.pdf#page=12, crediting Reingold–Tarjan for Monge transportation. Their printed formula appears to use n for total vertices rather than pairs despite preceding notation (n=1 immediately diagnoses that issue), so we use the original vertex-count convention. No claim new alternating-path method or new line adversary.

For the optimal random assignment, Caracciolo–D’Achille–Erba–Sportiello, *The Dyck bound in the concave 1-dimensional random assignment model*, J. Phys. A 53 (2020) 064001, arXiv:1904.10867, https://arxiv.org/pdf/1904.10867, give explicit expected Dyck cost and conjecture that optimal expected cost has the same order. Optimal costs away from p=1/2 are prior: Goldman–Trevisan, *On the concave one-dimensional random assignment problem and Young integration theory*, Ann. Sc. Norm. Super. Pisa 27(1) (2026), 589–612, https://arxiv.org/pdf/2305.09234, Theorem 1.1. Their 2023 preprint §1.3(2) Eq(1.2)–(1.3) and Remark 5.1 use normalization sqrt(n log n) at p=1/2 based on Bobkov–Ledoux 2020 Cor3.2, and ask for existence of such a normalized limit. This upper bound was subsequently corrected by Bobkov–Ledoux themselves in the 2024 JFAA correction, DOI10.1007/s00041-024-10105-y, direct primary https://www-users.cse.umn.edu/~bobko001/papers/2024%20JFAA%20BL%20Corrections.to.Transport.for.non-Euclidean.pdf#page=6 Eq(12): normalized empirical transport upper bound is log(2n)/sqrt(n), hence total matching O(sqrt(n) log n), not O(sqrt(n log n)). Their correction explains the prior incorrect Sobolev nonembedding and is explicitly credited. Our sliding-window lower proof matches this corrected upper bound and implies divergence of the old-normalized quantity under uniform sampling. No claim that a new erratum has been accepted, or that the limit under the corrected normalization is established.

Conventional author, title, exact arXiv, greedy snowflake approximation and critical expected-cost queries found no exact deterministic p-dependent comparison or sliding-window lower proof in the above works. Indexed aiXiv/LeftToSolve/Hexagon/AIProofWatch exact queries found no matching candidate, but direct archive availability incomplete; priority provisional. Live blakestone-x/math exact source 2307.03140 and quoted Ottolini and Greedy Concave commit searches zero before proof. Current unrelated outside sessions acknowledged. The overall program connects the two named source questions and is not a novelty claim for each intermediate inequality.

## 2. Deterministic theorem

Let (X,d) be any metric space, and let R,B be two lists of n red and n blue points, with labels distinct even when geometric locations coincide. A perfect bipartite matching has p-cost sum d(r,b)^p; denote minimum by O_p and cost of closest remaining opposite-color pair greedy matching by G_p. Any tie resolution is allowed. The same comparison applies to nonbipartite perfect matching, but the bipartite version is the source question.

Put p_* = log_3 2, q=p/p_* (so 2^q=3^p). For every p>0 and n≥1,

    G_p ≤ F_p(n) O_p,

where

    F_p(n)= [1+(1−3^p)n^(q−1)]/(2−3^p)    if p≠p_*,
             1 + (log_2 n)/2               if p=p_*.

Equivalently F_p(n)=C+(1−C)n^(q−1) for C=1/(2−2^q). In the supercritical case the expression is positive and equals (1+1/(2^q−2))n^(q−1)−1/(2^q−2). In particular for p<p_* the sharp uniform constant is C=1/(2−3^p), at p=p_* worst-case order log n, and for p>p_* order n^(p log_2 3−1). For each power-of-two number n of red points, F_p(n) is the exact supremum of G_p/O_p even on a real line with all pair distances distinct across competing greedy choices (supremum via perturbation); with appropriate ties the exact bound is attained. For all other n, the displayed upper holds and the worst-case orders remain sharp as n→∞. We do not claim exact finite non-power-of-two constant.

## 3. Pointwise proof, critical resource merge

Fix an optimal p-matching on all original points; now track a residual perfect matching of the currently unmatched points which need not be optimal. Initially it is the chosen optimum, and each residual edge e carries a nonnegative resource w(e)=d(e)^{p_*}, initially the leaf weight of that edge. The resources are conserved by merges below, and each residual edge is equipped with a disjoint collection of original optimum edges whose weights sum to its resource. Invariant:

    d(e)^{p_*} ≤ w(e).

At a greedy step select red x and blue y with shortest available opposite-color distance c. If already paired by the residual matching, delete this edge, close its merge tree, and report that greedy cost c^p≤w(e)^q. If not already paired, the residual edges x–y' and x'–y have lengths a,b≥c because both are available. Remove x,y and replace their two residual edges by x'–y', of length at most a+b+c. Since all endpoint labels are bipartite-compatible this maintains a perfect residual matching. Merge the two disjoint resource collections, assigning w=w1+w2. The critical inequality is

    (a+b+c)^{p_*} ≤ a^{p_*}+b^{p_*}       for 0≤c≤min(a,b).

Indeed p_*<1, so the difference a^{p_*}+b^{p_*}−(a+b+c)^{p_*} is nondecreasing in each of a,b≥c (differentiate at positive arguments and extend continuously to zero). At a=b=c it equals (2−3^{p_*})c^{p_*}=0. Thus invariant persists, and the greedy cost paid at the merge is

    c^p ≤ min(w1,w2)^q.

This argument is valid for arbitrary metric, arbitrary ties, and coincident points; zeros follow by continuity. After all n greedy edges are chosen, each original optimum leaf lies in exactly one completed binary merge tree, roots of resources W_j, with no repeated leaf and all leaves accounted for. For every internal node we paid at most min(A,B)^q for child resources A,B, and at every root closure at most W_j^q. Thus

    G_p ≤ Σ_internal min(A,B)^q + Σ_roots W_j^q,
    O_p = Σ_leaves w_i^q.

If q<1, the same monotonicity argument, now for two terms, gives
    A^q+B^q−(A+B)^q ≥ (2−2^q) min(A,B)^q.
Telescoping over merge forest yields
    G_p ≤ C O_p + (1−C) Σ_j W_j^q, C=1/(2−2^q)>1.
For a root with s_j leaves, concavity/Jensen gives W_j^q≥s_j^(q−1) Σ_{leaves j} w_i^q≥n^(q−1) Σ_{leaves j} w_i^q. Here the second inequality uses q−1<0, s_j≤n. Using 1−C<0 gives the claimed F_p(n).

If q>1, convexity yields
    (A+B)^q−A^q−B^q ≥ (2^q−2) min(A,B)^q
by monotonicity of each derivative and setting A=B=min. Therefore with C'=1/(2^q−2),
    G_p ≤ (1+C') Σ_j W_j^q−C' O_p.
By convex Jensen, W_j^q≤s_j^(q−1) Σ_{leaves j}w_i^q≤n^(q−1) Σ_{leaves j}w_i^q, giving exact proposed upper.

If q=1, define h(x)=x log_2 x with h(0)=0. Then
    h(A+B)−h(A)−h(B)≥2min(A,B).
For A≥B this left-hand side is increasing in A and equals 2B at A=B; zero included continuously. Telescope inside each tree to bound internal greedy cost by (h(W_j)−Σ_{leaves j}h(w_i))/2. If W_j>0 this difference is W_j times Shannon entropy of probabilities w_i/W_j, at most W_j log_2 s_j≤W_j log_2 n. Zero-root trees contribute zero. Summing W_j=O_p when q=1, adding closure costs, proves the critical bound. This also verifies continuous q→1 limit of F_p.

For p<p_*, the simpler direct proof follows by reoptimizing the residual at each step: a^p+b^p−(a+b+c)^p≥(2−3^p)c^p, so the optimal residual cost drops by at least that much, including when greedy edge was itself optimal. This captures the uniform constant but not the refined finite expression; included to emphasize the mechanism.

## 4. Sharp real-line instances

For each k≥0 take n=2^k alternating red/blue pairs in a line interval recursively constructed. Base k=0: a red point at 0 and blue at L_0=1. Given a level j−1 block of span L_(j−1), form two identical translated copies separated by gap g_j=(1−ε)L_(j−1) with fixed 0<ε<1/2, so L_j=(3−ε)L_(j−1). Both copies start red and end blue. Original adjacent within-base pairs give feasible matching with all n edges length 1, so O_p≤n. All gaps g_j strictly increase and are smaller than span L_(j−1) but larger than every lower-level gap.

Until all lower-level bridge edges have been matched (within their respective blocks), every available edge joining distinct level j−1 blocks is at least the separating gap g_j and hence strictly longer than any still-available prescribed lower-level bridge. By induction and global minimum, after all lower levels, each block has precisely its outermost red/blue endpoints left, with within-block span L_(j−1). Adjacent level j−1 siblings have facing blue/red endpoints separated by g_j<L_(j−1); distinct sibling groups are separated by gaps at least g_(j+1)>g_j. All prescribed level j bridging pairs are disjoint; they are strictly shorter than any unprescribed available edge, so are removed regardless of ties between these disjoint pairs. Their outer endpoints remain. Eventually one final outer pair of span L_k is matched. This gives
    G_p/n = Σ_(j=1)^k 2^(−j) g_j^p + 2^(−k) L_k^p.
For fixed k, ε↓0 yields
    lim G_p/n = (1/2) Σ_(j=0)^(k−1) (3^p/2)^j + (3^p/2)^k = F_p(2^k).
Because O_p≤n and the proved upper is F_p(2^k), the ratios converge to that value; no separate optimum identification needed. With ε=0 one may select prescribed minimum bridges before within-block ties and obtain exact ratio. For any fixed ε>0, finite strict gap inequalities between intended level bridges and all unprescribed choices persist under sufficiently small perturbations of point positions; choose perturbation avoiding finitely many distance-equality hyperplanes. Then all greedy distances can be distinct without changing the sequence of intended edge sets, while cost changes continuously. This proves tie-free supremum too. For other n pad a largest power-of-two block ≤n with isolated red-blue pairs of arbitrarily tiny positive distances, far apart and far from the block. They disappear first and contribute arbitrarily small total cost; since n0≥n/2 the asymptotic orders are sharp for every n. For p<p_* constant converges to (2−3^p)^−1 as n increases.

## 5. Random matching consequences and sharp critical lower bound

Let n independent red and n independent blue uniformly distributed on [0,1]. All assertions refer to total unnormalized cost, not Wasserstein probability normalization. For 0<p≤p_* with p≠p_* the deterministic comparison gives uniform G_p≤C_p O_p, and E O_p upper bounds for p≠1/2 are known from source Dyck bound or Goldman–Trevisan. At p=1/2 the corrected Bobkov–Ledoux 2024 Eq12 gives E O_{1/2}=O(sqrt(n) log n). We also give an elementary proof of all upper rates, avoiding any issue of corrected citations.

Dyadic matching: choose J=floor(log_2 n), partition [0,1] into 2^J equal dyadic cells, match within each cell as many opposite colors as possible. At each successive coarser scale, match opposite leftovers in each parent cell, repeat up to root. At depth j cells width 2^(−j). Number unmatched after depth j equals sum over cells of |red−blue counts|. Each cell has expected absolute discrepancy at most sqrt(2n 2^(−j)), by variance, so expected total unmatched ≤sqrt(2n)·2^(j/2). Initial depth-J at most n pairs length≤2^(−J), expected cost ≤n 2^(−pJ)=O(n^{1−p}); matching at depth j<J uses at most half unmatched count at j+1, expected cost ≤C sqrt(n)·2^(j/2) 2^(−pj). Sum j=0,...,J−1 is bounded by
    C_p n^{1−p}                 (p<1/2),
    C sqrt(n) log n             (p=1/2),
    C_p sqrt(n)                 (p>1/2).
All points matched at root since total counts equal. O_p no larger. This standard dyadic matching upper is not claimed new.

For lower bounds, define sliding-window discrepancy
    D_L(t)=# red points in [t,t+L] − # blue points in [t,t+L].
For any realized perfect matching with lengths ell_i, triangle inequality gives
    ∫_R |D_L(t)| dt ≤ Σ_i ∫_R |1_{x_i∈[t,t+L]}−1_{y_i∈[t,t+L]}| dt
                    =2 Σ_i min(ell_i,L).
Indeed the t-sets for each point are intervals of length L translated apart by ell_i; their symmetric-difference length is 2min(ell_i,L). Multiply by L^{p−2} and integrate L>0; Tonelli applies and for 0<p<1
    ∫_0∞ min(ell,L)L^{p−2} dL = ell^p/[p(1−p)].
Consequently for every finite input, independent of choice of matching,
    O_p ≥ [p(1−p)/2] ∫_0∞ L^{p−2} ∫_R |D_L(t)| dt dL.        (A)
This is a deterministic multiscale transportation lower bound, not a sum of unrelated lower bounds at different scales.

For 1/n≤L≤1/2, t∈[0,1−L], D_L(t) is difference of two independent Bin(n,L), a centered sum of 2n independent bounded terms. Its variance v=2n L(1−L)≥nL≥1. Fourth moment ≤3v²+v≤4v², by independence and each centered summand's fourth moment≤variance. Paley–Zygmund for D² gives P(|D|≥sqrt(v/2))≥(1/2)² v²/(4v²)=1/16. Thus E|D|≥c sqrt(nL), absolute c>0. Integrating over t (length≥1/2), using (A), yields
    E O_p ≥ c_p sqrt(n) ∫_(1/n)^(1/2) L^(p−3/2) dL.
For fixed p∈(0,1), this has exactly the three upper-bound orders. In particular critical expected cost is Θ(sqrt(n) log n); this directly matches the corrected prior upper and strengthens the Goldman–Trevisan preprint's Peano sqrt(n log n) lower bound. There is no contradiction with corrected prior. In particular the older preprint normalized expression E O_{1/2}/sqrt(n log n)→∞ under uniform law, answering their literal finite-limit question negatively (not asserting an accepted editorial correction or exact new-normalized limit).

Since G_p≥O_p always and the deterministic constant is finite at p=1/2 as well as all p∈(0,p_*), we obtain
    E G_p ≍ E O_p ≍ n^(1−p)       for 0<p<1/2,
                     sqrt(n) log n  for p=1/2,
                     sqrt(n)        for 1/2<p<p_*.
Here ≍ means bounded ratio above/below by positive p-dependent constants. This answers the whole explicit Ottolini–Steinerberger expected-rate question, and extends beyond its range through p=1/2 and until the sharp deterministic threshold. Their pointwise heuristic is clarified by exact worst-case ratio; no claim of exact expected ratio, full p≥p_* random order, random comparative crossover with Dyck, or new optimal-cost asymptotic constant.

## 6. Scope

Classical ordinary metric endpoint and adversarial examples credited to Reingold–Tarjan. Optimal-cost rates away from critical credited to established literature; critical upper explicitly due to corrected Bobkov–Ledoux and dyadic construction. Sharp deterministic power transition and sliding-window lower mechanism are candidate distinctions. Source exact expected-rate conjecture addressed without assuming random greedy edge lengths independent. No external actions. Independent audits and renewed prior checking required.