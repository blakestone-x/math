# Strict boundary-slope Minkowski inequality and uniqueness of maximal torsion stress at fixed perimeter or diameter

Two independent internal mathematical/source audits passed; priority provisional. No external publication or physical engineering claim.

## 1. Source and prior

Michiel van den Berg, Dorin Bucur, Mickaël Nahon, *Shape optimisation of the maximum of the gradient of the torsion function on convex sets*, [arXiv:2610.08408](https://arxiv.org/abs/2610.08408), latest v2 October 23, 2026, [full text](https://arxiv.org/html/2610.08408v2). Theorem 4(ii), physical introduction and §6 lines 877–884, already proves closure of aligned planar fixed-perimeter maximizers under convex Minkowski combination, and the introduction explicitly leaves uniqueness undecided. Proposition 19, Eq.26 and lines 894–909, gives existence, geometric characterization and Minkowski closure of aligned fixed-diameter maximizers in EVERY d>=2. Proposition 20 Eq.27 gives existence of a circumradius-constrained chorded-ball optimizer. Theorem 3 gives a flat neighborhood of each fail point of every inward maximizer, including local exclusion of another fail point. We use these exact theorems, not claim their existence, slope comparison, or Minkowski closure as new.

A. Colesanti, *Brunn–Minkowski inequalities for variational functionals and related problems*, Advances in Mathematics 194 (2005), 105–140, DOI [10.1016/j.aim.2004.06.002](https://doi.org/10.1016/j.aim.2004.06.002), source reference [12], Theorem 20, already supplies the pointwise sqrt-torsion Minkowski inequality used in the proof of source Theorem 4(ii). His classical torsional-rigidity Brunn–Minkowski equality theorem characterizes positive homothetic bodies, but equality of the boundary slope is not automatically equality of the integrated functional: the latter involves another integral inequality. We prove the needed pointwise PDE rigidity directly, explicitly crediting this classical convolution/Hessian framework. The 2005 article abstract confirms equality results; complete text was not retrieved from ScienceDirect in our current search. The direct primary 2024 Frank–Larson arXiv:2201.09605 concerns sharp integrated L² boundary-normal derivative and Lane–Emden ground state BM, not the present maximum boundary stress. Burdzy–Ftouhi–Mariano arXiv:2512.09400 and Huang arXiv:2504.07340 are prior maximum-gradient shape work cited by the source.

Conventional search for source ID, perimeter/diameter maximum torsion stress uniqueness, and strict boundary Minkowski slope found source and related functional BM, not exact uniqueness. Live math repository exact source ID search zero in current pass other than our separately frozen circumradius companion (not a claim about future publication). Specialty indexed searches remain provisional, not priority certification. The contribution is strict boundary-slope rigidity and the resulting uniqueness of the actual optimizers, with all-dimensional diameter and other Minkowski-sublinear constraints, not novelty of the underlying torsion square-root concavity or global integrated BM.

## 2. Statements

For a nonempty bounded open convex D in R^d, d>=2, let w_D be its torsion, solving

    -Delta w_D=1 in D, w_D=0 on boundary D,

and M(D)=||grad w_D||_infinity. Homothety here means translation and positive scalar dilation, without arbitrary rotation.

**Theorem A (strict aligned boundary-slope inequality).** Let A and B be bounded open convex domains in the half-space z>0 whose boundaries contain a relatively open flat neighborhood of 0 in the plane z=0. Put C=(1-t)A+tB for t in (0,1). Denote a=partial_z w_A(0), b=partial_z w_B(0). Then

    partial_z w_C(0) >= (1-t)a+t b,                           (1)

with strict inequality unless A and B are positive homothetic. More precisely, equality implies positive homothety; no assertion of sufficiency for two arbitrarily mismatched marked boundary points of homothetic shapes is needed. If B=c A with the same marked point 0, equality holds by scaling. The weaker nonstrict equal-slope comparison is already used by the source.

**Theorem B (uniqueness).** At every fixed positive perimeter in R^2, and at every fixed positive diameter in R^d, d>=2, there is exactly one maximizer of M up to rigid motion. If a fail point is brought to 0 and its inward normal to e_d, there is exactly one resulting normalized domain, independent of which optimizer and fail point were used. The same uniqueness conclusion holds for fixed circumradius (consistent with the separate circumradius cap theorem), and mean width in every dimension.

More generally, let G be a positive, rigid-motion-invariant, inclusion-monotone, degree-one homogeneous functional on full-dimensional bounded convex bodies, satisfying Minkowski sublinearity

    G((1-t)A+tB) <= (1-t)G(A)+tG(B).                          (2)

If the fixed positive G-level maximization has a maximizer, it is unique in the normalized sense above. Sufficient conditions for existence are Hausdorff continuity on nonempty compact convex sets (including possibly lower-dimensional limits) and G(K)>=c_d diam(K) for every full-dimensional K, for some c_d>0. Thus existence and uniqueness hold for any such continuous coercive G; no assertion for volume, inradius, torsional rigidity, first eigenvalue or surface area in d>=3, because (2) need not hold for their relevant homogeneous normalization.

## 3. Pointwise convolution as a subsolution

We give a complete version of the known convolution argument to retain the differential information necessary for the strict boundary result. Write l_0=1-t, l_1=t; A_0=A, A_1=B; v_i=sqrt(w_{A_i}). These are positive and analytic inside, continuous zero on their boundaries, and concave by classical torsion power-concavity. Define for x in closure C

    V(x)=max{sum_i l_i v_i(x_i): x_i in closure A_i, sum_i l_i x_i=x}.

Compactness gives maximum; V is concave and positive inside C. Every representation of a boundary point of C has both x_i in the corresponding supporting faces of A_i, hence V=0 there. V is continuous in the interior by concavity, and continuous at boundary by compactness of representations and continuity of v_i.

The crucial subsolution property is

    -Delta(V²)<=1 in C                                       (3)

in the viscosity, equivalently distributional, sense. First suppose A_i have smooth convex boundaries. For any x in C, any maximizing pair is interior. In fact x has an interior representation, so if a maximizing pair has one boundary coordinate, move both coordinates a small amount toward that interior representation; the boundary coordinate enters transversely by convexity and supporting plane, acquiring order sqrt(epsilon) by Hopf, and the other coordinate loses only O(epsilon) if inside. Both cannot be boundary because V>0. At an interior maximizing pair the first derivatives of v_i coincide, p=grad v_i(x_i), by stationary variations preserving their weighted mean. If a C² function phi touches V from above at x, compare it, locally, with sum l_i v_i(x_i+(v_i/V)xi), where v_i and V in displacement coefficients are their fixed values at the base points. This comparison function is lower than or equal to V(x+xi), equal at xi=0, because the weighted displacement is xi. Hence grad phi=p and

    Delta phi >= sum_i l_i (v_i/V)^2 Delta v_i.
    
Since -Delta(v_i²)=1, we have

    Delta v_i = -(1/2+|p|²)/v_i.

It follows that Delta phi >= -(1/2+|p|²)/V. Every smooth upper test psi for V² at an interior point is positive locally and sqrt(psi) is an upper test for V. The preceding inequality shows -Delta psi<=1, proving (3).

For general convex A_i, take smooth inner convex exhaustions A_i^j. Such exhaustions follow, e.g., by smooth convex approximation of compact convex subdomains and nesting. The torsions extended by zero increase pointwise to w_{A_i} on their interiors (domain monotonicity, weak PDE convergence, or killed Brownian exit under exhaustion), and are everywhere bounded by torsion of a common enclosing ball. Each interior point of C eventually lies in C_j=(1-t)A_0^j+tA_1^j. The associated V_j increase to V pointwise on C: any optimizing representation at a boundary of one factor can first be interpolated with an interior representation of x and then its interior points approximated using the exhaustions; the interpolated value tends to the original optimum. Concavity yields locally uniform convergence on C (alternatively monotone convergence of continuous functions to continuous V on each compact subset). Thus V_j² converge locally uniformly and (3) passes to limit. For the distributional interpretation one can use the standard equivalence for continuous linear elliptic subsolutions; equivalently integrate the inequalities for mollified subsolutions on interior compact sets. In particular V² is no larger than w_C by maximum principle and its zero boundary values.

For clarity, set H=w_C−V². The sign in (3) gives Delta H<=0. Thus H is nonnegative, continuous on closure C, distributionally superharmonic in C, zero on boundary. Either H is identically zero or H is strictly positive everywhere in C by the strong minimum principle. This extra property, not simply the known pointwise inequality, will produce strict boundary slope.

## 4. Rigidity of identity H=0

Assume H identically zero. We prove A and B homothetic without imposing positive curvature or C² boundaries.

Each v_i is analytic inside and strictly concave. For strictness, if two distinct interior points exhibited equality in concavity, the function would be affine on their segment. Its one-dimensional analytic restriction would then be affine on the entire maximal open chord containing them. Both endpoints of that bounded chord are on boundary, where v_i=0, contradicting positivity inside. Consequently grad v_i is injective: if two gradients were equal, the two supporting inequalities would force affine equality on the segment. We also need some common gradient values with nondegenerate Hessian. Each v_i has a unique interior maximum. Choose an interior ball centered there with strict gap between its center value and maximum on sphere. For all sufficiently small p, maximizing v_i(x)−p·x on this closed ball occurs inside; hence grad v_i=p there. Thus the gradient image contains a neighborhood of p=0 for both i. Sard's theorem applied to the smooth gradient maps excludes a measure-zero set of critical values for each. Choose p_* in the common open neighborhood outside both sets. Its two preimages have negative definite Hessian matrices H_i=D²v_i(x_i), since concavity and nonsingularity. The inverse function theorem, shrinking to a connected open ball U around p_*, gives smooth inverse branches x_i(p), p in U, with H_i negative definite throughout. Injectivity and concavity show these are the unique points with given p.

For p in U, define x=sum l_i x_i(p), and v_i=v_i(x_i(p))>0. The selected pair maximizes the convolution: for any other pair with same weighted mean, the concavity supporting inequalities sum to show its value is no larger. Thus V(x)=sum l_i v_i. The derivative of x with respect to p is sum l_i H_i^{-1}, negative definite and invertible; locally p is a smooth function of x. Differentiate the value V(x) to get grad V(x)=p and

    D²V(x)=(sum_i l_i H_i^{-1})^{-1}.                         (4)

This also follows from H=0 since then V=sqrt(w_C) is smooth positive, but (4) gives the precise Hessian.

As in §3, compare V(x+xi) with sum l_i v_i(x_i+(v_i/V)xi), freezing coefficients at base points. Twice differentiate their local difference minimum, yielding the positive-semidefinite matrix

    K = D² V(x) - sum_i l_i (v_i/V)^2 H_i >=0.                (5)

Because V²=w_C and all three torsions solve the same constant forcing, their Laplacian identities give

    Delta V=-(1/2+|p|²)/V ,
    Delta v_i=-(1/2+|p|²)/v_i .

The trace of K equals zero, so K=0 exactly. This matrix equality forces

    v_0 H_0 = v_1 H_1.                                      (6)

Here are explicit details of this last equality. For any xi, the quadratic form xi^T D²V xi from (4) is the maximum of sum_i l_i u_i^T H_i u_i over displacements u_i with sum l_i u_i=xi: the negative definite H_i make the strictly concave maximization unique, stationarity gives H_i u_i common, and solving for this common vector gives (4). By (5) with K=0, the particular feasible displacements u_i=(v_i/V)xi attain the maximum. Their stationarity therefore implies H_0(v_0/V)xi=H_1(v_1/V)xi for every xi, proving (6).

Let S(p)=v_i H_i, common invertible symmetric negative-definite matrix. The derivative of the inverse gradient map is D_p x_i=H_i^{-1}=v_i S^{-1}. By chain rule,

    D_p log(v_i(x_i(p))) = p^T S(p)^{-1},

the same row vector for i=0,1. Since U is connected, v_1(x_1(p))=c v_0(x_0(p)) for a constant c>0. Consequently D_p x_1=c D_p x_0, so x_1(p)=c x_0(p)+b with a fixed vector b. The range x_0(U) is open; on that open set

    v_1(c x+b)=c v_0(x).                                    (7)

Let B'=(B−b)/c. The functions on both sides of (7) are analytic on the connected convex intersection A∩B', which is nonempty. Identity theorem extends (7) to the whole intersection. If A and B' were different, choose an interior point of one lying outside the closure of the other; one exists since full-dimensional open convex sets are interiors of their closures. From a common interior point move along the segment to that point. The first crossing of the other boundary lies in the original domain's interior. Taking limits in (7) there gives positive torsion square root on one side and zero on the other, contradiction. Therefore A=B', i.e. B=cA+b. This proves the global pointwise rigidity. It uses no unjustified assumption that the integrated torsional-rigidity BM inequality has equality.

## 5. Strict boundary inequality

The aligned half-space assumptions imply a local flat half-ball neighborhood of the origin inside each domain and C. Indeed, any convex domain with a flat face containing a relative neighborhood of the origin contains a convex cone based on that neighborhood and an interior point, and thus a sufficiently small upper half-ball; its opposite half is excluded by support. The torsions are smooth up to this flat patch, with positive inward boundary slopes a,b by Hopf. Write Abar=l_0 a+l_1 b>0. At height s e_d the convolution admits the particular representation x_0=(s a/Abar)e_d, x_1=(s b/Abar)e_d. Their weighted mean is s e_d. Boundary Taylor expansion gives

    liminf_{s->0+} V(s e_d)^2/s >= Abar.                     (8)

If H is nonzero, H>0 everywhere inside. Select an interior ball tangent at the origin, centered r e_d of radius r, within the local half-ball. H has a positive minimum on its concentric radius-r/2 sphere. Compare it on the annulus with the radial harmonic function equal to this minimum on the inner sphere and zero on the outer sphere. Since Delta H<=0 distributionally, maximum principle gives H above this barrier; the barrier inward slope at the origin is strictly positive (log radial in d=2 or power in d>2). Hence liminf_{s->0+} H(s e_d)/s>0. This is Hopf for the continuous weakly superharmonic H, not an assumption that V² has a classical boundary derivative. Together with (8), it yields partial_z w_C(0)>Abar. Otherwise H=0 and §4 gives homothety. This proves Theorem A, including (1) by nonnegativity. If B=c A with same marked origin, C=(l_0+c l_1)A and torsion scaling gives equality.

## 6. Shape uniqueness and scope

Let G satisfy the general assumptions and have an optimizer at G=m>0. For every convex open subset D' of optimizer D, positivity and monotonicity give 0<G(D')<=m. Dilate D' by m/G(D')>=1. Since torsion stress scales linearly under dilation and D optimizes the constraint, M(D')<=M(D). Thus D is an inward maximizer in the exact sense of source Theorem 3.

Given two optimizers A,B, bring chosen fail points to origin and inward normals to e_d by independent rigid motions. Source Theorem 1 ensures existence of fail point; Theorem 3 gives flat face neighborhood and local uniqueness of fail point. Both aligned slopes equal common optimal value M_*>0. Their Minkowski combination C has G(C)<=m by (2). If A,B were not positive homothetic, Theorem A gives M(C)>=partial_z w_C(0)>M_*. Dilating C by m/G(C)>=1 contradicts optimality. Therefore B=c A+b. Rigid invariance and degree-one homogeneity force c=1. The two aligned domains have supporting plane z=0, so b has zero z component. If b≠0, A's origin and −b are two distinct fail points on the same supporting plane. This is impossible: for any two such flat-face fail points p,q, apply nonstrict boundary inequality to the translated copies A−p and A−q. Their Minkowski sum is A−[(1-t)p+tq], and the common support plane normal is e_d. Every point of the segment is a fail point, contradicting local uniqueness within a flat disk around p supplied by Theorem 3. Thus b=0, giving normalized uniqueness. This argument also implies axial rotational symmetry by applying uniqueness after any rotation fixing e_d, but does not assert that no distinct fail point on another supporting face of the same shape can exist.

For planar perimeter, Cauchy's width formula makes perimeter Minkowski linear; source Theorem 4 gives existence. For diameter in every dimension, direct triangle inequality for differences of represented pairs proves (2); diameter monotone and homogeneous, and source Prop19 gives existence. Circumradius has (2) by enclosing-ball Minkowski sum. Its existence is source Prop20 and full shape explicit in separate cap companion. Mean width is a normalized spherical integral of support widths, positive, monotone and linear under Minkowski combination. If p,q realize diameter L, then width in u direction is at least L |u·(p−q)/L|. Integrating over unit sphere gives G>=c_d L. It also is continuous in Hausdorff metric.

More generally under stated continuity and coercivity, a maximizing sequence can be translated into a common bounded ball and Blaschke compactness gives a compact convex Hausdorff limit K. Optimum positive by a rescaled ball and finite uniformly by enclosing-ball torsion and Payne's inequality M²<=2||w||∞ (source Eq4). If K had empty interior, it would lie in a hyperplane, so sequence fits in slabs of widths delta_j->0. Comparison with slab torsion yields ||w_j||∞<=delta_j²/8 and Payne then M_j<=delta_j/2, contradiction. Thus K is full dimensional and G(K)=m by continuity. Full-dimensional convex Hausdorff convergence implies complementary Hausdorff convergence (use a common interior ball and support estimates to sandwich the approximants between homothetic outer/inner copies). Source Theorem 2 gives continuity of M under this convergence, yielding attainment. This establishes existence for mean width and all specified coercive G.

The proof settles the source's explicit planar uniqueness issue and strengthens its all-dimensional diameter Minkowski-closure theorem to uniqueness. It does not determine numerical optimizers, or imply uniqueness for nonlinear constraints not satisfying (2). No accepted erratum, formal verification or external peer review is claimed.
