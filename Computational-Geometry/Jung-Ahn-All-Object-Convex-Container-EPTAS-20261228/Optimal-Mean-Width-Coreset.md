# Fully polynomial approximation and optimal-order object coresets for mean-width translation covers

Two independent mathematical audits passed; companion to Jung–Ahn ESA 2026, Smallest Convex Hulls of Polygons, DOI 10.4230/LIPIcs.ESA.2026.44, direct HTML https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.44/LIPIcs.ESA.2026.44.html. The source Appendix A treats planar translation perimeter for fixed number k of input polygons. This companion gives a fixed-dimension FPTAS for an arbitrary number of objects and improves the earlier translation object coreset cardinality from O_d(ε^−(d²−1)) to Θ_d(ε^−((d−1)/2)) in the worst case for first intrinsic volume only. The sparse dual LP insight is independently due to the Hypercube worker in its cold audit of the original coreset; explicit proof and rational quadrature supplied here. The lower bound already holds for rational line segments and applies to optimum-value whole-object coresets. No volume improvement, rigid-motion claim or new named open-problem count. This supersedes the unpublished Lipschitz-only quadrature version.

Prior attribution: Ahn–Bae–Cheong–Gudmundsson–Tokuyama–Vigneron, A Generalization of the Convex Kakeya Problem, arXiv:1209.2171, direct PDF https://arxiv.org/pdf/1209.2171 §1, §7 Theorem 16 and p12, explicitly notes convexity of translation perimeter for arbitrary planar figures and solves it exactly for centrally symmetric families by common-center placement. Ahn–Cheong, Algorithmica 62 (2012) 464–479 (direct author preprint https://papers.otfried.org/ac-atcfm-09.pdf pp2–3) explicitly proves convexity of translation perimeter for arbitrarily many planar figures, exact near-linear algorithms for two polygons, and rigid approximations for two figures. Their orientation sampling and per-object point ε-kernels are different. Classical mean-width approximation of a ball by inscribed polytopes has the same exponent, and Glasauer–Gruber, Asymptotic estimates for best and stepwise approximation of convex bodies III, https://www.tha.de/~glasauer/publ/glasgrub.pdf Theorem 1, gives sharper asymptotic constants. We credit that lower-bound geometry; its direct transfer to segments is elementary and prior-derived. Distinct upper is optimal-order whole-object coreset for general nonsymmetric families via sparse LP dual and universal quadrature. In all dimensions the same common-center proof applies to mean width of symmetric objects, a direct prior mechanism and not new here. Current ESA2026 fixed-k algorithms may have better k-fixed/ε dependence. Standard Farkas lemma, rational LP polynomial-time solvability, basic feasible solutions and Cauchy mean-width formula are not new. The earlier volume coreset uses every extreme Farkas circuit; the present smaller core uses only those needed by a linear quadrature optimum. Related convex intersecting polygon FPTAS concerns meeting each object, not containment of independently translated objects; disjoint packing results concern nonoverlap. Direct searches for arbitrary translation covers, mean-width FPTAS and object coreset found no exact matching general result; dedicated registry and current repository screening inherited from the two parent manuscripts, plus independent prior lane pending for this specific improvement. This is priority-qualified.

## 1. Statement

Fix d≥2. Input a nonempty finite indexed family P=(P_1,...,P_k) of nonempty convex polytopes given by finite rational vertex lists in R^d (arbitrary affine dimensions, overlapping allowed), and rational 0<ε≤1. Let

 OPT(P)=min_{t_i∈R^d} W(conv ∪_i(P_i+t_i)),

where W(K)=∫_{S^{d−1}} w_K(u)dσ(u), σ surface measure (constant normalization irrelevant), and w_K(u)=h_K(u)+h_K(−u). Equivalently minimize V_1 or normalized mean width; for d=2 this objective is proportional to perimeter with the intrinsic-volume convention also for segments.

