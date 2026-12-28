# Singular radial AKNS: discontinuity of any local inverse at the zero spectrum itself

Internally audited mathematical theorem; two independent cold mathematical audits passed. Source Gobin–Grébert–Helffer–Nicoleau, *Inverse Spectral Analysis of Singular Radial AKNS Operators*, arXiv:2603.21961v1 https://arxiv.org/html/2603.21961v1, Theorem 1.2 and Remark 7.3. This strengthens the exact10164B closed-range and exact11024B uniform inverse-instability manuscripts to a pointwise stability obstruction at zero. It does not prove actual nonlinear nonuniqueness.

## Statement

For every nonempty finite family F of nonnegative integer angular momenta having one parity, use precisely the source zero-angle boundary conditions and renormalized ℓ² eigenvalue sequences. Write S_F for their combined spectral map on real L²(0,1)^2. In every ball about zero, there exists a sequence of smooth real potentials V_j with

liminf ||V_j||₂>0,       ||S_F(V_j)−S_F(0)||→0.

The potentials may be chosen compactly supported in (0,1), although their supports need not stay inside one fixed smaller subinterval. Consequently if S_F is injective on a neighborhood of zero, its inverse is not continuous at S_F(0) in the stated Hilbert norms. No claim of pointwise instability under stronger target norms, additional norming information, or for an infinite angular family.

## 1. Exact classical regular norming-change family

Write J=[[0,−1],[1,0]], σ1=[[0,1],[1,0]], σ3=diag(1,−1). Regular comparison operators have no angular κ/x term, and boundary lines e1,e1 when F is even, e2,e1 when F is odd. Let ε=0 or π/2 accordingly. Take a sequence λ_j=jπ+ε of free eigenvalues increasing to infinity, with free eigenfunction

φ_j(x)=(cos(λ_j x−ε),−sin(λ_j x−ε))ᵀ.

Its pointwise Euclidean norm and L² norm both equal one. Fix small c>0 and b(x)=c/(1+cx), so b'=-b². Define a symmetric tracezero potential matrix

V_j(x)=b(x)[J,φ_j(x)φ_j(x)ᵀ].

The commutator with skew J is symmetric and tracezero. If θ=λ_j x−ε, its entries are [[b sin2θ,b cos2θ],[b cos2θ,−b sin2θ]], so in the source convention V=pσ1−qσ3 its pair is (p,q)=(b cos2θ,−b sin2θ). Thus ||(p,q)||₂=||b||₂ is a positive constant, the pair is uniformly bounded, and both components converge weakly to zero by Riemann–Lebesgue.

For completeness the rank-one norming-constant deformation is exactly isospectral. Given any solution y of Jy'=λy with the left comparison boundary line, let I(x)=∫₀ˣ φ_jᵀy, and define Y=y−bφ_j I. The Lagrange identity gives (φ_jᵀ J y)'=(λ−λ_j)φ_jᵀ y; its left endpoint value vanishes because both vectors lie in the same line. Thus (λ−λ_j)I=φ_jᵀJy. Since Jφ_j'=λ_jφ_j, direct differentiation gives

JY'−λY=−b'[Jφ_j]I−b[J,φ_jφ_jᵀ]y.

Also [J,φ_jφ_jᵀ]φ_j=Jφ_j, using unit norm and φ_jᵀJφ_j=0. Hence JY'+V_jY=λY because b'=-b². At x=0 the transformed solution equals the original, and at x=1 the second component is unchanged since φ_{j,2}(1)=0. Therefore the exact characteristic function, with the same initial boundary normalization, is unchanged for every λ. All regular eigenvalues exactly equal the free ones. This is the classical rank-one norming-constant/double-commutation mechanism, not a claimed new isospectral construction. It is included explicitly to fix signs and ensure no new spectral roots. See Serier arXiv:math/0601495v1 https://arxiv.org/pdf/math/0601495 for radial AKNS isospectral and spectral-coordinate theory; also Albeverio–Hryniv–Mykytyuk, *Reconstruction of radial Dirac operators* (2007), https://webdoc.sub.gwdg.de/ebook/serien/e/sfb611/293.pdf for double commutation in this operator family.

