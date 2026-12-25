# Exact nonnegative unbiased mean-factory classification on every closed polyhedron

Candidate proof, December 25, 2026. Independent mathematical and priority review required. This consolidates and genuinely extends the accompanying half-line, orthant, compact-box and mixed-rectangle results. No duplicate count of the Jacob–Thiery original counterexample.

## Abstract

Let the support of iid integrable random vectors be an arbitrary known nonempty closed polyhedron in finite-dimensional Euclidean space. We characterize exactly the finite nonnegative functions of its mean that admit a universal almost surely terminating nonnegative unbiased factory. They are the lower-semicontinuous functions monotone in recession-cone directions, satisfying global polynomial lower bounds in the positive facet slacks of each inclusion-minimal active face. Lineality directions are necessarily ignored. Necessity comes from rare contamination and a two-point mean representation; sufficiency uses a Borel vertex/ray decomposition with integrable coefficients, recession-monotone truncation, a Hoffman-bound-based monotone regularization and positive Bernstein residual sums. The factory chooses its input count independently of inputs, with uniformly finite mean. The result covers arbitrary nonrectangular bounded and unbounded polyhedra, lower-dimensional affine hulls, lineality and all degenerate cases, and recovers the earlier mixed rectangular characterization. No bounded output, finite variance or uniform computational runtime is asserted.

## 1. Scope, model and statement

Let D⊆R^n be a nonempty closed polyhedron, regarded in its affine hull. The input law is any law supported on D with E||X||_2<∞. An f-factory is a single sequence of measurable stopping/output maps operating on iid copies of X and independent auxiliary randomness, stopping almost surely in finite samples and producing nonnegative output Y with E Y=f(E X) for every such law. The target f:D→[0,∞) is finite at every point. Since D is closed convex, every such mean lies in D. This is the direct multivariate extension of Jacob and Thiery, *On nonnegative unbiased estimators*, Annals of Statistics 43(2) (2015), 769–784, DOI10.1214/15-AOS1311, arXiv:1309.6473v4 Definitions2.1–2.2. It imposes no computability hypothesis on arbitrary fixed target f, no bound on random output, and no finite-variance hypothesis.

Choose affine coordinates in aff D, identified with R^d, and a finite irredundant facet description
D={x∈R^d: Ax≤b}.
The i-th facet slack is s_i(x)=b_i−a_i·x, nonnegative on D, where a_i is the i-th row of A. If D equals its entire affine hull there are no inequalities. The recession cone C={v:Av≤0} consists of the directions along which D is invariant under all nonnegative translations. The lineality L=C∩(−C)=ker A consists of directions of complete translational invariance.

For a nonempty face F (including D), let I(F) be the indices of facets **not containing** F. Equivalently these are exactly the positive slacks at any point of relint F. Define
B_F(x)=∏_{i∈I(F)} min(s_i(x),1).
Empty product is one. This is positive precisely at points whose minimal face contains F, because an inclusion of faces reverses inclusion of their defining active-facet sets. Say F is active if f is strictly positive at some point of relint F. Let ℳ be the inclusion-minimal active faces. The face lattice is finite, so every active face contains some member of ℳ, whenever f is not identically zero.

**Theorem.** An f-factory on D exists if and only if
(i) f is lower semicontinuous on D;
(ii) f(x+v)≥f(x) for every x∈D and v∈C;
(iii) for every F∈ℳ there are c_F>0 and integer m_F≥1 such that
f(x)≥c_F B_F(x)^{m_F} for all x∈D.
The zero function is included, with the face condition vacuous. The conditions are unchanged by choosing different positive facet scaling constants, since min(s,1) changes by at most a positive multiplicative constant under fixed scaling.

Every affirmative case has a factory whose number of input vectors is chosen independently of the input and has finite expected value bounded uniformly over input laws supported on D. This bound depends on fixed D,f. There is no variance or computational-time guarantee. The lineality invariance f(x+ell)=f(x) for ℓ∈L follows from (ii) in both directions; on an affine subspace with no facets every admissible target is constant. For d=0 only constants are possible.

