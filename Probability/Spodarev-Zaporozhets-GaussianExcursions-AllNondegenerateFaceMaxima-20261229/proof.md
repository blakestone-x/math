# Full mean intrinsic-volume asymptotics at an interior nondegenerate Gaussian variance maximum

Private candidate Dec29 2026. Source Evgeny Spodarev and Dmitry Zaporozhets, *Asymptotics of the mean Minkowski functionals of Gaussian excursions*, arXiv:2612.26297v1, https://arxiv.org/html/2612.26297v1, §8.2 lines774–790 expressly suggests coefficient (63) under a unique interior nondegenerate variance maximum and leaves proof for all 0≤j<d open because local Hausdorff convergence does not imply convergence of mean intrinsic volumes. They prove corner maxima in Theorem3.1, compute j=d interior by direct Laplace, credit Cheng 2024 Euler under stronger hypotheses. Here prove Eq63 exactly at their stated C² and nondegenerate (X,∇X) assumptions for all j using direct Kac–Rice and identify the coefficient by deterministic coarea of a quadratic ellipsoid, never claiming continuity/UI of random positive-reach valuations from Hausdorff alone. Own direct repo source ID0, direct WRS exact0 confirmed prior lane, wider conventional gate pending. Classical Kac–Rice, Federer curvature/Steiner, Gaussian regression and source Lemma5.2 credited. No first claim until audit and prior. 

## Theorem
Let F=∏_{i=1}^d[0,a_i] with d≥1, a_i>0. Let centered Gaussian field X on an open neighborhood of F have a.s. C² sample paths, and joint Gaussian vector (X(t),∇X(t)) nondegenerate for every t∈F (source Theorem3.1(a),(b)). Let σ(t)=sqrt(Var X(t))>0 have unique global maximum σ0=σ(t0) at an interior point t0, and H=−σ''(t0)/σ0 positive definite (source §8.2). Define Λ0=Cov(∇X(t0)), Q=Λ0/σ0²+H positive definite and ellipsoid E_1={v∈R^d: ½v^T Qv≤1}. Excursion A_u={t∈F:X(t)≥u}, intrinsic volumes V_j in source Steiner normalization, V_j(empty)=0. For each u>0 V_j integrable as in source; as u→∞, for every 0≤j≤d,
 E V_j(A_u) ~ u^{-j} barΦ(u/σ0) · V_j(E_1) Γ(j/2+1) σ0^j sqrt(det Q/det H).
Thus source Eq63 valid even for all lower signed curvature functionals and Euler, without stronger Morse/covariance hypotheses. The j=d case was already source, and j=0 under Cheng EJP29(2024) stronger assumptions prior; claim only full scope under stated assumptions. No general smooth-boundary/mixed maxima, degenerate Hessian, error-rate or distributional intrinsic-volume claim.

## 1. Stratification and negligible remote contributions

Source §2 lemmas (variance differentiability, Eq3 derivatives) show σ∈C², derivative covariance fields continuous and sup Gaussian derivative moments finite. Since (X,∇X) nondegenerate on compact F, σ lower bounded positive, conditional gradient covariance C(t)=Λ(t)−∇σ∇σ^T uniformly positive definite. This remains true for any face gradient restriction to coordinate subset I.

Source Lemma5.1 transversality/positive reach and Lemma5.2 Eq33–39 use only C² and nondegeneracy, not corner maximum. For fixed u, all proper faces have level set with tangential gradient nonzero a.s., V_j decomposes into flat j-faces and curved faces J of dimension k≥j+1. The curved term in unified notation is
 1/[(d−j)ω_{d−j}] ∫_{J∩{X=u}} Θ_J(∇X) e_l(S_J) dH^{k−1},
 l=k−1−j≥0,
where Θ_J bounded nonnegative as source, e_0=1 and S_J=−P_g X_I'' P_g /||g|| restricted to g⊥ in coordinate face space, g=∇_I X. For l=0 this is T2 via source definitions. On full interior J, Θ_J=1 because normal cone ray intersects sphere in a single point; for j=d−1 l=0 denominator 2, usual half-surface area. The flat term T1=2^{j−d} Σ_{dimJ=j} H^j(A_u∩J). Kac–Rice source Lemma4.3 applies to marked curvature functions by absolute integrability below; level-surface measure converted to dx on J times p_{X(x)}(u) and conditional expectation ×||g||.

