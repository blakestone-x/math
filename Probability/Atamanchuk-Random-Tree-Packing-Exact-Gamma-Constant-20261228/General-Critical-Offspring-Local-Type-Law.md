# General-critical-offspring exponential-edge packing: exact all-radius type law and stable-index phase

Independently internally audited, distinct same-program companion to binary frozen note `Atamanchuk-Briend-Donderwinkel-Herrera-RandomTree-Packing-Exact-AllRadius-BinaryKesten-TypeDensity-EllipticODE-GammaUniversalConstant-Factor16-PriorAware-Correction-Review-20261228.md` 17681 bytes SHA01a895e312ed1c5bba31bd51089b45ecb7d63fe4788089ba0fdc672ebe38e945. No additional source solve count. The general offspring theorem below is local infinite-spine model only; in particular no full mesoscopic conditioned infinite-variance tree or stable continuum random tree theorem.

Sources: Atamanchuk–Briend–Donderwinkel–Herrera (ABDH), arXiv:2610.40150v1, https://arxiv.org/html/2610.40150v1, especially Lemmas3.1–3.2 and Section4. General deterministic merger recursion prior there and Meir–Moon. ABDH companion 2610.37539 https://arxiv.org/abs/2610.37539 covers fixed-radius discrete tree packing/covering as local statistics, no claimed first locality. All actual ABDH mesoscopic finite-variance universality prior, arithmetic factor16 already identified by https://pith.science/paper/2610.40150; our binary parent gives explicit Gamma constant in that model and independent exact local all-s law, with corrected leading coefficient. The classical size-biased backward spine / invariant sin-tree is Aldous prior, and Stufler 1611.01048, https://arxiv.org/abs/1611.01048, covers rerooted conditioned critical GW local limits; not a new local limit theorem. Exact source ID search current repo at start found no 2610.40150; direct indexed searches of title, exponential-edge tree packing type law, Kesten stable offspring packing, Gamma/elliptic and WRS/Hexagon/MathDB/aiXiv did not yield this general ODE/evaluation. Priority provisional and audit required.

## 1. Model and theorem

Let ξ have arbitrary critical offspring law on nonnegative integers, Eξ=1 and P(ξ=1)<1. Write G(z)=E z^ξ for 0≤z≤1, p0=G(0)>0. This implies ordinary GW tree is finite almost surely. Attach independent Exp(1) lengths to all edges; planted tree has one extra independent Exp(1) root edge. Metric includes all points of these tree edges. For radius s>0, packing means pairwise distance≥s, and type is maximal possible minimum distance from root to centers, among cardinality-maximizing packings. Each type is in [0,s); otherwise root could be added. Let U be type of ordinary rooted tree, X of planted tree.

Construct backward-spine tree with vertices o=v0,v1,v2,... on infinite ancestral ray, initial independent ordinary GW tree at o, at each subsequent vi sample size-biased offspring \hat ξ with P(\hat ξ=k)=kP(ξ=k) (k≥1) and attach \hat ξ−1 independent planted ordinary trees. This is the invariant sin-tree orientation that corresponds to ABDH's binary marked Kesten model when ξ∈{0,2}. All spine lengths independent Exp(1), all trees, offspring and lengths independent across spine. Degrees finite a.s. even if size-biased offspring has infinite mean. The ray diverges in metric distance a.s. (sum iid Exp). A canonical maximum packing on finite ancestral truncations stabilizes on any given root edge after an ancestor farther than s from that edge, as in ABDH Section3/4; direct proof for its root-edge count below. Count packing centers M_s on [o,v1), i.e. includes o and excludes parent endpoint (parent endpoint probability zero). Define m_s=E M_s.

Define D(h)=G(1−h)−1+h, h∈[0,1]. It is continuous, strictly increasing, convex; D(0)=0, D(1)=p0. For every s>0, m_s>0 is unique solution
```
s/2 = ∫_0^1 [D(h)^2+4m_s²]^(-1/2) dh.                         (1)
```
The planted type distribution has a positive density f_s, C¹ on (0,s), F_s cumulative distribution. Write H(t)=F_s(s−t)−F_s(t) for 0≤t≤s/2. Then
```
t = ∫_{H(t)}^1 [D(h)^2+4m_s²]^(-1/2)dh,
f_s(t) = [√(D(H(t))²+4m_s²)+D(H(t))]/2,
f_s(s−t) = [√(D(H(t))²+4m_s²)−D(H(t))]/2.                      (2)
```
Thus f_s(0+)−f_s(s−)=p0, f_s(s/2)=m_s and f_s(t)f_s(s−t)=m_s². This is exact arbitrary finite-mean-critical law, not requiring finite offspring variance.

