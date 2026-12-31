# All scalar projections on vector-valued Euclidean sums: exact contractivity classification

Source: MathOverflow question 243941, "Norm of projection onto functions of mean zero," asked 8 July 2016, https://mathoverflow.net/questions/243941/norm-of-projection-onto-functions-of-mean-zero (source lines 55–58, no posted answer). The question concerns Q=I−(1/n)11^T acting on ℓ₂^n(Y) for a Banach space Y, and asks when its norm is one. Left to Solve https://lefttosolve.com/p/mo-243941 currently marks it as open (no formal statement). We prove a stronger complete classification of every scalar projection. Historical searches under scalar/orthogonal/contractive projection, vector-valued l2, tensor extension, disjoint basis and Hilbert characterization gave neighboring classical results; e.g. Randrianantoanina, “Second derivatives of norms and contractive complementation in vector-valued spaces,” Studia Math. 179 (2007), DOI 10.4064/sm179-2-3, arXiv:math/0511044, concerns the full ranges of arbitrary contractive projections on ℓ_p(X) for p≠2 and additional smoothness and unconditionality assumptions. The scope here is scalar extensions, p=2, every nonzero real or complex normed space, no smoothness assumption.

## Theorem

Let K=R or C, Y a nonzero normed space over K, n≥1, and P a nonzero idempotent scalar n×n matrix. On Y^n equip the Euclidean sum norm (Σ||y_i||²)^{1/2}. Define P_Y=(P⊗I_Y), by (P_Yy)_i=Σ_j P_ij y_j. Then

||P_Y||=1 iff P is orthogonal for the standard Hermitian inner product on K^n and at least one of the following holds:
(1) Y's norm comes from an inner product;
(2) S=range P has a basis of vectors with pairwise disjoint supports in the coordinate index set.

The zero projection (and zero Y) instead has norm 0. In particular, for nonzero Banach Y the centering projection Q=I_n−(1/n)11^T has norm 0 for n=1, norm 1 for n=2, and for every n≥3 norm 1 exactly when Y is Hilbert. For nonorthogonal nonzero P, ||P_Y||>1 without regard to Y. In (2) range description is equivalent to a decomposition of the coordinate set into disjoint nonempty blocks B_j and a possible unused block B_0, such that P is a direct sum of rank-one orthogonal projections on the B_j and the zero projection on B_0 (after a simultaneous permutation of indices).

## 1. Orthogonality and sufficient conditions

For any y_0∈Y of norm 1 the scalar embedding a↦(a_i y_0) is isometric, invariant under P_Y; hence ||P_Y||≥||P||_2. A nonzero scalar idempotent P has norm ≥1. If it is contractive, for u∈S,v∈ker P one has ||u||₂≤||u+t v||₂ for all t∈K. Expand squared norms, varying real t and imaginary t in complex case, to obtain ⟨u,v⟩=0. The direct sum S⊕ker P=K^n then implies P is the orthogonal projection onto S. Conversely orthogonal P has norm one.

If Y has inner-product norm, the standard Hilbertian direct sum (pre-Hilbert suffices) makes P_Y selfadjoint and idempotent, giving contraction by Pythagoras.

If S has disjoint supports, normalize basis vectors v_j to scalar Euclidean length one, so they are orthonormal, and let B_j=supp v_j. Then on B_j, P_Y maps y to the vector with coordinates (v_j)_i w_j, where w_j=Σ_{i∈B_j} overline{(v_j)_i} y_i. All unused indices map to zero. By triangle followed by Cauchy–Schwarz,
Σ_{i∈B_j} ||(v_j)_i w_j||²=||w_j||²≤Σ_{i∈B_j}||y_i||².
Sum j to prove contraction. It is norm exactly one, since P_Y fixes v_1⊗y_0.

## 2. A basis of selected coordinate functionals

Let r=dim S≥1. The n coordinate functionals restricted to S span S*. Indeed, a vector annihilated by all is zero; therefore their rank is r. Select indices i_1,…,i_r for which these restrictions form a basis. The map from S to K^r taking these selected coordinates is an isomorphism. Define scalars a_{ij} by the identity x_i=Σ_{j=1}^r a_{ij} x_{i_j} for x∈S. The identified selected rows are the standard unit rows, and the columns a^j=(a_{ij}) are a basis of S. All elements of S⊗Y are exactly
x_i=Σ_j a_{ij} u_j,   u_j∈Y,
because the scalar basis reconstructs P_Y's range (finite tensor sums, no completion issue).

If each row has at most one nonzero coefficient, columns a^j have pairwise disjoint supports. In consequence if S has no disjoint-support basis, there is a row i_0 and distinct j,k with c=a_{i_0,j} and d=a_{i_0,k} nonzero. Conversely if S has a disjoint basis, each selected coordinate singles out a different block (the selected rows are independent) and all rows have at most one nonzero coefficient; this also shows the equivalent block description. The necessity proof only needs the former implication.

## 3. Differentiability and range preservation

