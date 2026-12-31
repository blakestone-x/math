# Scalar projections on general sigma-finite L²: Hilbert or weighted conditional expectation

The finite and arbitrary-index discrete precursor is separately frozen; this extension does not assume an atomic measure space. Classical weighted conditional expectation representation of scalar norm-one Lp projections for p≠2 goes back to Douglas (1965) and Ando (1966). Dinculeanu–Rao, "Contractive projections and conditional expectations," J. Multivariate Anal. (1972), DOI 10.1016/0047-259X(72)90033-4, announces related vector-valued operators in its abstract; we could not inspect full text, so do not claim a first conditional-expectation representation. Standard Bochner conditional expectation contraction is classical. Our exact statement is a dichotomy for the amplification of a scalar L² idempotent with respect to any single non-Hilbert coefficient space, and the proof uses an affine-ridge Fourier separation argument.

## Theorem

Let (Ω,Σ,μ) be sigma-finite over the real or complex scalar field K, P a nonzero bounded scalar idempotent on L²(μ;K), and Y a nonzero K-Banach space. Define the algebraic amplification P_Y(Σ f_j y_j)=Σ(P f_j)y_j for finite sums with f_j∈L²(μ;K), y_j∈Y. It is well-defined: choose a basis in the finite-dimensional span of the y_j, so scalar coefficients of a zero vector function vanish almost everywhere. This domain is dense in Bochner L²(μ;Y).

P_Y is contractive iff P is orthogonal and at least one of the following holds:
(a) Y is Hilbert;
(b) there exist v∈L²(μ;K), v≠0, D={v≠0} (up to null sets), and a sigma-subalgebra A of the restricted sigma-algebra Σ|D, including the μ_v-null sets, where dμ_v=|v|²dμ on D, such that the scalar projection is
P f = 1_D v E_{μ_v}[ f/v | A ]
(the ratio is taken on D, value zero outside; normalize μ_v by its positive finite total if desired).
Equivalently range P = {1_D v t: t∈L²(D,A,μ_v;K)}.

If contractive on the algebraic domain, P_Y extends uniquely to a norm-one projection on Bochner L² by density. Condition (b) is independent of Y and gives amplification contractivity on *every* Banach space. Thus on any sigma-finite measure space a scalar projection that remains contractive for one non-Hilbert coefficient space remains contractive for all. This is not a statement about arbitrary Y-valued operator projections, nor about non-sigma-finite nonatomic spaces.

## 1. Orthogonality and sufficiency

Scalar restriction along fixed unit y0 shows norm(P)≤1. The same scalar range/kernel quadratic argument as in discrete freeze makes P orthogonal. Conversely for Hilbert Y, an orthogonal scalar projection amplifies contractively by expansion of a finite coefficient span in an orthonormal basis, then density.

For (b), multiplication by v gives an isometry from L²(μ_v;Y) onto the subspace supported on D in L²(μ;Y) (inverse f/v). Orthogonal projection onto the scalar range in (b) is exactly the displayed conditional expectation formula. For Bochner-valued functions use ordinary conditional expectation for simple vector functions and Jensen: if X=Σ 1_{A_j} y_j for disjoint sets partitioning D, then E[X|A]=Σ E[1_{A_j}|A] y_j, with coefficients nonnegative summing one. Norm squared is convex, yielding ∫||E[X|A]||²≤∫||X||². Extend by density in finite measure μ_v, giving a contraction on every Banach Y, and agrees with the algebraic amplification by linearity and continuity. The extension is idempotent by density of the algebraic domain, already stable under P_Y. Its norm is one since the scalar restriction sees the nonzero idempotent.

## 2. A full-support vector in the scalar range

Suppose P_Y contractive with non-Hilbert Y, and S=range P. We first choose v∈S whose essential support contains all supports of elements of S. Because μ is sigma-finite, choose a finite probability measure equivalent to μ (strictly positive integrable density, e.g. weighted densities on a disjoint finite-measure partition); denote it η. Take the supremum m of η-measures of finite unions of supports of elements of S. Choose a countable sequence (s_k) in S whose support union D has η(D)=m, by taking finite unions arbitrarily approaching the supremum and enumerating their constituent vectors. Indeed any finite subunion has measure≤m, so countable union has measure≤m by continuity from below. For any s∈S, η(D∪supp(s))≤m by the same argument, proving s vanishes outside D.

