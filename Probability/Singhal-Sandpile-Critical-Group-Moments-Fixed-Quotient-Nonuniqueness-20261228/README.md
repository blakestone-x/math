# All-prime nonuniqueness of critical sandpile group moments even after specifying arbitrary fixed exponent truncations

Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed. Not an actual random bipartite sandpile limit theorem or disproof of its main conjecture.

## 1. Exact source and theorem
Deepesh Singhal, *Distribution of Sandpile groups of random bipartite graphs*, arXiv:2607.10056v1, July 11, 2026, https://arxiv.org/html/2607.10056v1 §2, after Propositions 2.3 and 2.6 (HTML line 390), explicitly suspects that the computed surjection moments together with the limiting odd-rank probability determine the full finite abelian 2-group law. The moments are |G/2G| |Λ²G| and odd rank probability 1/2; his main Conjecture 1.3(2) concerns the actual bipartite Erdős–Rényi sandpile group distribution. We disprove only the proposed moment-uniqueness step, not the conjectural sandpile distribution or its established rank limit. 

The broad moment-nonuniqueness mechanism is earlier: Fulman–Kaplan–Singhal–Warnaar, *Sandpile groups of random bipartite graphs and families of distributions with the same moments*, arXiv:2607.08607v1, July 9 2026, https://arxiv.org/pdf/2607.08607, Theorem 1.8 and Section 1.5 construct parity-twisted families using strict partition κ and odd subsets of its support; Theorem 1.10 gives the exact critical moments used by Singhal. Their κ=(1) family varies odd/even rank weights. Mészáros' earlier odd-rank-supported moment method and Wood's Corollary 2.12 determine rank laws in this regime (Singhal Theorem 2.7). Our result retains the entire rank law and, more strongly, any prescribed fixed exponent-truncated group law; we do not claim first moment-indeterminacy for random finite abelian groups.

