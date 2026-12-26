# Stationary sections of simplicial and ellipsoidal cones: exact dual-inclusion converse and sharp aperture/multiplicity thresholds

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 29436e68bc2af1fea51af482772dc6b4bef699cea77afe4018d18276e714d53e. Priority remains provisional; no external peer review or complete Lean formal verification claimed. The open problem of arbitrary pointed cones is not claimed solved.

## 1. Exact source and scope

W. W. Wetterling, Philon's line generalized: An optimization problem from geometry, JOTA 90 (1996), 517–521, DOI 10.1007/BF02189793, direct author institution PDF https://ris.utwente.nl/ws/files/6634249/art_10.1007_BF02189793.pdf. Result3.1 gives the stationary centroid condition and §4 explicitly asks number and type of stationary sections; the planar classification and narrow simplicial three-section example are credited. O. Mushkarov and N. Nikolov, On a geometric extremum problem for convex cones, arXiv:2502.19381v2, https://arxiv.org/pdf/2502.19381v2, physical p1 asks for description of the set S of points with stationary sections and characterization of those sections. Proposition2(i) proves K*⊂K sufficient for S=interior in simplicial hyperangles, Proposition2(ii) gives an acute ray boundary witness, Proposition4 the two-dimensional classification, Proposition6 the orthant unique stationary section. These are prior. We establish necessity of their sufficient condition in every simplicial cone, unique stationary section for this entire class, and exact all-target section equations and two sharp geometry thresholds in every ellipsoidal cone in dimension n≥3. The current sources do not assert these exact generalizations. Direct conventional searches of source ID/title, ellipsoidal/Philon/stationary sections, and indexed aiXiv/WRS queries gave original source and Wetterling prior but no equivalent thresholds; specialist coverage incomplete. Exact GitHub source ID 2502.19381 returned zero matches before development; check again at freeze. No external priority or acceptance.

## 2. Common notation and elementary calculus

Let K⊂R^n pointed, closed, with nonempty interior. Positive dual K*={b: b·x≥0 all x∈K}, K+=interior K*. For b∈K+, H(b)={x:b·x=1} gives compact nonempty section; V(b) is its Euclidean (n−1)-volume. For a given point a, stationarity under b·a=1 is equivalent to
    a=−∇log V(b)/(n−1)
      =(n G(b)−b/||b||²)/(n−1),
where G is section centroid. This is Wetterling's Result3.1 and Euler homogeneity V(tb)=t^{1−n}V(b). Define S all such points as b varies. Interior K points always admit a minimizer (source prior; for our explicit formulas compact normalization and blowup suffice). No claim for nonadmissible H.

## 3. Theorem A (all simplicial hyperangles)

Suppose K=E R_+^n with E invertible real matrix (ray columns e_i). Set M=(EᵀE)^−1 positive definite; coordinate x=Eᵀb∈(0,∞)^n. Then the following are equivalent:
(i) S=int K; (ii) S⊂K; (iii) K*⊂K; (iv) all off-diagonal entries M_ij are nonnegative.
If these hold, EVERY a∈int K admits exactly one stationary admissible hyperplane, its global minimum. If they fail, S contains genuinely exterior points, not just boundary points.

Proof. K*=E^−ᵀ R_+^n. Its expression in the original ray basis is E^−1 E^−ᵀ=M, so (iii) iff (iv). H(b)∩K is the simplex with vertices e_i/x_i, centroid G=n^−1Σe_i/x_i. Write H0=b/||b||² in this section's affine barycentric coordinates h_i. Since b=E^−ᵀx and ||b||²=xᵀMx, direct calculation gives h_i=x_i(Mx)_i/(xᵀMx). Hence the barycentric coordinates of its stationary point are (1−h_i)/(n−1). If M offdiag nonnegative, h_i<1 because xᵀMx−x_i(Mx)_i=Σ_{j≠i} x_j(Mx)_j>0 by positive diagonal. Thus S⊂int K; reverse inclusion prior (or minimization below). If some M_ij<0, choose y=x_{−i}>0 with Σ_{j≠i}M_ij y_j<0 by making coordinate j sufficiently dominant. Then
    xᵀMx−x_i(Mx)_i = yᵀ M_{−i,−i}y + x_i Σ_{j≠i}M_ij y_j <0
for x_i large. Consequently h_i>1, stationary point has negative i-th ray coefficient, lies outside K. It is admissible since b positive dual and b·a=1 automatic. This proves equivalence, including all equality signs in Gram condition.

For uniqueness, write a=Eα with α_i>0. Section volume from n-volume of pyramid conv(0,e_i/x_i) equals
    V = |det E|/(n−1)! × sqrt(xᵀMx)/Π x_i .
Constraint α·x=1. Parameterize x_i=e^{z_i}/Σα_j e^{z_j}; z free modulo common additive constant. Log V, ignoring constant, equals
    (1/2)log Σ_{ij} M_ij exp(z_i+z_j) −Σ z_i
          +(n−1)log Σ_i α_i exp z_i .
