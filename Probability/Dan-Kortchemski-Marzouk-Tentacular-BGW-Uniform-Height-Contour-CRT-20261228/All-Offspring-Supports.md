# All tentacular BGW trees, including absent binary branching and rare lattice residues

Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed. This extends the audited μ(2)>0 Brownian uniform-height theorem, not a second named problem. Source: Vanessa Dan, https://arxiv.org/html/2607.14792v1, lines 47–51 explicitly require μ(0),μ(1),μ(2)>0 for Theorem 1.1. Lines 79–80 mention extending degree-count results to μ(2)=0 using admissibility; this note deals with metric geometry and a rare-residue estimate. Kortchemski–Marzouk https://arxiv.org/pdf/2101.01682 introduction p4 distinguishes their Łukasiewicz limit from the additional problem of height geometry. The [prior binary note](README.md) explains prior proportional and fixed-count results, prescribed-degree Brownian limits and height domination, with references. Source IDs and 'tentacular' yielded zero in direct WRS full text, Diderot 330-paper library, Luminary title index 802 and repo indexed exact source. Renewed ordinary search with absent-binary and sparse-leaf geometry terminology found only Dan's own degree law and the existing KM path limit, no full tentacular CRT. Prior Marzouk arXiv1903.06138, Berzunza Ojeda–Holmgren–Thévenin arXiv2111.07748 reduced sampled-tree laws and Blanc–Renaudie arXiv2110.03378 GHP theory are also relevant for all h; the count of degree h+1 is asymptotic to k/h, σ²∼(h+1)k, which makes the latter integral criterion automatic on typical degree lists. GHP is prior-derived, not a first metric CRT claim. Distinct scope is the full uniform height/contour plus unconditional all-moment tail and rare-residue treatment. Priority remains provisional.

**Theorem.** Let μ be any fixed offspring law with μ(0),μ(1)>0, and at least one positive mass at degree ≥2. Let h=min{j≥1:μ(j+1)>0}. Let d=gcd{j≥1:μ(j+1)>0} (d divides h). For any feasible subsequence (n,k), k→∞, k=o(n), let T_{n,k} be the ordered BGW conditioned on its size n and k leaves. In fact every sufficiently large pair in such a sequence with d|(k−1) is feasible; divisibility is necessary. Then jointly, with height and contour parametrized on [0,1],
\[
 \frac{\sqrt{(h+1)k}}{2n}(H,C)\Longrightarrow (e,e)
\]
in uniform topology. The rooted metric measure tree with this edge scaling and uniform mass on original vertices converges in rooted Gromov–Hausdorff–Prokhorov law to the Brownian CRT coded by standard excursion e. Height, diameter and integrated height converge in all positive moments, as do mixed moments of fixed polynomial distance observables with independently sampled uniform vertices. The result is valid for heavy-tailed or infinite-mean original offspring laws, even with support missing all degrees between 2 and h. The prior μ(2)>0 result is h=1.

## 1. Feasibility and exact conditional multiset
As in the binary note, the cyclic lemma gives the degree multiset from n iid offspring, conditional on sum n−1 and exactly k zeros. Conditional on positivity of the other N=n−k entries, subtract one from each, obtaining iid Y∼ν with ν_j=μ(j+1)/(1−μ(0)), conditioned on total K=k−1. Its support includes zero and smallest positive h. Necessity d|K is immediate. The residues of the support generate subgroup dZ modulo h, and a finite cyclic group generated as a monoid equals the generated subgroup (replace each inverse by a finite positive power). For each residue r in this subgroup select once and for all a finite list of supported nonnegative integers whose sum s_r has residue r; there are finitely many residues. Pad every list with zero to a common fixed length q; the sums s_r are bounded. For all large k with d|K, pick r=K mod h and express K=s_r+l h with l≥0 integral. The number q+l of specified positive-or-zero entries is at most N for K=o(N), so a positive-probability conditioned sequence exists; cyclic shift gives a tree. This proves feasibility without assuming a lattice span-one local limit.

