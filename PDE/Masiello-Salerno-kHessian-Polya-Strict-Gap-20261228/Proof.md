# k-Hessian Pólya torsion: the proposed bound is not sharp for any k≥2, and thin slabs diverge
2026-12-28 mathematical candidate, two independent cold audits requested. Proof uses the authors' own prior quantitative theorem plus exact ellipsoid comparison. No claim of the new optimal constant for 2≤k<n.

## 1. Exact source and normalization (important final-version correction)
Alba Lia Masiello, Francesco Salerno, *Some Shape Functionals for the k-Hessian Equation*, Milan J. Math.94 (2026)109–128, DOI10.1007/s00032-026-00432-8, https://link.springer.com/article/10.1007/s00032-026-00432-8, arXiv:2509.21313v1 https://arxiv.org/html/2509.21313. Unversioned arXiv latest is only v1 Sep25 2025, but the final Apr8 2026 publication is different. The direct final PDF (https://link.springer.com/content/pdf/10.1007/s00032-026-00432-8.pdf) independently checked by the geometry auditor confirms final Eqs1,9,13,14 and Theorems1.1–1.4. The final Eq1 uses
 T_k(Ω)=binom(n,k) max_{k-convex φ, φ|∂Ω=0} (∫−φ)^{k+1}/∫(−φ)S_k(D²φ)
         =(∫−u_Ω)^k,     S_k(D²u_Ω)=binom(n,k), u_Ω|∂Ω=0,
 λ_k(Ω)=min ∫(−φ)S_k(D²φ)/∫(−φ)^{k+1}.
The arXiv v1 omitted the binomial factor on T_k; we use final normalization throughout. Standard W_j Steiner normalization |K+tB|=Σ_j binom(n,j) W_j(K)t^j, W0=volume, W1=P/n, Wn=ω_n; final Eqs13–14. Let
 F_k=T_k W_k P^k / V^{2k+1},       G_k=λ_k V^{k+1}/(P^k W_k).
Published Eq9/Theorem1.1: F_k≥C0(k)=(k/(2k+1))^k. Preprint Eq9 printed a different constant k^{k+1}/[n(2k+1)^k]; do not infer a stronger bound by naïvely scaling it, since the final proof and normalization are authoritative here. Final introduction explicitly asks sharpness and suggests a family of thinning cylinders of form fixed C×(−l,l), l→0. Final Theorem1.3 gives
 F_k−C0(k)≥c2(n,k) β^{(2k+1)/k}, β=Pr/V−1, c2=k^{k+1}/[(2k+1)^k(6n)^{(2k+1)/k}]>0. (MS)
Applies to nonempty bounded open convex C² domains. The final text following Thm1.3 repeats inability to upper-bound thin-cylinder torsion to confirm intuition. This is the exact question answered here in the negative for all k≥2. Example3.2 in their paper already proves F_2 diverges and G_2 vanishes on area-preserving eccentric ellipses for n=k=2; credit that prior and do not recast as ours.

Prior methods: John ellipsoid, standard mixed-volume monotonicity/Steiner, distance coarea, elliptic comparison, and explicit ellipsoid quadratic torsion classical. Masiello–Salerno own Thm1.3 is indispensable for gap from final bound; no new proof of that theorem claimed. For k=n endpoint exact bound below is prior-derived directly from Brandolini–Nitsch–Trombetti, Ann.IHP AN26(2009)1265–1275 DOI10.1016/j.anihpc.2008.09.005, exact Eq1.8 https://www.numdam.org/article/AIHPC_2009__26_4_1265_0.pdf. Della Pietra–Masiello–Nitsch–Salerno–Trombetti arXiv2612.05349v1 (Dec3 2026) https://arxiv.org/html/2612.05349 Thm2.4 restates reverse Monge–Ampère Saint-Venant and extension by convex approximation; their new Kohler–Jobin at fixed torsion is different (not claimed here). This yields exact endpoint as a corollary of prior, no priority claim. Current main ID2509.21313/title queries zero. Conventional exact author/title/ID, Pólya cylinder, sharpness and indexed specialty WRS/LeftToSolve/aiXiv/AIProofWatch/Hexagon/certXiv/TrueTuring searches found source final and related recent MA work, no matching all-k gap. Full specialty catalog access not established, priority provisional.

## 2. Theorem
For every fixed dimension n≥2, 1≤k≤n and convex domain in source class, let E be a John ellipsoid of K=cl Ω with ordered semiaxes 0<a1≤...≤an (translate center irrelevant), and set A_k=∏_{i=1}^k(a_i/a1). Then dimension/order dependent constants c,C strictly positive finite give
       c A_k ≤ F_k(Ω) ≤ C A_k,
       c/A_k ≤ G_k(Ω) ≤ C/A_k. (A)