Assume ||P_Y||=1 and fix row i_0,j,k as above. Let E⊂Y be any nonzero finite-dimensional K-linear subspace. P_E is contractive by restriction. Regard E as a real finite-dimensional vector space with a chosen Lebesgue measure on the underlying real space. The function F(x)=||x||²/2 is locally Lipschitz, hence differentiable at Lebesgue-almost every x by Rademacher. F is differentiable at zero with derivative zero. At differentiable x define J(x)=DF(x) for real K. For complex K define complex-linear J(x) through
J(x)(h)=DF(x)(h)−i DF(x)(ih);
its real part is DF(x)(h). This is complex linear because DF is real linear and J(x)(ih)=i J(x)(h). At nondifferentiability points set J=0 (measurable representative of the a.e. gradient); in particular J(0)=0. Since F(λx)=|λ|²F(x), differentiability is preserved under nonzero λ and
J(λx)=overline{λ} J(x)
for complex λ, and J(λx)=λJ(x) for real λ. This follows by differentiating F(λx+h)=|λ|²F(x+λ^{-1}h); in complex case uniqueness of complex-linear lift of the real derivative gives the displayed identity. The nondifferentiability set is scaling-invariant, so the extension by zero obeys it too. J is locally integrable because F is locally Lipschitz.

Let x∈range(P_E) such that F is differentiable at every x_i. For v∈ker P_E and real t, contraction gives
Σ_i F(x_i) ≤ Σ_i F(x_i+t v_i),
because P_E(x+tv)=x. Thus Σ_i Re J(x_i)(v_i)=0 (real K simply omit Re). In complex K use iv also to conclude Σ_i J(x_i)(v_i)=0 as a complex equality. For each h∈E and each b∈ker P⊂K^n take v_i=b_i h. Then the scalar coordinate vector (J(x_i)(h)) annihilates ker P for the bilinear pairing, so belongs to S in real K and to conjugate S in complex K (P is orthogonal). Consequently the coordinate identities of Section 2 yield, in E*,
J(x_i)=Σ_l overline{a_{il}} J(x_{i_l})
for every i, with the real bar trivial. This equation is valid at every such x, for all h, not just a.e. h.

## 4. One mixed row forces a quadratic norm

In Section 2 take u_j=y, u_k=z, and every other u_l=0. Every coordinate x_i is a linear combination a_{ij}y+a_{ik}z. If both coefficients vanish, x_i=0 and F differentiable there. Otherwise the map from E×E to E is surjective and real-linear, so the preimage of the nondifferentiability null set is null (linear coordinate change and Fubini). There are finitely many coordinates, hence for almost every (y,z) every x_i is differentiable. Applying Section 3 to mixed row i_0, with selected coordinates y,z and 0, yields
J(cy+dz)=overline c J(y)+overline d J(z).
Homogeneity gives after the invertible pair change (u,v)=(cy,dz)
J(u+v)=J(u)+J(v) for almost every (u,v)∈E×E.

For completeness, an a.e. additive locally integrable finite-dimensional map is almost everywhere equal to a continuous additive map: choose smooth compactly supported real φ of integral one and integrate the identity in v against φ(v). Fubini gives for almost every u
J(u)= G(u):=∫J(u+v)φ(v)dv−∫J(v)φ(v)dv.
The right side is smooth by convolution (local integrability suffices on compact translated supports). Replacing J by G in the a.e. additive identity maintains it almost everywhere: null sets in u, v and u+v have null preimages by surjective linear maps. Continuity of G gives G(u+v)=G(u)+G(v) for all pairs, hence G is real linear by rational homogeneity and continuity. In complex case we do NOT require G to be complex linear; J is conjugate homogeneous and the real derivative is Re G. Define real-bilinear B(u,h)=Re G(u)(h) (omit Re in real case).

Because F is locally Lipschitz, its distributional gradient agrees with a.e. real derivatives B(u,·). It follows that B is symmetric, by commuting distributional second derivatives: in real linear coordinates its matrix consists of constant second derivatives, and D_iD_j F=D_jD_i F. The quadratic q(u)=B(u,u)/2 has gradient B(u,·). F−q has all distributional first derivatives zero, hence is constant on E: e.g. mollify on balls, each smoothed difference constant there, and local uniform convergence from continuity then gives constant; overlapping balls cover E. As F(0)=q(0)=0, F=q everywhere. Therefore ||u||²=B(u,u), and B is positive definite. The real parallelogram identity follows for all u,v∈E; complex norm also comes from Hermitian inner product by complex polarization. Apply this to E=span_K{x,y} for arbitrary x,y∈Y, giving the parallelogram law on Y. Classical Jordan–von Neumann characterization implies the norm comes from a K-inner product. In Banach spaces completeness then makes Y Hilbert. No differentiability requirement on Y globally was used.

## 5. Source corollary, and hyperplane rigidity

For Q on n coordinates, range S={x:Σ x_i=0}, with basis e_i−e_n, 1≤i≤n−1, and selected coordinates x_1,…,x_{n−1}. The final row is all coefficients −1. When n≥3 it is mixed, so necessity holds; when n=2 rank one gives universal sufficiency. n=1 Q=0. More generally, the orthogonal projection onto the scalar hyperplane a^⊥, a≠0, acts contractively on every Y iff a has ≤2 nonzero coefficients: solve the scalar constraint for one index of nonzero a. For ≥3 nonzero coordinates the solved row is mixed, so contractivity on any nonzero Y iff it has an inner-product norm. Rank-zero hyperplane in n=1 gives zero projection as above.

This is a complete orthogonal-projection test of Hilbert structure: exactly those scalar projections whose coordinate row patterns do not admit a disjoint-support basis distinguish all non-Hilbert spaces from Hilbert spaces, using a two-dimensional K-linear subspace and a single mixed pair in the coordinate relation.
