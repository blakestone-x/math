# Exact signed path domination for all uniform subdivisions of spherical branching trees, with PSD counterexamples

Dec22. Strengthens [unsubdivided classification](spherical-unsubdivided.md) to arbitrary equal edge subdivision lengths, including even lengths. The new ingredient is a positive-semidefinite symmetric operator realizing every arity inversion counterexample, using tridiagonal form control. A separate positive-semidefinite high-eigenvalue construction gives the exact path-length cutoff. This is a complete all-orders classification of this large family under the signed-kernel relation of BCNS arXiv:2305.16542v2 §8, not the unrestricted tree relation.

## Theorem

Let T_0 be a rooted spherically symmetric tree of height h≥1, root arity w positive even, odd internal arities d_1,…,d_(h−1)≥3 indexed bottom-up. Set p_j=d_j+1 for j<h and p_h=w. Form T_ℓ by replacing every edge of T_0 with an ℓ-edge path, ℓ any positive integer (same ℓ for all edges). Then for every integer m≥1, signed domination of P_m by T_ℓ (cross powers for every bounded symmetric real kernel) holds **if and only if**
* m≤2ℓ;
* p_(i+2)≥d_i+1 for i=1,…,h−2.

Moreover every negative case already has counterexamples where the signed kernel defines a positive-semidefinite integral operator; thus the same classification holds if the universal quantifier is restricted to bounded PSD symmetric kernels. PSD here is operator positivity, not entrywise nonnegativity.

For h=1 this is the equal-arm even spider theorem (necessity rank-one PSD); the proof below treats h≥2.

## 1. Sufficiency and operator-power formulation

A bounded symmetric kernel with self-adjoint integral operator A induces the compressed kernel of A^ℓ on a uniformly subdivided edge; repeated Fubini integration along each edge path is exactly operator composition. For sufficiency A need not be finite-step; its powers have bounded measurable kernels by repeated integration. Let B=A^ℓ. The tree density t(T_ℓ,U) equals t(T_0,V) where V is the symmetric kernel of B.

From the sufficient norm recurrence in /agent_notes/tree-signed-spherical-complete-1052.md, under the explicit arity condition, t(T_0,V)≥||Be||_2^{E_0}, E_0=e(T_0), e=1. Thus
t(T_ℓ,U)≥ M_(2ℓ)(A)^{E_0/2},
where M_s(A)=⟨e,A^s e⟩ for integer s. Even moment spectral monotonicity gives |M_m(A)|^{1/m}≤M_(2ℓ)(A)^{1/(2ℓ)} for m≤2ℓ. As E(T_ℓ)=ℓ E_0 even, the cross-power inequality follows.

For necessity we may construct finite-dimensional PSD operators B on a finite weighted probability space and then choose A=B^(1/ℓ) by finite spectral theorem; A is symmetric PSD and corresponds to a bounded step kernel (matrix conjugation with square-root probabilities). Its path density is the fractional positive spectral moment ⟨e,B^(m/ℓ)e⟩.

## 2. Exact inversion counterexamples with B PSD

Suppose some i∈{1,…,h−2} has p_(i+2)<p_i=d_i+1. Put β=1/p_(i+2)−1/p_i>0. We adapt the previously audited disjoint-support interpolation, adding adjacent overlaps to enforce positivity of the operator's form.

### Template regions and moments

For every index j=1,…,h give function f_j its unique private region D_j of fixed small positive mass. Also give shared regions E_j between indices j,j+2 (j=1,…,h−2), and H_j between indices j,j+1 (j=1,…,h−1). All these regions disjoint, plus unused blank atom. Choose small fixed masses, except the specified rare regions below with mass R^{-1}; blank mass fills total to one, positive for large R. On D1 set f1=1, on D2 set f2=κ>0 (tiny constant chosen later), on other private regions split ±1 equally. Only first two functions have nonzero means μ1, μ2>0.

For any shared region between j and k>j (k=j+1 or j+2), use four equal atoms with pairs of values
(t A,B),(A,−t^{1/d_k}B),(−t A,−B),(−A,t^{1/d_k}B),
where t=2 and d_h=3 fictitious for final output-only index. Means of both functions on region zero. The reverse moment E f_j f_k^{d_k}=0, forward moment E f_j^{d_j} f_k=(mass/2)A^{d_j}B(t^{d_j}−t^{1/d_k}) positive. Denote the distance-two forward moments γ_j and adjacent forward moments σ_j. Every function zero outside its private and shared regions.

