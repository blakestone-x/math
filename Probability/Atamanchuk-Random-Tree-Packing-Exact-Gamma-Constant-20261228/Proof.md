# Exact binary Kesten packing density, elliptic type law and the corrected universal random-tree packing constant

Independently internally audited mathematical result. Not externally accepted. Distinct new claim is an exact all-radius ODE evaluation of the binary exponential-edge model, leading to a closed Gamma constant; the underlying universal packing theorems are prior Atamanchuk–Briend–Donderwinkel–Herrera (ABDH). Their factor-16 arithmetic error has already been publicly identified, explicitly credit the Pith review below. This packet is not a new proof of their entire 74-page conditioned branching-process theory.

## 1. Exact source and scope

C. Atamanchuk, S. Briend, S. Donderwinkel, E. Herrera, “Packing and covering random trees”, arXiv:2610.40150v1 (29 October 2026), https://arxiv.org/abs/2610.40150 and https://arxiv.org/html/2610.40150v1, latest abstract history checked 27 December only v1. Their Definitions 1.1–1.2 cover by open radius r, pack by pair distance at least r. Theorems 1.3,1.4,1.6 establish universal leading scales for conditioned critical finite-positive-variance Bienaymé trees in the growing mesoscopic radius regime, the iterated fixed-radius then large-radius regime, and the Brownian CRT (their normalization). Section1.3 gives an implicit Brownian excursion type expression. Propositions1.10–1.15 reduce the packing problems to the fringe approximation and local binary exponential Kesten model; Proposition1.16 evaluates its large-radius density. We evaluate the local model exactly instead of using their implicit excursion constant, and show the corrected coefficient to insert in those results.

Direct source/priority gate: current GitHub math exact-ID search 2610.40150 empty (repeat before any public edit); source authors and exact title, Gamma/elliptic constant search, WRS/Hexagon/MathDB/aiXiv indexed searches no explicit all-radius elliptic law found. Pith review https://pith.science/paper/2610.40150 explicitly already identifies the arithmetic factor 16 in ABDH Eq20, and flags UI in Prop1.15. Credit both concerns; not a claim of first noticing source arithmetic. The 1981 article “Packing and covering constants for certain families of trees. I”, DOI 10.1002/jgt.3190010211, and Meir–Moon prior finite-radius recursions, as well as ABDH companion arXiv:2610.37539 “The packing and covering number of trees are local”, https://arxiv.org/abs/2610.37539, already give fixed-radius discrete-tree packing constants/recursions and local limits. No claim of first type recursion or local packing limit. Our exact continuous exponential-edge solution below is a separate calculation. Priority remains provisional.

## 2. Main exact theorem

Use source Def1.12: critical binary offspring 0 or 2 each probability 1/2; edges independent Exp(1), including a planted root edge when specified. Let U be the s-type of an unplanted finite binary Bienaymé tree: maximal possible minimum distance from root to a center among maximum s-separated packings. Let X be the type of its planted version (extra independent Exp(1) root edge); T is finite a.s. for critical nondegenerate binary offspring. Fixed s>0. Then X has positive continuous density f on (0,s), finite one-sided endpoint values. Write F(x)=P(X≤x), m_s=mean number of packing centers on the root edge of the source canonical infinite-spine packing (root endpoint included, parent endpoint excluded).

Define I=∫_0^∞ (1+u^4)^(-1/2)du = Γ(1/4)^2/(4√π). There is a unique m=m_s>0 solving
```
s/2 = m^(-1/2) ∫_0^{1/(2√m)} (1+u^4)^(-1/2)du.                (A)
```
For t∈[0,s/2], define H(t)∈[0,1] uniquely by
```
t = ∫_{H(t)}^1 [h^4/4+4m²]^(-1/2) dh.                         (B)
f(t)   = (√(H(t)^4/4+4m²)+H(t)^2/2)/2,
f(s-t) = (√(H(t)^4/4+4m²)−H(t)^2/2)/2.                         (C)
```
In particular f(s/2)=m_s, f(0+)−f(s−)=1/2, f(t)f(s−t)=m_s². Thus
```
lim_{s→∞} s² m_s = 4 I² = Γ(1/4)^4/(4π) =: C_exact.           (D)
```
Asymptotically m_s=C_exact/(s+4)^2 × (1+O(s^-5)); that optional refinement follows immediately by the integral tail expansion, see below. Numerically C_exact≈13.75 (only illustrative; exact identity is the theorem).

## 3. Recursion and density

