# Uniform phylogenetic cladograms: exact expected incompatibility density in the PDA universality class

Internally audited mathematical theorem, 28 December 2026. Companion to Lafond WABI2026 §4.1–4.2 (DOI 10.4230/LIPIcs.WABI.2026.25) random-tree density question, independent fixed-bias and random probability split environment entropy results. The PDA uniform cladogram model is classical Aldous beta-splitting β=−3/2, outside the random split probability law β>−1. This is an EXPECTATION theorem only, no concentration or typical size claim.

Theorem. Let T,T' be independently uniform rooted binary non-plane phylogenetic trees on fixed n distinct labeled leaves (PDA). Let D_n be the number of incompatible pairs of internal cluster-node occurrences across the trees, two clusters incompatible iff their intersection and both set differences nonempty. Then
 E D_n ~ (2/√π) n^{3/2} log n.
Thus expected edge density in the cross product of internal nodes is asymptotic to (2/√π)(log n)/√n, a different order from the Yule (2(log n)^2/n) and binary split probability law (entropy constant times (log n)^2/n) models. Natural logarithm.

Proof.
A rooted non-plane binary labeled tree count is φ(n)=(2n−3)!! including φ(1)=1. For fixed subset A of size k, clade occurrence probability φ(k)φ(n−k+1)/φ(n) by contraction and expansion at a labeled placeholder. This exact classical formula appears e.g. Zhu–Than–Wu clade work, see *Clades and clans: a comparison study of two evolutionary models*, arXiv1407.3880, https://research-portal.uea.ac.uk/files/42343260/pdaclade_JMB_rev.pdf p8. Hence expected number of size-k clusters m_n(k)=binom(n,k)φ(k)φ(n−k+1)/φ(n). Algebra gives exact
m_n(k)= (n/k) binom(2k−2,k−1) binom(2(n−k),n−k)/binom(2n−2,n−1), 1≤k≤n.
Root k=n never contributes; k=1 never incompatible. Stirling bounds for central binomial including index 0 imply universal
m_n(k)≤ C n k^−3/2 sqrt[n/(n−k+1)], 1≤k≤n.
In particular for k≤n/2 this is ≤ C' n k^−3/2. Uniformly if k→∞ and k/n→0,
m_n(k)=(1+o(1)) n/(√π k^{3/2}).
All constants independent of n,k. Also Σ_{k≥n/2} m_n(k)=O(√n): sum C''/√(n−k+1) over k≥n/2; Σ all k m_n(k)=2n−1 if leaves included. Thus pairs where either size≥n/2 contribute only O(n^{3/2}), even using probability≤1.

Given independent uniform subsets of sizes k,l, let p_n(k,l) be incompatibility probability. By label exchangeability and independence of the two trees, linearity of expectation gives
 E D_n=Σ_{k,l=2}^{n−1} m_n(k)m_n(l)p_n(k,l).
This does not condition on tree clade counts or assume independence of clades within a tree. It follows by summing each ordered pair of possible subsets, product of their separate clade probabilities. Union bound gives p≤min(1,kl/n). For k,l→∞ with k/n,l/n→0 and u=kl/n in any fixed [δ,M]⊂(0,∞), uniformly
p_n(k,l)=1−e^−u+o(1).
Indeed disjointness probability equals Π_{j=0}^{l−1}(1−k/(n−j)) when k+l≤n (true eventually). Taking logs gives −kl/n+O(kl(l+k)/n²) uniformly, by Taylor and harmonic bound, error o(1). Containment probability (say A⊂B) ≤(l/n)^k when k≤l and zero otherwise; analogous for B⊂A. Since sizes diverge and fractions go to zero these vanish uniformly. Subtract containment from intersection probability (double-count at equality immaterial).

We reduce sum to bulk k,l≤n/2 and define N=n/k. For any such k,
 Σ_{l=2}^{floor(n/2)} l^−3/2 min(1,l/N) ≤ C N^−1/2.
Split at l=N and use Σ_{l≤N} l^−1/2≤2√N and Σ_{l>N} l^−3/2≤C/√N. Thus total expected contribution from a subset K of k's in this range is bounded by
 C n^{3/2} Σ_{k∈K} 1/k.
