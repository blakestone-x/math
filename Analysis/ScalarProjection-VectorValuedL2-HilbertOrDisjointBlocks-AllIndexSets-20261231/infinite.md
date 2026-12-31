# Arbitrary index sets: scalar projections on vector-valued ℓ₂

This is a stronger companion to freeze.md. It extends the finite scalar-idempotent theorem to every scalar orthogonal projection on ℓ₂(I) without any finite-rank, countability or smoothness restriction. Y is now assumed Banach to define the full amplification if it is contractive.

## Theorem

Let I be any set, K=R or C, Y a nonzero K-Banach space, and P a nonzero bounded scalar idempotent on ℓ₂(I;K). On finitely supported vectors x=(x_j)∈ℓ₂(I;Y), define (P_Y x)_i=Σ_j P_ij x_j (finite sum), with P_ij=(P e_j)_i. This belongs to ℓ₂(I;Y) by triangle and the square-summability of each column. The following are equivalent:

(i) P_Y is contractive on finitely supported vectors (and then extends uniquely as a norm-one projection on ℓ₂(I;Y));
(ii) P is orthogonal and either Y is Hilbert, or range P has an orthonormal basis of pairwise disjointly supported vectors;
(iii) P is orthogonal and either Y is Hilbert, or P is a direct sum over pairwise disjoint coordinate blocks of scalar rank-one orthogonal projections and zero on unused coordinates.

Nonzero P ensures norm exactly one, while the zero P has norm zero. For a fixed non-Hilbert Y, this is an exact classification of all scalar projections which remain contractions after tensoring with the identity. Orthogonality and sufficiency follow by the same scalar restriction, Pythagoras, and disjoint block Cauchy–Schwarz argument as freeze.md (now use absolute convergence of each sum by Cauchy–Schwarz). Extend by density. In the Hilbert case use orthogonal projection in the Hilbertian tensor product, or choose an orthonormal basis for Y and use Parseval. The extension is idempotent, since it acts on every finite-dimensional coefficient subspace as the usual coordinatewise scalar P and such vectors are dense. Norm≥1 by restricting to scalar vectors with a fixed unit Y coefficient and taking limits of finite supports.

It remains to prove the necessity of the block description when Y is non-Hilbert.

## 1. Column averaging identity

Write S=range P. As above P must already be orthogonal. Let E be a finite-dimensional K-linear subspace of Y. By restriction, P_E extends contractively to ℓ₂(I;E); choosing a basis of E and equivalence of finite-dimensional norms shows that the extension acts by applying P to each scalar coordinate and that its range is S⊗E (finite algebraic sums of r coefficient sequences, where r=dim_K E).

Use F=||·||²/2 on E and the same a.e. derivative J as freeze.md: in the complex case J(x) is the unique complex-linear functional with real part DF(x), in the real case it is DF(x). Set it zero on the nondifferentiability set. Then J(λx)=overline λ J(x), J(0)=0, and ||J(x)||≤C||x|| over the whole E in any fixed auxiliary Euclidean norm and dual norm. In particular, for a square-summable E-vector X, the sequence J(X_i) is square-summable.

If X∈range(P_E) and F differentiable at every X_i, the function Σ_i F(X_i+t V_i), for real t and V∈ker(P_E), is minimized at t=0. Differentiation under the sum is justified by
|F(X_i+tV_i)−F(X_i)|/|t| ≤ ||X_i|| ||V_i|| + |t| ||V_i||²/2;
the sum for |t|≤1 is finite by Cauchy–Schwarz. All relevant supports are countable, even when I is uncountable. In complex case the test with iV gives full complex vanishing too. Testing V_i=b_i h for b∈ker P and h∈E yields that (J(X_i)(h))_i belongs to conjugate S (S if real). Equivalently the orthogonal projection conjugate P fixes this sequence.

Fix i such that v=P e_i is nonzero. Then v_i=P_ii=||v||₂²>0 is real. Let u be arbitrary in S with u_i=0. For x,y∈E set X_j=v_j x+u_j y. This belongs to range(P_E). For every j in the countable union of the supports of v,u with at least one nonzero coefficient, the real-linear map (x,y)↦v_j x+u_j y from E² onto E is surjective, so the preimage of any Lebesgue-null set is null. Off the union F differentiable at zero. Hence for a.e. (x,y), all X_j are differentiability points.

At these pairs use the ith coordinate of conjugate P applied to (J(X_j)(h))_j. Since P is Hermitian, overline P_ij=P_ji=v_j. Thus J(v_i x)=Σ_j v_j J(v_j x+u_j y), an absolutely convergent E*-valued series by Cauchy–Schwarz; it holds as functional equality for all h. Terms with v_j=0 drop. Homogeneity gives
J(x) = Σ_{j:v_j≠0} w_j J(x+t_j y),    w_j=|v_j|²/v_i,   t_j=u_j/v_j.  (1)
Here w_j>0, Σw_j=1,
Σ w_j t_j = (Σ_j overline v_j u_j)/v_i = u_i/v_i=0,
Σ w_j |t_j|² ≤ ||u||₂²/v_i.
The mean identity follows from ⟨P e_i,u⟩=⟨e_i,P u⟩=u_i with inner product conjugate-linear in first argument. If some j with v_j≠0 has u_j≠0, the second moment M is strictly positive.

## 2. Any nondegenerate identity (1) forces a Hilbert coefficient space