The source Lemmas3.1 (binary merger) and3.2 (adding an edge) are the only finite-tree packing facts required for this section. Any type in a nonempty compact tree is <s: if every center is at distance ≥s from root, the root can be added, contradiction to maximal cardinality. Single vertex type0. For a merge of two planted trees with types x,y, if x+y≥s, the union is maximum and its type is min(x,y). If x+y<s, the nearest center of the smaller-type tree is deleted, giving type max(x,y). This is precisely Lemma3.1, including that after deletion the other centers lie at distance at least s−min(x,y)>max(x,y) from the root. Adding edge L below root increases the type by L and adds centers spaced s until a new root type in [0,s) remains, i.e. (U+L) mod s. This is Lemma3.2; for boundary type0 the old center at the top endpoint is retained (not counted twice).

Consequently, independently sampled planted types X1,X2:
```
U = 0 with prob 1/2,
U = g(X1,X2) with prob 1/2, where
g(x,y)=min(x,y) if x+y≥s, max(x,y) otherwise;
X = (U+L) mod s, L~Exp(1) independent.
```
No stationary recursion assumption: this is a decomposition of an actual finite a.s. Galton–Watson tree. Since L is independent with wrapped exponential density, X is atomless. For each u∈[0,s), conditional X density is
```
K(x,u)=exp(−((x−u) mod s))/(1−e^(−s)), 0<x<s.
```
It is bounded above and below by positive constants depending on s. Thus X has bounded density f, and U except for its mass 1/2 at 0 has density j from the binary branch. The event g(X1,X2)=x occurs through either coordinate selected x. For that coordinate to be selected, the other is below both x and s−x (x is then larger in collision), or above both (x is smaller in noncollision). Ties null. Therefore
```
j(x)=f(x)[F(min(x,s−x))+1−F(max(x,s−x))]
    =f(x)[1−|F(x)−F(s−x)|].
```
Here 2 symmetric coordinates cancel the binary branch probability 1/2. The wrapped kernel satisfies distributionally on circle ∂_x K=−K+δ_u. Integrate against U law. Away from 0, f'=j−f in weak sense; hence continuous Lipschitz representative, then C¹ on (0,s). Across 0 the jump is exactly the atom1/2:
```
f'(x)=−f(x)|F(x)−F(s−x)|,  f(0+)−f(s−)=1/2.                 (E)
```
Also f(0+)=[P(U=0)+E(e^(U−s);U>0)]/(1−e^(−s)). No U atom at s; nonzero branch selects atomless X.

Set H(t)=F(s−t)−F(t), 0≤t≤s/2; H(0)=1, H(s/2)=0, H'=−f(t)−f(s−t). Equation(E) at t and s−t gives (log f(t)+log f(s−t))'=0. Thus their product is a positive constant c=f(s/2)². Their difference D=f(t)−f(s−t) satisfies D'=−H[f(t)+f(s−t)]=H H', and D(mid)=0, so D=H²/2. Sum is √(D²+4c). This proves (B),(C) with m=√c and integrating H' proves (A) by h=2√m u. The function mapping m to the integral in (B) at H=0 is continuous strictly decreasing from infinity to zero; uniqueness. Actual distribution establishes existence and normalization; alternatively (B),(C) integrate to one by H endpoints. This proves exact type law, including no unverified fixed point uniqueness assumption.

## 4. Exact root-edge packing count

The source root o has independent unplanted tree B (type U); at each subsequent spinal vertex hangs an independent planted tree of type X. Spinal edges iid Exp(1). Use half-open root edge [o,v1) (parent endpoint probability zero under continuous edge, includes o if selected). A deepest-possible type-attaining packing is built by extending the canonical packings from the descendants, then merging along the spine, exactly the source Section3 algorithm. Conditional U=u and root edge length L, candidates on edge begin at distance 0 if u=0, otherwise s−u, and continue in increments s. At u=0 root is already a center of B and is included once. Let K denote their number,
```
A=P(K>0)=P(U=0)+E(e^(U−s);U>0).
E K=A/(1−e^(−s)).
```
Indeed conditional first distance d∈[0,s), P(K≥k|d)=e^(−d−(k−1)s), k≥1. On K>0 let p be the candidate nearest the edge's lower endpoint v1 (toward infinity). All earlier candidates have distance at least s to v1 and cannot be removed in later mergers, since every other branch joins through v1 or farther. Conditional K>0 and d, memorylessness gives L−d~Exp(1), so number of full periods and residual modulo s are independent, residual Exp(1) conditioned <s. Subsequent spinal branch arrivals beyond v1 have independent Exp(1) increments and independent planted type marks. Relative to p this is exactly a marked rate-one Poisson process on (0,∞) conditioned that its first point lies before s.

