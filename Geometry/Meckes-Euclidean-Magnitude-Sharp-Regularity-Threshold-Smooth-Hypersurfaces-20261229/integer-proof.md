# Exact integer regularity threshold for Euclidean magnitude of smooth hypersurface graphs (frozen candidate 2026-12-29)

## Source and claim

This is a positive companion to our dual-HARD frozen discontinuity notes (flat17560B and sphere12774B), source Meckes arXiv1904.08923v2 Conjecture10, Meckes Magnitude2019 Q1 and Katsumasa–Roff–Yoshinaga arXiv2501.08745v1 Q1.2. General negative-type continuity already false by Pendyala2610.13958v1 Thm5.7; fixed full-dimensional convex positive continuity prior Leinster–Meckes Theorem4.15 and He WRS-P005035-v1 Dec10. Classical Bessel-potential RKHS and Sobolev trace/extension antecedents credited (Barceló–Carbery2018 and Meckes2015). We do not claim first high-regularity continuity in abstract or first general counterexample. The novelty sought is sharp INTEGER regularity threshold on smooth normal perturbations of hypersurfaces, including even-dimensional critical integer, using trace-adapted ambient extension.

Own GitHub exact 1904.08923, "magnitude smooth continuity", "magnitude C^k" searched before substantive work: only first variation/ellipsoid and microscopic weighting source matches, other unrelated. Direct recent/historical searches for Euclidean magnitude smooth hypersurface/diffeomorphism/Sobolev continuity threshold returned no exact result, provisional prior gate pending direct WRS/linked sources. Preceding sphere theorem and prior gates already dual HARD. No release until dual hard and final gate.

### Theorem

Let n≥2, M⊂R^n a nonempty compact C∞ embedded two-sided hypersurface without boundary, with a fixed C∞ global unit normal ν. Let h_j∈C∞(M) be real and h_j→0 in C^{k}(M), for k=ceil(n/2). Put M_j={p+h_j(p)ν(p):p∈M}, with ordinary ambient Euclidean (chordal) distances. Then
Mag(M_j)→Mag(M).
For large j M_j is a smooth embedded normal graph. No assumption on uniform higher derivatives.

Together with the previously proved sphere counterexamples, for every n≥3, the smallest positive integer k for which *all smooth normal graph perturbations h_j→0 in C^k of the unit sphere* imply convergence of magnitude is exactly ceil(n/2). Indeed for each positive integer k<n/2 there are counterexamples with C^k graph convergence; all integers k≥ceil(n/2) suffice. We make no C^0 threshold claim n=2, no endpoint fractional Hölder claim, and no arbitrary non-smooth limiting hypersurface claim. In n even this improves the immediate simple ambient C^{n/2+1} chain-rule sufficient hypothesis by one full derivative.

## 1. Euclidean magnitude RKHS and trace

Use s=(n+1)/2, C_n=n!ω_n. As derived in full in preceding exact17560B note and classical sources, H=H^s(R^n) with norm squared C_n^(-1)∫(1+|ζ|²)^s |fhat(ζ)|²dζ (unitary Fourier transform) is the RKHS of exp(−|p−q|). For every nonempty compact Q⊂R^n,
Mag(Q)=min{||f||_H² : f|_Q=1}.
The minimizer is unique and H embeds continuously into C_b. Inclusion monotonicity holds; all compact Euclidean magnitudes finite. The RKHS evaluation vectors satisfy ||K_p−K_q||_H²=2(1−exp(−|p−q|)). These statements proved there directly using Fourier inversion, finite Gram matrices and dense weak limits; no regularity hypothesis on Q.

For a fixed smooth compact embedded two-sided hypersurface M, the trace map T:H^s(R^n)→H^{s−1/2}(M) is bounded; in local tubular coordinates this follows by Cauchy–Schwarz in normal Fourier frequency exactly as preceding note, with I_0(A)=∫(A²+η²)^(-s)dη=A^(1−2s)I_0(1). Here H^t(M) is defined by finite smooth charts and compactly supported smooth partition of unity, local coordinate norms H^t(R^{n−1}). Fixed smooth changes of coordinates and cutoff multiplication are bounded on H^s through integer chain rule and half-order Gagliardo seminorm, proven in preceding sphere note. One may take charts with smaller closure inside tubular chart and localized cutoffs identically one near all trace support. The trace agrees with actual pointwise restriction of H functions by continuous embedding (including H^{s−1/2}(M), since t=n/2>(n−1)/2).

