# Infinitely many spherical cut annuli for every nondegenerate zero-drift random walk: Lo–Menshikov–Wade Problem 2.3

Internally audited theorem, 28 December 2026. Two independent mathematical/source cold reviews and director reconstruction passed; not externally certified.

## Source, prior and scope

Chak Hei Lo, Mikhail V. Menshikov, Andrew R. Wade, *Cutpoints of non-homogeneous random walks*, ALEA19 (2022), 493–510, DOI10.30757/ALEA.V19-19, precise published PDF https://alea.math.cnrs.fr/articles/v19/19-19.pdf, printed p498 Problem2.3, and arXiv:2003.01684v2 https://arxiv.org/abs/2003.01684 and https://arxiv.org/pdf/2003.01684. The question asks whether centered bounded-increment iid walks in dimension d≥3 with any positive definite covariance M possess infinitely many **spherical** (h,k) cut annuli. Their Cor2.2 establishes this for isotropic covariance; whitening gives elliptical, not spherical annuli, leading to the exact question. Their Theorem1.2 and §5 already prove the one-dimensional conditional second-moment cut-interval mechanism under suitable radial drift conditions. We explicitly reuse it, crediting also James–Peres 1996 §2 and Csáki et al as cited by the source. The new ingredient below is anisotropic sphere-escape estimates via two separate barriers, rather than forcing Euclidean radial conditional drift into the source's isotropic sufficient conditions.

Direct exact-source and live repo screen: source ID 2003.01684 and exact title returned zero code results at live index 60ffefad9cbd8a7ab96dbc002f5973fdc2ad6ae3. Indexed exact source/Problem2.3, spherical cut annuli anisotropic, WRS/Diderot site-queries returned primary paper and unrelated results, no exact same theorem directly verified. Direct live WRS/Diderot and author-literature searches were independently completed; no same result located, external priority remains provisional. No public edits.

## Theorem

Let (S_n,F_n) be an R^d-valued adapted martingale, S_0=0, with increments ζ_n=S_{n+1}−S_n satisfying
```
 ||ζ_n||_2 ≤ B almost surely,
 E[ζ_n|F_n]=0,
 E[ζ_n ζ_n^T|F_n]=M
```
for all n, where M is a fixed positive-definite d×d matrix and d≥3. (Thus no independence or Markov assumption is needed.) Fix any norm ρ on R^d which is C³ on R^d\{0}; in particular Euclidean norm. Then almost surely for every h>0 and every positive integer k there exist infinitely many pairwise disjoint (h,k) cut annuli in the norm ρ.

Precisely, a closed radial interval [a,b], b−a≥h, defines the annulus a≤ρ(x)≤b. There are indices m≤m+ℓ, ℓ≥k−1, such that all earlier n<m have ρ(S_n)<a; all later n>m+ℓ have ρ(S_n)>b; and the radial positions for n=m,...,m+ℓ lie in [a,b] and are strictly increasing. This satisfies source p497–498 geometric annulus description; in addition we ensure at least k visits strictly in the annulus interior, as required by source Definition1.1(iii). For any fixed h,k the expected number of certified pairwise disjoint annuli with outer radius ≤R is ≥c log R for large R, with c>0 depending only on h,k,B,M,ρ. We give neither an upper asymptotic for their maximum possible count nor an almost-sure logarithmic count law.

Taking iid centered bounded increments of any PD covariance and ρ Euclidean answers literal Problem2.3 affirmatively in every d≥3. The smooth-norm and adapted extensions are additional mathematical scope, not needed for source answer.

## 1. Radial estimates and genuine transience