The first term is convex log-sum-exp over nonzero nonnegative coefficients; diagonal positive ensures nonempty. The last term is strictly convex on quotient by constants: its Hessian is positive multiple of variance of direction coordinates under strictly positive softmax weights, zero only for constant direction. Thus total strictly convex modulo constants. The chart with z_n=0 is a diffeomorphism onto positive normalization simplex, so constrained stationary points exactly critical points in chart and at most one. Existence from compact closed simplex α·x=1, x≥0; x norm bounded away from zero, M positive definite keeps numerator positive, and denominator→0 approaching boundary, so V→∞ there. This gives unique global minimizer. No claim uniqueness for the entire complementary class.

## 4. Theorem B (all ellipsoidal cones, n≥3)

Orthogonal coordinates put every proper full-dimensional pointed quadratic cone with convex ellipsoidal cross-sections in the form
    K={ (x0,x'): x0≥sqrt(Σ_{j=1}^{n−1} x_j²/q_j) }, q_j>0.
Here q_j are squared tangent aperture parameters in principal directions. Set q_min=min_j q_j. Define
    qc=(n−1−sqrt[n(n−2)])²,
    B=(2n−1)(n−2)/n, qu=(sqrt(1+B)−sqrt B)² .
Both are strictly between zero and one, qc<qu.

For any target a=(a0,a'), the following is the COMPLETE scalar classification of all stationary sections:
* a0≤0: none;
* a0>0 and a'=0: unique b=(1/a0,0);
* a0>0 and a'≠0: let w_j=a_j²/(q_j a0²), R∈(0,1), and
    F_q(R)=q(q+R)(n−R)² /[(1−R)(nq+R)²].
  Each distinct real root of Σ_j w_j F_qj(R)=1 in (0,1) gives exactly one stationary section. Recover u_j=−(n−R)/(nq_j+R) × (a_j/a0) and b=(1,u)/(a0+Σu_j a_j). The denominator is positive. There are finitely many roots; this equation becomes a nonzero polynomial after clearing positive denominators. Thus this class includes arbitrary targets outside K, all boundary cases and all interior targets; no claim every stationary section is a minimum.

Sharp geometric consequences:
(I) S=int K iff q_min>qc. At q_min=qc, S is int K together with precisely the nonzero boundary rays whose transverse components lie in the qc eigenspace. When q_min<qc, S has truly exterior points.
(II) Every interior point has exactly one stationary section iff q_min≥qu. In that case it is the global minimum. If q_min<qu, there exists an interior target with at least three distinct stationary sections. This is sharp even for rotationally symmetric cones.
Combining: qc<q_min<qu yields S=int K yet some interior point has multiple stationary sections. Even K* not⊂K (true when q_min<1) can have both S=int K and uniqueness, contrasting simplicial classification. The exact n=2 classification is source prior and is not asserted here.

### Section volume and stationary equation

Positive dual interior is b0>0 and D=b0²−Σ q_j b_j²>0. Direct Laplace integral I(b)=∫_K e^{-b·x}dx satisfies V(b)=||b|| I(b)/(n−1)! by coarea along b·x=s: section scales s^{n−1}. Under x_j=√q_j z_j, I becomes constant × Lorentz cone transform. To verify explicitly, rotate transverse z so transformed b' along first transverse axis, then use Lorentz boost with velocity v=|transformed b'|/b0<1 (choose sign to cancel linear coefficient). The 2×2 transformation [[γ,−γv],[-γv,γ]] has determinant one, preserves z0²−|z'|² and positive time-directed cone, and maps linear form b0 z0+|transformed b'| z1 to sqrt(D) z0. Other coordinates unchanged. Scaling gives I(b)=c_q D^−n/2, c_q>0 fixed. Thus
    V(b)=c'_q ||b|| D^−n/2 .
Let R=D/||b||²∈(0,1]. Log differentiation gives
    (n−1)a0 = b0 (n−R)/D,
    (n−1)a_j = −b_j (n q_j+R)/D .
Hence a0>0, and axial a has b'=0 so normalization b0=1/a0. Otherwise R<1, u_j=b_j/b0 satisfy displayed ratio and R=(1−Σq_j u_j²)/(1+Σu_j²). Rearranging latter gives root equation. Conversely root implies Σ(q_j+R)u_j²=1−R, so D direction positive. From ratio a_j/a0=−(nq_j+R)u_j/(n−R),
    (a0+Σu_j a_j)/a0
      =1−Σ(nq_j+R)u_j²/(n−R)
      =(n−1)R(1+Σu_j²)/(n−R)>0.
Normalize b accordingly. Its gradient-defined stationary point has same component ratios as a, positive first coordinate, and dot b=1 by Euler identity; hence it equals a exactly. Distinct roots give distinct b since R recovered from direction. Root equation nonzero rational function because tends +∞ as R↑1 for nonzero a'; polynomial degree finite after clearing (1−R)Π(nq_j+R)^2. No spurious zero denominator on (0,1). For a∈int K normalized feasible closure compact and excludes zero; formula V blowup at D=0 ensures existence of minimizer.

### Aperture threshold qc and complete radial S

F_q extends continuously to R=0 with F_q(0)=1 and tends +∞ at R→1. Exact factorization
    [(1−R)(nq+R)²](F_q(R)−1)
      = R(q+1)[ n(n−2)q + (q−1)R+R² ].
For q≥1 the bracket is positive on (0,1). For q<1 its minimum over [0,1] is n(n−2)q−(1−q)²/4 at R=(1−q)/2∈(0,1). This is positive, zero, or negative according as q>qc, q=qc, q<qc; solving quadratic gives qc above. At equality F_q≥1 with sole interior equality R=(1−qc)/2. Exterior targets have Σ w_j>1, boundary equals1, interior <1. Interior always obtain a root by continuity (Σw F(0)<1, divergent at1); axial handled separately. If all q_j>qc, every nonzero weighted sum strictly greater than Σw for R>0, excluding boundary/exterior. If q_min=qc, equality Σw F=1 with Σw≥1 requires boundary and all nonzero w supported at q_j=qc, and common interior equality root exists. If q_min<qc, choose a along the corresponding principal transverse axis and R where F_q<1; scale w=1/F_q>1 produces exterior stationary target. In fact along any fixed nonzero normalized transverse direction write w_j=ρ² d_j with d≥0, Σd=1. Let m_d=inf_{0<R<1}Σd_j F_qj(R)∈(0,1]. Then radial directions in S are exactly 0≤ρ<1/sqrt(m_d), plus endpoint iff the infimum is attained in (0,1). This follows from continuity and divergence at 1; positivity of m_d from compactness and limit1 at0. Thus S is completely described for each cone, including mixed directions, not just the threshold.

### Multiplicity threshold qu

Differentiating positive F_q, the sign of F_q'(R) equals sign of
    (q+1)[ n(n−2)q + n(q−1)R +(2n−1)R² ] .
For completeness multiply logarithmic derivative 1/(q+R)−2/(n−R)−2/(nq+R)+1/(1−R) by common positive denominator (q+R)(n−R)(nq+R)(1−R); expand to this quadratic. If q≥1 it is positive; if q<1 its unique minimum over [0,1] is n(n−2)q− n²(1−q)²/[4(2n−1)] at R=n(1−q)/[2(2n−1)]∈(0,1). Therefore F strictly increasing for q≥qu, with at most isolated derivative zero at q=qu. For any nonzero transverse direction, positive weighted sum strictly increasing if q_min≥qu; intermediate value gives unique interior stationary point. The unique stationary point equals minimizer by existence.

If q_min<qu, take corresponding eigenaxis q=q_min. Quadratic derivative positive at R=0 (n≥3 and q>0), negative near minimum interior, positive at R=1 (direct evaluation n(n−2)q+n(q−1)+(2n−1)>0). Thus two distinct roots of derivative in (0,1), giving local maximum F_max>1 and subsequent strictly smaller local minimum F_min. Choose real level L with max(1,F_min)<L<F_max; then there are three distinct intersections with F(R)=L, one in each monotonic interval, since F(0)=1 and F(1−)=∞. Choose a0=1 and a_j=√(q/L) on that eigenaxis, remaining zero. Then target interior because Σw=1/L<1, root equation exactly F=L. This yields three distinct admissible stationary hyperplanes. No unsupported classification of their Morse types. The threshold qu is strictly larger than qc because B=(2n−1)(n−2)/n<n(n−2) for n≥3; map b↦(√(1+b)−√b)^2 strictly decreasing. Both <1 by positive b.

## 5. Limitations and significance

The simplicial result closes necessity of the primary source's sufficient condition for S=interior and proves uniqueness throughout that exact class. The ellipsoidal result completely parameterizes stationary sections for every target and supplies sharp thresholds for no exterior/boundary stationary points and for uniform interior uniqueness. This addresses precise parts of Wetterling's 1996 and Mushkarov–Nikolov's 2025 questions in two full geometric classes, not arbitrary cones or all Morse types; no novelty for the stationary centroid identity, cone Laplace transform mechanism, planar or orthant classification, nor prior narrow-cone multiplicity examples. Two independent cold mathematical audits passed. Material prior: Seeger and Torki, Ellipsoidal Cones, Journal of Convex Analysis 27(2) (2020), 583–622, DOI 10.68381/jca27031, §3.4/§4 Eq. 15 gives the ellipsoidal normal form and §5.2 Proposition 5.6 Eq. 49 gives the exact section-volume formula used here. These are not new. Mushkarov–Nikolov is now published in Results in Mathematics 81, 122 (2026), DOI 10.1007/s00025-026-02698-1. The proposed distinct contribution is the stationary root classification and sharp thresholds, with provisional novelty.