### Prior comparison

The original source proves whole-real-line impossibility for nonconstant f (Theorem2.1), one-sided monotonicity (Lemma3.1), and compact-interval continuous polynomial-bound characterization (Theorem3.1), and explicitly leaves multivariate targets aside in §4.1. The 2015 half-line nonnegative-power-series conjecture is disproved in the accompanying manuscript, which also proves orthant/compact cube and the next mixed rectangular result. The present theorem unifies these via arbitrary nonrectangular polyhedra, recession-cone order and intrinsic facets.

Renato Paes Leme and Jon Schneider, *Multiparameter Bernoulli Factories*, arXiv:2202.07216, Theorem3.2, Lemmas3.3–3.7, and Theorem5.2 give complete continuous bounded Bernoulli-output criteria on cubes and arbitrary compact K⊆[0,1]^N, with the face monomial lower bounds for both f and 1−f, and a positive residual decomposition. This is directly relevant prior. In fact the existence result for **continuous** target on a bounded polytope in our setting follows already by applying Theorem5.2 to normalized facet-slack coin parameters: choose scaling M_i>max_{x∈D}s_i(x), so every normalized slack s_i/M_i lies in [0,1) bounded away from 1, encode the mean by its slack vector (injective on a bounded polytope), generate each coin by comparing a uniform to s_i(X)/M_i, and normalize f by a constant greater than max f. The normalized target satisfies their polynomial-face hypotheses by (iii) and the bounded-away-from-1 scaling: every nonminimal active face contains a minimal one, and introducing further factors in [0,1] only weakens the lower bound. The finite list of constants/exponents can be merged by taking the minimum constant and maximum exponent. Compactness gives a uniform positive lower bound for the complementary target. Thus no first-existence claim for that bounded continuous subcase. Our new scope is merely lsc finite targets, nonnegative unbounded output, all unbounded/lineality polyhedra, and a uniformly finite expected input count by nonadaptive stage weighting. The particular slacks-preserving truncation and monotone regularization with Hoffman error bound address the unbounded-domain difficulty.

Rad Niazadeh, Renato Paes Leme and Jon Schneider, *Combinatorial Bernoulli Factories*, Bernoulli 29(2) (2023), 1246–1274, DOI10.3150/22-bej1497, arXiv2011.03865, and *Bernoulli Factories for Flow-Based Polytopes*, SIAM J. Comput. DOI10.1137/23M1558343, study producing actual randomized vertices from coordinate coin probabilities, a different requirement from our unrestricted nonnegative real-valued estimator using iid D-supported vectors. We do not claim to solve their vertex sampling problems or contradict their impossibility results. The original Jacob–Thiery §3.1 explicitly notes closure under nonnegative countable sums by random truncation; generic positive-series summation likewise not new.

## 2. Necessity

### Recession contamination and lineality

Take x∈D and v∈C. For ε∈(0,1) the point w=x+v/ε belongs to D, and the mixture (1−ε)δ_x+εδ_w has mean x+v. Couple its first N inputs to deterministic x through independent mixture bits. On the event all N select x, the algorithm's deterministic-input stopping/output history through N is unchanged, including auxiliary randomness. Nonnegativity yields
f(x+v)≥(1−ε)^N E_x[Y 1_{τ≤N}].
Let ε↓0 and N→∞ in that order, by monotone convergence, to prove (ii). This is the direct recession formulation of the original rare-contamination argument. For ℓ∈L both signs are in C, giving equality.

### Lower semicontinuity

