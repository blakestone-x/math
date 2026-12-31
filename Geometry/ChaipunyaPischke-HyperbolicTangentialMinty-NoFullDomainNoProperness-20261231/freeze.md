# Hyperbolic tangential Minty theorem without full domain or properness

## 1. Exact scope and source

Chaipunya, *On an open question about the equivalence of monotone maximality and surjectivity condition in CAT(0) spaces*, arXiv:2610.25080v1, Question 1 and Section 4.3 (Eq. 4.1, Lemma 4.9, Thm 4.10 and Example 4.12), asks whether maximal tangential monotonicity implies full resolvents. Its affirmative result assumes properness, flat metric tangent cones with convex half-spaces, and the full-domain assumption. Example 4.12 includes closed convex subsets of finite-dimensional real hyperbolic space, not necessarily manifolds. Pischke arXiv:2609.16439v3 (3 Dec 2026), Remark 4.1 and Question 4.2, explicitly asks whether full domain can be omitted, even on Hadamard manifolds. The existing portfolio counterexample on H²×R and a tripod×R disproves omission generally, but not on a real hyperbolic space. We establish the full positive theorem on every closed geodesically convex subset of any real hyperbolic Hilbert space, even nonseparable, without assuming properness or full domain.

Let E be an arbitrary real Hilbert space, H(E) the unit future hyperboloid in R×E with Lorentz form [ (s,u),(t,w) ]=−st+⟨u,w⟩. Thus H={Y:[Y,Y]=−1,Y_0>0}; d(Y,Z)=arcosh(−[Y,Z]). On tangent Y^⊥ the Lorentz form is a positive-definite Hilbert inner product. H is the real hyperbolic Hilbert space (every finite collection of points lies in a totally geodesic finite-dimensional real hyperbolic subspace, giving in particular CAT(0) triangle comparison). A curvature scale other than −1 is obtained by constant metric homothety.

Fix a nonempty metrically closed geodesically convex subset X⊂H. At y∈X the metric tangent cone T_yX embeds isometrically in the Hilbert tangent space Y^⊥: a positive multiple of each logarithm is the corresponding Riemannian tangent direction, and its inner products are given by the hyperbolic law of cosines or the differential hyperboloid expression. Completing the metric cone of geodesic germs identifies it with the closure of their tangent vectors in Y^⊥. In particular log_y x lies in T_yX for every x,y∈X, and tangential pairings are Lorentz pairings for all such vectors, including completion directions. No actual geodesic extension beyond X is used.

A field A has graph contained in the union of the T_yX over y∈X; its graph may have empty fibers. Monotonicity means
    [v,log_y z]+[w,log_z y]≤0 for all (y,v),(z,w) in the graph.
Maximality means inclusion maximal among such monotone graphs on X.
For x∈X and λ>0, J_A^λ(x)={z∈X:λ^−1 log_z x∈A(z)}.

**Theorem.** Every maximally monotone tangential field on X has a unique resolvent point for every x∈X and λ>0, with no assumption on dom A. More generally, for every nonempty monotone graph, not necessarily maximal, every x and λ admit a compatible pair (z, λ^−1 log_z x) that can be adjoined to its graph while preserving monotonicity. This assertion includes arbitrary Hilbert dimension; no local compactness or separability is required.

On the entire hyperbolic space, the converse (total resolvents for every λ imply maximality) also follows directly since any tangent v can be exponentiated without leaving X. We do not claim this converse for arbitrary subsets with unattained tangent directions. Usual resolvent nonexpansiveness on this class is known from CAT(0) theory, e.g. Pischke Lemma 4.4, not asserted as novel.

## 2. Hyperboloid identity and Klein convexity

Write c(r)=r/sinh r>0 for r>0, c(0)=1. For any Y,Z∈H,
    log_Y Z=c(d(Y,Z))(Z+[Y,Z]Y).
Indeed the tangent component Z+[Y,Z]Y has Lorentz norm sinh d(Y,Z); the unique geodesic from Y has form cosh(r)Y+sinh(r)U for unit tangent U. When Y=Z the formula gives zero. Consequently
    [v,log_Y Z]=c(d(Y,Z))[v,Z]       for v∈Y^⊥.
Since c(d) is symmetric in Y,Z, monotonicity is **equivalently**
    [v,Z]+[w,Y]≤0.                 (1)
This includes equal base points, where both sides vanish. The identity is exact at every distance and does not require bounded vector lengths.

The central Klein projection H→B_E={z∈E:||z||<1} is Z=s(1,z), s=(1−||z||²)^−1/2. It is a homeomorphism from the hyperbolic metric to the norm topology of the open ball: forward continuity follows from the hyperbolic law in a finite span and the explicit formula (for y fixed and d→0, geodesic expression Z=cosh d Y+sinh d U with U unit tangent, norm in ambient R×E bounded uniformly as U∈Y^⊥; reverse continuity follows from the distance formula). Geodesic segments project exactly onto Euclidean straight segments because the normalized future timelike combinations of two hyperboloid points form their geodesic segment. Thus C=Klein(X) is a convex relatively norm-closed subset of B_E. For finite Y_i, the normalized positive combinations
    Z(t)= Σ_i t_i Y_i / N(t),   N(t)=√(−[Σ_i t_iY_i,Σ_i t_iY_i]),  t∈Δ_m