There is a deterministic algorithm with polynomial running time in total input bit length and 1/ε (degree may depend on fixed d), outputting rational translations with objective ≤(1+ε)OPT(P). There is also a deterministic algorithm in the same class outputting a nonempty subfamily P'⊂P with at most min(k,C_d ε^−((d−1)/2)) original whole objects and

 OPT(P')≤OPT(P)≤(1+ε) OPT(P').

Conversely for every sufficiently small ε>0 some finite rational segment family requires at least c_d ε^−((d−1)/2) objects in any such coreset. Thus the worst-case order is sharp. The coreset preserves optimum value approximately, but is not claimed to preserve every nearly optimal placement or exact feasible full-body shape. An optimal discrete quadrature cover of the full family has exactly the same optimum quadrature value as the core; solving the full placement LP again recovers all translations. If all objects points, every point can be placed at one location, both objectives zero, any one object suffices. No nondegeneracy/genuine interior assumption is needed.

The d=1 case is exact: interval length is maximum of the input diameters, align left endpoints and retain one object attaining the maximum. We therefore discuss d≥2.

## 2. Rational finite direction quadrature with uniform *relative* accuracy

Every nonempty compact convex K has diameter D and w_K(v)=h_{K−K}(v) for v∈R^d. Therefore w_K≥0, positively homogeneous, even, bounded by D||v||, globally D-Lipschitz. If D>0 choose diameter pair direction e, then w_K(u)≥D|e·u| on sphere. Rotational invariance gives

 W(K) ≥ a_d D,    a_d=∫_{S^{d−1}} |e_1·u| dσ(u)>0.

For an elementary explicitly rational positive lower bound on a_d: integrate over the radial image of the entire +e_1 face of the cube [-1,1]^d, on which u_1≥1/sqrt d and surface Jacobian ≥d^(-d/2). Thus a_d≥2^(d−1)d^(-(d+1)/2)≥d^(-(d+1)), say. This bound is valid even when K is a segment; for D=0 all widths vanish.

Parametrize sphere up to area-null boundaries by radial projection of the 2d faces of cube [-1,1]^d. Each face is coordinatized v=(±1,y) up to permutation, y∈[-1,1]^(d−1). The surface Jacobian of v/||v|| is ||v||^−d: its induced Gram matrix is ||v||^−2 I−||v||^−4 yy^T, determinant ||v||^−2d since ||v||²−|y|²=1. Positive homogeneity therefore gives

 W(K)= sum_faces ∫_{[-1,1]^(d−1)} w_K(v) ||v||^−(d+1) dy.

Use a product partition into q equal cells per coordinate on each face, midpoints v_j rational, m=2d q^(d−1) including opposite pairs. For q odd, all ±e_i occur among the midpoints (not essential for placement LP but ensures bounded candidate container for the coreset LP). We show second-order O_d(D/q²) quadrature uniformly even for nonsmooth K.

**One-dimensional derivative-variation lemma.** If f is Lipschitz on [-1,1] and its a.e. derivative v=f' has bounded variation, the composite midpoint rule Q_q f has error

 |∫f−Q_q f| ≤ (2/q)² TV(v).

Indeed on every mesh cell J=[a,b] of length ℓ with midpoint m, choose p between the essential lower and upper values of v over the open cell. Absolute continuity gives |f(x)−f(m)−p(x−m)|≤ℓ osc_ess(v;J°)≤ℓ TV(v;J°) for all x∈J. The affine term integrates to ℓ f(m), so error ≤ℓ² TV(v;J°). Summing disjoint open cells bounds sum of variations by total variation; endpoint jump atoms not needed. This argument also covers a constant derivative and any nondifferentiable midpoint.

