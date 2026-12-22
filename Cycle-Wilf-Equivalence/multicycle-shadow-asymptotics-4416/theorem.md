# Exact leading asymptotics of every multi-cycle avoidance class

December 22, 2026. Companion to full nontrivial cycle-Wilf equivalence answer. Elizalde–Quail–Rombach, *Cycle-avoidance in permutations*, arXiv:2612.29990v1, §7 explicitly proposes describing possible asymptotic behaviors; this result gives exact leading asymptotics for every forbidden pattern with at least two cycles, with constant determined only by cyclic component patterns, not their interleaving. Independent cold proof audit passed.

**Theorem.** Let σ be a pattern of size k having ℓ≥2 disjoint cycles. For each cycle, standardize its own labels to obtain a single-cycle pattern α_i (1≤i≤ℓ, repeats allowed). Define
\[
a_j=\#\{\pi\in\mathcal C_j:\pi\text{ cycle-avoids every }\alpha_i\},
\quad
A=\sum_{j\ge1}a_j/j!.
\]
Then A finite and
\[
\operatorname{cav}_n(\sigma)\sim
e^A\,\frac{(n-1)!(\log n)^{\ell-2}}{(\ell-2)!}.
\]
Natural log, n→∞ with σ fixed. If σ has a singleton cycle then A=0 and the leading constant e^A=1. The result is not only logarithmic growth classification.

## 1. Probability model and an elementary coefficient lemma

In a cyclic permutation, the internal cycle order on a random support of j labels is uniformly distributed among (j−1)! cyclic permutations. Equivalently, assign independent continuous uniform [0,1] random labels to the j positions in any fixed cycle order and standardize their ranks. In a full random permutation on n abstract positions, assign iid U[0,1] labels to all positions, independently of its permutation, then conjugate by rank ordering. This is still a uniform permutation on [n]. Conditional on the abstract cycle structure, label vectors on different cycles are independent. A cycle event specified in terms of its actual continuous labels in cyclic order, invariant under cyclic rotation, has probability p_j depending only on its size. Thus weighted enumeration over independent cycle events uses the ordinary exponential formula: the EGF for unrestricted cycles of type weight p_j is exp(Σ p_j z^j/j), since there are (j−1)! cycles on j labels. Equivalently, normalized probabilities on n labels are coefficients of that series (properly weighted by any count constraints). Deterministic pattern implications about continuous labels hold for their global standardization because comparisons preserved.

Let L(z)=−log(1−z). If B(z) and D(z) are power series analytic in a disk of radius>1, B(1) finite real, then for any fixed integer s≥1,
\[
[z^n]\exp(B(z))\frac{(L(z)-D(z))^s}{s!}
\sim e^{B(1)}\frac{(\log n)^{s-1}}{(s-1)! n}.
\]
For s=0 the coefficient is exponentially small. Proof: [z^n]L^s/s!=c(n,s)/n!, unsigned Stirling numbers of first kind. From x(x+1)…(x+n−1), c(n,s)=(n−1)! e_{s−1}(1,1/2,…,1/(n−1)). The elementary symmetric function equals (log n)^{s−1}/(s−1)! (1+o(1)): expand the corresponding power of the harmonic sum and remove repeated-indices terms bounded by O((log n)^{s−3}) for s−1≥2 (sum 1/i² finite); small s direct. If multiply L^h by analytic D_0(z), convolution replaces leading constant by D_0(1): coefficients of D_0 exponentially bounded, for j≤√n ratio of [z^{n−j}]L^h to [z^n]L^h tends uniformly1; tail j>√n exponentially small since L^h coefficients bounded (indeed decay for fixed h). This proves leading expression; lower powers of L are o of leading (or exponentially small for h=0). Same statement for finite sums through s, dominated by s term.

## 2. Lower bound: count at most ℓ−1 eligible cycles

Call an ambient cycle eligible if its internal cyclic permutation contains at least one α_i. Any occurrence of σ requires ℓ distinct ambient cycles each eligible: deleting entries cannot split a cycle. Therefore every permutation with at most ℓ−1 eligible cycles avoids σ.