Put R_n=ρ(S_n); equivalence of norms gives |R_{n+1}−R_n|≤b for a fixed b>0. By conditional Jensen, R_n is a submartingale. For x≠0 let ρ'(x) denote its Euclidean gradient. Homogeneity implies ρ'(x)·x=ρ(x), hence ||ρ'(x)|| bounded above and uniformly below by positive constants, and Hessian/third derivatives O(||x||^−1), O(||x||^−2) away from 0, uniformly by compactness of the sphere. For R_n=r sufficiently large the entire bounded jump segment stays away from origin and Taylor gives, conditionally on F_n,
```
 0 ≤ E[ΔR_n|F_n] ≤ C/r,
 E[(ΔR_n)^2|F_n] = ρ'(S_n)^T M ρ'(S_n)+O(1/r) ≥ v>0.
```
All constants deterministic; for Euclidean norm this is the usual radial expansion. Furthermore there are ε,δ>0 such that P(ΔR_n>ε|F_n)≥δ whenever R_n large (indeed whenever S_n≠0). By convexity ΔR_n≥ρ'(S_n)·ζ_n. The scalar Z=ρ'(S_n)·ζ_n is centered, bounded by C_0, variance at least v0>0; E Z_+=E|Z|/2≥v0/(2C_0), so take ε=v0/(4C_0) and use E Z_+≤ε+C_0 P(Z>ε). This also works for nonlattice walks and atomic increments.

First prove all sufficiently large balls are exited a.s., conditionally on any finite time. The squared Euclidean radius has conditional drift tr M>0. Stop at first exit of a Euclidean ball of radius H; before and at stopped times the squared norm is bounded by (H+B)^2. Hence E[(τ∧n)−start|F_start]≤(H+B)^2/tr M for any start inside, by summing stopped conditional drifts. Let n→∞. Thus every bounded set (including norm balls) is eventually exited, and limsup R_n=∞ a.s.