For each face and every fixed choice of the other coordinates, write f(x)=g(x) w(x) with w(x)=w_K(v(x)), g(x)=||v(x)||^−(d+1). Width as support function of K−K is convex on the affine coordinate line. Thus w is Lipschitz with |w'|≤D, and its a.e. derivative is monotone with total variation ≤2D, regardless of polytope or curvature. Moreover |w|≤sqrt d D and TV(w)≤2D. The factor g is smooth with ||g||∞, ||g'||∞, ||g''||∞ all bounded by explicit dimension constants uniformly over choices of other coordinates, because norm²≥1. For example ||g||≤1, ||g'||≤d+1, ||g''||≤(d+1)(d+4). Using f'=gw'+g'w a.e. and TV(ab)≤||a||∞TV(b)+||b||∞TV(a), we obtain TV(f')≤C_d D, with a computable rational dimension constant (replace sqrt d by d). Hence one-coordinate midpoint quadrature has uniform error ≤C_d D/q².

The multidimensional integral is tensor product of the d−1 coordinate integral operators I_j. Midpoint quadrature is product Q_j. Expand ∏ I_j−∏ Q_j as telescoping sum, each term has one I_j−Q_j and other factors ordinary integrals or quadratures. Their operator norms for sup norm are exactly2, all commute over different coordinates. The previous uniform-coordinate estimate implies face error ≤(d−1)2^(d−2) C_d D/q². Sum 2d faces. No dependence on number of vertices or minimal width.

Choose an explicitly rational tolerance 0<η<1/2, e.g. η=ε/4. Choose smallest odd q above C'_d/sqrtη, equivalently via rational square comparison q²η≥(C'_d)², with sufficiently large integer C'_d depending only d using the explicit a_d lower bound. Thus m=O_d(η^−((d−1)/2)). Then unrounded midpoint sum approximates W within η W/2. We require rational weights: α_j=(2/q)^(d−1) ||v_j||^−(d+1)>0. Since 1≤||v_j||≤sqrt d, each factor is between d^(-(d+1)/2) and1. Compute a positive dyadic rational approximation of that factor within absolute δ_d η (δ_d sufficiently small rational depending only d), by rational bisection or interval square-root computation applied to rational norm square. Use the exact same approximating factor on opposite pairs. This needs O_d(log(1/η)) fractional bits; multiplying by (2/q)^(d−1) gives bit length O_d(log(1/η)). Sum of weight errors times widths ≤2d·2^(d−1) δ_d η sqrt d D≤η W/2 by choosing δ_d from the explicit a_d bound. Thus, uniformly for every nonempty compact convex K (no normalization or diameter bound imposed),

 (1−η) W(K)≤ W_q(K):=∑_{j=1}^m b_j w_K(v_j)≤(1+η) W(K),

where rational b_j>0, b_{−j}=b_j. Exact equality at zero diameter. The unnormalized vectors cause no problem, since the extra ||v||^-1 factor is explicitly included. By symmetry,

 W_q(K)=∑_j c_j h_K(v_j),  c_j=2b_j>0,  ∑_j c_j v_j=0.

These are rational coefficients. Pairing makes the objective translation invariant and nonnegative even for a container whose supports can be negative.

## 3. FPTAS by lifted placement linear program

Given rational vertices, evaluate s_{ij}=max_{x vertex of P_i} v_j·x exactly. Rational bit length polynomial in input and log(1/ε). The support of the hull of translated objects in direction v_j is exactly max_i(s_{ij}+v_j·t_i). Introduce m real offsets H_j and k translation vectors t_i, solve rational LP

 minimize c·H
 subject to H_j ≥ s_{ij}+v_j·t_i, for every i,j.                 (LP)

Any placements are feasible with actual supports H. Conversely for any feasible pair (H,t), actual hull K has h_K(v_j)≤H_j, so positivity implies W_q(K)≤c·H. Consequently this LP minimum is exactly min W_q over all placements. LP feasible (take all t_i=0 and large H); bounded below by nonnegativity of W_q(K). A finite optimal rational solution exists by standard linear programming. Optional fix t_1=0 to remove translations; not needed. The system has m+kd variables, km inequalities. Exact rational LP solvable in time polynomial in bit length of matrix and right-hand side; supports obtained by O(m n) fixed-dimensional rational dot products where n is total vertices. Thus genuine FPTAS in rational bit model and not merely RealRAM. Given optimal LP placements t, for any feasible comparison t*,

 W(K_t) ≤ W_q(K_t)/(1−η) ≤ W_q(K_t*)/(1−η) ≤ (1+η)/(1−η) W(K_t*).