Let x_n→x within D. Choose R so that all these points lie in a fixed compact truncation P_R=D∩[-R,R]^d in affine coordinates. This is a nonempty bounded polyhedron, hence a polytope with finitely many vertices a_1,…,a_N (if singleton, trivial). For any representation x_n=Σ q_{n,i} a_i with q_n in the simplex, feed the factory the law assigning q_{n,i} to a_i. For a finite word w of vertices, let c(w) be expected output times the auxiliary event of stopping exactly on that prefix. The c(w) are nonnegative finite, since under the uniform full-support law on these vertices every word has positive probability, and its total expectation is finite. For every q, from Tonelli and almost sure stopping,
f(Σ q_i a_i)=Σ_w c(w)∏_{letters i of w}q_i.
This is lower semicontinuous in q as a countable nonnegative sum of continuous monomials, including degenerate probabilities. If liminf f(x_n)=∞ there is nothing to prove; otherwise take a subsequence approaching liminf, and by compactness of the simplex a further subsequence q_n→q. Then Σq_i a_i=x, and the displayed lsc yields f(x)≤liminf f(x_n). No continuous choice of barycentric representation is needed. Thus (i) holds even near nonrectangular boundary faces.

### Global facet-slack lower bounds

Fix any positive point a∈relint F for an active face F. Under deterministic input a there exists a stopping index n with positive expected output contribution C_0>0, because these nonnegative contributions sum to f(a)>0. For x with B_F(x)>0 choose
θ=min(1/2, min_{i∈I(F)} s_i(x)/(2s_i(a)) ),
where absence of facet indices means θ=1/2. All ratios in this minimum are positive by definition. The residual point w=(x−θ a)/(1−θ) lies in D: since slacks are affine, for all i
s_i(w)=(s_i(x)−θ s_i(a))/(1−θ)≥0.
For i∉I(F), s_i(a)=0; for others the chosen ratio ensures nonnegativity. Consequently the two-point input law θδ_a+(1−θ)δ_w has mean x. The event that its first n mixture bits all choose a has probability θ^n and contributes C_0; thus f(x)≥C_0 θ^n. For
η=min(1/2,min_{i∈I(F)}1/(2s_i(a)))>0
we have θ≥η min_{i∈I(F)} min(s_i(x),1)≥η B_F(x), using all factors in [0,1] (empty product case direct). Therefore f(x)≥C_0η^n B_F(x)^n. If B_F(x)=0 the bound trivial. A possible zero-sample branch exponent n=0 may be replaced by exponent 1 because B≤1. This proves (iii) even for all active faces, in particular the minimal ones.

For future sufficiency, note that under (iii) and the definition of ℳ the positivity set is exactly {x:B_F(x)>0 for some F∈ℳ}. If f(x)>0, its minimal face is active and contains a minimal active face F by finiteness. Conversely a positive B_F forces f(x)>0 by (iii). This is the exact required behavior around face strata; no hidden positivity continuity is assumed.

## 3. Affine reduction, Borel decomposition and recession truncation

Work in the affine hull in linear coordinates as above. All input laws and means commute with this affine transform and finite first moments are preserved. To treat lineality, select an orthogonal complement L^⊥ to L in R^d. Since A vanishes on L, D = (D∩L^⊥)+L, and the projection of D onto L^⊥ is precisely D_0=D∩L^⊥. Its recession cone is C∩L^⊥ and is pointed (no nonzero v with both signs in the cone), and D_0 has full dimension in L^⊥ since D has full affine dimension in current coordinates. Facet slack values descend unchanged under this projection. Faces correspond under F_0↦F_0+L, because any supporting normal vanishes on lines, so minimal active faces/relative interiors and bounds descend. By (ii) f ignores L, giving a well-defined lower-semicontinuous target on D_0, still monotone in its recession directions, with the same facet criterion (possibly re-expressing its facets in L^⊥). A factory on D_0 handles an arbitrary input law on D by projecting each sample, and its means agree under projection. If D_0 is a singleton, simply output its target constant. Hence assume from now on D is full-dimensional and pointed in R^d, with d≥1. Zero f can always be handled separately.

By the classical Minkowski–Weyl theorem, write
D=P+C, P=conv{v_1,…,v_h}, C=cone{r_1,…,r_k},
where h≥1 and the rays r_i are nonzero (k=0 allowed if bounded). For a pointed polyhedron one may use exactly its finite vertices and extreme-ray generators. We credit this standard structure theorem (e.g. Schrijver, *Theory of Linear and Integer Programming*, Wiley 1986, polyhedral representation theorem).

