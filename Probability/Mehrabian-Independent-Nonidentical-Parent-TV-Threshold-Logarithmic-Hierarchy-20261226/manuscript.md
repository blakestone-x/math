# Independent attachment versus adaptive attachment: a sharp uniform total-variation threshold for logarithmic recursive-tree height

**Post-audit status (December 26, 2026):** The mathematical proof passed two independent cold checks, [energy-audit.md](energy-audit.md) and [independent-audit.md](independent-audit.md). Frozen pre-status manuscript SHA-256 5b900300c035629555e5bf061b79ed0510c130acbd64e8b6f22aa0be1a22e66c; candidate wording below describes its pre-audit state. The completed internal mathematical checks and the prior literature limitations are documented; no external peer review or absolute priority claim. See [priority review](priority-screen.md).

Companion to Mehrabian O.P. 8.2, *Diameter and Rumour Spreading in Real-World Network Models*, Waterloo thesis 2015, direct https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/3bcb3ff9-fdd0-4605-9e83-5d4e5752eff0/content PDF page188 (printed 177). The source asks how close to uniform parent distributions must be for logarithmic height and diameter. The parent manuscript exact10,278B SHA256 9fd21d4aabda5f060452c8374a3d22f7ec99bd538034ac8395c44f1c1f5c346a establishes the universal deterministic forward-KL envelope criterion for history-adaptive attachment and a strong counterexample to mere vanishing closeness. This companion resolves the opposite side: for independent, not necessarily identically distributed, parent labels, an arbitrarily large but fixed separation from total-variation distance one suffices, even without a bounded atom ratio or a vanishing entropy deficit. We explicitly distinguish the role of independence and do not claim the same result for adapted conditional kernels.

**Theorem.** Let P_j, j≥2, be independent random variables with arbitrary deterministic laws p_j on {1,…,j−1}. Build the recursive tree rooted at1 by edge (j,P_j). Write U_{j−1} for the uniform law on the previous labels. If for some δ<1 and j₀ one has
TV(p_j,U_{j−1})≤δ for every j≥j₀,
then there exist constants 0<c_δ<C_δ<∞ such that almost surely eventually
c_δ log n ≤ h_n ≤ C_δ log n,    h_n ≤ diam_n ≤ 2h_n.
No state-independent parent law otherwise specified is needed. In particular **every** uniformly bounded forward or reverse KL divergence is sufficient, and hence vanishing KL in either direction is sufficient, however slowly. This is unlike history-adaptive kernels, where even both vanishing KL divergences and vanishing TV can permit almost-linear height.

If TV(p_j,U_{j−1})→0, we additionally have almost surely limsup h_n/log n≤e, the sharp **universal upper** constant since the uniform model attains e. We do not assert the matching exact constant for every vanishing-TV independent sequence. The universal fixed-TV bound is sharp as a qualitative threshold: allowing δ=1 without additional restrictions admits both the deterministic star and deterministic path.

## 1. Backward independent parent exploration and logarithmic upper bound

For λ>0, the function i↦(i/j)^λ belongs to [0,1]. Therefore
E[(P_j/j)^λ] ≤ (1/(j−1))Σ_{i=1}^{j−1}(i/j)^λ + δ.
The sum converges to the Riemann integral 1/(λ+1). Choose λ with δ+1/(λ+1)<1, possible precisely for δ<1. Then there exist q<1 and constant J≥j₀ such that E[(P_j/j)^λ]≤q for all j≥J.

For fixed start index v≥J, follow successive parents backwards, stopping at the first label below J. This exploration reveals variables P_i only when their index i is visited; strictly decreasing indices ensure no repeats, and independence of the P_i means that, conditional on the whole exploration so far, the next unused variable P_i has exactly its prescribed law p_i. This remains true for random current index: condition on the revealed indices and values and use the independence of every still-unused coordinate. Let V_k be the current label when not yet stopped after k steps, and assign V_k=0 for the killed exploration. Then
E[V_{k+1}^λ | exploration so far] ≤ q V_k^λ
(the contribution from a label below J is discarded). Iteration gives E V_k^λ≤ q^k v^λ. If the start-to-root depth exceeds k+J, the path cannot have reached a label below J during k steps, so V_k≥J. Hence
P(depth(v)>k+J) ≤ J^{-λ} q^k v^λ.
Union over v≤n gives
P(h_n>k+J) ≤ J^{-λ} n^{λ+1}q^k,
since v<J has depth <J. Choosing k=ceil(C log n) with C>(λ+1)/(-log q) makes the bound n^{-a} for some a>0. On dyadic n this is summable; monotonicity of h_n and log n interpolation extend to all n. Thus limsup h_n/log n≤C almost surely. The finite initial J does not affect asymptotic constants; λ,q depend only on δ.

When TV→0, choose any λ>0 and any q>1/(λ+1) with q<1, then pick J so the same moment bound holds. Therefore every fixed C>(λ+1)/log(λ+1) is an a.s. upper limsup bound after choosing q sufficiently close to 1/(λ+1). The minimum of this expression over λ>0 is e, attained at λ=e−1 by differentiation. Countably many decreasing C→e give limsup≤e a.s. The exact classical uniform-tree height asymptotic is credited and shows no smaller universal upper limsup constant.