Let p_j=a_j/(j−1)! be probability an iid-labelled length-j cycle is ineligible. It decays exponentially in j: pick any component pattern α_i of length h, write it as a fixed linear list in one of its cyclic rotations, and split cycle's iid sequence (starting anywhere) into disjoint blocks of h consecutive positions. In each block, relative rank order equals that list with probability 1/h! (h=1 immediate). Any success yields cyclic occurrence; blocks independent. Thus p_j≤(1−1/h!)^{⌊j/h⌋} when h≥2; if h=1 p_j=0 for all j≥1. Consequently
\[
B(z)=\sum_{j\ge1}p_j z^j/j=\sum a_j z^j/j!
\]
analytic in a disk radius>1, B(1)=A.

Weighted species for permutations with at most ℓ−1 eligible cycles has EGF
\[
\exp(B(z))\sum_{s=0}^{\ell-1}\frac{(L(z)-B(z))^s}{s!}.
\]
By coefficient lemma and multiplication by n! this gives lower bound (1+o(1)) e^A (n−1)!(log n)^{ℓ−2}/(ℓ−2)!.

## 3. Upper bound: versatile cycles and separated eligible occurrences

Fix ε with 0<ε<1/(4k), and choose integer M with mesh 1/M<ε/(k+2). Partition [0,1] into M equal bins (half-open convention irrelevant almost surely). Call a cycle **versatile** if, for every component pattern α_i of length h and every ordered choice of h distinct bins, its labels contain a cyclic occurrence of α_i with its ranked values in those chosen bins in increasing bin order. This asks finitely many tasks (depending ε,σ). Probability a length-j cycle is nonversatile, denote v_j, is exponentially small: for each task choose a fixed cyclic linearization (list of h ranks); any disjoint block of h consecutive positions whose iid labels fall in bins in that order succeeds with probability M^{−h}. Independence across blocks and finite union bound give v_j≤C exp(−c j). Write V(z)=Σ v_j z^j/j analytic radius>1 and versatile EGF L−V.

Call a cycle **ε-separated eligible** if some occurrence of a component α_i has all its selected values at distance at least ε from 0,1 and successive selected values differ by at least ε in sorted order. (For singleton only endpoint distances.) Call Bε-bad if not ε-separated eligible, with probability b_j(ε). Every versatile cycle is ε-separated eligible: choose h bins sufficiently spaced and away from endpoints (possible because h≤k and ε<1/(4k), mesh small), then any occurrence in them has required spacing. Also b_j(ε) has exponential tail: one can fix such well-separated bins for a single component, and disjoint consecutive blocks of iid labels give independent chance M^{−h} of a specified occurrence. Thus
\[
B_\epsilon(z)=\sum b_j(\epsilon)z^j/j
\]
analytic radius>1.

**Deterministic embedding facts for any distinct real labels.**
1. If there are ℓ distinct versatile cycles then σ occurs: assign one cycle to each component α_i; choose k distinct increasing bins overall for the ranks 1,…,k of σ. Each versatile cycle realizes its assigned component with ranked values in its designated subset of bins, so combined values have exact global relative permutation σ under cycle restriction.
2. If there are ℓ−1 distinct versatile cycles and a different ε-separated eligible cycle C, then σ occurs. Choose its separated occurrence of component α_i, with selected values sorted, and fix their ranks in the full k-pattern to be those of that component in σ. Every gap between consecutive selected values, as well as gaps to 0 and1, has length≥ε; with mesh <ε/(k+2), each open gap contains at least k entire disjoint bins (at most two edge bins are not wholly contained). Assign bins in increasing order to remaining required ranks in respective gaps, all distinct across all chosen ranks. Use the ℓ−1 versatile cycles to realize the other components on their assigned bin subsets. Combined values standardize to σ, with all required cycles distinct. This uses only cyclic order relative to selected labels, exactly Def2.1 of primary.

Hence every avoiding permutation (for every iid labeling) satisfies either at most ℓ−2 versatile cycles, or exactly ℓ−1 versatile cycles and every other cycle Bε-bad. It cannot have ℓ or more; if exactly ℓ−1, any further separated eligible cycle would complete σ. Notice versatile and Bε-bad classes disjoint.