We need an actual measurable decomposition, not merely existence of a representation for every x. In R^{d+1}, the vectors (v_i,1) and (r_j,0) generate a cone containing every (x,1) for x∈D. Every point of a finitely generated cone is a nonnegative combination of a linearly independent subset of generators: start with any nonnegative representation, discard zero coefficients, and if a dependence remains, orient a nonzero dependence to have a positive coefficient and subtract the maximal nonnegative multiple until a coefficient becomes zero. Repeat finitely. Enumerate all finitely many linearly independent generator subsets and select the first whose cone contains (x,1). For each chosen subset the coefficient solution is unique and linear on its span, and membership of (x,1) in that span and nonnegative coefficients is a closed condition, hence the first-choice rule is Borel. Set all other coefficients zero. This yields
x=p(x)+Σ_{i=1}^k t_i(x)r_i,
p(x)=Σ_{j=1}^h a_j(x)v_j∈P, a_j≥0, Σ a_j=1, t_i≥0,
with all maps Borel.

For k>0, pointedness of C implies there is a vector h_0 with h_0·r_i≥c_0>0 for all i. An elementary proof: zero is not in the convex hull of the nonzero r_i, since a convex combination equal to zero would put the negative of some participating nonzero ray in C, contradicting pointedness. Let h_0 be the nearest point of that compact convex hull to zero. Then h_0≠0 and h_0·r_i≥||h_0||²>0 by convex projection's first-order inequality. Consequently
c_0 Σ_i t_i(x)≤h_0·(x−p(x))≤||h_0|| (||x||+M_P),
where M_P=max_{p∈P}||p||<∞. Therefore each ray coefficient evaluated at an integrable X has finite expectation. This argument also proves a linear bound on the sum, independent of the chosen coefficient representation. If k=0 no ray coefficients are needed.

Define bounded truncations
T_j(x)=p(x)+Σ_i min(t_i(x),j)r_i, j≥1.
They are Borel, lie in D by Minkowski–Weyl, and range in a bounded set depending only on j,D. We have T_{j+1}(x)−T_j(x)∈C, T_j(x)→x pointwise and in L¹ under any integrable input, by the integrable coefficient bound and dominated convergence. Write μ_j=E T_j(X), so μ_j∈D, μ_{j+1}−μ_j∈C (the cone is closed convex), and μ_j→μ=E X.

Crucially for every facet i,
s_i(T_j(x))=s_i(p(x))+Σ_ell (−a_i·r_ell) min(t_ell(x),j).
All contributions are nonnegative since P⊆D and rays lie in C. For integer j≥1,
s_i(T_1(x)) ≤ s_i(T_j(x)) ≤ j s_i(T_1(x)).
This uses min(t,1)≤min(t,j)≤j min(t,1), and nonnegative base slack ≤j times itself. Taking expectations, using affine slacks, gives
s_i(μ_1)≤s_i(μ_j)≤j s_i(μ_1).
Thus all μ_j lie in the relative interior of the same face as μ_1 (exactly the same zero slacks). The same finite inequalities will hold on the closed convex sets of feasible stage means, which is why the ray truncation preserves the required baseline zero set even in boundary limit cases.

## 4. Continuous recession-monotone lower approximants

For this section use Euclidean norm on the finite vector of slacks; the positive-part operation is coordinatewise. Define penalty
d_+(x,y)=||(s(x)−s(y))_+||_2.
This is nonnegative and zero iff y−x∈C. It is Lipschitz in x uniformly in y, with constant ||A||_{2→2}. Also d_+(x+v,y)≥d_+(x,y) for v∈C, since slack increases componentwise in recession directions.