## 2. Tilt and lower bound even on rare residue classes

Tilt by θ^j, q_θ(j)=ν_j θ^j/G(θ), G analytic on |θ|<1. Write ε=K/N→0. There exists a unique small θ>0 solving E_θY=ε, because the mean derivative is Var(Y)/θ>0, and the mean expands as h(ν_h/ν_0)θ^h(1+O(θ)). Consequently θ^h∼ν_0 ε/(hν_h), E[Y²;Y>h]=O(θ^{h+1}), P(Y>h)=O(θ^{h+1}), and Var(Y)∼hε. Given the total, tilt cancels exactly.

A lower bound for the denominator is necessary because some admissible residues occur only through extremely rare large steps, particularly when k grows slowly. Reserve the first q coordinates as above. In the remaining N'=N−q coordinates reveal all indicators Y>h and their values. Let J count these revealed high steps, U their sum. Conditional on these values, remaining N'−J independent coordinates take 0 or h, with probability p=q_θ(h)/(q_θ(0)+q_θ(h))∼ε/h of h. Let
\[
 A=U+h p(N'-J).
\]
A is the conditional expectation of the sum of all N' remaining coordinates given the high-step information. Its mean is N'ε=K−qε, and variance is O(N θ^{h+1})=o(K): indeed A=h pN'+Σ_{i=1}^{N'} (Y_i-hp)1_{Y_i>h}, whose independent random terms have second moments O(θ^{h+1}). Also E J=O(N θ^{h+1})=o(N). Thus with probability tending to one J≤N'/2 and |A−K|≤√K (Chebyshev and Markov), under the tilted but unconditioned law. On this event the remaining binomial has variance comparable to K uniformly, since p∼K/(hN).