are in X. In fact −[Y_i,Y_j]=cosh d≥1, so N≥1; the Klein coordinate of Z(t) is the convex combination of y_i with weights t_i(Y_i)_0 / Σ_j t_j(Y_j)_0. Each face projects onto the entire Euclidean convex hull of its vertices. This also makes t→Z(t) continuous.

For context, this gives an explicit coordinate relation with Euclidean monotonicity: if Y=γ_y(1,y) and v=(v_0,v_sp) tangent, then v_0=⟨y,v_sp⟩. Equation (1) reads
    γ_z⟨v_sp,z−y⟩+γ_y⟨w_sp,y−z⟩≤0.
Dividing by γ_yγ_z>0 yields ordinary monotonicity of the pairs (y,v_sp/γ_y). The admissible cone at boundary must still be respected; our proof below does not assume unrestricted Euclidean tangent directions there.

## 3. Finite compatibility: exact weighted KKM certificate

Fix x∈X and λ>0. For graph pair (y_i,v_i) define
    f_i(Z)= λ^−1 [log_Z X_target,log_Z Y_i]+[v_i,log_{Y_i} Z],
    F_i={Z∈X:f_i(Z)≤0}.
Here X_target denotes the hyperboloid vector of x, as distinct from the subset X. The candidate (Z,λ^−1 log_Z X_target) is monotonically related to pair i precisely when f_i≤0. Each F_i is norm/hyperbolic closed by the explicit log expression and contains Y_i. As log_Z X_target is tangent at Z, the preceding logarithm identity gives
    f_i(Z)/c(d(Z,Y_i))= λ^−1 [log_Z X_target,Y_i]+[v_i,Z].        (2)

Take any nonempty finite set of pairs and any t∈Δ_m as above (t_i≥0, Σ t_i=1), Z=Z(t). The t-weighted sum of (2) equals
    Σ_i t_i f_i(Z)/c(d(Z,Y_i))
      = λ^−1[log_Z X_target,Σ_i t_iY_i]+Σ_i t_i[v_i,Z]
      = (1/N) Σ_{i,j}t_i t_j [v_i,Y_j]
      = (1/(2N))Σ_{i,j}t_i t_j([v_i,Y_j]+[v_j,Y_i])≤0.        (3)
The first term vanishes because Σ_i t_iY_i=NZ and log_Z X_target ∈ Z^⊥. Monotonicity (1) gives the final sign. Thus at least one index with t_i>0 satisfies f_i≤0.

Apply the finite simplex KKM lemma to closed sets A_i={t:f_i(Z(t))≤0}⊂Δ_m. By (3), every face indexed by I is covered by ∪_{i∈I}A_i. For completeness the elementary KKM proof: each A_i contains vertex e_i and is nonempty compact. If common intersection empty, the continuous map
    Φ_i(t)=dist(t,A_i)/ Σ_j dist(t,A_j)