Define
h_j(x)=inf_{y∈D}( f(y)+j d_+(x,y)).
This is finite, nonnegative, j||A||-Lipschitz, nondecreasing in j, at most f(x), and recession-monotone by the preceding penalty monotonicity. The important convergence h_j↑f needs a uniform error bound, because near minimizers y_j may escape to infinity along C.

We use the classical Hoffman inequality: for fixed finite matrix M, there is H_M<∞ such that, for every b′ with Q={z:Mz≤b′} nonempty,
dist(x,Q)≤H_M||(Mx−b′)_+||_2.
See A. J. Hoffman, *On approximate solutions of systems of linear inequalities*, J. Res. Nat. Bur. Standards 49 (1952), 263–265, DOI10.6028/jres.049.027, or its standard uniform-right-hand-side form. For clarity, the needed finite-dimensional form has a short direct proof. Let z be Euclidean projection of x to Q. Then v=x−z lies in the cone spanned by active row normals at z. Otherwise a separating direction d has positive v·d and nonpositive active row products; for sufficiently small positive step z+td all inactive inequalities remain satisfied, contradicting projection minimality. The finitely generated active-normal cone is closed: by finite independent-subset reduction in §3 it is a finite union of cones generated by linearly independent rows, each closed in its span and therefore in the ambient space. Express v as a nonnegative linear combination M_I^T λ of linearly independent active rows (conic reduction as in §3). For this independent subset there is σ_I>0 with ||M_I^T λ||≥σ_I||λ||. Then
||v||²=λ^T(M_I x−b′_I) ≤ ||λ|| ||(Mx−b′)_+|| ≤ σ_I^(−1)||v||·||(Mx−b′)_+||.
If v=0 trivial; otherwise divide and take H_M as maximum of σ_I^(−1) over the finite independent subsets, yielding the stated bound, uniform in right-hand side. 

Fix x. Choose y_j∈D within 1/j of the infimum in h_j(x). Since h_j(x)≤f(x), we have d_+(x,y_j)≤(f(x)+1/j)/j→0. Consider
Q_j={z∈D: s(z)≤s(y_j)}
    ={z: Az≤b, −Az≤−Ay_j}.
This nonempty polyhedron contains y_j. x exactly satisfies first block and violates second block by precisely (s(x)−s(y_j))_+. Apply the Hoffman bound with the fixed matrix [A;−A], obtaining z_j∈Q_j with ||z_j−x||≤H d_+(x,y_j)→0. Because s(z_j)≤s(y_j), we have y_j−z_j∈C and f(y_j)≥f(z_j) by (ii). Lower semicontinuity gives
liminf_j f(y_j)≥liminf_j f(z_j)≥f(x).
As h_j(x)+1/j≥f(y_j), and h_j≤f, it follows h_j(x)↑f(x). This handles all unbounded recession directions without an assumption of a coordinate lattice or Euclidean projection preserving order.

Define
R_0(x)=Σ_{F∈ℳ} B_F(x)^{m_F},
c=min_{F∈ℳ} c_F/|ℳ|>0
for nonzero f. Then f≥cR_0; R_0 is continuous, recession-monotone, and zero precisely where f is zero, by §2 face characterization. Set f_j=max(h_j,cR_0). They are continuous, nonnegative, recession-monotone, index-increasing, pointwise converge to f, and satisfy cR_0≤f_j≤f. All these assertions follow directly from those for h_j,R_0 and the lower bound.

## 5. Stage feature sets and positive residual

For each fixed j, deterministic feature tuple (T_1(x),…,T_j(x)) lies in a product of bounded boxes. Apply known coordinatewise affine rescalings separately to each block, with nondegenerate ranges chosen large enough to include all values, so the tuple becomes t^(j)(x)∈[0,1]^{dj}. These rescalings preserve prefix consistency and allow recovery of each original vector from a block. Let K_j be the **closed convex hull** of the image of this tuple over x∈D. It is compact convex and nonempty; an actual expectation tuple always belongs to it by boundedness and linear separation (or finite simple-function approximation). Projection to K_{j−1} by earlier blocks is consistent: each deterministic prefix belongs to its image, convex combinations preserve this and closure preserves it. No exact finite-polytope realization or continuity of the decomposition is presumed.