We first bound each proper face contribution and the full interior contribution outside a sufficiently small ball B(t0,δ) compactly contained in F. Flat face absolute expected measure ≤face measure times sup barΦ(u/σ(x)), exponentially small relative to barΦ(u/σ0) because proper faces are compactly away from t0. For curved faces and any compact region where σ≤σ1<σ0 use |e_l(S)|≤C||X''||^l/||g||^l (source Eq39). Given X=u, Hessian has Gaussian conditional mean linear in u with coefficients uniformly bounded (σ lower positive, derivative covariances bounded), covariance uniformly bounded; its moments of order p grow ≤C_p(1+u)^p. Tangential g conditional on X=u is Gaussian in dimension k with covariance uniformly positive definite and bounded, arbitrary mean O(u). For any q<k inverse moment E||g||^{-q} bounded uniformly in x,u: split unit ball (Gaussian density bounded uniformly regardless mean, radial integral finite) and complement≤1. Thus conditional bound for integrand absolute E[||g||·|e_l(S)| |X=u] polynomial in u: l=0 use E||g||≤C(1+u); l=1 use E||X''||≤C(1+u); l≥2 require inverse exponent l−1=k−2−j<k, Hölder with conjugate q>1 sufficiently near1 so q(l−1)<k, and Hessian moment of order l q/(q−1). Gives C(1+u)^l. Finite face volumes, bounded Θ and p_X(x)(u)≤C exp(−u²/(2σ1²)) imply all these integrated terms o(u^{-N}barΦ(u/σ0)) for every fixed N. Same estimates on whole F for each fixed u give absolute expected curvature integrals finite, allowing signed Kac–Rice by positive/negative parts. For j=d volume direct Fubini. Thus for 0≤j<d only full-dimensional interior level surface near t0 matters; no probabilistic excursion localization beyond mean curvature integrals required.

## 2. Local scaling of Kac–Rice integrals

Fix j<d and l=d−1−j. Define for g≠0 and real symmetric matrix M
 K_l(g,M)=||g|| e_l(−P_g M P_g/||g||),
where e_l on g⊥ (equivalently full matrix with one extra zero; e0=1). It is continuous for g≠0 and |K_l(g,M)|≤C||M||^l||g||^{1−l}, with l=0 interpreted ||g||. Value at zero arbitrary, conditional Gaussian probability zero. Homogeneity in Hessian M of degree l.

Set x_u(v)=t0+v/u. On local ball use source Kac–Rice and Jacobian:
 u^j / Ψ(u) E[V_j(A_u)] = 1/[(d−j)ω_{d−j}] ∫_{||v||<δu} [p_{X(x_u(v))}(u)/(u Ψ(u))] E[K_l(g_u,M_u)] dv + o(1),
 Ψ(u)=barΦ(u/σ0), g_u=∇ X(x_u(v)), M_u=u^{-1}X''(x_u(v)) under conditioning X(x_u(v))=u.
Indeed S scales u^l by M_u, gradient unscaled, volume dx=u^{-d}dv, density contributes u Ψ, and j+l−d+1=0. This formula includes l=0 surface.

At fixed v, conditional g_u Gaussian with mean u∇σ(x_u)/σ(x_u)→−Hv and covariance C(x_u)→Λ0 (∇σ(t0)=0). By source Eq3 second derivative identity Cov(X'',X)=½(σ²)''−Λ, its value at t0 equals −σ0² H−Λ0=−σ0² Q. Hence conditional M_u mean tends −Q and covariance O(u^{-2}); joint convergence (g_u,M_u)⇒(G−Hv,−Q), G~N(0,Λ0). Conditioning on X alone sufficient; no Hessian-g covariance assumption required. Λ0 positive definite since joint (X,∇X) nondegenerate. For fixed v, integrand conditional expectations converge by uniform integrability: l≥2 choose p>1 and q>1 near1 such that p q(l−1)<d; apply Hölder to |K|^p using all moments of M_u uniformly bounded and inverse q p(l−1) moment of conditional g_u uniformly bounded. l=1 only M_u moments, l=0 all direct gradient moments for fixed v. Thus limit kernel E[K_l(G−Hv,−Q)].

Mills ratio with Taylor expansion σ(t0+v/u)=σ0[1−(v^THv)/(2u²)+o(u^{-2})] gives
 p_X(x_u(v))(u)/(u Ψ(u)) → σ0^{-2} exp[−v^THv/(2σ0²)].