## 2. Lower bound despite rare long paths, using repeated unrevealed-coordinate trials

The upper argument alone does not bound the tree below (star-like parent shortcuts would be a concern). Instead build many short partial ancestral paths by revealing previously unused variables. We do not assume that the depths of distinct vertices are independent.

Put θ=(1−δ)/4∈(0,1/4], p=(1−δ)/2∈(0,1/2]. Choose c>0 so
c log(1/θ)<1/4,   c log(1/p)<1/8.
For large n choose k=floor(c log n), M=floor(n^{1/4}). Begin with an empty revealed set of parent-coordinate indices. Seek a chain of k successive parent edges, with each parent at least θ times its child and whose own parent coordinate has not previously been revealed. For each of M trials, choose any fresh start vertex in {ceil(n/2),…,n}, and reveal its parent coordinate, then the next parent coordinate only if the step meets both requirements. Otherwise terminate this trial immediately and try another fresh start. If a full chain of k edges succeeds, we have h_n≥k and stop. No vertex can repeat within a strictly decreasing chain. The procedure uses at most Mk revealed parent variables in all, so a fresh start in the chosen upper half always exists for large n.

If a trial has so far succeeded through l<k edges, the current child index j is at least (n/2)θ^k≥(n/2)n^{−c log(1/θ)}≥n^{3/4}/2. In particular j≥j₀ eventually. Let R be the set of indices whose parent variables have already been revealed, including current index after deciding to reveal P_j (including it in forbidden labels is harmless because parents are smaller). Under uniform law on j−1 available labels, the set of parents i≥θ j with i∉R has mass at least
1−θ−(|R|+2)/(j−1).
By the TV hypothesis, and the fresh-coordinate independence under the revealed past, its actual conditional probability is at least
1−θ−δ−(|R|+2)/(j−1)≥p
for every sufficiently large n, since |R|≤Mk=O(n^{1/4} log n) and j≥n^{3/4}/2. The history used here consists only of revealed variables and deterministic trial decisions based on them; it contains no information on remaining P_i. Inductive conditional probability multiplication now gives probability ≥p^k≥n^{-1/8} for a complete successful trial, conditional on every prior failed trial. This bound does not condition on any unrevealed variables or on the global tree.

Consequently
P(all M trials fail) ≤ (1−n^{-1/8})^M ≤ exp(−c' n^{1/8}),
summable over n. Every successful trial is an actual descending ancestral path of k edges, hence h_n≥k. Borel–Cantelli gives the stated lower bound a.s. for all large n, for example c_δ=c/2. This lower bound uses the overlap of the parent law with the uniform mass on every large surviving set; it remains valid for unbounded individual atom ratios and even severe deterministic concentration on a positive fraction of labels.

The difference between adaptive and independent models is essential: in adaptive attachment, revealing a later parent choice can expose earlier randomness even when those parent coordinates are themselves unqueried, so the conditional fresh-coordinate law need not be p_j. The parent adaptive deepest-vertex construction directly demonstrates this failure.

## 3. Uniform entropy bounds and scope

For any two probability laws P,Q on a common finite set with finite D(P||Q), their Hellinger affinity A=Σ√(P_iQ_i) is at least exp(−D(P||Q)/2): Jensen applied to −log and expectation under P proves this (zero P coordinates contribute zero). Cauchy–Schwarz applied to |√P_i−√Q_i| (√P_i+√Q_i) gives TV≤√(1−A²). Thus if either ordered KL divergence is bounded by a constant D, then δ=√(1−exp(−D))<1 suffices. This covers bounded forward entropy deficit without any decay requirement. Pinsker gives the vanishing-TV subcase if either KL→0. The diameter comparison is deterministic for any rooted tree: every pair connects via their lowest common ancestor and distance at most twice max root distance; root-to-deepest pair gives height as lower bound.

For prior context, Devroye–Fawzi–Fraiman arXiv1210.7168 (*Depth properties of scaled attachment random recursive trees*, §2–3) establishes much more precise constants for iid attachment ratios with suitable density assumptions; their backward-label large-deviation and collision-control methods are directly relevant classical prior. The moment upper here is a simple extension to nonidentically distributed independent parent choices; the repeated fresh-coordinate proof avoids that paper's fixed density bound via the uniform TV overlap. Uniform recursive tree exact constant and logarithmic order are prior. On 2026-12-26 conventional primary-source and specialty-indexed (WRS, LTS, arXiv) searches for independent/nonidentical entropy/TV attachment yielded the classical SARRT literature but no matching theorem. Direct GitHub search lefttosolve2/open-math-agents for Mehrabian and state-independent parent returned zero; recursive tree entropy matches unrelated files. Direct current blakestone-x/math search found no overlapping independent result. Priority provisional; this is a companion to earlier adaptive answer, not an extra named conjecture count.

Limitations: no classification of a particular sequence with TV tending1, no exact height constant for every independent law, no conclusion under merely unconditional parent marginals close to uniform when choices dependent. No proof that all independent adaptive hybrids satisfy the threshold. No first-priority claim or external review.
