# Sharp size of a constraint-independent least-squares coreset: arbitrary and convex constraints have different exponents

**Post-audit status (December 26, 2026):** The mathematical proof passed two independent cold checks, [energy-audit.md](energy-audit.md) and [geometry-audit.md](geometry-audit.md). Frozen pre-status proof SHA-256 e03dfdbe622366db5b15fbdf187fa876ffc89616c8da13153e6a1a6da26f0d08. Historical candidate wording describes prior status; internal mathematical checks are now complete. No external peer review or first-priority claim. See [priority review](priority-screen.md).

Candidate mathematical result, December 26, 2026. Source Christos Boutsidis, Petros Drineas and Malik Magdon-Ismail (BDM), *Near-optimal Coresets For Least-Squares Regression*, IEEE Trans. Information Theory 59 (2013), 6880–6892, DOI10.1109/TIT.2013.2272457, arXiv:1202.3505v2. Section 6, printed p17, asks for optimal size of a (1+ε)-coreset for simple (single-response) linear regression and conjectures lower order k/ε. In §1.1 Eq(1)–(2) the constraint set is arbitrary and the coreset is a positive rescaling of original rows paired with their response. Algorithm 1, printed p5, takes A,b,r (not the constraint set), giving a single coreset valid for every constraint set. Their Theorem 1 uses O(k/ε²) rows for arbitrary constraints. This mathematically establishes optimal order for that explicitly constraint-independent guarantee, and proves a different optimal exponent for convex constraints. A separate exact 2k result clarifies the much weaker constraint-aware convex existence interpretation. No claim of an unqualified lower bound for constraints known at construction or arbitrary postprocessing, and no claim of first result for ordinary unconstrained regression.

Prior: BDM Theorem 1 / Lemma 2 already applies BSS spectral sparsification to [A,b]; we use precisely that upper tool. Batson–Spielman–Srivastava arXiv:0808.0163v3 Thm3.1 and Prop4.2 are the classical matrix sparsification and complete-graph lower-bound mechanisms, not novel here. Exact Gram preservation via conic Carathéodory is standard and explicitly used in e.g. Maalouf et al. 2019 and Kacham–Woodruff, *Optimal Deterministic Coresets for Ridge Regression*, AISTATS 2020, https://proceedings.mlr.press/v108/kacham20a/kacham20a.pdf p5. The latter already gives O(k/ε) original-row upper for ordinary unconstrained single-response least squares (λ=0, Theorem 1.1), and lower for multiple responses. The new candidate is the exact universal constraint-to-condition-number equivalence, its squared-error improvement for convex sets (the sharp constant is the classical Kantorovich factor), the source-specific matching support-size lower for both universal constraint classes, and explicit constraint-aware comparison. Conventional exact source/author/keyword and specialty index searches found no equivalent full statement; live repository exact arXiv ID, author, and commit searches returned zero. Priority remains provisional. No external acceptance or algorithmic time lower claim.

## 1. Setup and results

Let A∈R^{n×d}, rank k≥1, b∈R^n. For a nonempty feasible set X⊆R^d write E(x)=||Ax−b||². An original-row coreset is a positive diagonal weighting of a subset of rows (zero elsewhere), W=diag(w_i), w_i≥0, with r positive entries, and weighted objective E_W(x)=||W^{1/2}(Ax−b)||². Repeated sampled rows can always be combined. We require that whenever the full and coreset constrained minima exist, every coreset minimizer x_W obeys E(x_W)≤(1+ε)min_X E. For upper constructions we ensure coreset minimum exists whenever full minimum exists in the homogeneous/convex cases only as specified below; for arbitrary nonclosed X, we phrase guarantee for attained minima, as does source argmin definition. In particular all nonempty compact feasible sets are covered, and for convex closed residual images both minima exist for positive-definite comparison metrics. The lower witnesses have attained minima and a unique strictly wrong coreset point or residual, so do not depend on adversarial tie-breaking, except where explicitly stated.

A universal coreset is chosen from (A,b,ε) before X and must work simultaneously for every feasible X in the stated class. We call the two classes arbitrary and convex. Define worst-case minimum support sizes R_all(k,ε), R_conv(k,ε) over n,d,A,b of rank k (retaining all rows permitted as usual when no proper compression exists). Then for every 0<ε<1, with universal positive constants,

 R_all(k,ε)=Θ(min{k²,k/ε²}),
 R_conv(k,ε)=Θ(min{k²,k/ε}).                                      (3)