If D(h) is regularly varying as h↓0 with index α∈(1,2] (equivalently for present conclusion, just this PGF condition), set
```
I_α=∫_0^∞ (1+u^(2α))^(-1/2)du
   = B(1/(2α),(α−1)/(2α))/(2α).
```
For sufficiently large s let δ_s be unique positive solution D(δ_s)/δ_s=2I_α/s. Then
```
m_s ~ I_α δ_s/s.                                               (3)
```
In particular m_s is RV at infinity with index −α/(α−1). If D(h)~c h^α L(1/h), the inverse equation in (3) is the exact slowly varying normalization, with no assumed power formula for L. If pure-power D(h)~c h^α, c>0,
```
m_s ~ I_α (2I_α/c)^(1/(α−1)) s^(−α/(α−1)).
```
For finite positive offspring variance σ², D(h)~σ² h²/2, so
```
m_s ~ Γ(1/4)^4/(4π σ² s²).
```
This last formula is local exponential-edge arbitrary offspring, not a replacement proof of prior ABDH conditioned discrete-tree universality. For stable offspring α∈(1,2) the power α/(α−1) is the local density exponent only; no mesoscopic conditioned-tree transfer without its own fringe approximation and rescaling analysis.

## 2. Arbitrary-arity merge, production of root type

For k≥1 planted child trees with their root vertices glued, let types x1≥...≥xk in (0,s), and their optimal type-attaining packing cardinalities N_i. Let j be largest index such that all adjacent sums among first j≥s (j≥1). Equivalent if j≥2, x_{j−1}+x_j≥s, and if j<k then x_j+x_{j+1}<s. In any packing of merger, assign a root center to at most one child if root is included to avoid duplicate counts. A child restriction of full cardinality N_i has nearest distance≤x_i. Hence a collection of all-full children must have mutually compatible x_i sums; cardinality of this collection ≤j, because the best possible collection of j+1 types is top j+1, whose two smallest sum<s. Every nonfull child loses at least one center. Therefore total cardinality≤ΣN_i−(k−j). Conversely retain all top j child packings, and delete nearest center from each later child. Deleted-child x_i≤x_{j+1}<s/2 whenever j<k, all its remaining centers have distance≥s−x_i > s/2 and >x_j. Consequently any pair in different deleted children has total root distance≥s; any remaining center in later child and any retained center from earlier child have sum≥s−x_i+x_j≥s. Within-child distances unchanged. Construction attains maximum cardinality and its nearest center has distance x_j. Every maximum must have j full children and each other child lose exactly one, so some full child type≤x_j, proving maximum achievable type is indeed x_j. This reconstructs the exact general merger including all finite degrees. k=1 trivial, k=0 is single vertex type0. Actual planted child types positive and ties null from independent exponential plant edges; for deterministic ties the same cardinality/type statement holds except duplicated root handled as above.

For atomless iid planted child types X_i, a designated child of type x is the selected nearest retained center iff all other child types fall in
```
[0,min(x,s−x)] ∪ [max(x,s−x),s).
```
To see this directly, if x<s/2, every type higher than x must be ≥s−x else adjacent conflict at or before x forces its deletion; every lower type <x is excluded from prefix because x+lower<s. If x>s/2, all higher types compatible, and no lower type may lie ≥s−x because otherwise x is not nearest; all lower types <s−x are discarded starting at first such adjacent conflict. Null equalities may be ignored. For arbitrary k fixed, probability of selection given x along designated coordinate is [1−|F(x)−F(s−x)|]^(k−1). Exactly one coordinate selected almost surely for k≥1. Therefore if X density f, U law consists of atom p0 at0 and density
```
j(x)= f(x) Σ_{k≥1} kP(ξ=k)[1−|F(x)−F(s−x)|]^(k−1)
    = f(x) G'(1−|F(x)−F(s−x)|).
```
No infinite-mean hazard issue: G' bounded by Eξ=1 and series converges uniformly on [0,1] by M-test; continuity even with infinite second moment. All graft counts finite a.s. The ordinary tree decomposition is actual GW recursion, not assumed fixed point.

## 3. Wrapped exponential smoothing and first integrals

ABDH edge-extension Lemma3.2 gives X=(U+L) mod s, L Exp(1) independent. Hence X has bounded strictly positive density, using wrapped kernel K(x,u)=exp(−((x−u) mod s))/(1−e^(−s)). On circle ∂_xK=−K+δ_u. The above U density implies distributionally away from 0, f'=j−f; hence Lipschitz continuous representative, then C¹ on (0,s), one-sided finite endpoint values. Boundary jump is sole U atom p0. At x=0+,
```
f(0+)=[p0+E(e^(U−s);U>0)]/(1−e^(−s)).
```
Let q(h)=1−G'(1−h) for h∈[0,1]. Then
```
f'(x)=−f(x) q(|F(x)−F(s−x)|), f(0+)−f(s−)=p0.
```
q continuous and positive for h>0 because nondegenerate critical law has positive mass at offspring≥2. For t∈[0,s/2], H=F(s−t)−F(t), H(0)=1,H(mid)=0,H'=−f(t)−f(s−t). Reflected density product constant c=f(mid)², by differentiating log product as in binary parent. Difference d=f(t)−f(s−t) obeys d'=−q(H)[f(t)+f(s−t)]=q(H)H'. Vanishing d at mid yields d=∫_0^Hq(h)dh=G(1−H)−1+H=D(H). Thus
```
H'=−√(D(H)²+4c).
```
Integrate to obtain (1),(2) with m=√c. Uniqueness follows strict monotonicity in m; integral ranges from zero as m→∞ to infinity as m↓0, since D(h)≤h and positive away from zero. This also proves D(h)/h→0 from G'(1)=1 and D/h strictly increasing (strict convexity on (0,1)). Density normalization from H endpoints. No second derivative continuity at boundary needed; infinite variance is fully allowed.