By cycle independence, probability normalized counts of first event is coefficient of
\[
\exp(V(z))\sum_{s=0}^{\ell-2}\frac{(L(z)-V(z))^s}{s!}.
\]
For ℓ=2 this is exponentially small; for ℓ≥3 it is O((log n)^{ℓ−3}/n), by coefficient lemma. In either case o((log n)^{ℓ−2}/n).
The second event has generating function
\[
\exp(B_\epsilon(z))\frac{(L(z)-V(z))^{\ell-1}}{(\ell-1)!},
\]
since the two types are disjoint and intermediate nonversatile separated eligible cycles forbidden in this event. Coefficient lemma gives asymptotic e^{Bε(1)} (log n)^{ℓ−2}/((ℓ−2)! n).

Multiplying by n!, upper bound for avoiding permutations:
\[
\limsup_{n\to\infty}\frac{(\ell-2)!\,\operatorname{cav}_n(\sigma)}
{(n-1)!(\log n)^{\ell-2}}
\le e^{B_\epsilon(1)}.
\]

## 4. ε→0 and exact constant

For each fixed j, almost surely the finitely many iid labels are distinct and lie strictly between0 and1. If its cyclic permutation contains a component pattern, some occurrence has strictly positive minimum spacing and endpoint distances, hence becomes ε-separated for all sufficiently small ε. Otherwise no separated occurrence ever exists. Therefore b_j(ε) decreases to p_j as ε↓0. Fix ε0∈(0,1/(4k)). For all ε≤ε0, b_j(ε)≤b_j(ε0), whose exponential decay proved above, independently of smaller ε. Dominated convergence on Σ b_j(ε)/j gives Bε(1)→Σ p_j/j=A. Thus upper limsup≤e^A. Lower liminf≥e^A from §2 proves theorem.

No exchange of n→∞ and ε→0 needed: first derive each fixed ε upper limsup, then take inf/limit. All EGF coefficients count weighted probabilities over iid labelling; total avoidance probability equals actual cav_n/n! because global rank conjugation preserves uniform distribution.

## 5. Examples and relation to primary open directions

All singleton σ with ℓ cycles: A=0, exactly Stirling sum from primary Lemma4.3, asymptotic recovered. Any σ containing even one singleton component has A=0, regardless interleaving/orientation of other components. Any σ all of whose cycles are 2-cycles has a_1=1 and a_j=0 for j≥2, so constant e. If all component patterns are the same cyclic triple orientation, every size j cyclic avoider of that orientation unique (decreasing or increasing), so A=e−1 and constant exp(e−1). If both orientations present, only cycles size≤2 avoid both, so A=1+1/2, constant e^{3/2}. Thus interleaving can change counts substantially while leaving exact leading asymptotic invariant.

This addresses the primary §7 asymptotic question for all multi-cycle patterns. For single-cycle patterns length≥3, elementary Bell_n≤cav_n≤C^n Bell_n by assigning monotone cyclic order avoiding specified α on every support and applying Marcus–Tardos to the tail of the minimum-start cycle; length2 identity only. Exact single-cycle growth beyond Bell scale not asserted here. Primary source arXiv:2612.29990v1, §4.2 exponential formula and §7 further research. Targeted search Dec22 for paper title and cycle avoidance asymptotics found no subsequent multi-cycle formula; novelty provisional. Standard unsigned Stirling asymptotic/exponential formula credited, no external review. Independent cold proof audit passed.

## 6. Single-cycle patterns: exact exponential limsup transfer from cyclic class

Complementary theorem, independent of multi-cycle proof. For cyclic α of length≥3, let c_j count cyclic permutations on [j] avoiding α, let λ_+=limsup c_j^{1/j} and λ_−=liminf c_j^{1/j}. Both lie in [1,C_α], by monotone cyclic orders and Marcus–Tardos classical pattern avoidance bound applied to the tail after smallest entry. Let Bell_n be ordinary Bell number. Then
\[
\limsup_n\left(\frac{\operatorname{cav}_n(\alpha)}{\mathrm{Bell}_n}\right)^{1/n}=\lambda_+,\qquad
\liminf_n\left(\frac{\operatorname{cav}_n(\alpha)}{\mathrm{Bell}_n}\right)^{1/n}\ge\lambda_-.
\]
In particular if the cyclic class exponential growth rate exists, the global Bell-normalized root limit exists and equals it. We do not assert existence of cyclic growth rate in general.