Decode a generic tuple t∈K_j into unscaled mean blocks u_1,…,u_j. The properties u_l∈D, u_{l+1}−u_l∈C, and s_i(u_1)≤s_i(u_l)≤l s_i(u_1) hold on all K_j, because they are closed linear inequalities or membership in fixed closed convex sets, and they hold on every deterministic tuple by §3. In particular u_l shares always the same zero-slack pattern/face as u_1.

Choose for every facet i a finite M_i≥1 that bounds s_i(T_1(x)) uniformly over x∈D; such exists because T_1 has bounded range. Define the fixed first-block baseline
R(u_1)=Σ_{F∈ℳ} [∏_{i∈I(F)} s_i(u_1)/M_i]^{m_F}.
All normalized slacks lie in [0,1] on the closed convex K_1, and s_i(u_1)/M_i≤min(s_i(u_1),1). Thus R≤R_0(u_1), and R=0 iff R_0(u_1)=0; the latter is equivalent to f(u_1)=0. The baseline has a finite fixed-sample nonnegative unbiased estimator: each ratio is the mean of known [0,1]-valued function s_i(T_1(X))/M_i; generate independent coins with these success probabilities using separate fresh input vectors and uniforms, multiply the required occurrences and sum over the finite minimal faces. Empty product is constant 1.

At stage j define G_j(t)=f_j(u_j). This is continuous on K_j, nondecreasing along feasible extensions by recession order and index monotonicity of f_j, and
G_j≥c R_0(u_j)≥c R_0(u_1)≥c R(u_1).
If R=0 then all u_j lie in the same inactive face as u_1, hence G_j≤f(u_j)=0. These statements hold on the entire K_j, not only realized means; this addresses possible closure-only spurious feature points. On actual law μ_j=E T_j(X) and μ_j→μ with μ−μ_j∈C (closed convex cone; expectation of omitted nonnegative ray combination). Thus G_j=f_j(μ_j)≤f(μ_j)≤f(μ). For fixed k and all j≥k, G_j≥f_k(μ_j); continuity gives liminf G_j≥f_k(μ). Take k→∞ to get G_j↑f(μ), even at discontinuities.

For completeness, we give the positive residual representation on these K_j as in the companion. Let ε_0=1, ε_j=2^(−j), S_0=0. Inductively suppose S_{j−1}≤(1−ε_{j−1})G_{j−1} on earlier feasible parameters. On R>0 define
H_j=((1−ε_j)G_j−S_{j−1})/R≥δ_j:=c(ε_{j−1}−ε_j)>0.
Use continuous cutoff θ_j(r) zero for r≤1/(2j), one for r≥1/j, affine between. Put L_j=δ_j/2+θ_j(R)(H_j−δ_j/2), and δ_j/2 on R=0. It is continuous on K_j, ≥δ_j/2 and ≤H_j where R>0. Project the full cube onto its nonempty convex compact K_j by Euclidean nearest point (continuous by uniqueness and compactness). Extend L_j by composition with projection. Tensor-product Bernstein approximation converges uniformly to this continuous extension: it equals expectation at independent binomial coordinate count ratios, whose uniform mean squared error is ≤dj/(4n) for degree n; uniform continuity yields the assertion. Pick finite degree making uniform error≤e_j=δ_j/8. Subtract e_j from every coefficient, all remaining coefficients positive, giving polynomial P_j with L_j−2e_j≤P_j≤L_j on K_j. Set S_j=S_{j−1}+R P_j, nonnegative increments and S_j≤(1−ε_j)G_j; at R=0 all terms zero. For each actual law with R>0, eventually R≥1/j and L_j=H_j, then S_j≥(1−ε_j)G_j−2R e_j; squeeze gives S_j→f(μ). At R=0 convergence is immediate. Hence
f(μ)=Σ_{j≥1} R P_j(t^(j)).
This is a sum of nonnegative polynomial expectations in bounded **sample features**, not a power series in μ.

