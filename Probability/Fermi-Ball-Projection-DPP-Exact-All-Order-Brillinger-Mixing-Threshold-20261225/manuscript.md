# Exact all-order total-variation classification of the reduced factorial cumulants of the Fermi-ball projection process

Release note: only audit/provenance status updated from exact original SHA-256 481c9b677153fdc73f40933e7b33b3e893fc0dcb7b93f7625c4c5d2721ff52b1; mathematical argument unchanged. Audit receipts accompany the proof.

Reviewed mathematical manuscript, 25 December 2026. Two independent internal audits passed. This strengthens the three-dimensional elementary counterexample in the separate frozen note SHA f7ff56745e74954084ff07b08ac227d30a452eb6926dfb7d9014be9a2b74af7c to every dimension and factorial cumulant order. It passed two independent internal mathematical audits; novelty remains provisional and no external validation asserted. It concerns the ball-spectrum process, not all Fourier occupations.

## 1. The exact dichotomy

For integer d≥1, let Π be the stationary projection DPP on R^d with angular-frequency occupation 1{|ξ|≤1}. Write c_{d,k} for the kth reduced factorial cumulant density, anchored at x₁=0, k≥2. Then 
  ∫_{R^{d(k−1)}} |c_{d,k}(x₂,…,x_k)| dx₂⋯dx_k <∞
if and only if 
  E(d,k):=d(k−1)−k(d+1)/2 <0.                         (1)
Whenever E(d,k)≥0, both sign parts have infinite integral.

Equivalently the ordinary sine process in d=1 is Brillinger mixing (all finite orders); in d=2 exactly orders two and three have finite total variation; in d≥3 exactly order two does. The d3 third-order example is elementary without asymptotic Bessel or equidistribution machinery, as in the separate note. Rescaling frequency ball radius does not affect integrability, by a change of length scale and a constant density factor.

## 2. Fourier kernel and exact cycle expression

The radial kernel is
  K_d(r)=(2π)^(-d/2) r^(-d/2) J_{d/2}(r), r>0,