We will explicitly construct a smooth right inverse of this trace with simultaneous H^s and C^k bounds, rather than assuming any varying-domain extension theorem.

## 2. Trace-adapted smooth extension

Flat local coordinates x∈R^{n−1}, y normal. Fix ρ∈C_c^∞(R^{n−1}) real, integral one, radial (or any smooth compact bump), support in unit ball. For smooth compactly supported h in coordinate patch define
Eh(x,y)=χ(y)∫ρ(z)h(x−yz)dz
where χ∈C_c^∞(R), χ=1 near zero, supported in a sufficiently short fixed normal interval. This is smooth for all signed y including zero: the integrand is smooth function of y, no absolute scale or singular operator at zero. Trace Eh(x,0)=h(x). Its x-support stays in a fixed enlargement of the support of h, whose width ≤sup|y|; choose short enough normal cutoff that this lies strictly inside larger coordinate patch. For any nonnegative integer k, differentiating under integral, each y derivative brings −z·∇ and derivatives of χ, so
||Eh||_{C^k(R^n)}≤C_k||h||_{C^k(R^{n−1})}.
Also
||Eh||_{H^s(R^n)}≤C_s||h||_{H^{s−1/2}(R^{n−1})}.
For the latter, tangential unitary FT gives (Eh)^hat_x(ξ,y)=hhat(ξ)M_ξ(y), M_ξ(y)=χ(y)R(yξ), R(ζ)=∫ρ(z)e^(−iz·ζ)dz a Schwartz function (nonunitary multiplier transform). Set A=(1+|ξ|²)^1/2. For |ξ|≥1 rescale y=t/A; N_ξ(t)=M_ξ(t/A)=χ(t/A)R(t ξ/A). Because 1/√2≤|ξ/A|≤1, all derivatives of R along this direction have arbitrary uniform Schwartz decay in |t|, and derivatives of χ(t/A) are uniformly bounded. Thus N_ξ lies in a bounded set of Schwartz functions, in particular has uniform H^s(R_t) norm for each fixed s. Fourier scaling Mhat_ξ(η)=A^(-1) Nhat_ξ(η/A) yields
∫(A²+η²)^s |Mhat_ξ(η)|²dη
=A^(2s−1)∫(1+λ²)^s |Nhat_ξ(λ)|²dλ≤C A^(2s−1).
For |ξ|≤1, M_ξ are supported in fixed compact y interval with derivatives bounded uniformly, so same inequality (A≥1) from bounded Sobolev norms. Multiplication by |hhat(ξ)|² and integration proves extension bound exactly.

Use a finite smooth tubular atlas of M and partition of unity θ_i with support compactly contained in charts. For each local h_i=(θ_i h)∘chart, extend by the formula, then push via fixed tubular chart and zero outside (the short collar cutoff ensures support strictly within chart). Sum over i. The result is a smooth compactly supported extension E_M h on R^n, supported in a fixed compact collar of M, with E_M h=h on M. Bounds:
||E_M h||_{C^k(R^n)}≤C_k||h||_{C^k(M)},
||E_M h||_{H^s(R^n)}≤C||h||_{H^{s−1/2}(M)}.
Indeed fixed smooth charts and cutoff bounds as in §1, integer derivatives and if s half-integer the Gagliardo argument. Coordinate choices and constants independent of h. The formula is only needed for smooth h. It also applies componentwise to vector-valued data, including hν. No smooth right inverse on varying hypersurfaces is invoked.

One consequence is the density of smooth feasible functions in the magnitude affine set for M. Given any f∈H with f=1 on M, approximate by f_l∈C_c^∞(R^n) in H. The smooth trace errors g_l=f_l|_M−1 converge to zero in H^{s−1/2}(M) by trace continuity. Then w_l=f_l−E_M g_l are compactly supported smooth, exactly one on M and converge to f in H. In particular one can choose smooth feasible functions w with ||w||_H² arbitrarily close to Mag(M). This removes any hidden smoothness assumption on the magnitude minimizer.