Distance-two E_i is rare of mass R^{-1}, with A=ε R^{1/p_i}, B=ε R^{1/p_(i+2)}, where ε>0 small constant. Then γ_i=c_i ε^{d_i+1} R^β. All other distance-two regions are fixed small mass and fixed amplitudes ε, giving γ_j small fixed positive (order ε^{d_j+1}). For adjacent H_j at j=i or i+1 with 1/p_(j+1)>1/p_j, use rare mass R^{-1} and A=R^{1/p_j}, B=R^{1/p_(j+1)}. Then σ_j has growth exponent β_j=1/p_(j+1)−1/p_j>0. Otherwise all adjacent regions fixed with amplitudes one; σ_j fixed positive. Thus σ_iσ_(i+1) has growth exponent
max{0,1/p_(i+1)−1/p_i}+max{0,1/p_(i+2)−1/p_(i+1)}≥β.
Because each rare mass cancels its own p-power of amplitude, every η_j=E |f_j|^{p_j} remains bounded above by a uniform constant (depending on the fixed tree, not small ε,κ≤1). Also bounded below by positive constants from private supports (κ fixed after chosen). All σ_j bounded below by positive constants independent ε,κ and R large. All noninverted γ_j can be made arbitrarily small by ε. Ratio γ_i/(σ_iσ_(i+1)) can likewise be made arbitrarily small uniformly for large R, even when growth exponents tie, by ε factor.

### Scale recurrence and symmetry

Set s1=1, s2=η1/μ2, and s_(j+2)=η_(j+1)s_(j+1)^{d_(j+1)+1}/(γ_j s_j^{d_j}). Let u_j=s_j f_j. Prescribe L on subspace of inputs v0=e, v_j=u_j^{d_j} (1≤j<h) by L v0=u1 and L v_j=u_(j+1). They are independent via unique private support and blank atom e.

The form Q_ab=⟨v_a,L v_b⟩ is symmetric and tridiagonal:
- diagonal Q_00=μ1;
- diagonal Q_jj=σ_j s_j^{d_j}s_(j+1) for 1≤j<h;
- adjacent Q_01=η1 (s2μ2=η1);
- adjacent Q_(j,j+1)=η_(j+1)s_(j+1)^{d_(j+1)+1}, equal to γ_j s_j^{d_j}s_(j+2) by scaling;
- all other off-diagonals zero.

To check the last assertion, e vs input v_j, j≥2, gives mean u_(j+1)=0 and reverse moment ⟨u1,u_j^{d_j}⟩=0 for j=2,3 (adjacent/distance-two reverse) or disjoint supports j>3. For distinct inputs i,j≥1, the left inner product ⟨u_i^{d_i},u_(j+1)⟩ nonzero only when supports identical or at distance one/two. Gap |i−j|=1 gives identical/forward distance-two, as listed. Gap 2 gives reverse-adjacent on one side, disjoint on other. Gap3 gives reverse-distance-two on one side, disjoint on other. Larger gaps both disjoint. Thus the form exactly tridiagonal.

### Positive definiteness by normalized adjacent ratios

Let D_j=Q_jj>0. The squared normalized off-diagonal entries are exactly
Q_01²/(D0 D1)=η1 μ2/(μ1 σ1),
and for j≥1,
Q_(j,j+1)²/(D_j D_(j+1))=η_(j+1) γ_j/(σ_j σ_(j+1)).
The latter cancellation is the scale recurrence: D_j D_(j+1)=σ_jσ_(j+1)(η_(j+1)/γ_j)s_(j+1)^{2(d_(j+1)+1)}.

Choose ε sufficiently small so every latter ratio ≤1/9 for all sufficiently large R, using uniform η upper bounds and the proved σ product growth at the inversion. Choose κ (hence μ2) sufficiently small to make first ratio ≤1/9. These choices are compatible: η upper bounds uniform for ε,κ≤1, σ from independent adjacent regions, μ1 fixed; scaling s2 changes no ratio except the explicit μ2. Normalize Q by congruence with diagonal D_j^{-1/2}. The resulting symmetric tridiagonal matrix has all diagonal entries1 and adjacent entries of magnitude≤1/3, so is strictly positive definite (each row off-diagonal sum≤2/3). Thus the compression B_V=P_V L on the input span is positive definite (Q is its form in an independent basis).

Let C=P_(V⊥) L. Extend to full finite Hilbert space by the block matrix
B=[[B_V,C*],[C,C B_V^{-1} C*]].
It extends L, is self-adjoint PSD by Schur complement (factorization [I; C B_V^{-1}] B_V [I, B_V^{-1}C*]), and is finite on the finite probability space. Conjugate to weighted step kernel as usual; B likewise permits a PSD real ℓth root A.

### Root collapse and fractional moments

Before inverted recurrence s1,…,s_(i+1) bounded above and below independently of R (all γ fixed except γ_i, η bounded positive; κ fixed). Then s_(i+2)=R^{-β} times bounded positive factor. Subsequent log scaling exponents obey a_(j+1)−d_j a_j=a_j−d_(j−1)a_(j−1)=β>0, hence root s_h→0. Tree density under B is ||u_h||_w^w=s_h^w η_h→0.

But B PSD, M1(B)=⟨e,u1⟩=μ1>0 fixed, M2(B)=||u1||² bounded above (p1≥2). For any s∈(0,2], positive spectral moment M_s uniformly bounded below: s≥1 by Jensen; 0<s<1 by interpolation M1≤M_s^{1/(2−s)} M2^{(1−s)/(2−s)}. Therefore under A=B^(1/ℓ), every target path with 1≤m≤2ℓ has density M_(m/ℓ)(B) uniformly positive; signed comparison fails for large R. This proves necessity of every arity condition for all ℓ, with PSD witnesses.