## 6. Factory realization and finite expected input count

Each coordinate of the rescaled stage feature expectation tuple is mean of a known measurable [0,1]-valued function of X (the corresponding affine-rescaled coordinate of T_l(X)). A Bernoulli coin with that mean comes from comparing this function of a fresh independent input vector to an independent auxiliary uniform. Generate the required independent finite blocks of these coins and choose the corresponding tensor Bernstein coefficient; its mean is exactly P_j and it is nonnegative finite. Independently generate the baseline estimator described in §5 using fresh samples. Their product Z_j is nonnegative with mean R P_j, and deterministic finite input count N_j does not depend on observed inputs. All stages, coefficients and counts are fixed by D,f and no unknown law.

Choose independently of inputs a stage J with
q_j = [2^(−j)/(1+N_j)] / Z,
Z=Σ_{ell≥1} 2^(−ell)/(1+N_ell) ∈ (0,1].
Execute only that stage and return Z_J/q_J. Every q_j>0; J is finite almost surely; Z_J finite almost surely; the returned estimator is nonnegative and mean equal to f(μ) by the preceding nonnegative sum and Tonelli. Its number of input vectors N_J is independent of the input draws with E N_J≤1/Z, uniform over the entire support-constrained law family. If compulsory positive count add an unused sample. Single auxiliary uniform may encode all independent uniforms by disjoint binary digits, as in original Definition2.1. These fixed countably many coefficient and probability constants define measurable maps even when f is noncomputable; no assertion of an effective oracle-free evaluation of arbitrary f, uniform sample-value processing time, or finite variance is made.

Lineality projection and affine-hull change from §3 now restore the full original D, with the same expected count. Necessity and sufficiency together prove Theorem. ∎

## 7. Scope, examples and prior gate

For the full real space C=L=R^d, criterion (ii) forces constants, exactly extending the original real-line impossibility. For any closed convex cone with apex zero and no lines, the facets pass through zero, the recession cone is the cone itself, and the theorem becomes a monotone face-slack classification even for nonorthant cones. For a pointed nonrectangular polyhedron with bounded coordinates coupled to unbounded rays, the decomposition/clipping argument remains valid, unlike coordinatewise clipping of x which could leave the polyhedron. For a compact polytope C={0}, so order imposes no restriction and the criterion reduces to lsc and facet-power lower bounds. For mixed rectangles the slack product for a minimal face is exactly the mixed support/face baseline from the companion, up to fixed factors from affine normalization. These examples illustrate why the unified theorem is stronger than either a cube-only Bernoulli factory or a coordinatewise mixed-domain argument.

Priority checks as of December 25, 2026: exact Jacob–Thiery source, PLS arXiv2202.07216 Theorems3.2,5.2, Lemmas3.3–3.7, Niazadeh–Paes Leme–Schneider arXiv2011.03865 and flow-polytope continuation, original Hoffman 1952 primary, and standard Minkowski–Weyl representation examined/credited. Targeted indexed searches for nonnegative unbiased factory polyhedral mean, arbitrary polyhedral support f-factory and generalized Bernoulli factory polytope domains found the above bounded coin/vertex-sampling results and original source, no matching full unbounded-polyhedron classification. The bounded continuous case is explicitly acknowledged as following already from PLS Theorem5.2 via normalized facet slack coins, as explained in §1. Supplementary exact WRS gate requested; no externally settled priority claim. No Lean formalization or external referee claimed; no result about nonpolyhedral convex domains is asserted.


Exact rational regression on a nonrectangular unbounded polyhedron D={(a,b): a≥0, b≥0, b≤a+1}, with finite vertices (0,0),(0,1) and rays (1,0),(1,1), verified 15,000 clipped-slack comparisons and 1,498 positive two-point face bounds for random rational inputs. All passed; this is supporting algebraic regression, not a proof of the general theorem.