To get v∈S nonzero almost everywhere on D, choose c_k>0 with Σ c_k ||s_k||₂<∞, and independent real random coefficients ξ_k uniform on [0,1]. The nonnegative series Σ c_k |s_k| belongs to L² by Minkowski and Fatou, and is finite a.e. Thus v_ξ=Σ c_k ξ_k s_k is pointwise absolutely convergent a.e. and converges in L² to an element of closed S. At every point of D where the absolute series is finite, at least one s_k is nonzero. Conditioning on all coefficients except that ξ_k, the probability that v_ξ at this point is zero is zero (an affine nonconstant map from [0,1] into K has at most one root). Tonelli over the equivalent finite η yields a choice of ξ with v_ξ nonzero a.e. on D. Denote this v. Then D={v≠0} modulo μ-null sets. Nonzero P ensures v≠0. Complete measure spaces without loss, and set μ_v=|v|² μ restricted to D, a finite measure equivalent to μ|D.

Define T={s/v:s∈S}⊂L²(μ_v;K), a closed K-linear subspace containing 1. We will show T=L²(A,μ_v) for a sigma-subalgebra A.

## 3. Smooth nonquadratic homogeneous functional and derivative invariance

Because Y not Hilbert, there exists a finite-dimensional K-linear subspace E⊂Y on which F(x)=||x||_Y²/2 is nonquadratic (choose the span of a pair violating the parallelogram identity). Fix an auxiliary Euclidean inner product over K, and let G be the compact orthogonal group over R or unitary group over C on E. It acts transitively on the unit sphere. Choose smooth probability approximate identities ρ_ε on G supported near its identity (Haar measure). Define
F_ε(x)=∫_G F(g^{-1}x) ρ_ε(g) dg.
Each F_ε convex, continuous, positive away zero, homogeneous by F_ε(λx)=|λ|² F_ε(x), and comparable to auxiliary |x|². On the unit sphere F_ε is smooth: on the group the lift F(g x0) is continuous, its group convolution with a smooth density is smooth by transferring derivatives to the density, and it descends to a smooth function on G/Stab(x0), using local smooth sections of the sphere. More explicitly F_ε(kx0)=∫ F(h x0)ρ_ε(k h^{-1}) dh (change g=k h^{-1}); derivatives in k act on smooth ρ. Homogeneity makes F_ε smooth off zero; differentiability at zero with derivative zero follows from O(|x|²). Uniform approximation F_ε→F on the unit sphere follows by uniform continuity under near-identity rotations. Real quadratic forms on E restricted to the sphere form a finite-dimensional closed subspace of continuous functions; choose ε so F_ε is nonquadratic. Fix this smooth functional H=F_ε. Define J=DH real or its complex-linear lift as in discrete freeze; then J(λx)=overline λ J(x), continuous at zero with growth |J(x)|≤C|x|, smooth away zero, and non-affine (otherwise H quadratic by integrating its affine derivative and H(0)=DH(0)=0).

The contractive restriction P_E acts boundedly on L²(μ;E), by closure of its algebraic domain. Every E-valued L² function is a finite algebraic sum in a basis of E, with scalar coefficients in L²; P_E commutes with each linear g on E. Original contraction for the norm F thus implies
∫ H(P_E X) dμ ≤∫ H(X) dμ
for every X by applying the F inequality to g^{-1}X and integrating the nonnegative terms over G.

For X∈range P_E and V∈ker P_E, t↦∫H(X+tV) is minimized at zero. Differentiation under integral is legitimate since |J(x)|≤C|x| and the mean-value formula on segments bounds its difference quotient for |t|≤1 by C(|X||V|+|V|²), integrable by Cauchy–Schwarz. Hence ∫ Re J(X)(V)dμ=0; over C test also iV. For each h∈E and scalar b∈ker P, set V=b h; then J(X)(h)∈L²(μ;K) annihilates ker P for the bilinear pairing. As P is orthogonal, this means J(X)(h)∈conjugate S. Therefore
overline{J(X)(h)}∈S     (1)
over both fields (the bar trivial over R).

## 4. Nonaffine scalar ridge function and Fourier separation