## 3. Exact cutoff m>2ℓ, even with PSD kernels and no arity assumption

Now assume only internal odd arities≥3 and h≥2 (the construction in fact permits any arities≥2, even if tree density sign issues elsewhere). We construct PSD B_R with bounded fixed spherical messages, but spectral atom at R of weight R^{-2} at e.

Choose a fixed positive diagonal multiplication operator D by distinct λ_c>0 on a finite probability space with equal atom weights and sufficiently many atoms. Let e_j be the number of compressed edges in one rooted branch message, e_1=1,e_(j+1)=1+d_j e_j. The messages for D are f_j=λ^{e_j}, inputs v_j=f_j^{d_j}=λ^{d_j e_j}, outputs f_(j+1)=λ^{1+d_j e_j}. All exponent functions in
e=λ^0, f1=λ^1, v_1,f2,v_2,f3,…,v_(h−1),f_h
have distinct exponents, since d_j≥3 and strictly ordered branch-edge recurrence. They are linearly independent for enough distinct positive λ_c by generalized Vandermonde (or choose generic distinct values: distinct power monomials as functions are linearly independent, so their evaluation vectors can be made independent inductively; one extra atom gives nonempty orthogonal complement).

Scale all λ_c by a large fixed factor. For each R large choose a unit vector g_R with
⟨g_R,e⟩=1/R, ⟨g_R,f1⟩=1, ⟨g_R,v_j⟩=⟨g_R,f_(j+1)⟩=0 (1≤j<h).
Such vector exists: after scaling λ by K, the f1 inner constraint becomes 1/K in the unscaled system, the other prescribed moments remain zero, and e constraint 1/R. Minimal-norm solution depends linearly on the prescribed inner products, so choose K large, then R large, making its norm less than 1/2. Add a fixed orthogonal null vector scaled to complete norm one; choose sign consistently. Thus g_R converges to a unit vector g∞, and all required constraints exact.

Let P be orthogonal projection onto g_R^⊥. The compression D'=P D|_(g_R⊥) is positive definite with min eigenvalue at least min λ_c>0. Let v0=e−g_R/R. D' v0=f1−g_R − R^{-1} P D g_R, whereas D' v_j=f_(j+1) exactly for j≥1. We want correct only v0 by q=R^{-1} P D g_R. The linear correction mapping v0→q, v_j→0 is symmetric on its input subspace, because ⟨q,v_j⟩=R^{-1}⟨g_R,D v_j⟩=R^{-1}⟨g_R,f_(j+1)⟩=0. Inputs v0,v_j independent and their Gram matrices uniformly nonsingular for R large: they converge to e,v_j (all independent, orthogonal g∞), and projection already leaves v_j unchanged. Thus the correction on its input span has operator norm O(1/R), and can be extended symmetrically on g_R⊥ by the block construction with zero lower right corner, retaining norm O(1/R). Call corrected operator B_0. For sufficiently large R it is PSD because D' has a fixed positive minimum eigenvalue margin. Its operator norm uniformly bounded.

Define B=R g_R⊗g_R + B_0 (orthogonal direct sum). PSD, and B e=R·(1/R)g_R+B_0v0=f1 exactly; B v_j=f_(j+1) exactly. Hence spherical rooted messages and tree density of T_0 fixed at their original diagonal-D values, independent of R. But spectral weight at eigenvalue R is |⟨g_R,e⟩|²=R^{-2}. Under PSD root A=B^(1/ℓ), the path moment of order m is at least R^{m/ℓ−2}→∞ for m>2ℓ. Thus signed domination fails. This proof does not rely on arity comparisons and supplies counterexamples for both odd and even subdivision lengths. For h=1 use the simpler equal-arm spider rank-one construction from the audited classification.

## Conclusion, scope, references

The sufficient direction, PSD inversion obstruction, and PSD high-eigen cutoff give the exact theorem for all uniform subdivisions of spherical odd-internal-arity≥3 trees, even root. The same classification is valid for universal quantification over all signed real kernels or only PSD operators. No claim of entrywise nonnegative witnesses (indeed these interpolation kernels may contain negative entries). Nonuniform subdivision lengths, unary branching within the compressed skeleton, and nonspherical trees remain open.

BCNS arXiv:2305.16542v2 §8, their signed-kernel question, is the primary problem context; positive graphs Cor19 and earlier signed spider, spherical unsplit proofs credited. Standard Schur complement, spectral moment interpolation, Vandermonde independence, and finite Hilbert-space compression/extension are mathematical tools, not claimed novel separately. Targeted literature search Dec22 found no exact classification of uniformly subdivided spherical trees under signed/PSD path domination. External peer review and broader literature gate remain appropriate. Independent internal cold audit passed, including normalized tridiagonal Q ratios and PSD eigenvalue correction.