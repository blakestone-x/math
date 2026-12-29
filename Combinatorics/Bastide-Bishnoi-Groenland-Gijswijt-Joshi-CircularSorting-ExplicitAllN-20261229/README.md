# Deterministic circular sorting at every order

**Internally audited theorem; originality provisional.** Resolves the constructive all-order logarithmic-defect question in §7 of [Bastide et al.](https://arxiv.org/abs/2510.18529v4), matching the earlier nonconstructive bound. Not the exact composite-order conjecture. Two cold mathematical reviews; independent cycle recounts and root reproduction over 149 orders; no Lean or external peer-review claim.

[Standalone PDF](paper.pdf) · [LaTeX](paper.tex) · [Reproducible exact checker](verify.py) · [Verification](verification.txt)

# Deterministic explicit circular permutations with logarithmic cycle defect, in quadratic arithmetic time

Candidate Dec29 2026. Source Paul Bastide, Anurag Bishnoi, Carla Groenland, Dion Gijswijt, Rohinee Joshi, *Circular sorting, strong complete mappings and wreath product constructions*, Combinatorial Theory 6(4), December 2026, https://escholarship.org/uc/item/6h23j9rs ; latest arXiv:2510.18529v4 §7, https://arxiv.org/html/2510.18529v4 lines 675–676 explicitly leaves open explicit constructions of π with n−t([π])=O(log n) for all n. The earlier Adin–Alon–Roichman arXiv:2502.14398 establishes nonconstructive lower bound t(n)≥n−e(log n+1). We give a deterministic polynomial-time construction matching that constant, in O(n²) exact arithmetic and O(n²) endpoint-array storage, by conditional expectation with an exact cycle generating function. The classical cycle generating polynomial and method of conditional expectations credited; no first-priority claim until direct and alternative-terminology literature search complete. The full composite conjecture t(n)≤n−3 and Problem32/33/34 remain untouched. Own repo exact source ID only unrelated orthomorphism citation, WRS exact both sources zero, current indexed Cinna/Hexagon no exact composite solve, per prior lane. Explicit construction topic gate still required.

## Theorem
For every integer n≥2, there is a deterministic algorithm outputting a permutation π of Z_n with
 max_{k∈Z_n} cyc(π∘c^k) ≤ e(log n+1),
where c(x)=x+1 mod n and cyc counts all permutation cycles including fixed points. Thus in source notation t([π])=n−max_k cyc(π∘c^k)≥n−e(log n+1), and in particular n−t([π])=O(log n) for every n. For n≥3 the displayed cycle inequality is strict. Algorithm takes O(n²) exact rational arithmetic operations on numbers of polynomial bit length, O(n²) integer endpoint storage (and O(n) rational accumulators), and deterministic polynomial bit time. No random choices, no oracle, no enumeration of all permutations.

## 1. Exact conditional cycle count
For q>1 define Φ(π)=Σ_{k∈Z_n} q^{cyc(π∘c^k)}. For a partial bijection p on a specified domain X⊆Z_n with |X|=n−m, define its uniform completion to a permutation. For a fixed shift k the partial mapping x↦p(x+k) on X−k is a directed graph with indegree/outdegree ≤1, decomposing into already-closed directed cycles and open directed paths (including isolated vertices as length-zero paths). Let a_k be its number of closed cycles. There are exactly m open paths: their distinct heads are the missing-image vertices, tails the missing-domain vertices; both sets have size m. Every bijection of the m tails to m heads completes the partial shift permutation, which is equivalently a permutation on the m labeled paths (each path contracts to one vertex). Uniform random completion of p gives this bijection uniformly, since x↦x+k is a bijection of missing domains. Existing a_k cycles are unchanged, and new cycles correspond exactly to cycles of this path permutation. Consequently,
 E[q^{cyc(π∘c^k)} | p] = q^{a_k} R_m(q),
 R_m(q) = (q)_m/m!,  (q)_m=q(q+1)...(q+m−1),  R_0(q)=1.
The classical polynomial Σ_{σ∈S_m}q^{cyc(σ)}=(q)_m follows by inserting element m: either put it in its own cycle (factor q) or splice immediately after any of m−1 existing elements (unchanged cycle count). Thus
 E[Φ|p] = R_m(q) Σ_k q^{a_k}.
At p empty, E Φ=n R_n(q).

## 2. Greedy algorithm and actual quadratic arithmetic complexity
Fix domain order x=0,1,...,n−1. At each step m>0 let Y be the currently unused image set. For every shift k, the vertex u=x−k lies at the tail of exactly one open path, since x is not assigned. Its head b_k is in Y. Adding π(x)=y means adding directed arc u→y in the shifted partial digraph. Exactly when y=b_k it closes this path into a new cycle, increasing a_k by one; otherwise it joins two distinct open paths without adding a cycle. Thus at fixed q and m the conditional objective for choosing y equals
 R_{m−1}(q) [Σ_k q^{a_k}+(q−1) Σ_{k:b_k=y} q^{a_k}].
Choose y∈Y minimizing the last sum, breaking ties by least y. This minimizes conditional expectation and hence never increases it: the current conditional expectation is the average over uniformly available choices y. Induction through the final assignment yields Φ(π)≤nR_n(q).

Implementation: for each shift k maintain arrays for open path heads and tails, F_k(h)=tail of path starting at h, G_k(t)=head of path ending at t. Initially F_k(v)=G_k(v)=v. Arrays need only be valid on current open heads/tails; stale entries elsewhere are never queried. At a step scan all k, compute b_k=G_k(x−k), and accumulate weight q^{a_k} in bucket b_k. Select minimal bucket among Y (zero if no closure for that image). Then scan all k again. Write u=x−k, h=G_k(u), t=F_k(y). If h=y the path closes, remove its head/tail from the open sets (or leave stale unused entries), increment a_k and update q^{a_k} by multiplying by q. Otherwise concatenate the path h→...→u, new arc u→y, existing path y→...→t, and set F_k(h)=t and G_k(t)=h. Removed head y and tail u never queried again; all other path endpoints unchanged. This exactly preserves the invariant, including isolated vertices and self-loops. Delete y from global unused images. Each stage O(n) operations, n stages, O(n²) total. Endpoint arrays size 2n²; O(n) weights, buckets. This proof does not require group arithmetic beyond cyclic shifts, and similarly applies to any n fixed relabelings if each is a computable permutation.

## 3. Explicit rational choice achieving original constant
For n≥3 let L=ceil(log₂ n)+2 and choose q=Σ_{j=0}^L 1/j! exactly rational; q≥2 and q<e. Positive series tail bounded by 2/(L+1)! since each subsequent term decreases at least geometrically with ratio 1/2. As (L+1)!≥2^L≥4n, we have e−q<1/n. Then
 ln q=1−ln(e/q)≥1−(e−q)/q>1−1/(2n),
using ln(1+x)≤x and q≥2.
The exact moment satisfies
 R_n(q)=∏_{j=1}^n (1+(q−1)/j)≤exp((q−1) H_n),
 H_n=Σ_{j=1}^n 1/j≤1+ln n.
Since q^{max cyc}≤Φ(π)≤nR_n(q), taking logs gives
 max cyc≤[q ln n+q−1]/ln q
 ≤ [e ln n+e−1]/[1−1/(2n)]
 = e ln n+e−1+(e ln n+e−1)/(2n−1)
 < e(ln n+1).
For the last strict inequality it suffices e(ln n+1)<2n for n≥3. At n=3, use e<11/4 and ln3<7/6 (the latter since 1+7/6+(7/6)²/2+(7/6)³/6>3), giving e(1+ln3)<(11/4)(13/6)=143/24<6. For n≥3 the derivative of 2n−e(ln n+1) is 2−e/n>0. n=2 is trivial, output identity, max cyc=2<e(ln2+1).

All arithmetic in actual construction is exact rational, no need evaluate logarithms or e: L computed by integer length, q=A/D with D=L!, A integer. Both have O(L log L)=O(log n loglog n) bits (for small n take harmless constant). Each weight q^{a_k}, 0≤a_k≤n, has numerator and denominator at most O(n log n loglog n) bits. To avoid growth from repeated summation, use common denominator D^n and maintain weight W_k=A^{a_k}D^{n−a_k} as a positive integer, initially D^n. On closure update W_k←(W_k/D)A, exact integer division because a_k<n when a new cycle is possible. Buckets Σ W_k have O(n log n loglog n+log n) bits. Selecting minimum by integer comparison yields polynomial bit complexity with standard integer multiplication/division. The O(n²) arithmetic count includes all these integer operations; initialization D^n by repeated multiplication or exponentiation within O(n). The O(n²) endpoint storage bound counts integer array entries; weights and accumulators use O(n² log n loglog n) bits separately.

## 4. Scope, prior and significance
This is a constructive deterministic solution to the explicit-all-n O(log n) question in §7 of the latest source, with the original nonconstructive e(log n+1) bound and a concrete efficient algorithm. It does not settle t(n) for any unresolved composite family exactly, Conjecture1/35, Problem32–34 or optimal lower bound. Classical cycle-count generating function and conditional expectation are standard ingredients; originality only the combination and application to source circular sorting constructive gap, provisional pending exact prior audit. No Lean claim. Proof uses finite combinatorics and elementary inequalities only.