is well-defined from Δ_m to Δ_m. Brouwer gives t=Φ(t). Every positive coordinate then has t∉A_i, contradicting the face cover. Hence the A_i intersect. This proves finite intersection for the F_i, with a witness in the hyperbolic convex hull of the given finitely many base points. No assumption z∈dom A is made (in contrast to the source's use of a full-domain value at a point in the hull).

## 4. Coercivity of one constraint

Fix one graph pair (y_0,v_0), which exists for a nonempty graph. A maximal graph is nonempty because X is nonempty and a pair (y,0) is admissible. CAT(0) triangle comparison at z gives
    [log_z x,log_z y_0]≥½(d(z,x)²+d(z,y_0)²−d(x,y_0)²).
Cauchy–Schwarz in T_y0X and completing the square yield
    f_0(z) ≥ (d(z,x)²−d(x,y_0)²−λ²||v_0||²)/(2λ).
Therefore F_0 lies in a finite hyperbolic closed ball about x. Its Klein coordinates lie in a norm ball ||z||≤ρ<1: by triangle inequality d(origin,z)≤d(origin,x)+√(d(x,y_0)²+λ²||v_0||²), and d(origin,z)=artanh||z||. Choose ρ slightly larger than the corresponding tanh if necessary, still <1. The set B=C∩{||z||≤ρ} is norm-closed convex as C is relatively closed in the open unit ball. It is weakly compact in E by Hilbert reflexivity, including arbitrary nonseparable E.

## 5. Weak closedness of each constraint on B

We must not assume the Klein norm map is weakly continuous. The following exact scalar monotonicity handles its possible jump.

Write Z=s(1,z), X_target=γ_x(1,x), Y_i=γ_i(1,y_i), where lower-case x,y_i,z here denote Klein coordinates. Put
    a(z)=γ_x(1−⟨x,z⟩)>0,
    b(z)=γ_i(1−⟨y_i,z⟩)>0,
    D=−[X_target,Y_i]=cosh d(x,y_i)>0,
    L(z)=−(v_i)_0+⟨(v_i)_sp,z⟩.
These a,b,L are weakly continuous, and strictly positive a,b on the norm ball of radius ρ. Set
    t=a(z)s=−[Z,X_target]=cosh d(z,x)≥1,
    q(t)= arcosh(t)/√(t²−1) with q(1)=1.
Then
    [log_Z X_target,Y_i]
      = q(t)([X_target,Y_i]+[Z,X_target][Z,Y_i])
      = q(t)(−D+a(z)b(z)s²).
Dividing (2) by the positive s,
    f_i(Z)/(s c(d(Z,Y_i)))
      = λ^−1 q(t)(b(z)t−a(z)D/t)+L(z).                (4)
For t≥1, writing t=cosh r,
    t q(t)=r coth r increases,
    q(t)/t=r/(sinh r cosh r)=2r/sinh(2r) decreases.
At r=0 both expressions have continuous value one. For r>0, derivative of r coth r is (sinh r cosh r−r)/sinh²r>0 because sinh(2r)>2r; derivative of 2r/sinh(2r) has the sign of sinh(2r)−2r cosh(2r)<0 (differentiate this expression from 0). Thus with fixed positive a,b,D, and L, the right side of (4) is nondecreasing in t=as≥1, equivalently in s on that range.

Let a weakly convergent net z_α∈B satisfying f_i(Z_α)≤0 converge to z∈B. The s_α lie in [1,(1−ρ²)^−1/2], hence along a subnet converge to s' in that compact interval. By weak lower semicontinuity of norm, s'≥s(z). By weak continuity of a,b,L and continuity of q, and t_α=a(z_α)s_α≥1, the limiting right side of (4) evaluated at fixed a(z),b(z),L(z) and s' is ≤0. At s(z) the argument is t=a(z)s(z)≥1 by the distance identity at the actual limit. Monotonicity in s therefore gives (4)≤0 at that limit. Hence the Klein set of F_i restricted to B is weakly closed. This is a net argument, not an implicit separability assumption.

## 6. Full intersection, maximality and uniqueness

For any finite list of graph pairs, adjoin anchor pair (y_0,v_0). By §3 there exists a common constraint point, which lies in F_0 and hence has Klein coordinate in B. Consequently the weakly closed sets corresponding to all F_i∩B have the finite intersection property on weakly compact B. Their total intersection is nonempty. Let z be the hyperbolic point of a member. The pair (z,λ^−1 log_z x) belongs to the actual tangent bundle of X and is compatible with every graph pair, hence adjoinable. For a maximal graph it already belongs to the graph, proving the surjectivity assertion even when z is not initially known to be in dom A.

For any monotone field, if z,w both satisfy the resolvent condition at the same x, the monotonicity left hand side, multiplied by λ, is
    [log_z x,log_z w]+[log_w x,log_w z] ≥ d(z,w)²
by applying CAT(0) triangle comparison at each of z,w. The left side is ≤0, so z=w. This proves uniqueness. On X=H itself, if a monotone graph already has surjective resolvent, any compatible pair (y,v) can choose x=exp_y(λv) in H; a graph resolvent z for x and the same comparison give z=y, hence the pair belongs to the graph. No reverse assertion on arbitrary closed convex subsets is needed.

For curvature rescaling multiply the Riemannian metric by a positive constant: log tangent vectors remain unchanged under constant homothety, inner products scale by that constant. Thus the conclusion extends to every constant strictly negative curvature scale. We make no general curved Hadamard assertion; the earlier H²×R counterexample and its domain caveat remain valid.

## 7. Prior attribution and scope

Direct primary: https://arxiv.org/html/2610.25080v1 Section 4.3 lines320–386, actual Eq4.1, Lem4.8/4.9, Theorem4.10 has both properness and full domain, Example4.12 closed convex finite-dimensional hyperbolic subsets. Our new certificate (3) removes full domain and weak closedness (4) removes properness in real constant-curvature Hilbert geometry. Classical hyperboloid/Klein and finite KKM are antecedents, not novel techniques in isolation. https://arxiv.org/html/2609.16439v3 Remark4.1 / Q4.2 lines467–473 exact source full-domain and converse qualifications. Li–López–Martín-Márquez–Wang, *Resolvents of Set-Valued Monotone Vector Fields in Hadamard Manifolds*, Set-Valued Var. Anal.19 (2011), 361–383, DOI10.1007/s11228-010-0169-1, provides full-domain resolvent result already credited in both sources. Prior own negative paper: https://github.com/blakestone-x/math/tree/bfed19a46dcc28aff1a2e8bb929b7393297a64aa/Geometry/ChaipunyaPischke-TangentialMinty-Negative-ProperCAT0-AndExplicitHadamardManifold-20261230 and complementary R-tree / proper flat-tangent subclasses. Current own exact hyperbolic Minty search returns only previous negative H²×R; current targeted historical and recent hyperboloid/Klein unrestricted resolvent searches surfaced source and full-domain papers, no exact match; raw WRS and AIRR title/source Chaipunya and arXiv2610.25080 zero, Pischke source two WRS hits on other sections (S3 and S6). Independent priority and cold requested. No generic CAT(0) classification is claimed.