## 3. Near-identity ambient diffeomorphism with minimal integer bounds

Let k=ceil(n/2). Apply E_M componentwise to h_jν, defining X_j. Its support lies in a fixed compact collar K, and
X_j→0 in C^k and H^s.
The first by extension estimate and fixed smooth ν. The second since h_jν→0 in H^{n/2}(M) by its C^k convergence (k≥n/2 and chart supports compact, integer H^k bound and monotonic Sobolev norm). Thus Φ_j=id+X_j maps M exactly onto M_j. For all sufficiently large j, ||DX_j||∞<1/2, so Φ_j is globally bi-Lipschitz with lower constant 1/2 and upper 3/2, and smooth diffeomorphism onto R^n. Indeed for each y the map x↦y−X_j(x) is a global contraction, giving unique preimage and smooth inverse by derivative invertibility. Write Ψ_j=Φ_j^(-1)=id+Y_j. Its displacement is supported in K since outside K Φ_j is identity and injective. Moreover Y_j→0 in C^k: supnorm ≤||X_j||∞ by inverse equation, derivative DΨ_j=[I+DX_j(Ψ_j)]^(-1)→I uniformly; higher derivatives through k tend to those of identity by differentiated equation as shown below (every higher term contains at least one derivative D^r X_j, r≥2, and lower inverse derivatives uniformly bounded). All Jacobians and inverse Lipschitz constants bounded uniformly, so differences of radial/normal sets are not needed to control the inverse.

If n is odd, s=k is integer, and fixed compact support plus C^k smallness gives Y_j→0 in H^s directly. For the critical even case n=2k (s=k+1/2), we prove the fractional top-order inverse bound. Recall an H^s norm is equivalent to sum of L² derivative norms through k and H^{1/2} seminorms of order-k derivatives. The latter equivalence follows by Plancherel and scaling of ∫|e^{iζ·z}−1|²/|z|^{n+1}dz. Two elementary bounds we need:
- Composition with uniformly bi-Lipschitz C∞ diffeomorphisms having bounded inverse Jacobians is bounded on H^{1/2}, uniformly; L² and Gagliardo integrals follow by changing variables in x and y and using lower/upper bi-Lip estimates.
- Multiplication by bounded Lipschitz a is bounded on H^{1/2} with constant controlled by ||a||∞ and Lip(a). Split differences into a(x)(g(x)−g(y))+(a(x)−a(y))g(y); second term estimated by ∫ min(C|z|²,C)|z|^(−n−1)dz finite. Also any fixed-support C¹-small sequence is H^{1/2}-small via H¹ bound.

Case k=1 (ambient n=2). Put D_j=(DX_j)∘Ψ_j. It tends to zero in H^{1/2} by H^s-smallness of X_j and first bound, and uniformly by C¹-smallness. Then
DY_j=(I+D_j)^(-1)−I.
On a fixed matrix neighborhood ||D||≤1/2, inversion minus identity vanishes at zero and is uniformly Lipschitz: inverse-difference identity gives ≤4||D−D'||. Consequently L² and Gagliardo difference estimates bound ||DY_j||_{H^{1/2}}≤C||D_j||_{H^{1/2}}→0. Together with L² displacement, this gives Y_j→0 in H^{3/2}.

Case k≥2. For any r=2,...,k, differentiate Φ_j∘Ψ_j=id r times (multilinear partition chain rule). The term (DΦ_j∘Ψ_j) D^rΨ_j corresponds to the one-block partition and all others have the form (D^b X_j∘Ψ_j) applied to products of derivatives D^{r_i}Ψ_j, with 2≤b≤r, r_i≥1, sum r_i=r, and r_i≤r−1. Multiplying by (DΦ_j∘Ψ_j)^(-1), induction gives C^k-smallness of all D^rΨ_j for r≥2 as asserted. For r=k, the b=k partition is the only top derivative of X_j; its terms are D^kX_j∘Ψ_j multiplied by factors DΨ_j and the inverse matrix (DΦ_j∘Ψ_j)^(-1). Those coefficients are uniformly bounded Lipschitz because k≥2 and all second derivatives bounded. D^kX_j→0 in H^{1/2}, so its composed product tends to zero there by the two elementary bounds. All other terms b≤k−1 have factors D^bX_j∘Ψ_j tending to zero in C¹ since derivative order b+1≤k and DΨ bounded; other factors D^{r_i}Ψ_j with r_i≤k−1 are bounded C¹ similarly. Thus these terms tend to zero in C¹ and have support inside K (they contain D^bX_j∘Ψ_j, supported in Φ_j(K)⊂K since outside K points are fixed with unique preimages; could equally use a fixed enlarged compact set). They tend to zero in H^{1/2}. We have proved D^kY_j=D^kΨ_j→0 in H^{1/2}. Lower derivative L² norms vanish by C^k convergence and fixed support. Therefore Y_j→0 in H^{k+1/2}=H^s.