We need not require a positive radial drift-to-variance gap on every Euclidean sphere. Whiten only to obtain a far-field escape estimate, **not** to change which annuli are called cut. Let Y_n=M^−1/2 S_n; bounded increments and conditional covariance I. Fix a∈(0,d−2). For y outside a fixed large ball,
```
 E[ ||Y_{n+1}||^−a − ||Y_n||^−a | F_n]
 = (1/2) Δ(||y||^−a) + O(||y||^−a−3)
 = (a/2)(a+2−d)||y||^−a−2 + O(||y||^−a−3) ≤0.
```
Use a bounded positive smooth replacement of ||y||^−a inside a fixed ball if needed; for starting state outside a growing target no trajectory of the stopped chain reaches that replacement region before the hitting time. Given r large and a stopping-time start with R≥C_*r, stop upon first R≤r. For all prehit states whitened norm≥c r by norm equivalence, and jump overshoot at hit is bounded (thus whitened radius still≥c' r for r large, or choose replacement positive). At hit whitened norm≤C r and f(Y)≥(C r)^−a. Optional stopping at finite horizons and Fatou give
```
 P(hit R≤r at some later time | F_start) ≤ C_1 (r/R_start)^a.
```
Choose C_* large enough so right side ≤1/2 uniformly. This establishes escape with probability≥1/2 beyond C_*r. It also proves R_n→∞ a.s.: use the finite stopping times of first radius≥j, apply bound for any fixed sufficiently large r, probability of an eventual return to ≤r after hitting j tends to zero as j→∞. Infinitely many visits to ≤r would force such a return after every j, so probability zero; take a countable unbounded sequence of r. Conditional versions hold because all drift bounds and finite-horizon optional stopping are valid at stopping times.

## 2. Sharp local escape and intermediate crossing

Fix any constants 0<a0≤a1<∞, and suppose at a stopping time t the radius R_t lies in [r+a0,r+a1], r large. Let τ_r be first time after t with R≤r and τ_s first time with R≥s. Uniformly in history:
```
 c/r ≤ P(τ_r=∞ | F_t) ≤ C/r,                    (1)
 P(τ_s<τ_r | F_t) ≤ C/min(s−r,r)   (s≥r+a1+1).  (2)
```
All stopping times in this section refer to the actual radius in norm ρ.

Lower (1): stop on exiting (r,C_*r), finite a.s. by previous bounded-ball exit argument. Jensen makes R a submartingale, so with p=P(τ_{C_*r}<τ_r|F_t),
```
 r+a0 ≤ R_t ≤ E[R_exit|F_t] ≤ (1−p)r+p(C_*r+b).
```
Hence p≥a0/[(C_*−1)r+b]. Conditional on the outer hit, escape without return to r has probability≥1/2 by whitened barrier. Product proves lower.

Upper (2): define for R≥r−b the function
```
 f_r(R)=1−exp(−L (R−r+b)/r)
```
with L a fixed sufficiently large positive constant. It is nonnegative on all preexit and possible exit states. At preexit R∈(r,2r), the increment Taylor gives
```
 E[f_r(R+Δ)−f_r(R)|F] =
 exp(−L(R−r+b)/r) [
   (L/r) EΔ − (L²/(2r²)) EΔ² + O_L(r^−3)
 ].
```
The relative third-order remainder is uniform because |Δ|≤b and exp(L|Δ|/r) bounded. Since EΔ≤C/r and EΔ²≥v, choose L with LC−L²v/2<0, then r large. Thus f_r(R) stopped on exiting (r,min(s,2r)) is nonnegative supermartingale. The initial f_r(R_t)≤L(a1+b)/r. At upper exit it is ≥1−exp(−L min(s−r,r)/r)≥c_L min(s−r,r)/r, while lower exit nonnegative. Optional stopping (bounded f on exit states) bounds probability of reaching min(s,2r) before r by C/min(s−r,r). Event τ_s<τ_r implies it, proving (2). For s≥2r this is O(1/r). Upper (1) follows because R_j→∞ a.s., so never returning to r forces reaching 2r before r.

This split into local concave barrier and far-field whitened transient bound is essential: no unjustified isotropic condition tr M−2 sup_u u^T M u>0 is imposed. All constants depend only on fixed increment bounds, covariance, norm and a0,a1.

## 3. Source cut-annulus event adapted to arbitrary covariance

Fix h,k, b, ε,δ from §1; choose a positive integer ℓ with ℓε>max(h,b(k+1)) and take q>max(2ℓε,(2ℓ+2)b,1). For deterministic n and x>max_{j≤n}R_j (and x large), let η_{n,x}=inf{j≥n:R_j≥x}, finite a.s. Define E_{n,x} to be the event that the next 2ℓ radius increments after η_{n,x} all exceed ε. Let D_{n,x} be the event that from time η_{n,x}+2ℓ onwards the radius stays strictly above x+ℓε forever. Put A_{n,x}=E_{n,x}∩D_{n,x}. This is the event construction from source §5, equation preceding Lemma5.1. We restate to account for every conditional bound.

On A_{n,x}, all radii before η_{n,x} are <x. At η_{n,x} radius belongs to [x,x+b]. The next 2ℓ radii strictly increase and final exceeds x+2ℓε. The k radii at η_{n,x}+1 through η_{n,x}+k are strictly >x and ≤x+(k+1)b<x+ℓε, so all k are interior even if the initial upcrossing equals x. Thus visits of [x,x+ℓε] are one consecutive strictly increasing block of at least k visits, all earlier below and all later above. This is a valid cut annulus of width>h with at least k interior visits, all interior visits strong cutpoints, regardless of possible exact equality to x or x+ℓε during the block. Choosing grid x=qj ensures disjoint annuli.

By repeated conditional positive-increment bound, P(E_{n,x}|F_n)≥δ^{2ℓ}; all relevant radii are large. At end of E block, radius lies between x+2ℓε and x+(2ℓ+1)b, so relative to r=x+ℓε it belongs to [r+a0,r+a1] for fixed a0=ℓε>0 and suitably large a1. Applying (1) conditionally at this stopping time gives
```
 c/x ≤ P(A_{n,x}|F_n) ≤ C/x
```
for all grid x above the (F_n-measurable) previous maximum and a deterministic large threshold. Constants independent n and past, because stopping times and estimates already conditional.

For x<y both grid points, gap≥q>(2ℓ+2)b ensures η_{n,y} occurs strictly after η_{n,x}+2ℓ; the process cannot jump far enough to encounter y during earlier block owing to b bound. For A_{n,x}∩A_{n,y}, in addition to E_{n,x}, the radius between the end of first block and η_{n,y} must stay strictly above x+ℓε, and after the second positive block it must never return to y+ℓε. Expose in this temporal order. Bound first intermediate crossing probability by (2) (with r=x+ℓε and s=y), final escape by upper (1) at the end of E_{n,y}, and drop the two positive-block probabilities (at most one). This gives
```
 P(A_{n,x}∩A_{n,y}|F_n) ≤ C/[y min(y−x,x)].
```
All comparability constants absorb the fixed ℓε margins since y−x≥q and x large. No assertion of independence of the events or radial Markov property.

## 4. Conditional second moment gives infinitely many almost surely

For fixed n let J_n be an F_n-measurable finite integer threshold with qJ_n>max_{0≤j≤n}R_j and beyond all deterministic cut-event bounds. For J≥J_n and N≥J consider Z_{J,N}=Σ_{j=J}^N 1_{A_{n,qj}}. Conditional on F_n, for each fixed finite J (or a finite F_n-measurable J) and N→∞, the first moment ≥c Σ_{j=J}^N 1/j, so grows as c log N−O(log J). Pair bound gives second moment O(log² N) uniformly J and n: for i<j≤2i, min(j−i,i)=j−i, sum ≤C Σ_i i^−1 Σ_{r=1}^i r^−1=O(log² N); for j>2i, bound C/(ij) and harmonic sums again O(log² N). Diagonal terms O(log N). Conditional Cauchy–Schwarz
```
 P(Z_{J,N}>0|F_n) ≥ E[Z_{J,N}|F_n]^2 / E[Z_{J,N}²|F_n]
```
implies, by increasing N→∞, probability≥δ_* >0 of some A beyond J, with constant independent n,J,past. Let J→∞ over integers (or J=J_n+m for m→∞) and use conditional continuity from above to obtain
```
 P(A_{n,qj} infinitely often | F_n) ≥ δ_* >0 a.s.
```
This is the source §5 Kochen–Stone mechanism by a simple conditional second-moment proof. Each such event yields infinitely many actual disjoint cut annuli for the full path, because the threshold excluded all previous maxima. Let I be the full path event of infinitely many such annuli. For every deterministic n, P(I|F_n)≥δ_* almost surely. By Lévy upward convergence, P(I|F_n)→1_I, since I measurable in the full path sigma-field (the sufficient grid-cut event is countable; equivalently use that event with n=0 for all n since large x>prior maximum forces identical first upcrossing from time0). Hence P(I)=1. Countable intersection over integer h≥1 and integer k≥1 yields simultaneously every real h>0 by increasing h to an integer.

Finally for n=0, count all grid annuli [qj,qj+ℓε] with qj+ℓε≤R; each certified by A_{0,qj}, which has probability≥c/j for all sufficiently large j. Summing gives expected certified count≥c' log R. No maximal-count measurability issue: this is the exact count for the specified grid family of sufficient events.

## 5. Conclusion and limits

The source already discovered the radial cutpoint second-moment mechanism and isotropic random-walk theorem; this proof explicitly depends on their event strategy and replaces their sphere radial drift gap with a local barrier plus independent geometric far-field bound. The whitening is used only to show eventual escape probability from a distant **sphere** (or norm ball), while the cut annuli themselves throughout remain the original Euclidean or chosen smooth-norm ones. Thus it addresses the source's explicit anisotropic spherical question exactly. Bounded increments, positive definite fixed conditional covariance, d≥3 are genuine assumptions; no general unbounded-increment or singular covariance claim. No first theorem in general martingale transience, no full source Conjecture1.5 about moments of finite cutpoint counts, no additional machinery required. External novelty remains provisional; independent internal audits passed.
**Precision editorial:** This version strengthens the positive-step block length to ℓε>max(h,b(k+1)) and explicitly counts interior visits, because source Definition1.1(iii) says interior and the first upcrossing can equal the inner endpoint for lattice walks. All estimates are unchanged except constants. It supersedes the 14178-byte first freeze on this endpoint convention; no other mathematical change.


[Companion: Conjecture 1.5 positive subunit moments](Subunit-Moments-Conjecture-1-5.md), a source-derived argument with strict-overshoot clarification.

[Problem 1.6: sharp near-critical integral phase](Near-Critical-Integral-Phase.md) and [sharp last-cutpoint radius tail](Last-Cutpoint-Location.md): general bounded adapted/Markov comparison scales; exact log-log threshold, with nearest-neighbor prior credited. Two independent internal mathematical audits passed.