Taking infimum yields claimed ratio ≤1+ε for η=ε/4, 0<ε≤1 (indeed 2η/(1−η)≤2ε/3≤ε). No need to compute irrational true surface integral. Attainment of true optimum follows by fixing first translation, using W≥a_d diam to bound translations for all near-minimizing hulls, compactness and continuity (support uniformly continuous in translation variables). If point-only family, zero objective and LP optimum still works.

## 4. Eliminate translations and retain only the sparse dual witness

Let U have jth row v_j^T, and define centered positive dependence polytope

 Λ={λ∈R^m: λ≥0, U^T λ=0, ∑_j λ_j=1}.

It is nonempty (opposite pairs), compact. By Farkas lemma, for each object i, existence of t_i with U t_i≤H−s_i is equivalent to λ·H≥λ·s_i for all λ∈Λ. Indeed either there is a feasible t_i, or there is a nonnegative multiplier with zero U^T and negative multiplier dot RHS, normalized by its positive sum. It suffices to use vertices λ^a of Λ; every linear functional on Λ minimized at a vertex. Each vertex has support size at most d+1, since the augmented columns (v_j,1) on its support must be independent: otherwise a nonzero support dependence permits sufficiently small signed perturbations preserving all equalities and positivity, contradicting extremality. Conversely every feasible λ on independent support is a vertex (any convex decomposition necessarily has zero outside support and independent equations force same λ). Enumerate all ≤d+1 support subsets, solve the fixed-size rational equations and retain unique feasible positive candidates. This takes O_d(m^(d+1)) subsets, polynomial coefficient lengths; solve exact even when directions repeated/dependent. For each a set M_a=max_i λ^a·s_i and store any maximizing original object index i(a). Thus (LP) projects exactly to

 minimize c·H over free H∈R^m, with λ^a·H≥M_a for all a.       (P)

The dual is

 maximize ∑_a M_a y_a over y_a≥0, subject to ∑_a y_a λ^a=c.    (D)

Feasibility of opposite pair circuits or LP strong duality gives nonempty dual. (P) feasible with finite optimum, so (D) has a finite attained optimum equal to it. Here (D) has standard-form nonnegative variables and m equality equations. It has an optimum with at most m positive coefficients: choose optimal basic feasible solution, or directly choose an optimum with minimum support. If more than m positive columns, take nonzero dependence on that support and move both directions by tiny amounts until one reaches zero. Optimality forces objective unchanged in both local directions, so endpoint of motion with at least one coordinate zero remains optimal, contradiction. The motion exists because dependence among λ columns has sum of coefficients zero (all λ normalized), hence has both signs. Rational algorithms can compute such a solution: first solve exact rational dual LP; support-reduce via rational linear dependencies as described, or use standard rational basic-optimum algorithm. In support reduction no hidden bit blowup is required: at most number of columns rational steps, each null direction computed from a basis of columns via bounded-size minors and integral scaling. Every current rational vector's common denominator at each step multiplies by at most one integral direction entry, with polynomial bit length. After polynomially many steps all entries therefore have polynomial bit length. Alternatively a lexicographic secondary vertex selection by at most number of variables rational LPs produces an optimal basic solution in polynomial time; (D) is actually bounded since sum y_a=sum c_j fixed.

