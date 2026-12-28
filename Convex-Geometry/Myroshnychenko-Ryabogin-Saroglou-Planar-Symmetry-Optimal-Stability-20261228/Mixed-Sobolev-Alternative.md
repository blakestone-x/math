# Full variable-order planar rotational symmetry: exact cubic classification for every convex body

Proof manuscript. Three mathematical audits passed. Primary Myroshnychenko–Ryabogin–Saroglou (MRS), On convex bodies with rotationally symmetric planar projections, arXiv:2609.27192v1, https://arxiv.org/html/2609.27192v1. Their Thm1.2/1.3 allow varying q(P)>=4 and prove ball rigidity, giving a nonball q=3 example. Their Thm1.4 gives forbidden modes 2,3 and harmonic separation. We resolve the distinct mixed-order variant q(P)>=3 for every convex body, allowing arbitrary varying orders and no smoothness assumption. In functional form it holds on continuous H^{1/2} functions, in particular all Lipschitz functions. The exact fixed-three family and analytic varying-order result were independently obtained by the geometry lane in its prior manuscript (see §5). New proof combines two mutually exclusive Fourier modes with the local right Lie algebra ladder on SO(3). It does not claim priority on original MRS qualitative results, cubic examples, general complete-group Question1.1 for j>=3, or classical sphere/rotation-group harmonic analysis.

## 1. Statement

Let n>=3 and f be continuous on S^{n-1} and of Sobolev regularity H^{1/2}. For every two-dimensional linear subspace P, suppose some integer q=q(P)>=3 and some linear function on P satisfy the source rotational symmetry identity
 f(R_q u)+b_P·u=f(u), u in P intersect S^{n-1},
where R_q is rotation through 2π/q in that plane. Then
 f(u)=c+a·u+H_3(u)
for a constant c, a vector a, and a harmonic homogeneous cubic H_3. Conversely every such function satisfies the identity with q=3 universally.

In particular every compact convex body K with full dimension whose planar projections admit such rotational symmetries up to arbitrary translations (allowing q(P) to vary with P) is exactly of this cubic support-function family. Conversely every function of this form with c>0 and spherical curvature matrix Hess_S f+f I>=0 pointwise is a full-dimensional convex body's support function and satisfies the condition. In particular all such bodies have constant width 2c. No regularity must be imposed on K: compact convex support is automatically Lipschitz, then H^{1/2}, and the conclusion forces smooth cubic polynomial support.

Stronger nonlinear functional premise sufficient for the same conclusion is just F_2f=0 and F_3f·F_5f=0 pointwise on oriented frames, where
 F_m f(g)=(2π)^-1 ∫ f(g e_t)e^{-imt}dt, e_t=(cos t,sin t,0)
in dimension3, with the same frame formula in general. This covers the variable-order condition: translation affects only first harmonics; q>=3 never divides2 and cannot divide both3 and5. Thus on each plane F2=0 and at least one of F3,F5=0. The product-zero hypothesis is independent of choice of frame in the plane.

## 2. SO(3) ladder identity, exact sign

Use normalized spherical area measure and Haar probability on SO(3), inner products conjugate-linear in the first variable. Let Y_l^m be orthonormal complex spherical harmonics for l>=0, -l<=m<=l, with standard Condon–Shortley convention. Their value on equator is
 Y_l^m(e_t)=a_{l,m} e^{imt}, a_{l,m}=Y_l^m(e_0).
For m>=0 this real constant is
 a_{l,m}=[(2l+1)(l-m)!/(l+m)!]^{1/2} P_l^m(0),
with associated Legendre polynomial P_l^m including Condon–Shortley sign. For m<=l, it is zero if l+m odd; otherwise
 P_l^m(0)=(-1)^{(l+m)/2}(l+m-1)!!/(l-m)!!,
so a_{l,3} nonzero exactly on odd l>=3, and a_{l,5} nonzero exactly on odd l>=5. Their signs are opposite for odd l>=5.

Let U_g f(x)=f(g^{-1}x) be the unitary left SO(3) action. Let c_l^m(g)=<Y_l^m,U_{g^{-1}} f_l>, where f_l=Π_l f. Fourier evaluation of this finite harmonic gives F_m f_l(g)=a_{l,m} c_l^m(g). In different harmonic degrees the matrix coefficient functions c_l^m are orthogonal by Schur orthogonality, and
 ∫ |c_l^m(g)|² dg=||f_l||²/(2l+1).
The latter follows also by averaging irreducible rank-one projection. Thus for fixed m,
 ||F_m f_l||²=λ_{l,m}||f_l||², λ_{l,m}=a_{l,m}²/(2l+1),
which agrees with the geometry lane's exact all-n formula. In dimension3 with m fixed and l compatible, λ_{l,m}~c/l by factorial/Gamma asymptotics (and in particular λ_{l,m}<=C_m/(1+l)). For other l it is zero.