with continuous value at r=0 equal to (2π)^(-d) times unit ball volume. This is the ordinary Fourier transform of a ball (also the source Biscio–Lavancier Eq.2.2 with its 2π frequency convention and normalization). Fixed-order Bessel asymptotic (NIST DLMF, Eq.10.17.3, https://dlmf.nist.gov/10.17.E3) gives
  K_d(r)= A_d r^(-α) [cos(r−θ_d)+O(r^-1)],
  α=(d+1)/2, θ_d=(d+1)π/4, A_d=(2π)^(-d/2) sqrt(2/π)>0.     (2)
In particular |K_d(r)|≤C_d(1+r)^(-α) for all r≥0. The d=1 formula is K_1(r)=sin r/(πr).

Let C_k be the permutations σ of {1,…,k} consisting of one cycle of length k; |C_k|=(k−1)!. For real symmetric K, the reduced factorial cumulant density is
  c_{d,k}(x₂,…,x_k)=(-1)^(k−1) Σ_{σ∈C_k} ∏_{i=1}^k K_d(|x_i−x_{σ(i)}|), x₁=0.    (3)
To derive this directly expand factorial cumulant densities via the partition sum applied to determinant factorial moments. A determinant product term yields a permutation whose cycles are contained in the moment blocks. Its multiplicity in the cumulant sum over coarsenings of its cycle partition (b blocks) is Σ_r S(b,r)(−1)^{r−1}(r−1)!=1 if b=1, zero if b>1. Its sign then (-1)^{k−1}. Equality of densities suffices for the locally finite reduction. This is the standard DPP cumulant cycle formula, not claimed as new.

## 3. The integrable side

Let F(x)=|K_d(|x|)|. If (1) holds, p=k/(k−1) satisfies pα>d, so F∈L^p by (2) and boundedness near zero. Each absolute cycle product has the same integral after relabelling the vertices in cyclic order starting at x₁. Set the first k−1 displacement variables z_i along the consecutive edges, unit-Jacobian linear coordinate transformation; last displacement is negative their sum. Its integral is the nonnegative k-fold convolution F^{*k}(0). For explicit pointwise finiteness, repeated Young's inequality gives F^{*(k−1)}∈L^k, since after j convolutions the exponent satisfies 1/q_j=j/p−(j−1)=1−j/k for 1≤j≤k−1. Then Hölder between L^k and L^p yields ∫F^{*(k−1)}(z)F(−z)dz<∞. The integral identity follows Tonelli for nonnegative functions, even prior to finiteness; k=2 is ordinary L². Bound the finite cycle sum by the sum of these integrals. This proves finite total variation on the claimed side, including every finite k in d=1.

## 4. Equidistribution of large-scale pair-distance phases in d≥2

For d≥2, let 
  D={x=(x₂,…,x_k)∈R^{d(k−1)}: x₁=0, all x_i distinct}.
This is a connected open set: finitely many labelled point positions can be moved one at a time along paths avoiding the other finite set of points (and the fixed origin) in dimension at least two, first moving to pairwise distinct temporary locations disjoint from both initial and target sets, then to final positions. Distances l_{ij}(x)=|x_i−x_j|, 1≤i<j≤k, are real analytic on D.

**Lemma.** No nonzero real linear combination of the l_{ij} is constant on a nonempty open subset of D.

If such a relation holds on an open subset, the identity theorem for real analytic functions on connected D extends it to D. The constant is zero by positive homogeneity under dilation. For any chosen pair (i,j), allow one movable endpoint to approach the fixed other endpoint while keeping all remaining points fixed and distinct; if i=1 use j as the movable point. More explicitly pick fixed distinct positions for every endpoint other than the movable i or j, including 0 for x₁, and put movable point at the other endpoint plus h. Near h=0 the pair term is a_{ij}|h|, while all other distance terms form a function G(h) smooth near zero: the finitely many other centers are separated from the chosen collision. For h≠0 sufficiently small, a_{ij}|h|+G(h)=0. Continuity gives G(0)=0, differentiability along opposite directions gives a_{ij}=0. Since the pair was arbitrary, all coefficients vanish. This proves the lemma; no independence or algebraic genericity of distances assumed.

Let φ≥0 be any nonzero C_c∞ function supported in D. For x sampled with probability density φ/∫φ, as R→∞ the full vector of phases
  ( R l_{ij}(x) modulo 2π )_{i<j}
converges in law to Haar probability on the product torus. Indeed each nontrivial torus character is exp(iR h(x)) for a nonzero integer linear combination of distances. By lemma h is nonconstant analytic, so ∇h≠0 almost everywhere: at least one partial derivative is not identically zero, hence its zero set has Lebesgue measure zero. For completeness, take a smooth cutoff in |∇h|² which vanishes when |∇h|≤δ and equals one when |∇h|≥2δ. On its support use the smooth vector field ∇h/|∇h|² and integration by parts, since this field dotted with ∇exp(iRh) equals iR exp(iRh). Compactness of the localized amplitude gives O_δ(1/R). The removed mass tends to zero as δ↓0 by dominated convergence on φ because the zero-gradient set is null. Thus each nonzero character expectation tends to zero, and all zero characters equal one. Trigonometric polynomials uniformly approximate continuous functions on the torus, proving weak convergence. In particular every nonempty phase box with boundary of Haar measure zero has positive limiting probability; since φ bounded, its preimage has Lebesgue volume bounded below uniformly for all large R. This holds in *any* support neighborhood contained in D, including arbitrarily narrow fixed neighborhoods.

## 5. The divergent side including both signs

Assume E(d,k)≥0. Then d≥2 and k≥3 (d=1 always E=-1, k=2 always E=-1). Choose any x*∈D with 1<max_i |x_i*|<3/2, by rescaling a nonzero generic configuration. Relative pair lengths stay bounded away from zero and infinity in a sufficiently small compact neighborhood U of x* inside D, with 1<max_i|x_i|<3/2. Set edge index e={i,j}, weight w_e(x)=l_{ij}(x)^(-α)>0, and define the real cycle polynomial
  P_x(b)=Σ_{σ∈C_k} ∏_{i=1}^k w_{ {i,σ(i)} }(x) b_{ {i,σ(i)} }
in variables indexed by all unordered pairs e. For k≥3 every cycle uses each of its undirected edges exactly once, even k=3; reverse directions duplicate terms but do not alter their positive coefficients. Therefore E_b P_x(b)=0 for independent uniform signs b_e∈{−1,+1}, while P_x(all +1)>0. There exists a sign vector b^- with P_{x*}(b^-)<0. This works even for even k, where changing all signs alone would not suffice.

For b^+=all +1 and for b^- as chosen, shrink U around x* so P_x(b^+)≥a>0 and P_x(b^-)≤−a<0 on U for some common a, by continuity. There also exists small fixed η>0 such that whenever a vector t has |t_e−b_e^±|≤η for every edge e, the corresponding P_x(t) maintains magnitude≥a/2 with same sign uniformly in x∈U, by uniform continuity on compact domains. Choose φ nonzero nonnegative smooth supported inside U. For each sign pattern, require the phase of R l_e(x)−θ_d to lie in a small fixed open interval modulo 2π where cos is within η/2 of that sign, simultaneously all edges. The preceding lemma/equidistribution gives these sets x in U Lebesgue measure≥c_±>0 for all sufficiently large R. Equation (2) uniformly on U then gives
  K_d(R l_e(x))= A_d R^-α w_e(x) [cos(R l_e(x)−θ_d)+O_U(R^-1)].
For R large the bracket is within η of the desired sign. Substitution into (3) yields exactly
  c_{d,k}(R x₂,…,R x_k)
    =(-1)^(k−1) A_d^k R^(-kα) P_x(t),
with the brackets t_e above. Thus on the two phase sets the two opposite signs of c_{d,k} occur, each with absolute magnitude≥(A_d^k a/2) R^-kα. The change x→R x in R^{d(k−1)} multiplies volume by R^{d(k−1)}, so each scaled phase set contributes at least C_± R^{E(d,k)} to its respective positive or negative density part. Take R=2^m. The scaled U live in disjoint shells R<max_i |x_i|<(3/2)R for distinct dyadic R. Since E≥0, summing the nonnegative contributions over all m sufficiently large diverges for both signs. This proves the full dichotomy.

## 6. Scope and prior

The Brillinger-mixing assertion challenged here is the published statement Biscio–Lavancier, *Brillinger mixing of determinantal point processes and statistical applications*, Electron. J. Stat. 10 (2016), 582–607, DOI 10.1214/16-EJS1116, arXiv:1507.06506, https://arxiv.org/pdf/1507.06506, Condition K(ρ), Def 2.10 and Theorem 3.2. See the separate elementary two-counterexample candidate for exact source comparison and the local/global signed-measure issue. The conditional CLT Prop 4.2 is not asserted false. The distinct direct frequency-tree local-CLT proof works without assuming absolute integrability of reduced cumulants, including all dimensions classified here. This note also shows why relying on generic absolute real-space cycle integrability is insufficient for higher orders even in d=2.

Cycle formula, Bessel ball transform and large-argument asymptotic, Young's inequality, analytic identity theorem/zero-set property, and elementary torus character equidistribution are classical. Their synthesis yields the audited full integrability threshold and both-sign divergence. Indexed primary search for Fermi-ball Brillinger mixing and factorial cumulant total variation did not reveal a matching classification. Independent prior screening found no exact matching threshold; credit Torquato–Scardicchio–Zachary arXiv:0809.0449 for ball kernel/pair asymptotic, Heinrich 2016 for L¹ mixing condition, and NIST DLMF Bessel asymptotic. No definitive priority or external mathematical acceptance claimed.