Assume M>0. Let φ be any nonnegative C∞ compactly supported mollifier of total integral one in the real underlying E, and let G=J*φ. Then G is smooth, vector-valued with finite-dimensional target, and |G(x)|≤C_φ(1+|x|) in auxiliary Euclidean norms. By Fubini, (1) holds for a.e. x for almost every y. Convolve in x to obtain
G(x)=Σ_j w_j G(x+t_j y)    (2)
for all x and a.e. y. Indeed the series and convolution can be interchanged by the bound on J, since its terms after convolution are at most C(1+|x|+|t_j||y|), summable by the first moment. For fixed y the same bound on compact x-sets gives continuity; the equality extends from a.e. x to all x if needed. For fixed x the series is continuous in y by the same domination on compact y-sets, so (2) extends to every x,y. This includes all scaled y.

Fix x,y. Substitute ε y with real ε→0. Since the mean of t is zero, the first derivative term cancels:
Σ_j w_j DG(x)[t_j y]=DG(x)[(Σ_j w_j t_j)y]=0;
DG is real-linear. The second-order Taylor remainders divided by ε² are dominated by C_{x,y}|t_j|², uniformly for 0<|ε|≤1. To see this, if |ε t_j y|≤1, use the sup Hessian on the unit ball about x. If |ε t_j y|>1, the linear growth of G and the fixed derivative at x bound |G(x+ε t_j y)−G(x)−DG(x)[ε t_j y]| by C_x(1+|ε t_j y|)≤2C_x|ε t_j y|². Choose auxiliary Euclidean norm induced by an arbitrary Hermitian inner product in the complex case so that |t_j y|=|t_j||y|, and ordinary Euclidean in the real case. Finite second moment and dominated convergence imply
Σ_j w_j D²G(x)[t_j y,t_j y]=0.   (3)

For real K, (3) equals M D²G(x)[y,y]=0, hence Hessian identically zero by polarization. G is affine.

For complex K, apply (3) both to y and to iy. Write t=a+ib and expand with the real bilinear Hessian:
D²G[t y,t y]+D²G[t iy,t iy]
= |t|²(D²G[y,y]+D²G[iy,iy]).
Thus M>0 forces D²G[y,y]+D²G[iy,iy]=0 for every y. Summing over a complex orthonormal basis gives ΔG=0 on the underlying real Euclidean E. Each scalar component is an entire harmonic function of at most linear growth, so is affine. For example the interior second-derivative estimate from the harmonic Poisson mean-value formula gives |D²G(x)|≤C_d R^{−2} sup_{|z−x|≤R}|G(z)|≤C'_{d,φ}(1+|x|+R)/R²→0 as R→∞.

Use a standard approximate identity φ_ε. Every mollification is affine, and they converge to J in L¹ on bounded sets; affine functions form a finite-dimensional closed subspace of L¹ on any ball with nonempty interior. The limit J is therefore affine a.e. on each ball, and these local affine maps agree by overlap, giving one global affine map a.e. Homogeneity J(2x)=2J(x) shows its constant part zero (use the equality at a.e. x and 2x). The real derivative of F is then a.e. linear. Exactly as in freeze.md Section 4, the distributional mixed derivatives commute, so its bilinear matrix is symmetric and F agrees everywhere with its quadratic form (the continuous difference with zero weak derivative is constant, zero at origin). Thus E has inner-product norm.

The choice of E was arbitrary, and if u_j≠0 for any j with v_j≠0, M>0 is independent of E. Applying to E=span_K{x,y} for every pair in Y gives the parallelogram law and makes Y Hilbert. Consequently for non-Hilbert Y no such mixed pair can exist.

## 3. The disjoint rank-one blocks

Now suppose Y not Hilbert. For each i with v=P e_i≠0, every u∈S satisfying u_i=0 must vanish at every j∈supp(v) by Sections 1–2. For arbitrary s∈S, put u=s−(s_i/v_i)v; then u_i=0, so on supp(v)
s_j=(v_j/v_i)s_i.   (4)
In particular the coordinate functional s↦s_j is proportional to s↦s_i on S with nonzero coefficient. Orthogonal projection realizes these coordinate functionals by the representers P e_j and P e_i; equation (4) implies
P e_j=overline{(v_j/v_i)} P e_i
for all j∈supp(P e_i). Indeed ⟨P e_j,s⟩=s_j=(v_j/v_i)⟨P e_i,s⟩ and both representers lie in S. Thus their supports agree.

If two such supports meet at j, each representer is proportional to P e_j and to each other, so the supports coincide. Every support contains its defining i because P_ii>0. Hence the nonzero columns partition the used coordinates into pairwise disjoint nonempty blocks, each countable (support of a square-summable vector). On unused coordinates, P e_i=0 implies every s∈S has s_i=0. The normalized nonzero column chosen once per block yields a pairwise disjoint orthonormal system in S. Its closed span equals S by (4), since every s is a blockwise scalar multiple, and summing the blockwise squared norms is finite (at most countably many nonzero pieces). This proves (ii). Conversely the block-basis implies (iii), and both give contraction as already shown.

The theorem permits arbitrary discrete measure weights by an isometry multiplying the coordinate by the square root of its positive weight. It does not classify arbitrary nonatomic L² spaces or arbitrary operator-valued matrix entries. The finite MO question remains the motivating example, and the main result gives a complete classification beyond it.