For domination, choose δ small so Hessian positivity gives S(x)=1/(2σ²(x))≥S(t0)+c||x−t0||² on local ball. Mills bound and σ positive yield density factor ≤C exp(−c||v||²) uniformly. Conditional M_u moments bounded uniformly in x,u≥1 by earlier regression (divide Hessian by u); for l≥1 Hölder inverse moment bound gives E|K_l|≤C uniformly in v and u. For l=0 conditional g_u mean u∇σ/σ≤C||v|| by C² and ∇σ(t0)=0, covariance bounded, so E|K_0|≤C(1+||v||). Thus integrable Gaussian times polynomial majorant even over expanding domain. Dominated convergence gives exact constant
 C_j = 1/[(d−j)ω_{d−j}σ0²] ∫_{R^d} exp[−v^THv/(2σ0²)] E[K_l(G−Hv,−Q)] dv.   (★)
No missing absolute sign on signed curvature: limit is nonnegative because Q positive definite, convergence of signed marks justified by UI.

## 3. Identify (★) by deterministic quadratic superlevel coarea

Let R_{w,G}(v)=w+G·v−½v^TQv. Its superlevel set K_{w,G}={R≥0} is empty if h=w+½G^TQ^{-1}G<0, a singleton for h=0 (zero w-measure), otherwise ellipsoid Q^{-1}G+√h E_1. Intrinsic V_j(K)=h^{j/2}V_j(E_1) for h>0 by homogeneity (j=0 gives1).

Define
 J_j =∫_{R} σ0^{-2} e^{−w/σ0²} E[V_j(K_{w,G})]dw.
All terms nonnegative since each nonempty ellipsoid convex. Compute first via homogeneity and h substitution:
 J_j = V_j(E_1) Γ(j/2+1) σ0^j · E exp[G^TQ^{-1}G/(2σ0²)]
      = V_j(E_1) Γ(j/2+1) σ0^j sqrt(det Q/det H).
Integral finite because Q−Λ0/σ0²=H positive definite; Gaussian quadratic moment formula (also source Eq63 discussion). This is the desired coefficient.

For j<d identify J_j with (★) without any limiting random geometry. For fixed G,w with h>0, usual smooth convex Steiner curvature formula for ellipsoid:
 V_j(K_{w,G})=1/[(d−j)ω_{d−j}] ∫_{R_{w,G}=0} e_l(P_g Q P_g/||g||) dH^{d−1},
 g=G−Qv.
Then integrate over w with weight σ0^{-2}e^{-w/σ0²}, using deterministic coarea for scalar map w(v)=½v^TQv−G·v of gradient −g. Critical point v=Q^{-1}G single point, corresponding w singleton of zero integration measure; coarea on bounded domains then monotone convergence since integrand nonnegative. This gives
 J_j =1/[(d−j)ω_{d−j}σ0²] ∫ E[ e^{(G·v−v^T Q v/2)/σ0²} K_l(G−Qv,−Q)] dv.
For fixed v, tilt G~N(0,Λ0) by exp(G·v/σ0²): tilted Gaussian has mean Λ0 v/σ0², same covariance, multiplier exp(v^TΛ0v/(2σ0^4)). Consequently G−Qv under tilt has law G−Hv, and exponential factor exp(−v^TQv/(2σ0²)+v^TΛ0v/(2σ0^4))=exp(−v^THv/(2σ0²)). Thus J_j exactly equals (★). This coarea identification justifies the suggested mean coefficient WITHOUT relying on sample Hausdorff continuity of nonconvex intrinsic volumes or hypothetical excursion UI. It covers j=0 Euler as curvature integral (l=d−1, inverse gradient exponent d−2 integrable).

## 4. Volume and positivity
For j=d, direct expected volume Fubini ∫_F barΦ(u/σ(x))dx; local t0+v/u and Gaussian Mills ratio dominated by exp(−c||v||²) give normalized u^d/Ψ limit ∫ exp(−v^THv/(2σ0²))dv=(2π)^{d/2}σ0^d/√det H. Also V_d(E_1)=2^{d/2}ω_d/√det Q, Γ(d/2+1)ω_d=π^{d/2}; agrees Eq63. This j=d proof already given by source §8.2. All coefficients strictly positive since intrinsic volumes of full-dimensional ellipsoid positive and H,Q positive. Hence limits equivalent ~. d=1 j=0 uses l=0 count half of crossings, denominator2, no inverse gradient singularity.

Scope: no claim about source mixed tangential/normal scaling maxima, degenerate Hessian or further rates; fixed interior nondegenerate maximum all intrinsic volumes, original source smoothness assumptions only. Literature priority provisional; direct source and classical curvature/Kac–Rice/coarea/Gaussian tilting credited, Cheng Euler special case credited. No public edits. Two cold audits requested.