Both lower bounds already have b=0 and can be witnessed by compact sets: a pair of points in the arbitrary case, a line segment in the convex case. The upper bounds use the very same prior row-sparsification construction, at different accuracy. The cap k² is indispensable as ε→0, by exact Gram compression. Thus the §6 conjectured Ω(k/ε), interpreted for the constraint-independent arbitrary-set algorithm in its non-saturated regime (e.g. kε≥1), is true and strictly weaker than the sharp lower. In the convex restriction it gives the correct order up to the cap; the literal universal Ω(k/ε) without any cap cannot hold for fixed k and ε→0. If §6 is read instead as allowing X-dependent constructions, (3) is not that quantifier. Section 6 below shows sharp Θ(k), and exactly 2k at zero error (worst case, all minimizers convention), for convex constraints known at construction with an available optimizer. We make no general sharp claim for X-dependent arbitrary nonconvex constraints.

## 2. Metric comparison, sharp worst-case loss for convex sets

Put V=span(range(A),b)⊆R^n, dim ℓ≤k+1. Every residual Ax−b lies in V. A weighted objective induces symmetric positive semidefinite linear operator M on V (compression of W), so its cost on residual u is <u,Mu>. Suppose M positive definite with eigenvalue extremes a,b_0>0 and κ=b_0/a. Multiplying all weights by a positive common scalar does not affect minimizers; normalize M to I+F with ||F||≤δ=(κ−1)/(κ+1) by multiplication by 2/(a+b_0).

For every arbitrary feasible set with residual minimizers u,v for original and weighted objectives respectively,

 ||v||²≤κ||u||²,                                                   (4)

by comparing weighted objectives and using the eigenvalue bounds.

If the feasible residual set is convex, improve (4) to

 ||v||²≤(κ+1)²/(4κ) ||u||² = ||u||²/(1−δ²).                       (5)

Proof: write h=v−u. First-order optimality of the original squared norm along the segment gives a_0=<u,h>≥0. First-order optimality of weighted squared norm at v in direction −h gives <Mv,h>≤0. Thus

 a_0+||h||² = <v,h> ≤−<Fv,h> ≤ δ||v|| ||h||.

The original objective excess satisfies

 ||v||²−||u||² = 2a_0+||h||² ≤ 2δ||v|| ||h||−||h||² ≤ δ²||v||²,

using the elementary completed square. Rearrange. If u=0 then v=0 by positive definiteness, so the inequality also covers zero optimal cost. No differentiability of the set, projection uniqueness in x, closedness, or constraint qualification required; only convexity and attained minima. The factor in (5) applies uniformly to all convex constraints, including constrained multiple-response after vectorization, but we do not claim new optimal-size result for the latter.

## 3. Exact worst-case characterization when b=0

Now V=range(A) and every vector u∈V is an available residual. If M positive definite, the supremum relative cost ratio over arbitrary finite feasible sets with positive optimal cost equals κ from (4). Indeed take unit eigenvectors e_max,e_min and compare u=e_max, v=s e_min with 1<s²<κ. The unweighted optimum is u and the weighted optimum uniquely v, so ratio s² tends to κ. At κ=1 all costs are proportional and ratio equals 1. Preimages of the two residuals under A give the required two parameter vectors. If M has a kernel and also a positive eigenvalue, replace v by arbitrarily large multiple of a unit kernel vector, giving unique weighted choice and unbounded ratio. If M=0, all points tie and the guarantee that every minimizer is good is impossible. For the complete-graph lower instance any nonempty selection has M≠0.

For convex sets the exact supremum is the factor in (5). For a positive definite M with a<b_0 choose orthonormal endpoint eigenvectors e_min,e_max and let w=(e_min+e_max)/√2, unit. On the affine hyperplane H={z∈V:<w,z>=1}, the original minimizer is w, and the weighted minimizer is

 v=M^{-1}w / <w,M^{-1}w>.

This follows either via Lagrange multiplier or from <Mv,z−v>=0 for every z∈H. The exact ratio is

 ||v||² = [ (a^{-2}+b_0^{-2})/2 ]/[ (a^{-1}+b_0^{-1})/2 ]²
        = 2(a²+b_0²)/(a+b_0)².

This choice of w need not maximize the ratio; optimize the squared lower-eigenvector component t. For w=√t e_min+√(1−t)e_max,

 ratio = [t/a²+(1−t)/b_0²] / [t/a+(1−t)/b_0]².