Proof: write Bell_n(w)=Σ_{k} S(n,k)w^k for fixed w>0. First Bell_n(w)/Bell_n=exp(o(n)). For completeness, elementary Bell log asymptotic
\[
n^{-1}\log\mathrm{Bell}_n=\log n-\log\log n-1+o(1).
\]
Lower: take blocks all of size s=⌊log n⌋ except one leftover of size<n mod s, using n!/[(s!)^{⌊n/s⌋}⌊n/s⌋!r!] with r=n mod s (omit leftover if r=0), Stirling gives stated exponent. Upper S(n,k)≤k^n/k!, k!≥(k/e)^k; maximize n log k−k log k+k over positive k, derivative n/k−log k, unique max k log k=n. Then log k=log n−log log n+o(1), k/n=o(1), sum n terms has same leading exponent. For any fixed δ>0, terms k≥δn obey log S(n,k)≤n log n−δn log n+O(n) uniformly, far smaller than log Bell_n even multiplied by max(w,1)^n. Thus contribution of such k negligible; for k<δn, weights w^k between min(w,1)^{δn} and max(w,1)^{δn}. Taking δ↓0 proves the fixed-weight Bell root ratio.

Any cycle occurrence of α lies entirely in one block of ambient cycle support; thus cav_n(α)=Σ_{P set partitions}∏_{C∈P} c_{|C|}. For any ε>0 choose K such that c_j≤K(λ_++ε)^j for all j (finite exceptional sizes absorbed). Hence cav_n≤(λ_++ε)^n Bell_n(K), giving limsup upper bound after ε↓0. Likewise for 0<ε<λ_− choose c>0 such that c_j≥c(λ_−−ε)^j for all j; yields liminf lower bound through Bell_n(c). Finally along a sequence j→∞ with c_j^{1/j}→λ_+, take n=j⌊e^j⌋. Restriction to partitions with all blocks exactly size j yields
\[
\operatorname{cav}_n(\alpha)\ge
\frac{n!}{(j!)^{n/j}(n/j)!}c_j^{n/j}.
\]
Here j∼log n, so Stirling shows n^{-1} log of prefactor =log n−log log n−1+o(1), matching Bell exponent. Taking n-th roots along subsequence proves lower limsup.

This is a transfer theorem: it does not solve exponential growth of cyclic avoidance classes themselves. Combined with exact multi-cycle asymptotic and trivial cyclic length2 identity, it organizes all single-pattern growth into factorial or Bell scales, and characterizes the latter's exponential limsup using the single-cycle class.

## 7. Full finite-family generalization (shadow-pattern EGF constant)

**Theorem.** Let Σ be any finite nonempty family of permutation patterns with minimum number of disjoint cycles ℓ≥2. For each σ∈Σ, delete exactly ℓ−1 of its whole cycles in every possible way and standardize the remaining labels. Let Δ be the resulting finite nonempty family of shadow patterns. Let
\[
E_\Delta(z)=\sum_{j\ge0}\operatorname{cav}_j(\Delta)z^j/j!
\]
be cycle-avoidance EGF for that family. Then E_Δ is analytic in a disk of radius>1 and
\[
\operatorname{cav}_n(\Sigma)\sim
E_\Delta(1)\,\frac{(n-1)!(\log n)^{\ell-2}}{(\ell-2)!}.
\]
For a single σ with ℓ cycles, Δ is exactly its standardized cyclic component patterns, E_Δ(1)=exp(Σ a_j/j!), recovering earlier theorem. This covers families of unequal pattern sizes and numbers of cycles, without assuming components of larger patterns match those of minimum-cycle patterns. A new independent cold proof audit passed.

**Proof.** Let Δ_1⊂Δ be the nonempty set of shadows having exactly one cycle (the component patterns of all minimum-ℓ forbidden patterns). Call a cycle eligible if it contains some α∈Δ_1. A Δ-avoiding permutation has no eligible cycles, because every such cyclic pattern is among Δ. Let B(z)=Σ p_j z^j/j, where p_j probability a length-j cycle avoids all of Δ_1. As before this decays exponentially or identically zero (choose any one α and disjoint blocks), so B radius>1. Since Δ-avoiders are contained among permutations with every cycle ineligible, E_Δ(z) coefficientwise ≤exp(B(z)), and thus radius>1 (constant term1).