## 2. Uniform regular-to-singular comparison with both components

We give the needed extension of exact11024B to q≠0 and both signs of eigenvalue.

Let W=(p,q) be supported in [a,1−a], fixed 0<a<1/2, with |p|+|q|≤B. For λ real with |λ| large, the singular regular phase of a nonzero real solution Z=A(cosθ,−sinθ) obeys

θκ'=λ+(p−κ/x)sin2θκ+q cos2θκ.

This follows by taking the tangential component of Z'=−λJZ−(p−κ/x)σ3Z−qσ1Z. The comparison regular phase ξ solves the same equation without −κ/x, with ξ(0)=−κπ/2; this is the appropriate left boundary line, since κ is integer.

At x=a the singular solution is free. For λ>0, its phase has the lift θκ(a)=λa−κπ/2+O(1/|λ|) by fixed-order Bessel asymptotics (source Eq2.4, standard DLMF §§10.17,10.21). For λ<0, free σ3 symmetry (source Eq1.10) reverses the phase, giving phase λa+κπ/2+O(1/|λ|); subtracting κπ, an integral multiple of π, makes the same projective lift θκ(a)=λa−κπ/2+O(1/|λ|). This is valid because only boundary lines matter and phase equations are π-periodic in θ. For κ=0 the free formula is exact.

On [a,1], φ=θκ−λx has uniformly bounded derivative in absolute value by B+κ/a. Integrate (κ/x)e^{2iφ(x)} against e^{2iλx} by parts. Its amplitude and total variation are uniformly bounded, so every initial integral of (κ/x)sin2θκ is O_{κ,a,B}(1/|λ|). The p,q terms are collectively Lipschitz in angle with constant ≤2B. Gronwall thus gives sup |θκ−ξ|≤C/|λ|.

The comparison phase at x=1 has ∂λ ξ(1,λ)≥e^{-2B}, by solving the variational scalar equation u'=1+[2p cos2ξ−2q sin2ξ]u, u(0)=0. Also |ξ(1,λ)−(λ−κπ/2)|≤B. Each phase root ξ(1,μ)=kπ is therefore unique for each integer k and indexes a regular eigenvalue. Along homotopy tW, t∈[0,1], each high singular eigenvalue λκ,n(tW) remains within B of its free value by the original source Feynman–Hellmann formula or bounded self-adjoint perturbation. In particular its energy sign is unchanged for large |n|. The continuous phase lift at each sign is fixed at x=a, where W vanishes. Consequently θκ(1,λκ,n(tW)) equals the same integer multiple of π throughout the homotopy. For each such n, denote this integer by k(κ,n), fixed by the free root. It equals n for large positive n and n−κ for large negative n under the phase convention just used, but the explicit value is unnecessary. We obtain

|λκ,n(W)−μκ,k(κ,n)(W)|≤C_{κ,a,B}/|n|                     (1)

for all sufficiently large |n|, uniformly over W. This uses the source free asymptotic λκ,n(0)=sgn(n)(π(|n|+κ/2)+O(1/|n|)). The same bound at W=0 compares free eigenvalues. The regular μ for different κ of fixed parity correspond to identical operators, merely reindexed by the initial phase lift differing by an integer multiple of π.

We also need fixed-level convergence for truncated oscillatory pairs. For any fixed compact real λ interval, the regular free solution at a can be normalized continuously, nonzero as a vector for every λ, including zero. For κ>0 this follows from the regular Bessel solution divided by λ^κ near λ=0, with limiting first component a^κ times a nonzero constant, and for κ=0 directly. Both components cannot vanish at the same nonzero λ by uniqueness of the free first-order ODE. Thus a continuous phase lift exists on the interval. The free phase on [a,1] is uniformly Lipschitz in x. For oscillatory W_j with each component a fixed smooth amplitude times cos2θ_j or sin2θ_j, compare the two phase equations by subtracting; against the free phase, the primitives of all W_j terms are O(1/j), uniformly in x and compact λ, by integration by parts. Gronwall shows free-phase convergence uniform also along tW_j, 0≤t≤1. Bracket each fixed free eigenvalue by a sufficiently small interval whose endpoints are nonspectral. For large j these endpoints remain nonspectral along the full homotopy. Branch continuity prevents exit and proves