This argument gives the precise even endpoint without using Sobolev diffeomorphism-group theorems that require s>n/2+1 (not available here).

## 4. Composition of a fixed smooth feasible function

For every fixed w∈C_c^∞(R^n), we claim
w∘Ψ_j→w in H^s.
If n odd, direct C^k convergence on the common compact difference support proves convergence in integer H^k. If n even, all lower derivative L² norms of w∘Ψ_j−w vanish by C^k convergence and compact support. For k=1 use
D(w∘Ψ_j−w)=(Dw∘Ψ_j−Dw)+(Dw∘Ψ_j)DY_j.
The first term tends to zero in C¹ (uniform Ψ_j→id, DΨ_j→I, w smooth compact) and is supported in K, so H^{1/2}-small. The second tends to zero by H^{1/2} multiplication bound since Dw∘Ψ_j uniformly Lipschitz bounded and DY_j H^{1/2}-small. For k≥2, the chain rule for the k-th derivative separates the single-block term (Dw∘Ψ_j) D^kΨ_j, H^{1/2}-small since D^kΨ_j=D^kY_j. The all-singletons term minus D^kw(x) tends to zero in C¹ by k≥2, DΨ_j→I in C¹ and w smooth. Every other partition contains a factor D^rΨ_j with 2≤r≤k−1, tending to zero in C¹, all other factors uniformly bounded C¹, including smooth outer derivatives at Ψ_j. All difference terms have common compact support and so are H^{1/2}-small. This completes convergence in H^{k+1/2}. No unrestricted H^s composition estimate for nonsmooth w needed.

## 5. Magnitude continuity and sharpness

Given δ>0 choose smooth compactly supported w exactly one on M with ||w||_H²≤Mag(M)+δ by §2 density. Then w∘Ψ_j is exactly one on M_j=Φ_j(M). By §§3–4 and RKHS norm equivalence,
limsup Mag(M_j)≤lim||w∘Ψ_j||_H²=||w||_H²≤Mag(M)+δ.
For lower bound, Mag(M_j) is uniformly bounded by a fixed smooth bump because all M_j lie in common compact ball. Let f_j=u_{M_j}, take weak subsequence realizing lower magnitude limit. For p∈M, f_j(Φ_j(p))=1 and |Φ_j(p)−p|≤||X_j||∞→0 uniformly. RKHS evaluation difference bound in §1 shows f_j(p)→1. Every weak limit thus equals one on M; weak lower semicontinuity gives liminf Mag(M_j)≥Mag(M). Let δ↓0 to conclude equality.

For sphere M the previous exact12774B construction gives for every positive integer l<n/2 smooth graph displacements h_j=j^(−a)χ cos(j x_1) with l<a<n/2 tending to zero C^l, magnitude lower gap positive. Combining with the present positive theorem proves the sharp integer threshold ceil(n/2) for all ambient n≥3. It does not settle sharp fractional Hölder regularity or n=2 C^0. For arbitrary compact smooth two-sided hypersurface we proved sufficiency only, not necessity on each individual M. All claims use ordinary chord metric and fixed ambient dimension, and smooth perturbations, with no uniform higher-norm hypothesis.

## Proof dependencies and release

Classical magnitude RKHS, local Sobolev charts, Gagliardo seminorm and chain rule; explicit trace-adapted signed-scale mollifier construction and direct endpoint inverse estimates supplied above. The prior exact negative sphere theorem is dual hard. No publication until exact note independent dual HARD and source-linked prior final clear.