**Lower bound.** Consider permutations obtained from a Δ-avoiding remainder and exactly ℓ−1 extra cycles each eligible. These extra cycles are precisely all eligible cycles, so this decomposition unique, with EGF
\[
E_\Delta(z)\,\frac{(L(z)-B(z))^{\ell-1}}{(\ell-1)!}.
\]
Every such permutation avoids Σ: if σ∈Σ occurred, its cycle occurrences occupy distinct ambient blocks. At most ℓ−1 of these belong to the extra cycles. Delete exactly ℓ−1 component cycles from the occurrence, including all whose ambient blocks are extra cycles (if fewer, delete some additional component cycles of the occurrence). At least one component remains because σ has ≥ℓ cycles. The standardized resulting occurrence is a member of Δ and lies entirely in the remainder, contradiction. The coefficient lemma gives normalized lower asymptotic E_Δ(1)(log n)^{ℓ−2}/((ℓ−2)! n).

**Upper bound.** Fix small ε<1/(4k) with k=max pattern size in Σ, choose fine bins as before and versatile cycles now to realize every standardized cyclic component of every σ∈Σ in any prescribed distinct bins. Nonversatile probabilities v_j exponential; V(z)=Σ v_j z^j/j analytic radius>1. If there are ≥ℓ versatile cycles, realize any minimum-ℓ σ by assigning one per component and distinct global rank bins. If exactly ℓ−1 versatile cycles, and the remaining permutation contains an ε-separated occurrence of any shadow δ∈Δ (all selected values pairwise spaced≥ε in sorted order and ≥ε away from0,1), then some σ giving rise to δ can be completed by using versatile cycles for its ℓ−1 deleted components. Indeed the occurrence's selected labels are assigned the corresponding ranks from original σ; fill missing ranks by distinct fine bins wholly in the corresponding gaps, and assign one versatile cycle per missing component exactly as in §3. Thus an avoiding permutation has either ≤ℓ−2 versatile cycles, or exactly ℓ−1 versatile cycles and remainder avoids every ε-separated shadow occurrence.

First event is o on the normalized scale, as before. For second event, upper count by selecting ℓ−1 distinct versatile cycles and requiring the remaining permutation to have no ε-separated occurrence of Δ; we need not explicitly forbid versatile cycles in remainder for the upper bound (although any versatile cycle itself yields a separated Δ_1 occurrence with suitable bins, so such cycles are in fact excluded if ε small). Conditional iid labels across designated cycle set and remainder are independent. Define
\[
D_\epsilon(z)=\sum_{j\ge0} d_j(\epsilon) z^j,\quad
d_j(\epsilon)=\Pr(\text{a uniform random permutation on }j
\text{ with iid labels has no }\epsilon\text{-separated occurrence of }\Delta).
\]
This is an EGF in labelled-count terms: coefficient equals weighted count / j!, independent of label set size as labels iid U[0,1]. The generating function upper count for second event is
\[
D_\epsilon(z)\frac{(L(z)-V(z))^{\ell-1}}{(\ell-1)!}.
\]
It is an upper count even if alternative designated choices possible; selecting all actual versatile cycles witnesses every avoidance permutation in this category. Independent labels on disjoint vertex subsets justify product even though the remainder shadow event spans multiple cycles.

For any one cyclic α∈Δ_1, shadow avoidance requires all cycles avoid ε-separated α occurrences. Per-cycle probability of this is exp tail (pick sufficiently spaced bins and disjoint blocks as before), so coefficients of D_ε bounded by those of entire cycle species exp(Σ w_j z^j/j) with w_j exponential. Thus D_ε analytic radius>1. The coefficient lemma gives upper limsup constant D_ε(1). For fixed j, almost surely all labels distinct interior; any ordinary occurrence of Δ has positive spacing and becomes separated at small ε. Hence d_j(ε) decreases to cav_j(Δ)/j! as ε↓0 (global rank permutation uniform). For fixed ε0, d_j(ε)≤d_j(ε0) if ε≤ε0, and D_ε0(1)<∞ by analytic bound. Dominated convergence gives D_ε(1)↓E_Δ(1). This proves exact upper constant and theorem.

In particular the complete leading asymptotic of an arbitrary finite forbidden family with at least two cycles in every pattern is determined by the shadow avoidance EGF at 1. This is a more general structural principle than the single-pattern constant; no claim for families containing a cyclic pattern (ℓ=1). Independent cold audit of the finite-family extension passed.
