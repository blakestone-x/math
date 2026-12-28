# Exact curvature-balance characterization and decidability for semialgebraic C² strictly convex norms
Geometry lane 2026-12-28. Three independent cold audits passed; priority provisional. Source Adams–Bogatyi–Frick et al. arXiv:2607.18447v1 Problem4.6. Builds on our separate general C² curvature-balance necessity proof and sufficiency under nondegenerate multi-contact (ND). The genuinely new step is that within this broad semialgebraic class, curvature balance itself enforces ND, eliminating its extra assumption. Thus this is a complete necessary-and-sufficient criterion for all finite-dimensional semialgebraic strictly convex norms C² away from the origin, and an exact decision procedure for explicitly algebraic data. No claim of a simpler list of all such bodies or arbitrary nonsemialgebraic norms.

## Setup and theorem
Auxiliary Euclidean inner product identifies covectors and vectors; gradients and Hessians below are for N, not its square. For every norm-unit x, n_x=DN(x) is dual unit, H_x=D²N(x) positive semidefinite. Let (CB) be existence of uniform finite C such that for all nonzero u, norm-unit x,y_i, and positive λ_i with n_x=Σ λ_i n_{y_i} and n_{y_i}(u)=0 every i,
 H_x(u,u) <= C Σ λ_i H_{y_i}(u,u).
The companion theorem proved CB necessary whenever source intersection property holds. Its converse for strictly convex C² norms required (ND): two independent unit supporting normals annihilating the same nonzero u cannot simultaneously have zero directional Hessian. We prove CB implies ND for semialgebraic norms.

For fixed u, define homogeneous curvature profile K_u(q)=N^*(q)H_{y(q)}(u,u) for nonzero dual covector q with q(u)=0, with y(q) the unique unit support point for q, and K_u(0)=0. Strict convexity gives uniqueness, differentiability gives n_{y(q)}=q/N^*(q). CB implies K_u(q)<=C Σ K_u(q_i) for every finite decomposition q=Σ q_i inside u-perp, by normalizing all dual norms. K_u is nonnegative, even and positively homogeneous; thus its zero set is a linear subspace (closed under all scalars and addition). This also follows from the earlier necessity packet.

## Step 1. Simultaneous flat contacts create a flat equator in a three-dimensional dual slice
Assume CB but fail ND. Normalize u to Euclidean unit. There are independent dual unit normals q1,q2 annihilating u at which K_u vanishes. Let W be the Euclidean 3D subspace spanned by q1,q2,u, treating covectors as vectors via the chosen inner product. Its equator E=W∩u-perp=span(q1,q2) lies wholly in the zero set of K_u. Define for a>=0
 M(a)=max {H_y(u,u): N(y)=1, n_y∈W, |n_y(u)|<=a}.
This is a nonempty compact maximization (the two witnesses are always admissible), M nondecreasing, M(0)=0 and M(a)→0 as a↓0 by compactness and continuity. It is semialgebraic because N is semialgebraic, derivatives of C² semialgebraic functions are semialgebraic, and the graph of this compact maximum is expressed using first-order real quantifiers, eliminated by Tarski–Seidenberg. All constants, including W and u, may be real parameters here.

## Step 2. The curvature scale cannot vanish linearly or faster; hence M(a)~c a^θ with 0<θ<1
We provide a quotient argument so this step works in every ambient dimension, not just d=3.
Let π_W be Euclidean orthogonal projection. Define the quotient norm Q(v)=min_{z∈W-perp} N(v+z), v∈W. A lift x(v) minimizing exists by coercivity; for v≠0 it is unique by strict convexity (two distinct minimizers at same positive norm would have smaller-norm midpoint). Q is a norm, strictly convex: for two different Q-unit vectors take their distinct N-unit minimizing lifts, whose midpoint has strictly smaller N, hence smaller Q. Minimizer lifts vary continuously for v≠0 by boundedness on compact neighborhoods, subsequential limits and uniqueness.

At a minimizing lift x, DN(x) vanishes on W-perp by differentiability, so it lies in W. Convex support gives Q(v+h)>=Q(v)+DN(x)(h) for h∈W, by applying support inequality to all lifts of v+h. Conversely Q(v+h)<=N(x+h)=Q(v)+DN(x)(h)+O(|h|²), so Q is differentiable there and DQ(v)=DN(x(v)) restricted to W (continuous). Fix a flat unit support point y with n_y∈E (e.g. one of q1 witnesses), put v0=π_W y. We have v0≠0 and y=x(v0): for any lift y+z with z∈W-perp, N(y+z)>=n_y(y+z)=1. Also n_y(v0)=1 and n_y(u)=0. The affine line v0+s u never passes through 0. Along a small interval s∈[0,s0], define F(s)=Q(v0+s u). It is strictly convex (the vectors v0+s u cannot be positive collinear for different s because n_y(v0+s u)=1), differentiable, and F'(0)=0; thus A(s)=F'(s)>0 for s>0. Indeed equality of derivatives at two distinct s for a differentiable convex function would make it affine between them.

F' is locally Lipschitz: the lifts x(s) stay in a compact set away from 0, so upper Taylor bounds in both directions give for small h
 F(s+h)<=F(s)+F'(s)h+Lh²/2,
with uniform L, while convexity supplies lower affine bound; swapping s,s+h yields 0<=F'(s+h)−F'(s)<=Lh for h>0. At a.e. s, A' exists and upper Taylor at x(s) gives
 0<=A'(s)<=D²N(x(s))(u,u)
 = H_{x(s)/N(x(s))}(u,u)/N(x(s)) <= C0 M(A(s)).