Take t=a/(a+b_0). Direct substitution gives ((a+b_0)²/(4ab_0)), exactly (5). The compact segment between the two minimizers has the same optima as H, so a compact convex witness suffices; select two preimages under A and their parameter segment. Positive definite restricted costs make the residual optima unique. For κ=1 factor is 1. If M is singular nonzero, choose u on a positive-eigenvector and v arbitrarily large on a zero-eigenvector, then on the segment from u to v weighted cost is exactly a positive multiple of (1−t)² with unique minimizing endpoint v, whereas original optimal cost≤||u||². Thus unbounded ratio for convex sets as well.

Consequently, for b=0, universal relative error 1+ε is **equivalent** to condition number κ≤1+ε for arbitrary constraints and to (κ−1)²/(4κ)≤ε for convex constraints. This is an exact loss criterion, not just an implication of strong coreset requirements. The convex equivalent is δ²≤ε/(1+ε) or κ≤(√(1+ε)+√ε)². The residual-space condition is sufficient for arbitrary b by §2; we do not assert it is necessary on all of span(range(A),b) for a fixed nonzero b.

## 4. Matching support lower by weighted complete graph

Take N=k+1, d=N, and A the unweighted all-edge incidence matrix of the complete graph K_N (one row e_i−e_j for each i<j), b=0. Then rank k, AᵀA = N I on U=1^⊥ and zero on span{1}. A coreset yields weighted subgraph Laplacian L=AᵀWA, r edges, total edge weight T>0, and weighted degrees d_i. Since the original norm is √N times Euclidean norm on U, the induced residual-space metric has exactly the condition number of L on U. If L|_U singular, previous segment argument fails arbitrarily badly, so assume positive eigenvalues λ_1,...,λ_k.

Let μ=(Σλ_i)/k=2T/k. Trace identity and Cauchy–Schwarz give

 Tr(L²)=Σ_i d_i²+2Σ_e w_e² ≥ 4T²/N + 2T²/r.

Therefore their coefficient of variation squared is bounded below:

 CV² = (Σ λ_i²)/(k μ²)−1 ≥ k/(2r)−1/N.                           (6)

For any positive numbers λ in [a,b_0] of mean μ, expand (λ−a)(b_0−λ)≥0 to obtain E λ²≤(a+b_0)μ−ab_0. It follows that CV²≤ (a+b_0)/μ−ab_0/μ²−1 ≤ (b_0−a)²/(4ab_0)=(κ−1)²/(4κ), by the square inequality max over μ>0 or completing square in 1/μ. This is the standard scalar variance form of the Kantorovich bound.

Combine (6) and §3. For universal arbitrary constraints, κ≤1+ε and hence

 r ≥ k / [2(1/(k+1)+ε²/[4(1+ε)])].                                 (7)

For universal convex constraints, (κ−1)²/(4κ)≤ε and hence

 r ≥ k / [2(1/(k+1)+ε)].                                           (8)

The elementary comparison (x+y)^{-1}≥(1/2)min(x^{-1},y^{-1}) gives claimed Ω orders uniformly in k≥1 and ε∈(0,1). In small k the bound may be below k but is still of the claimed order; rank necessity additionally gives r≥k. At ε=0, both (7),(8) force all k(k+1)/2 edges. The underlying sparsification obstruction is classical (BSS Prop4.2 precursors); the point here is its necessity for the source's weak objective guarantee with one coreset for all constraints.

## 5. Upper, exact cap and algorithmic scope

Choose orthonormal coordinates for V=span(range(A),b) in R^n. Their row vectors u_i∈R^ℓ have Σ u_i u_iᵀ=I. The BSS sparsification theorem (arXiv:0808.0163v3 Thm3.1, explicitly source BDM Lemma 2) gives nonnegative weights on at most O(ℓ/η²) original rows with (1−η)I≤Σ w_i u_i u_iᵀ≤(1+η)I. This version is obtained by rescaling their one-sided bound. It is deterministic polynomial-time in the standard real arithmetic model; we claim no new sampling routine or bit-complexity theorem.

For arbitrary sets use η=ε/(2+ε), so κ≤(1+η)/(1−η)=1+ε. For convex sets use η=√(ε/(1+ε)), giving 1/(1−η²)=1+ε in (5). Thus O((k+1)/ε²) and O((k+1)/ε), respectively, attain the lower orders.