At a branch at distance t from p, a grafted tree with type x interferes with p if and only if t<x<s−t, up to null ties. For t<s/2, while p survives it is the unique nearest center in the already merged part: any center closer to the current root would be at distance <2t<s from p by triangle inequality. The merger removes p exactly if the competitor is strictly farther from the root but their sum distance is <s. For t≥s/2 a competitor farther than p cannot conflict; p cannot be removed, whether nearest or not. Thus p survives all mergers iff no marked arrival has t∈(0,s/2), x∈(t,s−t). This also controls the infinite packing, since the region of possible interference is bounded and only finitely many arrivals occur there; the source one-ended construction is stable.

For an unconditioned marked PPP the survival probability is exp(−Γ_s), where
```
Γ_s=∫_0^{s/2} P(t<X<s−t)dt = ∫_0^{s/2}H(t)dt.
```
If the first arrival is ≥s, survival automatic; hence conditional survival p_s=[exp(−Γ_s)−e^(−s)]/(1−e^(−s)). On K>0 exactly one candidate may be deleted. Therefore expected surviving count is
```
m_s = E K−A(1−p_s)= A exp(−Γ_s)/(1−e^(−s))
    = f(0+)exp(−Γ_s) = f(s/2).
```
The last equality is direct integration of (E). This proves exact identity, not just leaf asymptotic. It supplies a direct derivation of the source Lemma4.1 expression, avoiding its informal conditional geometric construction (which has an endpoint issue when U=0 and uses “success probability e^-s” for a geometric variable for which tail e^-s is intended).

An exact PGF for the root edge count is also available: conditional on K>0, K is geometric on {1,2,...} with tail ratio e^-s independent of survival (residual and all later marks independent of full periods and initial threshold). The count is K−1+Bernoulli(p_s). Thus
```
E[z^M]=1−A+A (1−e^-s)/(1−z e^-s) [1−p_s+p_s z].
```
All fixed-s moments are finite; this formula is optional strengthening, same exact law.

## 5. Limit and arithmetic correction

In (A), s→∞ forces m_s→0, hence s√m_s→2I by monotone convergence, giving (D). Evaluate integral by v=u^4 and beta integral I=(1/4)B(1/4,1/4). Further ∫_x^∞(1+u^4)^−1/2 du=x^-1+O(x^-5), so s/2=I/√m−2+O(m²), giving the stated refinement by substituting m asymptotic.

Direct ABDH Section4 Eq(20) computes the integral
```
∫_0^{s/2}[2/(2+t)−2/(2+s/2)]dt
 = 2 log(1+s/4) − 2s/(s+4)
 = 2 log s − 2 log 4 − 2 + o(1).
```
Their displayed 2 log s−2 omits −2 log4. This is a true leading coefficient error, previously independently identified by the Pith review (not novel here). ABDH Lemma4.2 identifies remaining term limit as 4J where J=∫_0^{1/2}P(v<t_1(CRT conditioned height≥1/2)<1−v)dv in their excursion normalization. Thus correct expression, using this known limit, is
```
C_exact = 8 exp(2−4J).
```
The printed C=.5 exp(2−4J) is smaller by 16. Our independent exact ODE avoids using Lemma4.2 altogether and shows J=(2+log 8−log C_exact)/4 if that source excursion identification is taken as established. This lies in [0,1/2] as required. The immediately following two displays in source §4 print s² rather than s^-2 and a factor of 2 inconsistent with the previous definition; the direct expected count above avoids all those typographical algebra slips.

## 6. Inserting the correct constant in source's universal theorems

This transfer credits ABDH Propositions1.10–1.14 (fringe approximation, local convergence of skeletons) for their substantive new conditioned-tree/CRT analysis; we do not reprove those results here. Their Prop1.15 follows from empirical marked local limit and a simple integrability check. Pith review identifies an omitted explicit UI verification; we supply one sufficient for convergence in probability and do not rely on the source's incorrectly stated unscaled second moment condition.