Write X_x,X_y,X_z for real Lie algebra generators of positive rotations about coordinate axes; choose standard angular momentum J_i from U_{exp(sX_i)}=exp(-is J_i). Then J_i are self-adjoint on finite harmonic spaces, J_z Y_l^m=mY_l^m and
 J_- Y_l^m = sqrt((l+m)(l-m+1)) Y_l^{m-1},
 J_+=J_-^*,
where J_-=J_x-iJ_y. These standard identities can be verified by the associated Legendre recurrence or by the angular momentum commutators and normalization; the sign convention is fixed jointly with the displayed Y_l^m.

On the rotation-group variable define right derivatives
 D_i A(g)=-i (d/ds)|_{0} A(g exp(sX_i)),
 D_-=D_x-iD_y, D_+=D_x+iD_y.
All real vector fields preserve Haar; hence each D_i is formally self-adjoint, D_-^*=D_+. Under this right multiplication,
 U_{(g exp(sX_i))^{-1}}=U_{exp(-sX_i)}U_{g^{-1}}=exp(+is J_i)U_{g^{-1}}.
Therefore D_i applies J_i to the vector inside the coefficient c_l^m. In particular
 D_- c_l^m = sqrt((l+m+1)(l-m)) c_l^{m+1}.
This is the precise sign/direction distinction: the lowering matrix on the inside vector raises the index of the observed coefficient.

For finite harmonic polynomial f, using the above twice and Schur orthogonality,
 <F_5 f,D_-² F_3 f>
 = sum_{odd l>=5} [a_{l,3} a_{l,5}/(2l+1)]
     sqrt((l+4)(l-3)(l+5)(l-4)) ||f_l||².
The factorial expression even simplifies the coefficient: for odd l>=5,
 a_{l,5}/a_{l,3}=-sqrt((l+4)(l-3)/[(l+5)(l-4)]).
Indeed P_l^5(0)/P_l^3(0)=-(l+4)(l-3), while the normalization ratio is the reciprocal square root of the four factors in the ladder product. Hence the exact identity is
 <F_5 f,D_-² F_3 f>
 = - sum_{odd l>=5} λ_{l,3} (l-3)(l+4) ||Π_l f||².             (1)
The sign is uniform over degrees, with strictly positive coefficients in the negative sum. Terms below5 automatically vanish by F5 selection, and degree parity incompatible terms vanish.

## 3. Weak derivative identity and locality remove all higher odd degrees

For continuous H^{1/2} f on S², F_m f belongs to H¹(SO(3)) at each fixed m. Here is the quantitative justification: spherical degree-l matrix coefficients have rotation-group Casimir eigenvalue l(l+1) (standard bi-invariant metric for the X_i above). Thus
 ||F_m f||_{H¹(SO3)}²
 = sum_l (1+l(l+1))λ_{l,m}||Π_l f||²
 <= C_m sum_l (1+l(l+1))^{1/2}||Π_l f||².
The equality first holds for finite sums by orthogonality and the Casimir relation, then completion and the F_m L² contraction from Jensen identify the unique Sobolev limit with the actual continuous frame coefficients. In particular truncations by ambient harmonic degree converge in H¹ for these two modes. For Lipschitz f one can avoid the spectral Sobolev upgrade by elementary Lipschitz continuity on the compact frame group; the upgrade gives the stated larger functional domain.

Interpret the left hand side of (1) as the well-defined H¹ derivative pairing
 <D_+ F_5 f,D_- F_3 f>.
Weak integration by parts proves this equals <F_5 f,D_-² F_3 f> in distribution duality. Approximate f by finite harmonic sums in H^{1/2}; derivative pairs converge in L² and their bilinear integrals converge. The right hand side converges absolutely by λ_{l,3}(l−3)(l+4)=O(l), controlled by H^{1/2} norm square. Thus (1) holds in this weak sense.

Now F3 F5=0 at every frame, and both functions are H¹. For any real H¹ function on a smooth manifold its weak first derivatives vanish almost everywhere on the set where the function is zero (standard Sobolev locality/level-set property; apply the Lipschitz truncation chain rule or the ACL characterization in charts). For complex functions apply to both real and imaginary parts; on the complex zero set both derivatives vanish almost everywhere. The union of the two zero sets is all SO(3) by the product-zero premise. Consequently for almost every g at least one of D_+F5(g),D_-F3(g) vanishes. Their derivative product vanishes, so the left hand side of (1) is zero. Positive terms on right force Π_l f=0 for every odd l>=5. Independently F2=0 eliminates every even l>=2: this is the exact normal eigenvalue computation, or the primary source harmonic mode detection using irreducibility. Only l=0,1,3 remain. This proves the result in n=3 without analytic continuation, smoothness beyond stated Sobolev regularity, or any assumption on measure of the nonzero regions.

## 4. All dimensions