Choose fixed ε∈(0,1/2). Outside n^ε≤k≤n^{1−ε} but k≤n/2 the harmonic sum is ≤2ε log n+O(1), so contribution O(ε n^{3/2} log n)+O(n^{3/2}), with absolute constants independent of ε.

For remaining k, N lies between n^ε and n^{1−ε}. Restrict l to δN≤l≤MN. As n→∞ fixed ε,δ,M, both k,l diverge and are o(n) uniformly, so m_n(k),m_n(l) have their uniform bulk Stirling asymptotic and p_n(k,l) its uniform limit. Therefore
 Σ_{δN≤l≤MN} l^−3/2 p_n(k,l)
 = (1+o(1)) N^−1/2 ∫_δ^M u^−3/2(1−e^−u)du,
uniform over k in bulk, by Riemann sums on fixed compact interval with mesh 1/N and positive limiting integral. Joint contribution equals
 (1+o(1)) n^{3/2}/π [Σ_{n^ε≤k≤n^{1−ε}} 1/k] ∫_δ^M u^−3/2(1−e^−u)du.
For l<δN the omitted sum bound uses Σ l^−1/2/N≤2√δ/√N; for l>MN ≤C/(√M√N) when M≥1. Multiplying m bounds and summing bulk k shows remainder ≤C(√δ+M^−1/2)n^{3/2}log n with absolute C. Thus divide by n^{3/2}log n, send n→∞, then δ↓0, M→∞, ε↓0: upper and lower match
 (1/π) ∫_0^∞ u^−3/2(1−e^−u)du = 2/√π.
Integration by parts, boundary u^−1/2(1−e^−u) vanishes at both endpoints; remaining integral 2Γ(1/2). Since density denominator (n−1)^2~n², corollary follows.

Prior checked primary 28 December via searches "uniform random cladograms expected number incompatible clades pairs phylogenetic tree incompatibility graph", "phylogenetic random trees clade size probability PDA expected number clades formula Zhu Degnan Steel". Results include Zhu, Degnan, Steel (2011), DOI10.1016/j.tpb.2011.03.002, and Zhu–Than–Wu, *Clades and clans: a comparison study of two evolutionary models*, arXiv1407.3880 (exact clade probability formula), and Lafond source, no exact expected edge-density asymptotic visible. Classical clade probability/Stirling/collision calculations credited; new scope only full incompatible pair expectation. No first-priority claim; direct WRS/Diderot/internal gate completed and two independent cold audits passed. No statement of all β≤−1 or typical scaling.

## Independent geometry lane cold audit (2026-12-28, PASS; original5774 B)
Exact PDA clade profile follows contraction/expansion at labeled placeholder and φ(k)=(2k−2)!/[2^{k−1}(k−1)!]; algebra verifies m_n(k)=(n/k) binom(2k−2,k−1)binom(2(n−k),n−k)/binom(2n−2,n−1). Central binomial estimates including zero indices give uniform C n k^{-3/2}√[n/(n−k+1)] and asymptotic n/(√π k^{3/2}) for k→∞, k/n→0. For k≥n/2 bound C/√(n−k+1), hence total O(√n); pair contributions against n−1 internal nodes O(n^{3/2}) negligible relative to log. Independent trees and exchangeability justify expected double sum over subsets with no intra-tree clade independence. Hypergeometric disjointness product log error O(kl(k+l)/n²)=o(1) uniform on fixed u=kl/n window and sublinear sizes; containment ≤(l/n)^k or reciprocal and vanishes, so p→1−e^{-u}. Union bound min(1,u) gives inner l sum O(N^{-1/2}), N=n/k, yielding k harmonic sum; outside exponent bulk loss ≤2ε log n+O(1) with universal constants. On bulk and δN≤l≤MN, both sizes diverge/sublinear uniformly, Riemann mesh 1/N→0, leading coefficient n^{3/2}/π times harmonic sum and fixed integral. Low/high l tails bounded by C(√δ+M^{-1/2}) separately, then iterated limits give 2Γ(1/2)/π=2/√π, by integration by parts. Density denominator (n−1)² correct. Scope expectation only, no concentration, distinct from Yule entropy result and no all β≤−1 claim. PASS.