For fixed lambda and mesoscopic gamma=gamma_n, let S be sampled-leaf skeleton, compressed tree edge lengths ℓ, k=#vertices. By source Lemma5.1 and Prop1.13, sum ℓ=(1+o_P(1)) sqrt(2 lambda)n/(σ gamma), k=(1+o_P(1))2lambda n/gamma². Normalization β=gamma/(σ sqrt(2lambda)); thus (1/k)Σℓ/β→1 in probability. Source Prop1.13 gives empirical marked local convergence to T*, whose mean edge length is one. For CRT sample k≈2lambda/δ², β=δ/sqrt(2lambda), source Prop8.5–8.6 total length L has sqrt(2G_j) law for j≈lambda/δ², gamma shape j; same empirical mean limit1. Include root zero mark if needed.

At any fixed s, canonical count per half-open edge ≤1+ℓ/(sβ), and global count equals sum over nonroot edges, plus at most one root center. For a bounded truncation of edge count, convergence in probability of empirical averages follows from marked local convergence and a.s. continuity of canonical count at T* (source Lemma3.5; local count depends only on finite upward distance s and finite offspine trees there; no continuous-length ties). Tail contribution tends to 0 in probability in the iterated bound K→∞: weak empirical convergence of nonnegative scaled edge marks X and convergence of their empirical mean to E Exp(1)=1 imply this, since mean tail beyond 2K is bounded by twice [mean X−mean(X∧K)], which converges in probability to 2E[(Exp(1)−K)_+]. This proves needed empirical count convergence at each s without invoking uniform second moments. Therefore the source's skeleton count estimates have m_s as computed above. The discrete vertex-only and continuous edge-tree packing counts are sandwiched by rounding each point to nearest vertex of original unit lattice segments (distance at most1/2, separation loss≤1), so leading counts unchanged in growing-radius regime; use source fixed s±small comparison and continuous m_s rather than its reversed inequality sign in Eq(1).

Apply source fringe approximation Props1.10–1.11: for each fixed small ε, take λ sufficiently large so whole-tree packing lies between skeleton radius gamma and skeleton radius (1−ε)gamma plus o_{λ→∞}(n/gamma²) in probability. For each fixed λ, skeleton normalized density is 2λ m_{σ sqrt(2λ)} for discrete tree, 2λ m_{sqrt(2λ)} for CRT. Send n→∞ first, λ→∞ then ε→0; using (D) proves, under their source assumptions,
```
σ² gamma² P_gamma(T_n)/n → C_exact,
δ² P_δ(CRT) → C_exact
```
in probability. This is the source's main universal theorem with corrected explicit constant. For iterated fixed then large radius, source Theorem1.4 / Appendix C diagonal transfer gives same large-radius constant for packing. Covering leading constants C_exact/4 (replace radius by 2r at continuum scale). Brownian CRT uses exactly their total-length normalization (coding by twice conventional normalized Brownian excursion); no alternative CRT scale asserted.

Open-ball subtlety in source: literal discrete identity in Prop1.8, C_r=P_{2r} under Definitions1.1–1.2, is false even two adjacent vertices with r=1. Correct for unit graph-distance trees and real r>0 is C_r=P_{2ceil(r)−1}. Proof: put d=ceil(r)−1, the cover ball is closed graph radius d. Root arbitrary, choose a deepest currently uncovered vertex x, place center at ancestor c distance d toward root (or root if x shallower), and cover all vertices within d. Repeat. Any later selected y has depth≤depth x. If c is root due to shallow x, no later selection possible. Otherwise if y descended from c, its distance to c≤d, contradictory to being uncovered; hence path from x to y passes c and d(x,y)=d+d(c,y)≥2d+1. Selected witnesses form packing with that separation, so their number≤maximum packing; each cover ball contains at most one such packed witness, giving reverse inequality between optima. This is standard deepest-vertex greedy / Meir–Moon packing-covering relation with precise radius convention, no new novelty claim for the deterministic identity. Thus literal fixed-radius cover statement must shift discrete index, but all mesoscopic leading constants unaffected. Likewise continuum packing/covering relation is source App A; even if endpoint convention in any exact identity causes concern, closed vs open radii squeeze at arbitrarily slightly shifted radii. 

## 7. Limitations

No new claim about exact burning number constant, original paper gives two bounds; both should use corrected C_exact. No almost sure version, no infinite-variance offspring, no non-exponential skeleton edge model. The exact all-s formula relates to the source binary exponential model, not packing density for arbitrary finite s in arbitrary discrete trees. The novelty claim is the explicit elliptic ODE and exact all-radius type/root-edge law, then gamma evaluation; no claim of first factor16 correction or first universal packing theorem. Priority screening provisional. Two independent internal mathematical/source audits accompany this proof.