# Mean intrinsic-volume asymptotics at every nondegenerate face variance maximum: exact tangent/normal dichotomy

Private candidate Dec29 2026. Source Spodarev–Zaporozhets arXiv2612.26297v1 §8.2 lines791–792 explicitly describes mixed tangent u^{-1} and inward normal u^{-2} geometric scales for a variance maximum in relative interior of a face, but does not derive mean intrinsic volumes. Our independently audited interior Eq63 proof exact11257B /agent_notes/Spodarev-Zaporozhets-MinkowskiGaussianExcursions-InteriorVarianceMaximum-AllIntrinsicVolumes-ExactEllipsoidCoefficient-20261229.md resolves q=0; source Theorem3.1 solves p=0 corner. This gives complete all j mixed p,q case under same C² and nondegenerate (X,∇) hypotheses, with new phase change j=p, normal-cone hemisphere and tangent-volume factor. Direct source WRS0, own0, prior conventional exact no match (prior lane). Classical curvature/Steiner and Kac–Rice, source Lemmas4.3,5.1,5.2 and corner constants credited, no priority claim before dual audits. No degenerate variance maxima or fourth-order anisotropic tangent directions.

## 1. Theorem
F positive-sided orthotope in R^d; X centered Gaussian field on open neighborhood of F, a.s. C² paths, (X(t),∇X(t)) nondegenerate at every t∈F. Unique variance maximum σ0 at t0 in relative interior of p-dimensional face, q=d−p. Reflect/translate coordinates so locally t0=(0,0), tangent x∈R^p, inward normal y∈R_+^q. Assume b_i=−∂_{y_i}logσ(t0)>0 all q, and H=−σ_{xx}''(t0)/σ0 positive definite p×p. Conditions vacuous for empty dimension. Λ_T=Cov(∇_x X(t0)), Q_T=Λ_T/σ0²+H. E_T={v∈R^p:½v^T Q_T v≤1}, Δ_q(b)={z≥0:b·z≤1}, with 0-dimensional body singleton and empty determinant1. Put
 A_T=(2π)^{p/2}σ0^p/√det H (A_T=1 at p=0), Ψ(u)=barΦ(u/σ0).
Then as u→∞:
- For 0≤j<p,
 E V_j(A_u) ~ u^{-j} Ψ(u) · V_j(E_T) Γ(j/2+1) σ0^j √(det Q_T/det H).
- For p≤j≤d, put m=j−p,
 E V_j(A_u) ~ u^{-(2j−p)} Ψ(u) · A_T m! σ0^{2m} V_m(Δ_q(b)).
In particular j=p gives tangent volume A_T, identical to continuation of first formula at j=p. All V_j in their own dimensional ambient space when writing E_T or Δ_q. Source Steiner normalization. p=d recovers exact interior theorem; p=0 recovers source corner theorem (not new). Mixed p,q≥1 is new scope. For fixed u, integrability/positive reach as source Lemma5.1/5.2. No claim about limiting distributions, optimal relative errors, degenerate H, higher-order anisotropic variance loss, or general curved domain.

## 2. Stratification and scaled phase
Use source Lemma5.2 Eq33–39 and Kac–Rice as in independent interior proof. For j<d, flat term on j-face has factor 2^{j−d}, expected volume ∫_J barΦ(u/σ(t))dt; curved term on k-face J, k≥j+1, l=k−1−j, equals
 1/[(d−j)ω_{d−j}] ∫_J p_X(t)(u) E[Θ_J(g_full) ||g_I|| e_l(−P_g X_I'' P_g /||g_I||) | X(t)=u] dt,
with g_I face projected gradient in dimension k, g_full=∇X all d components, P_g on g_I⊥, Θ_J angular moment in cone generated by fixed outward normals and −g_full. Θ_J bounded as source; for l=0, Θ_J divided by denominator equals h_J(g_full) in Eq37. For full volume j=d simple Fubini. Absolute integrability at fixed u and exponentially negligible remote contributions follow exactly interior proof: conditional gradient covariance uniformly elliptic on every fixed coordinate projection, inverse moments order <k uniformly bounded even with arbitrary mean, Hessian conditional moments O((1+u)^l), bounded angular factors. Thus outside small product neighborhood of t0 (including all faces with closure not containing t0), variance gap yields exp negligible at every polynomial scale. Flat term similarly. No probability of remote excursions needed, signed curvature means absolute finite.