Because J non-affine, its restriction to some K-affine line is not real affine. Indeed if it were real-affine on every such line, it would be real-affine along every real line, forcing the global midpoint identity and hence real-affinity by continuity. Choose x,y∈E with y≠0 such that z↦J(x+zy) on K is nonaffine. The vectors x,y must be K-linearly independent: if x=cy, homogeneity gives J(x+zy)=overline(c+z)J(y), affine. Hence |x+zy|≥c(1+|z|) for some c>0 (auxiliary Euclidean norm; positive minimum distance of the affine line from zero and triangle bound at infinity). Choose h∈E such that
g(z)=overline{J(x+zy)(h)},  z∈K,
is nonaffine as a real map (finite-dimensional separating functionals ensure some scalar component nonaffine). It is smooth on K=R or C viewed as R^d, d=1 or 2. Homogeneity under positive real scaling gives |D^m J(w)|≤C_m |w|^{1−m} off zero, hence
|g(z)|≤C(1+|z|),  |D^m g(z)|≤C_m(1+|z|)^{1−m} for every m≥1.   (2)
Choose an integer m>d+1. Some order-m partial derivative ℓ=∂^αg is not identically zero: otherwise all such derivatives vanish, forcing g to be a polynomial of degree at most m−1 (Taylor), and linear growth forces affinity. By (2), ℓ∈L¹(R^d) and is nonzero. Its Fourier transform is continuous and not identically zero by L¹ uniqueness; choose ξ0≠0 with hat ℓ(ξ0)≠0.

For any t∈T set s=vt∈S. For all a,b∈K, the E-valued vector function X=v(x+a y)+b s y lies in range P_E. By (1), overline{J(X)(h)}∈S; using homogeneous scaling by v and restricting to D,
overline{J(X)(h)}=v g(a+b t).
It vanishes outside D because X does. Therefore g(a+bt)∈T for every a,b.

Let q∈T^⊥ and define the finite signed/complex Borel measure ν on K as the pushforward under t of overline q dμ_v (bar trivial over R). It has finite total variation and finite first moment, since both q and t lie in L²(μ_v) and μ_v finite. Orthogonality gives
∫ g(a+bz) dν(z)=0     for all a,b∈K.    (3)
Differentiate m times in the real coordinates of a with the chosen multi-index α. All derivatives of orders≥1 are bounded by (2), so repeated differentiation is justified by dominated convergence against the finite measure; the original integral is finite by linear growth and the finite first moment. Thus
∫ ℓ(a+bz)dν(z)=0 for all a,b.
Fourier transforming in a is justified by Fubini since ∫∫|ℓ(a+bz)| da d|ν|(z)=||ℓ||₁||ν||<∞. With the convention hat f(ξ)=∫e^{-i a·ξ}f(a) da we obtain
hat ℓ(ξ)hat ν(-M_b^T ξ)=0,
where M_b is real multiplication by b on K. Set ξ=ξ0. As b ranges over K, the vector −M_b^T ξ0 ranges over all R^d (real scaling for d=1, scaled rotations for d=2). Therefore hat ν vanishes identically, and uniqueness of Fourier transforms of finite measures gives ν=0. (Uniqueness follows, for example, by Gaussian convolution and Fourier inversion, then approximate identity.)

It follows that for every bounded Borel ψ:K→K, ∫ ψ(t) overline q dμ_v=0. Since q∈T⊥ arbitrary, and ψ(t)∈L² by finite measure, closedness of T implies
ψ(t)∈T    for all t∈T and all bounded Borel ψ.   (4)

## 5. Identification with a sigma-algebra

Set A={B∈Σ|D:1_B∈T}, a class containing D and all μ_v-null sets. It is closed under complements since 1∈T. If B,C∈A, then 1_B+1_C∈T, so (4) applied to its indicator of value 2 yields 1_{B∩C}∈T. Thus A is an algebra of sets. A countable union is the L² limit of indicators of finite unions, since μ_v finite and continuity from below; closedness of T gives A a sigma-algebra. For each t∈T, all Borel inverse images under a representative of t belong to A by (4), so t is A-measurable modulo null sets. Conversely simple A-measurable functions belong to T, and are dense in L²(μ_v,A). Consequently T=L²(μ_v,A) and S=v T. Because P is orthogonal, its formula is precisely the weighted conditional expectation in the theorem. Together with sufficiency this proves the full dichotomy.

The sigma-finite restriction enters only in choosing a single full-support v. The arbitrary index-set discrete statement of the discrete paper has no countability restriction and its proof was separate. We do not claim a global full-support vector on arbitrary nonsigmafinite spaces.