λκ,n(W_j)→λκ,n(0)       for each fixed n∈Z.                 (2)

No assumption q=0 or exact particle-hole symmetry is needed in this argument.

## 3. Interior truncation and diagonal passage

For a∈(0,1/4), choose a smooth cutoff χ_a, equal one on [2a,1−2a], zero outside (a,1−a), with 0≤χ_a≤1. Put W_{j,a}=χ_a V_j. For fixed a, (2) applies to W_{j,a}; the pointwise amplitude bound B is independent of j,a. Moreover ||W_{j,a}−V_j||₂≤2 c sqrt(a).

The regular spectral map into ℓ² is locally real analytic by Serier math/0601495v1 Theorem 3.3, which includes the full renormalized eigenvalue and normalization constant sequences for κ=0 and any right angle β. The mixed left e2/right e1 model is unitarily conjugate by a fixed coordinate rotation (J commutes with rotations) to left e1/right e2, a regular κ=0 right-angle π/2 model. The tracezero symmetric potential pair transforms orthogonally, so exactly the same local analytic property applies. Choose c small enough that all V_j and W_{j,a} lie in one ball near zero on which the regular sequence-map derivative is bounded; continuity at zero guarantees such a ball, independently of j,a. Thus for either parity's regular model, since V_j is exactly isospectral to zero,

||S_reg(W_{j,a})−S_reg(0)||_{ℓ²}≤C c sqrt(a).              (3)

The two normalizations, exact free center and leading asymptotic center, differ only by a fixed sequence; differences coincide.

Fix a and N beyond the high-energy threshold of (1). On the upper and lower tails |n|>N, subtract (1) for W_{j,a} and zero. The k labels are injective on each tail and the two tail ranges are disjoint for large N. Thus Minkowski gives

||(λκ,n(W_{j,a})−λκ,n(0))_{|n|>N}||_{ℓ²}
 ≤ ||S_reg(W_{j,a})−S_reg(0)||_{ℓ²}+C_{κ,a,B} N^{-1/2}.

By (2), the finitely many remaining coordinates tend to zero as j→∞ for fixed a,N. Apply (3), let first j→∞ and then N→∞. For the finite family F by direct-sum norm,

limsup_j ||S_F(W_{j,a})−S_F(0)||≤C_F c sqrt(a),

where C_F is independent of a. The high-energy comparison constant itself may diverge with a→0; our ordered limits fully avoid that issue.

Finally let a_m↓0 and choose j_m increasing sufficiently fast that the last spectral difference for W_{j_m,a_m} is at most 2C_F c sqrt(a_m)+1/m. Their potential norms satisfy

||W_{j_m,a_m}||₂≥||b||₂−2c sqrt(a_m)→||b||₂>0.

And ||W_{j_m,a_m}||₂≤||b||₂, made smaller than any prescribed radius by selecting c>0 small. This proves the claimed pointwise inverse-continuity obstruction at zero.

## Scope and prior

Mandatory credits are classical rank-one regular Dirac norming changes, Serier sequence-map analytic theorem, standard Bessel asymptotics, and the primary source's exact radial operator and its established (0,2) derivative injectivity. Its Remark 7.3 recognizes missing parity frequencies but does not state this nonlinear failure of stability at the free spectrum. Independent direct priority lane reports WRS exact2603.21961 and AKNS both zero; indexed Diderot/Hexagon/LTS no exact hit; newer author MIT bag paper arXiv2611.41163v1 concerns different boundary conditions and pair (0,1). Conventional source-ID/same-parity searches similarly no exact negative result; Direct conventional exact nonlinear/same-parity inverse instability checks found no matching result; current direct registry gate remained clear. Historical priority provisional. No claim first general inverse-spectral ill-posedness or first isospectral deformation. No inference of nonlinear nonuniqueness, nor physical validation, nor a result in any stronger spectral-observation norm.