For the cap, the identity lies in the cone generated by u_i u_iᵀ in symmetric ℓ×ℓ matrices of dimension ℓ(ℓ+1)/2. Conic Carathéodory gives coefficients on at most that many rows (and at most n) exactly reproducing the Gram matrix. For completeness, if a positive representation has more nonzero terms than this dimension, choose a nontrivial linear dependence among active matrices, choose its sign to have a positive coefficient, and subtract maximal multiple maintaining all weights nonnegative until one coefficient vanishes. Repeat. The selected objective equals the original on every point x. Thus taking the better cap/sparsifier proves (3), with k+1≤2k and universal constants. For arbitrary sets the coreset minima might fail to exist even when original minima exist (e.g. a nonclosed set); our comparison is stated whenever both minimizers exist, source argmin model. If desired restrict to compact parameter sets; upper and lower orders unchanged. For convex constraints whose feasible residual image is closed, positivity on V gives weighted coercivity on residuals and ensures both minima exist. No improvement to original nonconvex optimization complexity is implied.

## 6. Constraint-aware convex existence has exact 2k scale instead

To further disambiguate the weak coreset question, suppose convex X is known beforehand and an attained original minimizer x* may be used in constructing the coreset. Write a_i∈R^d for the feature row as column, r_i=a_iᵀx*−b_i; set g=Σ a_i r_i (one half-gradient). All a_i r_i belong to the k-dimensional row-span. Retain any k row vectors forming a basis, assigning each weight 1/2. Subtract their half-weight gradient contribution from g. The remaining vector is a nonnegative combination of all a_i r_i (weights 1/2 on the basis, 1 on others). By conic Carathéodory in dimension k, it is a nonnegative combination of at most k of them. Add those weights to the retained basis. Total support≤2k and all retained weights strictly positive. Weighted gradient equals g exactly at x*, and weighted quadratic form has kernel ker A since it retains a row basis.

Because X convex and x* original optimum, <g,x−x*>≥0 for all x∈X. This is also the first-order condition for weighted optimum. Directly,

 E_W(x)−E_W(x*) = 2<g,x−x*>+||W^{1/2}A(x−x*)||²≥0.

If any x is a coreset minimizer, the last term is zero; retaining rank k implies A(x−x*)=0. Hence each minimizer is also an exact original minimizer. This works for arbitrary n including n<2k, with support≤min(n,2k). It requires no strong cost preservation and no approximation parameter. It is an existence result conditional on knowing/computing x*, not a shortcut to finding the full constrained optimizer. In ordinary unconstrained regression this is also applicable, but we do not claim novelty beyond prior low-dimensional gradient compression.

For sharpness with the all-minimizers convention, take A=[I_k;−I_k], b all ones, X=R^k. Original point x*=0, E(x)=2k+2||x||². If some coordinate has neither row retained, the coreset objective is independent of it and has arbitrarily bad minimizers. Therefore at least one row per coordinate necessary. A coordinate with exactly one row retained has coreset minimizing x_i=+1 or −1 regardless of that row's positive weight. Every minimizing x then has ||x||² at least number of singly retained coordinates. To guarantee relative error 1+ε, there can be no more than floor(ε k) singly retained coordinates, so r≥2k−floor(ε k). The bound is exact for zero error (2k) and of order k uniformly for 0<ε<1. If one allows arbitrary favorable tie selection that inspects the original problem, the all-minimizer lower need not hold when both coordinate rows are omitted; we explicitly do not claim that alternate quantifier. The universal lower of §4 uses strict residual-wrong minima and avoids this issue for all nonempty selected incidence data.

## 7. Source interpretation and limited conclusions

The source algorithm is constraint-independent and Theorem 1 establishes its guarantee for arbitrary sets, so (3) proves optimal asymptotic support there. The convex class is a meaningful distinct structural regime with an exponent exactly one. We credit all strong sparsification, Kantorovich, Carathéodory and unconstrained regression ingredients as prior. The equivalence of universal weak optimization performance to spectral distortion and its exact convex square-loss form are what connects those ingredients to the source question. The known-solution construction highlights why a lower bound phrased only as existence of a subset for one convex instance is the wrong interpretation of their conjectured growing 1/ε factor. No general solution of the constraint-aware arbitrary nonconvex size problem is claimed, nor arbitrary randomized per-instance (not simultaneous) guarantees, nor exact optimal constants of (3). The theorem is fully mathematical, not an empirical assertion about learning, and is open to independent cold mathematical and current-priority audit.