Retain objects i(a) for all a with y_a>0, remove duplicates; P' nonempty (c≠0) and size≤m. For this subfamily, projected right-hand sides M'_a≤M_a everywhere and equality whenever y_a>0. The full optimum ≥ reduced optimum by dropping objects. But same y feasible for reduced dual (constraint columns unchanged), with same objective as full optimum. Weak duality then gives reduced optimum ≥ full optimum. Therefore exact equality of the quadrature-optimal values, call it D_q(P')=D_q(P). This selection preserves actual original objects, not merely a subset of their vertices or constraint fragments. It also handles opt=0 without requiring a particular diameter witness. Converting through uniform quadrature gives

 OPT(P)≤D_q(P)/(1−η)=D_q(P')/(1−η)≤(1+η)/(1−η) OPT(P').

The reverse OPT(P')≤OPT(P) immediate. Thus core cardinality O_d(ε^−((d−1)/2)), with polynomial-time rational construction. This is optimum-value coreset, not universal preservation of all H feasible sets (which the previous larger all-circuit core did give).

## 5. Matching worst-case coreset lower bound for rational line segments

We reproduce a simple cap-count proof of the relevant classical inscribed-ball mean-width lower bound and explicitly transfer it to translation covers. Let σ be sphere surface measure and A_d=σ(S^{d−1}). For each ε∈(0,1/4], choose a finite δ-net of rational unit vectors a_i∈S^{d−1} with δ²≤ε (Euclidean chordal distance). Existence: rational unit vectors dense by stereographic rational parametrization from Q^(d−1), and compactness admits finite subcover; if desired a finite construction by cube-face grid rational approximations. Rational segment P_i=[−a_i/2,a_i/2] has length1. All centers may be translated to coincide at0. For any subfamily J, every feasible translated hull must have width at u at least max_{i∈J}|u·a_i|, because it contains one translate of each segment and widths are translation invariant. The coincident-center hull K_J realizes equality in every direction by symmetry. Thus

 OPT(J)=∫ max_{i∈J}|u·a_i| dσ(u).

This is exactly the earlier centrally symmetric placement principle of Ahn et al. Thm16, extended to arbitrary dimension by the same pointwise argument. For the entire net, max_i |u·a_i|≥1−δ²/2≥1−ε/2, so OPT(P)≥A_d(1−ε/2).

For a subfamily of m≥1 objects, let B_J={±a_i:i∈J} be ≤2m points on sphere. Define r_J(u)=dist(u,B_J) in Euclidean chords. Then exact equality

 1−max_i|u·a_i| = r_J(u)²/2.

For any sphere point a and 0<r≤1/2, cap {u:||u−a||<r} has measure ≤C_d^cap r^(d−1), as follows from rotation a=e_d and graph u_d=sqrt(1−|y|²) over tangent-plane ball |y|<r; surface Jacobian 1/sqrt(1−|y|²)≤2. Choose r=c_d m^−1/(d−1)≤1/2 with c_d>0 sufficiently small that 2m C_d^cap r^(d−1)≤A_d/2. At least half of surface measure then has r_J(u)≥r, by finite union bound. Consequently

 1−OPT(J)/A_d ≥ r²/4 ≥ c'_d m^−2/(d−1).

If J is a (1+ε) optimum-value coreset, then OPT(J)≥OPT(P)/(1+ε)≥A_d(1−ε/2)/(1+ε), so 1−OPT(J)/A_d≤(3ε/2)/(1+ε)≤3ε/2. Combining yields m≥c''_d ε^−((d−1)/2). This holds even for input consisting entirely of rational 1D segments. No independent rotations permitted: with rotations every line segment could align identically and lower would not hold. Together with §4, exact worst-case order Θ_d(ε^−((d−1)/2)). The lower bound is geometrically a direct consequence of classical approximation of a ball and the prior common-center optimum, not a claim to have discovered spherical quantization.

## 6. Scope and limits

The original fixed-normal all-Farkas-circuit coreset had O_d(m^(d+1)) objects and works for every container shape in the selected normal family, enabling nonlinear volume approximation. The smaller dual-selected core is objective-specific; it uses linear mean-width quadrature and cannot simply be asserted for volume. Likewise no analogous Farkas reduction is given for each object independently rotated, since rotational containment is no longer jointly affine in translation and offset variables. The FPTAS applies rational vertex input and arbitrary overlap allowed; no disjointness, movement continuity, nonconvex exact objective, or variable ambient dimension guarantee. It does not claim exact polynomial-time optimization of the true (unrounded) mean-width function. Parent source fixed-k and prior centrally symmetric exact results remain credited; this is a stronger general algorithmic companion, not a first conjecture-solve count. Independent cold review and specialty priority required before any release.