For each revealed configuration, select residue r≡K−U modulo h, necessarily in the subgroup dZ. The reserved q coordinates are independent of everything revealed; requiring their predetermined vector with sum s_r has probability at least N^{-C} uniformly over r and all large N, for some fixed C. This follows from positivity of each fixed ν_j and θ≍(K/N)^{1/h}≥c N^{-1/h}; absorb constants in a larger C. Given this vector, the target for the remaining binomial is (K−U−s_r)/h, an integer. Its distance from conditional mean is ≤(√K+max_r s_r)/h=O(√K), on the event just considered. Since binomial mean is comparable to K→∞, p→0, and number of trials comparable to N≫K, the target lies in [0,N'−J] eventually. The elementary uniform local central limit lower bound for binomial point probabilities in a fixed number of standard deviations of its mean applies (alternatively Stirling with uniform central deviations), giving ≥c/√K. Multiplying and integrating establishes
\[
 \mathbb P_\theta\left(\sum_{i=1}^N Y_i=K\right)\ge c N^{-C}K^{-1/2}.
\]
This is valid even when the effective lattice h is strictly larger than the exact span d. No unconditional normal local approximation is claimed.

## 3. All exceptional degree squares are negligible conditionally
Let D=ΣY_i²1_{Y_i>h}. Fix any δ>0. We prove under the conditional law D/K→0 in probability by obtaining an unconditional superpolynomial tail, then dividing by the polynomial lower bound above.

Write \ell=\log(N/K)→∞. Since θ≍(K/N)^{1/h}, for large N, log(1/θ)≥\ell/(2h). The probability any Y_i>√K is bounded by
\[
 C N\theta^{\lfloor\sqrt K\rfloor}
 \le C N\exp[-c\sqrt K\,\ell].
\]
Moreover √K \ell/\log N→∞: when K≤√N the ratio is at least √K/2, when K>√N it is at least N^{1/4}\ell/\log N, diverging. Thus this tail beats every N power.

Set t=c_0 \ell/√K with c_0 strictly between zero and 1/[h(h+1)]. Define Z_i=Y_i²1_{h<Y_i≤√K}. For each supported j≤√K, exp(tj²)≤exp(c_0 \ell j). Thus, with θ'=θ exp(c_0\ell)=O((K/N)^{1/h-c_0})→0,
\[
 N\mathbb E_\theta[Z_i e^{tZ_i}]
 \le C N\sum_{j\ge h+1}j²\nu_j(\theta')^j
 =O\bigl(N(\theta')^{h+1}\bigr)=o(K).
\]
The last equality uses (h+1)(1/h−c_0)>1. Since e^{tZ}−1≤tZ e^{tZ}, independence and log(1+x)≤x give
\[
 \log \mathbb E_\theta e^{t\sum_i Z_i}\le t\,o(K).
\]
Therefore \(\mathbb P_\theta(\sum Z_i>\delta K)\le\exp[-(\delta/2)tK]\) for large N. This also beats every N power. On maxY≤√K, D=ΣZ_i; after adding the max tail and dividing by denominator, \(\mathbb P_\theta(D>\delta K\mid \sum Y_i=K)\to0\). Tilt cancels conditionally. This proves the claimed exceptional second-moment estimate without moment assumptions and without any hidden residue regularity.

## 4. Prescribed-degree limit and metric chain expansion
Let R be the contracted plane tree obtained by deleting all unary vertices; m its size. On the conditioning ΣY=K, the positive steps equal h except for those contributing to D=o_P(k). The number of h steps is K/h+o_P(k); all other positive steps have total degree-square o_P(k). Consequently
\[
 m=k+K/h+o_P(k)\sim k(h+1)/h.
\]
The degree empirical law of R tends to p_0=h/(h+1), p_{h+1}=1/(h+1), all others zero; its limiting mean is one and variance h. Indeed Σ_R(d_v−1)²=k+ΣY_i²=k+hK+o_P(k)\sim(h+1)k. The maximum degree is at most h+1+√D=o_P(√m). The exact conditional skeleton uniformity by degree multiset proved in the binary note still applies: each skeleton with m vertices has exactly the same number of unary weak compositions and its product offspring weight depends only on degrees.

Broutin–Marckert, https://perso.lpsm.paris/~broutinn/pub/BrMa2012a.pdf Thms 1,3, yield prescribed-degree height convergence H_R √h/(2√m)⇒e, conditionally and then unconditionally by subsequence argument exactly as the binary note. The independent uniform weak composition has the same exact Dirichlet–multinomial factorization as before. Its uniform path, singleton and preorder prefix comparison uses only m→∞, n≥m, ht(R)=O_P(√m) and at most O(m) path sets. Thus every original endpoint height in scale √(hm)/(2n) is uniformly close to the scaled skeleton height, every original unary chain is negligible, and the preorder time change tends uniformly to identity. Since hm∼(h+1)k in probability, the desired normalization follows. The same deterministic first contour visit time identity and height-coded pseudometric comparison give joint contour and GHP convergence, with uniform mass over original vertices.

For height moments, the same Addario-Berry–Donderwinkel Corollary 11 (https://arxiv.org/pdf/2201.11773) dominates every no-unary skeleton with k leaves by a uniform full binary tree with 2k−1 vertices. The known uniform subGaussian conditioned binary-tree height bound and the parent Dirichlet–multinomial gamma/binomial union argument apply unchanged since k≤m≤2k−1 deterministically. The fixed h factor does not alter uniform subGaussian tail after rescaling. Hence all moments stated above converge.

## 5. Scope
When μ has no branching support at all, diverging k is impossible. When μ(1)=0, no diverging sublinear-leaf sequence is possible either (each positive count has degree ≥2 so n≤2k−1). This covers all nonempty tentacular BGW geometries along feasible diverging leaf counts. The theorem is independent of Dan's finer Poisson/LLN degree-count transition statements, which are not extended here. In particular we do not claim a residue-uniform exact fine degree count law, only the global metric limit. The polynomial denominator and superpolynomial tail comparison is what permits arbitrary admissible residue classes and arbitrarily slowly diverging k.