In particular λ_k T_k/V^k=F_k G_k is bounded both above and *below* by positive constants over all such convex domains. The upper direction already has quantitative prior in source Thm4.1; only new aspect diagnosis and lower side asserted here.

For every 2≤k≤n, there exists explicit positive ε_{n,k} depending only on n,k such that
                  F_k(Ω) ≥ (k/(2k+1))^k+ε_{n,k}. (B)
Thus published Eq9 is not sharp, even asymptotically. Moreover F_k→∞ and G_k→0 on any sequence with a_k/a1→∞, including actual one-axis thinning cylinders with fixed full-dimensional cross-section (as well as smooth convex approximations comparable by constant-factor ellipsoid sandwiches). Conversely these degeneracies occur only if a_k/a1→∞. Boundedness of F_k is equivalent to bounded ratio a_k/a1, no claim of existence or shape of a global minimizer for 2≤k<n.

For k=n exact optimal value is (n/(n+2))^n, uniquely attained by balls (prior-derived from reverse Saint-Venant). This endpoint is included for clarity but not a new standalone isoperimetric theorem. For k=1 classical slab sharpness remains valid and no strict gap is asserted.

## 3. Explicit ellipsoid and box comparison
John theorem E⊂K⊂nE after translating ellipsoid center. We apply source monotonic inclusion and homogeneity, using interiors for PDE. Put p_j=∏_{i=1}^j a_i (p_0=1), V_E=ω_n ∏_{i=1}^n a_i and
 H_k=S_k(diag(a_i^−2)), p_k^−2≤H_k≤binom(n,k)p_k^−2.
On E, normalized quadratic torsion is
 u_E(x)= (1/2)(binom(n,k)/H_k)^{1/k}(Σ_i x_i²/a_i²−1).
Its Hessian is positive definite and S_k=binom. Under final normalization, using uniform ball second moment n/(n+2),
 T_k(E)=(∫_E−u_E)^k=binom(n,k) V_E^k/[(n+2)^k H_k] ≍_{n,k} V_E^k p_k². (3)
No normalization omission here. Source monotonic T and homogeneity ν scaling imply T(E)≤T(Ω)≤n^{k(n+2)}T(E). Volume similarly comparable V_E. For W_j, use boxes with half-widths a_i/√n and a_i sandwiching E. For an axis box of side lengths l_i>0, Steiner coefficient
 binom(n,j) W_j(box)=ω_j Σ_{I⊂[n], |I|=n−j}∏_{i∈I}l_i
since outer parallel set decomposes by faces and outward j-dimensional orthant sectors (each j-subset of coordinate axes has 2^j such orthants, summing full j-ball). ω0=1, and j=n gives ω_n. This is classical Steiner identity valid for nonsmooth boxes; W_j monotonic on convex bodies and homogeneous degree n−j. Ordered lengths make sum dominated within binom(n,j) by product of largest n−j. Thus for all j=0,...,n,
 W_j(K) ≍_n W_j(E) ≍_n V_E/p_j.
In particular P≈V_E/a1. Insert these and (3) into F_k:
 F_k ≍ V_E^k p_k²·(V_E/p_k)·(V_E/a1)^k/V_E^{2k+1}=p_k/a1^k=A_k.
All constants independent of axes. The source functional remains well-controlled even for arbitrary anisotropic degeneration.

For eigenvalue on E, quadratic trial Q(x)=(Σ x_i²/a_i²−1)/2 gives λ_k(E)≤C(n,k) H_k, because S_k(D²Q)=H_k and the ratio ∫−Q/∫(−Q)^{k+1} after affine change to unit ball is fixed dimensional constant. Reverse: eigenfunction e admissible, boundary zero, normalize min e=−1. Its S_k(D²e)=λ_k(E)(−e)^k≤λ_k(E). The admissible quadratic q=(λ_k(E)/H_k)^{1/k}Q has constant S_k=λ_k(E), and k-Hessian comparison principle gives q≤e (larger Hessian right-hand side makes solution more negative with same boundary). Thus min q≤−1, i.e. λ_k(E)≥2^k H_k. Comparison can also use a strict factor 1+η in q and pass to limit, avoiding weak equality in elliptic maximum argument. On ellipsoid standard classical/viscosity admissibility is unambiguous. Inclusions and source λ monotonic and homogeneity give λ_k(nE)≤λ_k(Ω)≤λ_k(E), λ_k(nE)=n^−2k λ_k(E). Hence λ_k(Ω)≍p_k^−2. Substitution yields G_k≍a1^k/p_k. This proves (A) and product claim.