Faces whose closures contain t0 necessarily have all p tangent free coordinates and some subset I of the q normal coordinates free, absent normals fixed at0 after reflection; let a=|I|, dimension k=p+a. Locally rescale x=v/u, y_I=z/u², z≥0, remaining normals fixed0. Since tangent derivative of σ zero at maximum along face, tangent Hess H>0, normal first derivative −σ0 b, Taylor gives pointwise
 u²[S(t)−S(t0)]→[½v^T H v + b_I·z]/σ0², S=1/(2σ²).
Uniform lower bound S(x,y)−S0≥c(||x||²+Σ_i y_i) in sufficiently small product neighborhood: along y=0 use tangent Hess positive; then integrate normal derivatives S_{y_i}≥c>0 along coordinate paths inside product cube. Therefore both
 barΦ(u/σ(t))/Ψ(u) → e^{−[½v^THv+b_I·z]/σ0²},
 p_X(t)(u)/(u Ψ(u))→σ0^{-2} times same exponential
and uniformly dominated by C exp(−c(||v||²+Σ z)) using Mills and bounded σ. Jacobian dxdy_I=u^{-p−2a}.

## 3. Uniform magnitude and dominant strata when at least one normal coordinate free
When a≥1, conditional face gradient g_I/u Gaussian with mean vector (∇_I σ/σ)(t) whose norm is uniformly bounded below by c in local neighborhood (one normal derivative strictly negative), covariance C_I(t)/u² with eigenvalues in [c/u²,C/u²]. Thus for every s<k=p+a, E||g_I/u||^{-s}≤C_s uniformly: on ball of radius c/2 density ≤C u^k exp(−c'u²), integrate singular radial power; off ball inverse bounded. All positive moments of g_I/u bounded uniformly. Hessian X_I''/u conditional Gaussian has bounded mean and covariance O(u^-2), all moments uniform, no Hessian nondegeneracy needed. Consequently by Hölder, for l≥1,
 E[||g_I|| |e_l(−P X_I'' P/||g_I||)| | X=u] ≤ C u,
since after dividing both gradient and Hessian by u the singular exponent is l−1=k−2−j<k. For l=0 same from positive gradient moment. Hence every such curved face contributes in absolute mean O(u^{-p−2a+2} Ψ) after Kac–Rice (density ∼u Ψ, expected mark O(u)). This bound holds on whole local scaled region with uniform integrable Gaussian/exponential phase. Flat a≥0 face contributes O(u^{-p−2a} Ψ).

If j<p, all curved faces with a≥1 are O(u^{-p}Ψ)=o(u^{-j}Ψ), and no flat j-face whose closure contains t0 exists. Only a=0 tangent face contributes. If j≥p, flat eligible face has a=j−p=m, and curved eligible faces have a≥j+1−p=m+1≥1. Those with a>m+1 negligible by at least u^{-2}, so only l=0 pure boundary terms at a=m+1 matter. This also covers j=p (m=0) with flat tangent face plus one-normal curved faces. For j=d no curved faces.

## 4. j≥p: tangent volume times normal corner coefficient
Flat faces a=m, I⊂[q] size m. Scaling and dominated convergence give coefficient after u^{p+2m}/Ψ:
 2^{j−d} ∫_{R^p}e^{−v^THv/(2σ0²)}dv · ∫_{R_+^m}e^{−b_I·z/σ0²}dz
 = A_T σ0^{2m} 2^{m−q} ∏_{i∈I} b_i^{-1}.
Here A_T Gaussian integral, empty products valid. For j=d this flat expression with factor1 is direct full volume and no curved contribution.

Curved faces a=m+1, l=0, I⊂[q] size m+1. At each fixed v,z scaled local t, conditional FULL gradient g_full/u converges in probability/law to (0,−b) (mean ∇σ/σ→that, covariance O(u^-2)); its face projection limit has norm ||b_I||>0. The normalized angle h_J(g_full) from source Eq37 is homogeneous degree0 and continuous where projected gradient nonzero (source Remark5.1). At (0,−b) its cone lies entirely in normal R^q and is generated by −e_i for i∉I and +b/||b||, so angle equals γ_I(b) of the q-dimensional simplex Δ_q(b) from source Eq15/Lemma3.1. Sphere integration dimension d−j−1=q−m−1 and denominator (q−m)ω_{q−m} match exactly. Thus conditional E[h_J(g_full)||g_I||/u]→γ_I(b)||b_I|| by bounded angles and uniform positive moments. Kac–Rice density factor σ0^-2 and Jacobian as above give coefficient
 A_T σ0^{2m} γ_I(b)||b_I|| ∏_{i∈I}b_i^{-1}.
Sum flat and curved faces. Source Lemma3.1 in dimension q states bracket [2^{m−q}Σ_{|I|=m}∏1/b_i + Σ_{|I|=m+1}γ_I(b)||b_I||∏1/b_i] equals m!V_m(Δ_q(b)), including m=0 equals1 (Euler convex simplex); m=q curved absent. Thus exact theorem coefficient for all j≥p. No unexplained normal curvature term: higher-dimensional faces l≥1 rigorously negligible by §3.

## 5. j<p: hemisphere angular moment on tangent face
Only a=0 face (dimension p) matters. Its l=p−1−j≥0, face gradient g_T unscaled conditionally tends to G−Hv, G~N(0,Λ_T), Hess_T/u tends −Q_T (derivative covariance argument from interior theorem on restricted field y=0). FULL normal gradient g_N/u tends −b. Need angular factor Θ_J on this tangent face, since outer normals along q axes remain in ambient geometry.

Deterministic lemma: let g_T(u)→g≠0, g_N(u)/u→−b with each b_i>0. In normal cone span R^q⊕R n_t with n_t=−g_T/||g_T||, generated by −e_N and −g_full, represent vector ν=(w,s) with normal coordinate w∈R^q and tangent scalar s along n_t. Cone membership equivalent to s≥0 and w_i≤s(−g_{N,i})/||g_T|| for each normal i: coefficient of −g_full is s/||g_T||, residual in negative coordinate cone. For s>0 all inequalities eventually true as u→∞, for s<0 never true, equator s=0 has sphere measure0 for q≥1. Rotate tangent direction to fixed axis for integration; scalar product with source face unit normal \hat n=n_t is exactly s. Hence by dominated convergence on unit S^q, angular moment Θ_J tends
 θ_{q,l}=∫_{S^q,s>0} s^l dH^q=π^{q/2} Γ((l+1)/2)/Γ((l+q+1)/2).
For q=0 the single positive point gives θ=1 same formula. For q≥1 derive by standard sphere-coordinate Beta integral (slice density surface(S^{q−1})(1−s²)^{(q−2)/2} ds; q=1 exponent−1/2 integrable). Divide by denominator (d−j)ω_{d−j}=2π^{(l+q+1)/2}/Γ((l+q+1)/2), using l+1=p−j. Ratio exactly 1/[(p−j)ω_{p−j}]. This is the p-dimensional Steiner curvature coefficient. In particular l=0 (j=p−1) hemisphere solid angle yields same 1/2 as ordinary surface.

For conditional Gaussian sequences at fixed v, joint convergence of (g_T, g_N/u, X_T''/u) to (G−Hv,−b,−Q_T) follows from regression means/covariances; g_T limit nonzero a.s., positive definite Λ_T. The deterministic lemma therefore implies convergence in distribution of angular moment and normalized curvature mark, via Gaussian coupling or continuous mapping for varying functions. Uniform integrability for normalized mark K_l(g_T,X_T''/u) times bounded Θ follows as interior proof: inverse gradient exponents p−2−j<p with Hölder slightly higher power, Hessian scaled all moments uniform; l=0 grad mean O(||v||) and covariance bounded, l≥1 uniform conditional expectation bound. Together with Gaussian phase and Jacobian u^{-p}, curvature scaling u^l and density u Ψ, expected contribution equals u^{-j} Ψ times limit
 [1/((p−j)ω_{p−j} σ0²)] ∫_{R^p} e^{-v^THv/(2σ0²)} E[K_l(G−Hv,−Q_T)] dv.
This is exactly the independently cold-audited interior integral (★) in dimension p. The same deterministic quadratic coarea/Gaussian tilt evaluates it as V_j(E_T) Γ(j/2+1) σ0^j sqrt(det Q_T/det H). This proves all j<p without claiming intrinsic-volume convergence merely from anisotropic shape convergence.

## 6. Scope
All coefficients positive; exact equivalent obtained, signed curvature handled by absolute moment domination. Source corner p=0 and interior volume j=d credited; source partial local mixed scaling extended here by evaluating global mean curvature. General nondegenerate relative-interior face maxima, all d,p,j. No finite sample probability, field covariance C∞, unique random max, or nondegenerate Hessian distribution needed. No curved domains, degenerate Hess/H, tangential quartic valleys, growing levels plus domain scaling, or full distribution claims. Direct topic priority provisional and independent audits required.