Here A(s)=DN(x(s))(u), the normal lies in W, and N(x(s))=F(s) stays bounded away from zero. The first inequality via second-order expansion of F at differentiability points of its derivative; integrating the local derivative yields F(s+h)=F(s)+A(s)h+A'(s)h²/2+o(h²). If M(a)<=C1 a for all sufficiently small a, this implies A'<=C0 C1 A a.e. near s=0. A absolutely continuous and A(0)=0 give A(s)=0 by Gronwall, contradicting strict positivity. In particular M(a)>0 for all a>0 (otherwise monotonicity makes it vanish on a neighborhood).

By the standard semialgebraic growth dichotomy / Puiseux asymptotic for a positive one-variable semialgebraic function tending to zero at an endpoint, M(a)~c a^θ as a↓0 for constants c>0, θ positive rational. The preceding contradiction excludes θ>=1. Thus 0<θ<1. Only this monomial-asymptotic step uses semialgebraicity; all preceding arguments require strict convexity and C² smoothness only.

## Step 3. Rotation plus CB contradicts a sublinear monomial curvature scale
For sufficiently small a>0 take an attaining unit point x for M(a), with dual unit n=n_x∈W and |n·u|<=a. All Euclidean norms of dual unit normals are bounded above and below by positive constants depending only on N. Let q=n/|n| and q0 its unit normalized projection into E. Then |q·u|=O(a), q0 well-defined. Choose δ>0 tending to zero with a, δ≫a, and rotate q0 in the plane E by angle δ to a Euclidean unit vector q_y. The angle between q and q_y is Θ(δ), since q·q_y=√(1−(q·u)²)cosδ. In the plane H=span(q,q_y) choose Euclidean unit q_z=(q−〈q,q_y〉q_y)/|q−〈q,q_y〉q_y|, so
 q=cos(angle)q_y+sin(angle)q_z,
with positive coefficients. We have q_y annihilating u and |q_z·u|=O(a/δ). Let u' be the Euclidean unit vector in W normal to H with positive dot product with u. Projection of u onto H has norm |q_z·u|, hence |u'−u|=O(a/δ).

Normalize q_y,q_z by dual norms to get supporting normals n_y,n_z at unique N-unit points y,z. Both annihilate u', and n=λ_y n_y+λ_z n_z where λ_y=O(1), λ_z=O(δ) (strictly positive). Also n_y∈E ⇒ H_y(u,u)=0, and n_z∈W with |n_z(u)|=O(a/δ). Let L bound all H_v operator norms on the unit sphere. For any PSD quadratic form, the square root satisfies triangle inequality; therefore
 H_x(u,u) <=2 H_x(u',u')+2L|u−u'|²,
 H_y(u',u') <= L|u−u'|²,
 H_z(u',u') <=2M(C2 a/δ)+2L|u−u'|².
Combining with CB for the exact two-term decomposition and common tangent u' yields a uniform C3,C4
 M(a) <= C3[(a/δ)²+δ M(C4 a/δ)].
Now choose δ=a^κ with 0<κ<1−θ/2 (also κ<1). Then (a/δ)²=a^{2(1−κ)}=o(a^θ), and
 δ M(C4 a/δ)~c C4^θ a^{κ+(1−κ)θ}=o(a^θ)
because θ<1 and κ>0. Contradiction to M(a)~c a^θ. No simultaneous independent flat contacts exist. ND follows.

## Step 4. Exact criterion and algorithmic consequence
The two earlier companion theorems now apply: IP⇒CB for any C² norm; CB⇒ND as proved above for semialgebraic strictly convex C²; CB+ND⇒IP by projected-ascent/mountain-pass proof. Thus IP iff CB for this entire class.

Moreover if input norm and auxiliary real constants have an effective semialgebraic description over rational/algebraic coefficients, deciding CB is a finite first-order real closed field problem. It suffices to consider independent decompositions with m<=d−1 terms for nonzero u: any positive decomposition with larger/dependent terms can eliminate linear relations without increasing weighted nonnegative curvature cost, as in the necessity packet. Thus failure persists in an independent decomposition. Quantify the finite real variables x,y_i,u,λ_i and C (or equivalently all decompositions with m<=d−1, no independence restriction needed on those), using semialgebraic derivative formulas. Tarski quantifier elimination decides existence of C. Dimension 1 trivial; dimension 2 at most one independent common-tangent normal, giving CB automatically (unit dual normals and strict convexity force same unit point). No complexity bound or practical algorithm performance asserted.

Prior: Adams et al. Problem4.6 original and Ilyukhin known cases credited; real algebraic geometry Puiseux/growth dichotomy and Tarski–Seidenberg standard, not new. Prior direct source-ID gate clear; targeted direct WRS, Physics Commons, Diderot, Hexagon, LTS and conventional search found no equivalent criterion. This result does not resolve unrestricted nonsemialgebraic or nonsmooth norm classification, nor explicitly assert that every semialgebraic CB norm has uniformly positive curvature (the criterion is exact, not simplified into a curvature list).
Conventional targeted prior gate 2026-12-28: exact source title + semialgebraic norm curvature, intersection property + normed spaces + semialgebraic curvature Adams, and intersection property + curvature balance norm balls. Returned only source, author/course pages, bibliographic copies and unrelated binary intersection/Mazur properties; no equivalent characterization. Direct topical registry checks were completed, no exact equivalent found; historical priority provisional.