## 4. Actual infinite-spine root-edge count

Use parent exact root-edge derivation, here with arbitrary size-biased offspring. Conditional U=u and root edge L, candidates start at d=0 if u=0 else d=s−u, spacing s thereafter. Number K has P(K>0)=A=p0+E(e^(U−s);U>0) and EK=A/(1−e^-s). Earlier candidates (all but shallowest p) at least s from first ancestor stay forever. On K>0 residual length beyond p is Exp(1) conditional <s, independent of K and initial type (geometric periods independent by memorylessness). Later branch sites a rate-one marked PPP conditioned first point before s. At a site at distance t<s/2 from p, while p alive it necessarily is the nearest center in the already packed part (otherwise two centers distance<2t<s). For simultaneous sibling types x_i, the general merger proof gives p remains iff no sibling is in (t,s−t), notwithstanding possibly many siblings. For t≥s/2 farther siblings cannot conflict with p; if p isn't nearest it cannot be the one removed from its already-packed subtree, so always remains. Hence removal iff some forbidden mark occurs before s/2. Given size-biased count \hat ξ−1, independent siblings, chance for no forbidden sibling = (1−H(t))^(\hat ξ−1), expectation G'(1−H(t)). Thus rate of interfering sites is q(H(t)). This marked Poisson thinning is well-defined even when mean number siblings is infinite: each site has a finite random count, and interference indicator probability≤1. The unconditioned survival factor is exp(−Γ_s), Γ_s=∫_0^{s/2}q(H(t))dt. Conditioned first point <s, p_s=(exp(−Γ_s)−e^-s)/(1−e^-s). Consequently
```
m_s= EK−A(1−p_s)= f(0+)exp(−Γ_s)=f(s/2)=√c
```
using the density equation. This proves actual mean, not a formal stationary approximation. Again exact root-edge PGF
```
E z^M = 1−A+A(1−e^-s)(1−p_s+p_s z)/(1−z e^-s)
```
because conditional K>0 its geometric period count is independent of p survival. All moments finite fixed s. For infinite truncations, root-edge candidates and survival determined by initial finite grafted trees and finitely many ancestors before distance s from p, so no concern about existence of global infinite-cardinality optimization.

## 5. Sharp regular-variation limit

Let δ=D^-1(2m) for m=m_s sufficiently small; m→0 as s→∞ by (1), hence δ→0. Rewrite (1) exactly:
```
s/2=δ/(2m) ∫_0^{1/δ}[1+(D(δu)/D(δ))²]^(-1/2)du.
```
For each u>0, RV gives ratio→u^α. On bounded u interval integrand≤1. For 1≤u≤h0/δ with h0 small fixed, Potter bound D(δu)/D(δ)≥C u^(α−ε), choose ε<α−1, yielding integrable envelope. For remaining u∈[h0/δ,1/δ], D monotone and D(h0)>0 imply integrand≤D(δ)/D(h0)=2m/D(h0), giving integrated tail O(m/δ)=o(1) because D(δ)/δ→0. Thus integral→I_α. Beta substitution w=u^(2α) gives the displayed beta constant. Rearrangement gives sm/δ→I_α, or D(δ)/δ ∼2I_α/s. The strictly increasing function D(h)/h is RV at zero of index α−1>0, its inverse is RV (standard monotonic RV inversion, or sandwich δ between (1±ε)δ_s using ratio powers). Therefore δ∼δ_s, giving (3). For pure power solve directly. Finite variance PGF Taylor follows dominated derivative E ξ(ξ−1)=Var ξ (critical mean), yields D~σ²h²/2; α2 constant uses I2 as binary parent. If offspring in domain of attraction of a spectrally positive α-stable law, conventional Abelian PGF tail theorem yields such D; we need not prescribe a separate tail constant since theorem states exact PGF normalization. For marginal index1 the exact integral equation remains, but no formula (3) is asserted because I_1 diverges.

## 6. Scope of conditioned trees

This extension is a complete local marked infinite-spine theorem, arbitrary critical offspring and exact all-radius law. If a sequence of finite weighted trees is already known to converge empirically in marked extended-fringe topology to the stated backward-spine model, with empirical first moment edge marks converging to1 or otherwise uniform tail control in probability, the parent Section6 argument transfers fixed-s packing density m_s: local canonical count a.s. continuous, ≤1+L/s, tail uniformly controlled, sum yields count. This is a conditional deterministic/statistical transfer principle, not a new local convergence theorem for every conditioned heavy-tail ensemble. Joint n→∞, s→∞ needs uniform approximations not proved here. No actual stable continuum-tree normalizer, burning number, arbitrary length distribution, or first universal theorem claim. Two independent internal audits accompany this proof.