Let p be any prime and let μ_p be the probability
\[
 \mu_p(G)=\frac{|G/pG|}{2}\frac{\#\{\text{perfect symmetric bilinear pairings }G\times G\to\mathbb C^\times\}}{|G|\,|\operatorname{Aut}G|}\prod_{j\ge0}(1-p^{-1-2j}).
\]
This is Singhal's distribution P^{M,1}_{p,0}, with all surjection moments |H/pH| |Λ²H|, by the cited FKS-Warnaar theorem and Singhal §2. 

**Theorem.** For every p and every fixed integer ℓ≥1, there exists an injectively parameterized infinite-dimensional cube of distinct strictly positive probability distributions on isomorphism classes of finite abelian p-groups. Each has the same moments of the number of homomorphisms and the same moments of the number of surjections to every fixed finite abelian p-group as μ_p, and exactly the same distribution of the quotient G/p^ℓG as μ_p. Here “moments” means the expected counts as target H varies, as in the source; not higher raw powers for a fixed H unless deduced from equivalent Hom counts. The distributions can be made uniformly arbitrarily close to μ_p in total variation and mutually distinct. In particular they have the same entire rank distribution and odd-rank probability, 1/2, with no support restriction to odd rank. Thus even knowing the full finite quotient law at any fixed depth cannot settle the critical surjection-moment problem.

Optional stronger observation: all raw positive integer moments of Hom counts also coincide, since |Hom(G,H)|^m=|Hom(G,H^m)|; all finite products of such counts similarly. For products of Sur counts, use the finite stratification by images in direct products, so each product is an explicit finite linear combination of individual surjection counts to subgroups. Thus all fixed integer mixed count moments also coincide and are finite. This is not a claim that the distribution of those counts is equal.

## 2. Explicit annihilating scalar sequence

For r≥1 let
\[
 f_r=\frac{(-1)^{r-1}p^{-r(r-1)/2}}{\prod_{j=1}^{r-1}(1-p^{-j})}.
\]
The product in the denominator at r=1 is empty and f_1=1. The entire function F(z)=z∏_{j=1}^\infty(1-z p^{-j}) has exactly these coefficients at z^r. Indeed the coefficient of z^m in the product is (−1)^m times the sum of p^{−(i_1+...+i_m)} over 1≤i_1<...<i_m. Write i_j=j+a_j with 0≤a_1≤...≤a_m; setting a_j−a_{j−1} independently nonnegative gives sum p^{−m(m+1)/2}∏_{j=1}^m (1-p^{-j})^{-1}. The product converges uniformly on compact z since Σp^{−j}<∞, or the resulting coefficient bound proves entire convergence. Hence
\[
 \sum_{r\ge1} f_r p^{r s}=F(p^s)=0 \quad\text{for every integer }s\ge1.
\]
All series absolutely converge for every fixed complex z (superexponential decay in r). Write D_p=∏_{j\ge1}(1-p^{-j})>0. Uniformly in r, p^{-r(r−1)/2}≤|f_r|≤D_p^{-1}p^{-r(r−1)/2}.

## 3. Lower mass bound on single-long-cyclic p-groups
For r,k≥1 define
\[
 A_{r,k}=(\mathbb Z/p)^{r-1}\oplus \mathbb Z/p^k.
\]
These are distinct across pairs (r,k) by rank and group order, including k=1. For every fixed k, we prove μ_p(A_{r,k})≥c_{p,k}p^{-r(r−1)/2}, uniformly r≥1, with explicit positive c. No asymptotic or unverified group-counting identity is needed.

First, if S is uniformly random symmetric m×m matrix over F_p (independent upper triangle entries), for every nonzero x, Sx is uniform on F_p^m. Proof: change basis congruence to make x the first basis vector; uniform symmetric law invariant under all invertible congruences, and its first column is uniform. Thus expected number of nonzero kernel elements equals (p^m−1)p^{-m}<1. In particular Pr(nullity≥2)≤1/(p²−1). To obtain a uniform lower probability of nonsingularity, border a uniform symmetric (m−1)×(m−1) matrix B by independently uniform column v and diagonal d. If B is invertible, Schur complement is a uniform scalar and nonsingularity probability 1−1/p. If B has nullity one, take a basis decomposing B into invertible block and a zero 1×1 block; after eliminating coupling to invertible block the remaining 2×2 matrix has form [[0,w],[w,d']], where w is uniform on F_p by invertible change of column coordinates. It is nonsingular if w≠0, probability 1−1/p. This holds also p=2. Therefore for every m≥1,
\[
 \Pr(S\text{ invertible})\ge (1-1/p)(1-1/(p²-1))=:a_p>0.
\]
For m=0 the empty matrix is invertible with probability one, so the same lower bound. Thus the number of invertible symmetric matrices at m is at least a_p p^{m(m+1)/2}.

Fix k≥2 and m=r−1. Identify complex-valued bilinear forms with additive forms to Q/Z by the exponential map. Symmetric pairings on A_{r,k} have blocks S/p (m×m symmetric mod p), v/p in each off-diagonal block (v∈F_p^m), and a/p^k on the last diagonal (a mod p^k). Whenever S invertible and a a unit, these are perfect: if (u,b) pairs trivially with all generators, last coordinate equation is p^{k−1}v·u+a b=0 mod p^k, so b≡0 mod p. The first block gives S u+v b=0 mod p, hence u=0. Then a b=0 forces b=0. Thus at least
\[
 a_p p^{m(m+1)/2}\,p^m\,p^k(1-1/p)
\]
pairings are perfect. The endomorphism ring has cardinal p^{m²+2m+k}, counting independent homomorphisms among order-p factors (m² entries), cross terms (2m entries), and last factor (k digits). |Aut|≤|End|. The base law factor |A/pA|/(2|A|)=p^{1-k}/2. With C_p=∏_{j≥0}(1-p^{-1-2j})>0, this gives
\[
 \mu_p(A_{r,k})\ge \frac{C_p a_p(1-1/p)p^{1-k}}{2}p^{-m(m+1)/2}.
\]
For k=1, all factors are order p, and directly count at least a_p p^{r(r+1)/2} pairings with |Aut|≤p^{r²}, |A/pA|/|A|=1. Consequently μ_p(A_{r,1})≥(C_pa_p/2)p^{-r(r−1)/2}. A uniform explicit valid choice for all k≥1 is c_{p,k}=C_pa_p(1−1/p)p^{1−k}/2.

## 4. Single direction, preserving truncated law
For a fixed integer k≥ℓ define the signed measure
\[
 \sigma_k=\sum_{r\ge1} f_r(\delta_{A_{r,k+1}}-\delta_{A_{r,k}}).
\]
Absolute summability, mass zero, and nonzero σ_k follow from the coefficient formula and distinct group classes. Quotient by p^ℓ maps both groups of each pair to the same isomorphism class (because k≥ℓ), so the pushforward signed measure is identically zero. 

For a test finite abelian p-group H, let s_i=dim_{F_p}(p^{i-1}H/p^iH), i≥1, the nonincreasing sequence of conjugate partition entries, terminating in zeros. There are |H[p]|^{r−1}|H[p^k]|=p^{rs_1+s_2+...+s_k} homomorphisms from A_{r,k} to H, since images of its generators are unrestricted in the respective torsion subgroups. Thus
\[
 \int |\operatorname{Hom}(G,H)|\,d\sigma_k
 =p^{s_2+\cdots+s_k}(p^{s_{k+1}}-1)F(p^{s_1})=0.
\]
If s_{k+1}=0 the scalar multiplier vanishes; otherwise s_1≥1 so the scalar root gives zero. This is an absolutely convergent signed integral since the count grows only exponentially in r for fixed H,k. Even for arbitrarily high k the exponent s_2+...+s_k is bounded by log_p|H|.

For every source group G and test group H, the identity
\[
 |\operatorname{Hom}(G,H)|=\sum_{K\le H}|\operatorname{Sur}(G,K)|
\]
holds because each homomorphism has one image subgroup K. The sum is over actual finite subgroups, not isomorphism classes. Induction on |H| then gives ∫|Sur(G,H)|dσ_k=0, with all integrals absolute as |Sur|≤|Hom|. This preserves exactly the source's expected surjection counts. Total mass and full truncation law already preserved.

## 5. Infinite-dimensional probability family and convergence of moments
Take k_j=ℓ+2j for j=0,1,..., so supports of σ_{k_j} are disjoint, because they concern precisely exponent k_j and k_j+1. Set
\[
 b_j=\frac12 D_p \min(c_{p,k_j},c_{p,k_j+1})>0.
\]
For every t=(t_j) in [-1,1]^N put
\[
 \mu_{p,t}=\mu_p+\sum_{j\ge0}t_j b_j \sigma_{k_j}.
\]
The coefficient estimate and base lower bound give |b_j σ_{k_j}(G)|≤ μ_p(G)/2 pointwise on its support. With disjoint supports the total absolute perturbation is ≤μ_p/2. Therefore the series converges in total variation, all probabilities are nonnegative, and indeed μ_p/2≤μ_{p,t}≤3μ_p/2 pointwise. Every σ has zero mass, so all are probability measures. Injection in t follows from disjoint support and f_1=1. Varying any finite number of coordinates gives a box of that dimension; the full cube is infinite-dimensional in its affine span and has continuum cardinality.

Absolute convergence of all count moments follows either directly from coefficient decay and summability of b_j=O(p^{-k_j}), using bounded s_2+...+s_k and finite H, or from domination by μ_p, whose sur moments are explicitly finite and Hom moments finite sums of the sur moments. Thus termwise integration is justified for every fixed H, and all hom/sur moments remain exactly the same as μ_p. The same is true of every pushforward quotient atom and event, by absolute total variation convergence and fixed cancellation pairwise. If desired, replace b_j by ε b_j for any ε∈(0,1]; all distributions are then within TV≤ε/4 of μ_p under the convention TV=half the absolute mass difference. 

For fixed ℓ this establishes nonuniqueness even under the entire law of G/p^ℓG, not just rank parity. It does not assert that knowing all ℓ simultaneously is insufficient; the laws of every finite exponent quotient determine the group distribution. Nor does it assert that the random graph ensemble can realize the perturbed laws. The perturbations change exponent frequencies of large cyclic summands while exactly preserving all critical moments and any chosen quotient depth.

Products of Hom counts are Hom to products. Products of Sur counts are counts of maps to the product whose projections onto each factor are surjective. Partition them by their common image subgroup of the product; for each permissible image the count is precisely Sur to that subgroup. Hence all fixed integer mixed count moments also agree. These observations do not identify the actual joint distribution of the counts at critical moments.

## 6. Prior gate and exact limitations
Singhal's v1 direct text and direct prior FKS-Warnaar v1 Theorem 1.8, Section 1.5, Theorem 1.10 inspected. Singhal's thesis https://escholarship.org/content/qt3f60f3nf/qt3f60f3nf_noSplash_32e3a2da227ebbab7ccb7f22f8f9f093.pdf §§1.2.3, Chapter 3 distinguishes full group-law moment issue from rank law, and credits Mészáros' odd-rank-supported uniqueness; our construction has both parities and changes moments conditional on them, so does not contradict a uniqueness theorem on the odd-rank-only support. Direct author pages Fulman and Kaplan list the July 2026 FKS-Warnaar preprint. The earlier family of equal moments is explicitly credited; the remaining proposed rank-parity determination is disproved. 

Internal repository exact IDs 2607.10056 and 2606.10214 returned zero from current default indexed main ff57efbd6d78d8a46377b05914ef625ae2353308. Direct WRS live full-text 13,837 PDF versions and 100,595 pages gave exact 2607.10056/2607.08607 zero matches; broad sandpile (18 versions) includes parking functions, critical-group joins, avalanche etc., and surjective moments (8 versions) includes determinantal hypertree homology but no matching title or result found in returned results. Direct Diderot 330-paper library exact IDs, sandpile, surjective moments, Singhal no match. Ordinary searches including source ID and exact rank-parity/nonuniqueness terminology found the source and FKS-Warnaar, not this quotient-preserving perturbation. Luminary exact site-indexed source and phrase search returned no relevant result; direct all-title index had no identified match from prior screening, but this is not exhaustive. These gates are provisional; two independent source audits checked the named suspicion and earlier FKS-Warnaar families. No priority settled or external review claimed.

## Stronger information resolves the actual two-primary conjecture

[Actual two-Sylow distribution theorem and joint row parity](Actual-Two-Sylow-Distribution.md) completes the full source Conjecture 1.3(2) from the author's own uniform row-parity moment estimates, by identifying all parity-conditioned moments and proving fixed-parity uniqueness. The critical distinction is conditioning **every moment** on parity, not merely supplying the parity probability. The unconditional nonuniqueness above is consistent with the positive theorem. Two independent cold reviews and director reconstruction passed. Prior-derived completion, external priority and specialist review provisional.

## Critical aspect-ratio window: rank law for unbiased modulo-two entries

[Critical-window theorem](Critical-Window-Two-Rank.md) sharpens Koplewitz's prior leading positive-part binomial approximation at the moving threshold, with exact bounded correction and alternating residual distribution. Applies only to independent unbiased mod-two entries, not higher digits or biased law. Two independent mathematical reviews passed.

## Full critical-window group law for Haar two-adic edge entries

[Defective full-group law](Critical-Haar-Full-Group.md) identifies all finite-group atoms, exact conditional TV and missing rank-escape mass. Higher-digit Haar randomness is essential. No Bernoulli graph full-group theorem at the moving critical threshold is claimed. Two independent audits passed; known ordinary symmetric shape law credited.

## Standalone manuscript

[Ten-page PDF](Singhal-Parity-Resolved-Sandpiles.pdf) · [LaTeX source](Singhal-Parity-Resolved-Sandpiles.tex). Consolidates the audited fixed-aspect two-primary theorem and all-prime quotient-preserving obstruction only. Third independent fidelity/source check passed; two compile passes clean, all pages rendered and inspected. No formal full-proof or external peer-review claim. Critical-window results remain separate.

## Kernel verification of the fixed-quotient perturbation mechanism

[39 exact Lean declarations](MomentKernel-Lean/README.md): infinite annihilating q-series, actual cyclic-product homomorphism counts and signed moment cancellation, genuine quotient additive-group isomorphisms. Independent module/importer replay succeeded. Full probability-law construction and limiting matrix theorem remain prose.