Since a_k/a1 ≤A_k≤(a_k/a1)^{k−1} for k≥2, boundedness and divergence characterization follows. Fixed cross-section one-axis cylinders contain inscribed ellipsoid with semiaxes l, r_C,...,r_C and are contained in ellipsoid with semiaxes √2 l, √2 R_C,...,√2 R_C for fixed inner/outer balls centered consistently (choose center of inscribed ball, enlarge outer radius if necessary). These comparabilities imply a_k/a1→∞ for every k≥2, or apply the same sandwich directly. Source C² class excludes unsmoothed cylinder corners, so use smooth convex approximations comparable by fixed factors, or ordinary domain-monotone extension if PDE defined on cylinder. Thus *any* shape comparable in this sense to the proposed thinning cylinder diverges. No reliance on an illicit 1D k-Hessian reduction.

## 4. Geometric inradius defect lower bound by the second short axis
Let r=r(K)>0, choose incenter at0, K_t={x:x+tB⊂K} closed inner parallel body. For t<r it has interior. Inclusion K_t+tB⊂K and Steiner W1(K_t+tB) imply
 P(K)−P(K_t)≥n(n−1)t W2(K_t)
because all higher quermass terms nonnegative (for n=2 W2=ω2 constant). Also (1−t/r)K⊂K_t by convexity: for x∈K and |b|≤1, (1−t/r)x+t b is convex combination of x and r b∈K. Thus W2(K_t)≥(1−t/r)^{n−2}W2(K), in particular ≥2^{−(n−2)}W2(K) for 0≤t≤r/2. Coarea of distance (|∇d|=1 a.e. inside) gives V=∫_0^r P(K_t)dt; nonsmooth inner corners allowed since equality a.e. and convex bodies have finite perimeter. Therefore
 Pr−V=∫_0^r [P−P(K_t)]dt ≥n(n−1)2^{−(n−2)} W2(K)∫_0^{r/2}t dt
     =n(n−1)2^{−(n+1)} r² W2(K).
All integrands nonnegative so discarded later interval valid. Since V≤Pr, divide to conclude
 β=(Pr−V)/V≥c_n r W2(K)/P(K)≥c_n' a1/a2. (4)
Last step uses r≥a1, W2≈V_E/(a1a2), P≈V_E/a1 from §3. This is geometric and does not require differentiating inner parallel boundaries. In particular if second short axis comparable to shortest the inradius-perimeter defect is uniformly bounded away zero.

## 5. Uniform strict gap from the final Eq9
For k≥2, §3 gives F_k≥c A_k≥c a2/a1; abbreviate t=a2/a1≥1. §4 and prior published MS yield F_k−C0≥c2 (c_n'/t)^p where p=(2k+1)/k. If F_k≥2C0 then difference≥C0. Otherwise t≤2C0/c, so β≥c_n' c/(2C0), and F_k−C0≥c2 (c_n' c/(2C0))^p. Hence one may take
 ε_{n,k}=min{C0,c2(c_n' c/(2C0))^p}>0.
Here c,c_n' are explicit positive John-and-box sandwich constants; they can be expanded from §3–4 but no sharpness claim. The argument directly rules out any equality-approaching sequence for final Eq9, not merely its one-axis cylinder guess. It is conditional only on actual published quantitative theorem MS in precisely its stated C² convex class, not on a conjectural optimal-shape assertion. If one chooses to use the arXiv v1 normalization instead, the analogous argument applies to its own printed quantitative bound, but main claim deliberately final.

## 6. Exact Monge–Ampère endpoint by explicit prior
For k=n, binom(n,n)=1 and source T_n=(∫−u)^n with det D²u=1. Brandolini–Nitsch–Trombetti2009 Eq1.8 prior reverse Saint-Venant gives
 T_n≥V^{n+2}/[(n+2)^n ω_n²]
(with equality for ellipsoids for smooth strictly convex sets; extension to every bounded convex set by approximation directly noted in Dec2026 Della Pietra et al. Thm2.4 discussion). Since W_n=ω_n, ordinary isoperimetric P^n≥n^nω_n V^{n−1} gives
 F_n≥P^n/[(n+2)^n ω_n V^{n−1}]≥(n/(n+2))^n.
Balls attain from quadratic torsion; equality forces isoperimetric equality and therefore balls, irrespective of equality subtleties in extension of reverse Saint-Venant to non-strict convex. Thus this endpoint value and unique equality are a transparent corollary of prior, not a novel general MA inequality. It exceeds the published lower (n/(2n+1))^n for n≥2. Exact optimum for middle k not established.

All results mathematical, no empirical or engineering assertion, no new generic Hessian comparison claim. Distinction final normalization and preprint explicit. Independent audit requested.