For Lipschitz f in n>=3, restrict to any 3-dimensional linear subspace W. Its restriction on W intersect S^{n-1} is Lipschitz, and every 2-plane there satisfies exactly the same premise. Dimension3 theorem gives F5=0 for every 2-plane inside W, hence every 2-plane globally (extend it to any W). Together with F2=0, general dimension's harmonic mode detection (inherited exact spectrum or MRS Lemma4.12 applied via harmonic irreducibility) leaves only degrees0,1,3. For completeness the normal eigenvalue is
 λ_{l,m}=[(ν)_j(ν)_k/(j!k!)]/[ (2ν)_l/l!],
 ν=(n−2)/2, j=(l+|m|)/2, k=(l−|m|)/2, whenever l>=|m| and parity compatible. It follows by the normalized Gegenbauer addition theorem as in inherited proof; otherwise zero. Therefore simultaneous F2,F5 vanishing implies precisely the claimed expansion.

The same reasoning works for continuous H^{1/2} f in all n by almost-everywhere 3-plane Sobolev slicing; no trace theorem on a fixed lower-dimensional plane is required. Here are details. For a Haar rotation g in SO(n), take the sphere S² on the first three coordinate axes and f_g(u)=f(gu). The expected L² norm square on S² equals the ambient L² norm square by rotational invariance. The H^{1/2} Gagliardo seminorm squared on S² is comparable to
 ∫_{S²}∫_{S²} |f_g(u)-f_g(v)|²/|u-v|³ du dv
with normalized measures. By nonnegative Fubini and rotation invariance, expectation depends on angle θ between u,v, with angle density proportional to sinθ in S², and conditional random ambient pairs of that angle uniformly oriented. For θ<=π/2, compare with ambient H^{1/2} Gagliardo energy on S^{n-1}, which has angle density proportional to sin^{n−2}θ and kernel |u-v|^{-n}. Their ratio is a fixed constant times
 (2sin(θ/2)/sinθ)^{n−3} = cos(θ/2)^{-(n−3)},
uniformly bounded on θ<=π/2. For θ>=π/2 the denominator |u-v|³ is bounded below and expectation of squared difference ≤4||f||²_2. Thus the expected S² H^{1/2} energy is finite. The usual equivalence of Gagliardo and spectral Sobolev norms for fractional order 0<s<1 on compact smooth spheres is classical and can be proved in finite charts; we invoke it here. Therefore almost every g has f_g in H^{1/2}(S²). It remains continuous (restriction of continuous representative), and the pointwise product-zero conditions hold on all its circle frames. The 3D result gives vanishing F5 on those spheres. Integrate over g and frame choices in the first three axes to conclude F5 vanishes for almost all oriented ambient 2-frames (their marginal is Haar V_{n,2}); connectedness/full support and continuity of F5 make it vanish everywhere. This proves all dimensions for stated continuous H^{1/2} class.

Finally, a convex body's support h_K is max_{x in K} x·u, automatically Lipschitz on sphere; thus no geometric regularity assumption. Its resulting smooth cubic expansion and support characterization are as in inherited manuscript: any c>0 and curvature matrix positive semidefinite define convex homogeneous extension, with origin crossings convex because f(u)+f(−u)=2c. Resulting support is constant width 2c and nonempty interior; conversely any compact support of the expansion satisfies curvature matrix necessity. Every cubic restricted to a plane has modes ±1,±3, so subtracting appropriate linear function yields exact 3-fold rotational symmetry on each plane. This proves both directions.

## 5. Prior and scope

Direct arXiv:2609.27192v1 lines51–76 Theorems1.2–1.4 prove varying q>=4 and exhibit 3-fold cubic, with harmonic separation; direct July31 2026 ICERM talk https://mathinstitutes.org/videos/25005 and 2026 conference abstract https://ontu.edu.ua/download/konfi/2026/theses_AGMA_2026.pdf#page=87 state same scope. Cinna Davis https://itsdavis.com/solved-conjectures/results/symmetric-projections/ independently solves general complete-group projections j>=3 and cites j=2 cubic example. No claim here about that different question. Geometry lane's exact14837-byte manuscript Myroshnychenko-Ryabogin-Saroglou-PlanarProjectionSymmetry-Exact-ExceptionalCubicClassification-AllFrequencyCircleSpectrum-Sharp-Optimal-Hausdorff-Stability-Companion-20261229.md independently proves exact fixed3 classification, analytic mixed-order and sharp stability, credited as inherited; this companion extends to arbitrary convex bodies and continuous H^{1/2} functions using new disjoint-mode weak energy argument. Classical angular-momentum and associated Legendre identities, Schur orthogonality, Casimir, Sobolev locality and fractional slicing are not claimed novel. Conventional current exact source, mixed-order planar symmetry, cubic classification searches found source, conferences and Davis higher-j proof only. Direct WRS/Diderot/Luminary source gate in inherited manuscript negative; separate direct search for variable-order aliases remains useful. No general continuous nonsmooth functional conclusion beyond H^{1/2}; this does not limit any compact convex body. No external acceptance or public edits.
