# Schneider's mixed-Hessian support conjecture for analytic convex functions and one arbitrary C¹ function

We prove the full support characterization for mixed Hessian measures conjectured by Schneider (in its equivalent functional form stated by van Handel and Wang, Conjecture 1.15 of arXiv:2507.20082v1) in every dimension for tuples of real-analytic convex functions, and more generally for n−1 real-analytic convex functions and one arbitrary C¹ convex function. The last function need not have a continuous Hessian, an absolutely continuous Hessian measure, or a Lipschitz gradient. The decisive mechanism is a fixed maximal tight subset in the linear Hall criterion on a dense analytic regular locus. Its gradient fibers are affine planes; vanishing of the mixed Hessian measure makes the continuous gradient of the last function constant along these fibers, including across the analytic exceptional set. We obtain a locally fixed subset witnessing the geometric non-extremality, rather than only the pointwise rank defect of smooth Hessians.

## 1. Context and statement

Let \Omega⊂R^n be an open convex set, n≥2. A convex function here is finite on \Omega; it can also be viewed as the restriction of a proper convex function on R^n with \Omega in its effective domain, as in the source. Let f_1,...,f_n be convex on \Omega, and for a subset I⊂{1,...,n} put f_I=\sum_{i∈I}f_i (empty sum zero).

For a convex function F and x∈\Omega, let L(F,x) be the largest convex subset of \Omega on which F is affine and in whose relative interior x lies; this is the exact notation of van Handel–Wang, §1.4.2. Write \bar L(F,x)=span(L(F,x)-x). In particular any affine disk through x contained in \Omega on which F is affine is contained in L(F,x), so its direction space is contained in \bar L(F,x). The source's definition of an extreme point for a tuple is
\[
x\text{ is }(f_1,\ldots,f_n)\text{-extreme}
\quad\Longleftrightarrow\quad
\dim\bar L(f_I,x)^\perp\ge |I|\quad\text{for every }I\subseteq\{1,\ldots,n\}.       \tag{1}
\]
The orthogonal complement is taken in R^n. Let H_{f_1,\ldots,f_n} denote the mixed Hessian measure, normalized so that for smooth convex functions its density is the mixed discriminant
\[
 \frac{dH_{f_1,\ldots,f_n}}{dx}
 =\mathsf D_n(\nabla² f_1,\ldots,\nabla² f_n),                       \tag{2}
\]
where \mathsf D_n is the symmetric multilinear polarization of the ordinary determinant (\mathsf D_n(A,\ldots,A)=\det A). For arbitrary finite convex functions the source defines this measure by continuity under local uniform convergence, agreeing with polarization of the Monge–Ampère measure.

Their Conjecture 1.15 asserts
\[
 \operatorname{supp} H_{f_1,\ldots,f_n}
 \overset{?}=\operatorname{cl}_{\Omega}
  \{x\in\Omega:x\text{ is }(f_1,\ldots,f_n)\text{-extreme}\}.         \tag{3}
\]
The closure and support are relative to \Omega. The source Corollary 1.16 already proves the inclusion from left to right for all convex functions and the full equality for repeated-function tuples (f,...,f,g), including all tuples in dimension two. We do not claim these antecedents. The question remains nontrivial for arbitrary distinct smooth tuples in higher dimensions; the source explicitly identifies the analytic-to-geometric obstacle and the failure of a natural dimension induction.

**Theorem 1.** If f_1,...,f_{n-1} are real analytic and convex on \Omega, and f_n is convex and continuously differentiable on \Omega, then (3) holds.

More precisely, if D⊂\Omega is any nonempty open convex region on which H_{f_1,\ldots,f_n} vanishes, there is one nonempty subset I of {1,...,n}, fixed throughout D, such that at every x∈D the sum f_I is affine on an affine disk through x of dimension at least n−|I|+1. In fact every such x lies on a corresponding affine plane along which the sum is affine on all of its intersection with D. Consequently every x∈D fails (1) for the same subset I.

This gives a full affirmative solution of the functional conjecture in the stated mixed regularity class, which includes arbitrary analytic tuples in all dimensions. It is not a claim that all smooth convex tuples, all nonsmooth tuples, or all convex-body mixed area measures are covered.

## 2. Two linear-algebra facts for positive semidefinite Hessians

We give the exact finite-dimensional facts used below.

**Lemma 2.1 (Hall criterion).** Given positive semidefinite symmetric n×n matrices A_1,...,A_n, write U_i=range(A_i). Then
\[
 \mathsf D_n(A_1,\ldots,A_n)>0
 \quad\Longleftrightarrow\quad
 \dim\sum_{i∈I}U_i\ge |I|\text{ for every }I\subseteq\{1,\ldots,n\}.   \tag{4}
\]

To verify this, choose a spectral rank-one decomposition of each A_i into positive multiples of vv^T with the vectors spanning U_i. Expanding by multilinearity, the mixed discriminant is a sum of nonnegative terms proportional to squared determinants of one selected vector from each decomposition. It is positive precisely when independent representatives can be selected from the subspaces U_i. This remains equivalent if one selects vectors from their spanning sets, by multilinear expansion of any independent representative determinant. The subspace form of Hall–Rado states that such independent representatives exist if and only if the dimension condition in (4) holds. Here is an elementary induction proof if desired: if a proper nonempty subset I is tight, choose representatives inside its sum by induction and solve for the remaining representatives in the quotient by that sum, where the rank condition follows by appending I to any remaining subset. If no such subset is tight, choose any nonzero vector in the last subspace and pass to the quotient by that line for the other subspaces; each proper nonempty sum loses at most one dimension, so the rank condition persists by the strict inequality hypothesis. The singleton base case is immediate. Necessity follows from the independence of the representatives themselves.

For positive semidefinite matrices the sum of the ranges equals the range of their sum: the kernel of a sum is the intersection of the kernels, as follows from its nonnegative quadratic forms, and taking orthogonal complements gives the assertion.

**Lemma 2.2 (maximal tight set and one-slot cofactor).** Let A_1,...,A_{n-1} be positive semidefinite, and suppose they satisfy the independent-representative rank conditions for every subset of these n−1 indices. For J in this index set call J tight if
\[
 \dim U_J=|J|,\qquad U_J=\sum_{j∈J}\operatorname{range}(A_j).
\]
The empty set is tight. There is a unique maximal tight set J_*, containing every tight set. Define B by the linear cofactor identity on symmetric matrices H:
\[
 \mathsf D_n(A_1,\ldots,A_{n-1},H)=\operatorname{tr}(BH).
\]
Then B is positive semidefinite and
\[
 \ker B=U_{J_*},\qquad \operatorname{range}(B)=U_{J_*}^{\perp}.     \tag{5}
\]

Indeed rank of subspace sums is submodular: for sets I,J the sum of ranks of their union and intersection is at most the sum of their ranks, because U_{I\cap J}⊂U_I∩U_J. If both sets are tight, the rank lower bounds on union and intersection make both tight as well. Hence the union of all tight sets remains tight and is the unique maximal one. The cofactor B is nonnegative as a quadratic form by expanding the last slot vv^T and applying nonnegativity of mixed discriminants. Append the subspace span(v) to the first n−1 in (4). Every subset not involving that last vector already satisfies the rank condition. A subset I plus the last vector fails precisely when I is tight and v lies in U_I (including v=0 and the empty I). Thus \mathsf D_n(A_1,\ldots,A_{n-1},vv^T)=0 exactly when v lies in the union of the spans of tight sets, which equals U_{J_*}. This proves (5), using that for a positive semidefinite matrix zero quadratic form is equivalent to membership in its kernel.

In particular, if A_i depend real analytically on x, B is a real-analytic matrix field (its entries are polynomial expressions in those matrices).

## 3. Affine gradient fibers of analytic convex functions

We isolate the needed global geometry of a single analytic convex function.

**Lemma 3.1.** Let F be convex and real analytic on an open convex region D⊂R^n, and let r=max_D rank \nabla²F. On a dense open set of rank-r points the gradient fiber through x contains a relatively open disk in the affine plane x+ker\nabla²F(x), of dimension n−r. The function F is affine, with gradient \nabla F(x), on the entire plane intersection (x+ker\nabla²F(x))∩D. At every point x of D, including the possible lower-rank points, there exists an affine plane of dimension n−r through x with the same full-intersection affine property.

If r=0, the Hessian vanishes identically and the assertion is immediate. Otherwise a nonzero r×r analytic minor has a dense open nonzero locus. The rank r is maximal and is constant in a neighborhood of any point therein. The constant-rank theorem applied to \nabla F gives a local fiber through x which is a smooth submanifold of dimension n−r, with tangent \ker\nabla²F(x) at x. For any y with \nabla F(y)=\nabla F(x)=p, the support inequalities in both directions show that
\[
 F(y)=F(x)+p\cdot(y-x).
\]
Conversely this equality at any y implies p is supporting there and therefore \nabla F(y)=p by differentiability. Thus the full gradient fiber is the convex contact set of this supporting affine function. For every y in that contact set, taking the segment from x to y and examining its tangent at x in the local fiber shows y−x lies in its tangent space. Conversely the local fiber is a smooth (n−r)-dimensional submanifold of that (n−r)-dimensional affine plane, so contains a relatively open disk around x in the plane. This last assertion follows from a local manifold chart and the ordinary inverse function theorem on the tangent-plane coordinates. In particular x is in its relative interior and its tangential directions are exactly the indicated kernel.

The restriction of the analytic F minus the support affine function to this plane is analytic on the connected open convex intersection of the plane with D. It vanishes on the disk, hence identically on the full intersection. The supporting-gradient argument above shows gradient p at every point there.

For an arbitrary x∈D, choose x_k→x in the dense rank-r locus. The planes of dimension n−r from the first part have a convergent subsequence of direction spaces in the compact Grassmannian. Fix a small ball around x compactly contained in D. For all large k their affine plane disks of a common positive radius about x_k lie in D, where F equals the support affine function with gradient \nabla F(x_k). Passing to the limit on each disk point by choosing converging directions in the planes and using continuity of F and \nabla F gives the same affine property on the limiting disk through x. Analytic continuation on its plane gives the full-intersection assertion. This proves Lemma 3.1.

We will apply this lemma also when F=sum of analytic functions. The hypotheses on D permit its repeated application locally; the plane may depend on x, but its dimension and (later) the witnessing subset of indices will not depend on x.

## 4. Keeping track of the last nonsmooth Hessian as a matrix measure

Let the first n−1 functions be analytic and set A_i(x)=\nabla² f_i(x). They are smooth positive semidefinite matrix fields on \Omega. Let B(x) be their mixed cofactor from Lemma 2.2's trace formula (defined whether or not the rank conditions hold). It is real analytic and positive semidefinite by nonnegativity of mixed discriminants on positive semidefinite arguments.

The last convex function f_n has a distributional Hessian M=D² f_n which is a symmetric positive semidefinite matrix-valued locally finite measure. This standard elementary property follows from convexity: each directional second derivative is a nonnegative distribution and therefore a Radon measure; polarizing directions gives the matrix entries, and their positivity provides domination by the trace. Thus there is a positive locally finite measure \lambda=\operatorname{tr}M and a symmetric \lambda-measurable positive semidefinite matrix m(x) of trace one \lambda-almost everywhere such that M=m\,d\lambda (if \lambda=0 on a region the statement there is vacuous).

The exact mixed Hessian identity on \Omega is
\[
 H_{f_1,\ldots,f_n}=\operatorname{tr}(B M)
                 =\operatorname{tr}(B(x)m(x))\,d\lambda(x).         \tag{6}
\]
Here the product uses the smooth matrix field B and the matrix measure M. To verify this with no regularity assumed beyond local finiteness and convexity for the last function, take a compact subset of \Omega and mollify f_n with a smooth nonnegative approximate identity supported in balls whose radii shrink to zero and stay inside the domain on a neighborhood of that compact set. The mollifications are smooth convex functions and converge locally uniformly to f_n. Their ordinary Hessians converge weakly in the sense of measures to the distributional Hessian M (on compact subsets, the matrix entries are convolutions of the corresponding locally finite measures). The other functions are fixed smooth, so (2) gives the trace formula for the mollified tuple. Multiplying test functions by the smooth B and passing to the distributional limit gives the right side of (6). The mixed Hessian measures converge weakly to the mixed measure in the source by their defining local-uniform continuity (equivalently by polarization and the classical local weak continuity of the Monge–Ampère measure for convex functions). Thus the left side also has that limit, proving (6).

Now suppose H_{f_1,\ldots,f_n}=0 on an open region. The integrand on the right side of (6) is nonnegative. Consequently
\[
 \operatorname{range}(m(x))\subseteq\ker B(x)
          \quad\text{for }\lambda\text{-almost every }x
          \text{ in that region}.                                 \tag{7}
\]
For two positive semidefinite matrices, a zero trace of their product implies the range inclusion: indeed \operatorname{tr}(B m)=\|B^{1/2}m^{1/2}\|_{\mathrm{HS}}², so the product of their square roots vanishes. We will use (7) as a statement about the whole Hessian measure of f_n, not just its pointwise a.e. Hessian density.

## 5. Proof of the support characterization

Fix a nonempty open convex region D⊂\Omega on which H_{f_1,\ldots,f_n}(D)=0. We will produce the subset I in Theorem 1 uniformly throughout D. Work with all subsets J of the first n−1 indices and their analytic sums
\[
 F_J=\sum_{j∈J}f_j,\qquad
 r_J=\max_{x∈D}\operatorname{rank}\nabla² F_J(x).
\]
For each J with r_J>0 choose a single r_J-order minor of \nabla²F_J that is not identically zero on D (it exists at a point attaining the maximum rank). Let \mathcal U⊂D be the intersection of the nonzero loci of these finitely many chosen minors, imposing no condition when r_J=0. This is an open dense set by the identity theorem for real-analytic functions on the connected open D. On it all these ranks equal their fixed numerical maxima. We use chosen minors, not merely ranks, so that their restrictions to a line starting at a regular point have the nonvanishing property needed later.

### 5.1. An analytic subset already fails the rank condition

If r_J<|J| for some nonempty J among the first n−1 indices, apply Lemma 3.1 to F_J. At every x∈D there is an affine plane of dimension n−r_J≥n−|J|+1 through x on which F_J is affine on its full intersection with D. In particular this same subset J witnesses failure of (1) throughout D. This case needs no condition on the last function beyond convexity.

### 5.2. All analytic rank conditions hold on the common regular locus

Otherwise r_J≥|J| for all subsets of the first n−1 indices. At every x∈\mathcal U, Lemma 2.2 applies to the matrices A_i(x). The collection of tight index sets is precisely those J for which r_J=|J|, and hence the maximal tight set J_* is the same at every point of \mathcal U. Put
\[
 F=F_{J_*},\qquad r=r_{J_*}=|J_*|.
\]
This includes the case J_* empty, with F=0 and r=0. Since the ranges of positive semidefinite matrices add by taking the range of their sum, equation (5) gives
\[
 \ker B(x)=\operatorname{range}(\nabla²F(x)),\qquad
 \operatorname{range}(B(x))=\ker\nabla²F(x),\qquad x∈\mathcal U.      \tag{8}
\]

Write G=\nabla f_n, which is continuous by the C¹ hypothesis. Its distributional derivative DG is exactly the Hessian matrix measure M. From (7)–(8), for every smooth vector field X on \mathcal U satisfying X(x)∈\ker\nabla²F(x), we have
\[
 DG\,X=0\qquad\text{as a vector-valued measure locally in }\mathcal U.             \tag{9}
\]
Indeed m(x) has range in the orthogonal complement of X(x), and by symmetry m(x)X(x)=0 \lambda-a.e.; smooth multiplication gives (9).

We show that this measure identity makes G constant locally along every gradient fiber of F on \mathcal U, despite possibly singular Hessian of f_n. Fix x∈\mathcal U. If r=0 the following coordinates have no first block; otherwise use the constant-rank theorem for the analytic gradient \nabla F of constant rank r on a neighborhood of x. It gives local domain coordinates (p,z) in a product of small open boxes of dimensions r and n−r respectively, with a smooth diffeomorphism \Xi into \mathcal U, such that the fibers of \nabla F correspond to the slices with p fixed. Thus
\[
 X_i(\Xi(p,z))=\partial_{z_i}\Xi(p,z)
\]
defines smooth vector fields tangent to these fibers; their values lie in \ker\nabla²F. By (9), DG X_i=0 for each i.

Here we explicitly justify the change of variables for the distributional derivative. For a compactly supported smooth scalar test function \psi in the coordinate box, mollify each component of G on a neighborhood of the corresponding compact image under \Xi. Write G_\varepsilon for these smooth functions. Since G is continuous, the mollifications converge locally uniformly to G, and their distributional derivatives converge to the matrix measure DG. Ordinary integration by parts for smooth functions gives
\[
 -\int G_\varepsilon(\Xi(p,z))\,\partial_{z_i}\psi(p,z)\,dp\,dz
 =\int DG_\varepsilon(\Xi(p,z))\,\partial_{z_i}\Xi(p,z)\,
                  \psi(p,z)\,dp\,dz .
\]
On the right change variables back to x; the smooth compact factor multiplying the measure DG_\varepsilon(x)X_i(x) is \psi(\Xi^{-1}x)|\det D\Xi^{-1}(x)|. Weak convergence therefore makes the right side tend to zero by (9). The left side tends to the same expression with G in place of G_\varepsilon. We have proved
\[
 \partial_{z_i}(G\circ\Xi)=0
 \quad\text{in distributions for every }i.
\]
A continuous function on a product box with all z-partial derivatives zero in distributions is independent of z, by local mollification in the box and continuity (or by testing against product test functions and the one-dimensional distributional fact successively). Therefore G is constant on the local fiber slices. This proves the desired local statement. In particular no pointwise second differentiability of f_n has been invoked.

By Lemma 3.1, through the chosen regular x there is an affine plane P_x=x+\ker\nabla²F(x) of dimension n−r on which F is affine on the entire intersection P_x∩D. We claim that G is constant on all of this intersection as well. Fix y∈P_x∩D and consider the segment from x to y. Each previously selected analytic minor restricts to a real-analytic function of the line parameter in an open interval around this closed segment, because the segment lies compactly inside the open convex D. It is nonzero at x. Hence each has only finitely many zeros on the closed segment: by analyticity a sequence of distinct zeros with accumulation there would force the restricted function to vanish identically, contradicting its value at x. Since finitely many minors were selected, the segment belongs to \mathcal U except at finitely many points. At every regular point on that segment the plane direction P_x−x is contained in the kernel of \nabla²F: F is affine on the plane near that point, and its positive semidefinite Hessian has zero quadratic form and hence zero action in every such direction. Since the kernel at a regular point has exactly dimension n−r, the plane direction is the entire kernel there. Thus a local part of the segment lies in the constant-rank fiber of F, and the local statement just proved makes G constant on its regular subsegments. At each exceptional point the continuous G has the same value from both adjacent subsegments. Hence G remains constant on the whole segment. This holds for every y in P_x∩D, proving the claim.

Consequently f_n is affine with gradient G(x) on all of P_x∩D, by integrating its constant gradient along the segments from x. The sum F+f_n is therefore affine on that plane. Its dimension is n−r=n−|J_*|. The subset
\[
 I=J_*\cup\{n\}                                                     \tag{10}
\]
has |I|=r+1, so the dimension is exactly n−|I|+1 as required, at every regular x.

Finally take any x∈D, including singular points of the analytic minors. Choose a sequence x_k∈\mathcal U tending to x and a subsequence of the associated affine plane direction spaces converging to a space V of dimension n−r. For any y∈(x+V)∩D, choose y_k=x_k+v_k with v_k∈P_{x_k}−x_k and v_k→y−x (orthogonal projections onto the converging subspaces suffice). For large k, y_k∈D because D is open. The full plane-intersection affine identities give
\[
 (F+f_n)(y_k)=(F+f_n)(x_k)
              +\nabla(F+f_n)(x_k)\cdot(y_k-x_k).
\]
The gradient of the sum is continuous since the first part is analytic and f_n is C¹. Taking the limit proves exactly the same affine identity at y. Thus the whole plane intersection (x+V)∩D is affine for the sum of the same subset I from (10). In particular some relative open disk about x lies there, and
\[
 \dim\bar L(f_I,x)^\perp\le r=|I|-1.
\]
The defining extreme condition (1) fails throughout D.

This completes the proof of the stronger fixed-subset statement in both cases. Now any point outside the support of H has an open ball D⊂\Omega around it on which H(D)=0. The preceding result excludes every extreme point from that ball; hence the point is outside the closure of the set of extreme points. This is the reverse inclusion in (3). Together with the general upper inclusion in the source Corollary 1.16 it proves Theorem 1.

Several features of the proof are worth emphasizing. The ranks of all analytic sums are simultaneously fixed on a dense open locus; thus the deficient subset cannot switch between unrelated analytic rank regions. The last C¹ gradient is not assumed to have a pointwise Hessian: the trace identity (6) controls its full matrix Hessian measure, including any singular part. The local affine-fiber conclusion comes from the distributional coordinate argument and then continuity of the gradient through the finitely many analytic-minor exceptional points on each line. These uses of analyticity and C¹ continuity are the actual reasons for the stated regularity hypotheses.

## 6. Independent C¹,¹ check by a rank lemma (optional alternative)

For additional perspective we give a shorter alternative final step when the last function is locally C¹,¹, so its Hessian is an essentially bounded matrix density. In the second case of §5, equations (7)–(8) imply for almost every x∈D that the ranges of \nabla² f_n and \nabla²F both lie in the r-dimensional space \operatorname{range}\nabla²F, and the analytic exceptional set is Lebesgue null. Thus the C¹,¹ convex sum Q=F+f_n has Hessian rank at most r almost everywhere on D. The following elementary rank lemma gives the needed disks without passing along analytic fibers.

**Lemma 6.1.** If Q is locally C¹,¹ convex on an open convex D⊂R^n and rank \nabla² Q≤r almost everywhere, then at every x∈D the affine contact face L(Q,x) has direction dimension at least n−r.

Suppose otherwise and subtract the supporting affine function at x, making Q≥0 with Q(x)=0. The maximal relative-interior affine contact face through x is the minimal face at x of this zero set, so if a line segment lies in the zero set with x in its relative interior, its direction is contained in \bar L(Q,x) by the defining maximality. Choose a linear space E of dimension r+1 transverse to \bar L(Q,x), possible under the assumed dimension defect. Then x is an extreme point of the zero set in x+E: a nontrivial segment in that section with x in its interior would give a direction in both spaces. Choose a closed small radius-\eta slice ball about x inside D, and consider its compact contact subset on the boundary sphere. The point x is outside the convex hull of that contact subset, since it is extreme in the zero set and no boundary-sphere point equals x. If the contact subset is nonempty, strict separation in the slice gives a linear functional \ell with \ell(x)=0 and \ell positive on the entire contact subset. A sufficiently small positive multiple of \ell added to Q then makes it strictly positive on the whole boundary sphere: near the contact subset the linear term is positive, and on the compact remainder Q has a strictly positive minimum. If the contact subset is empty, no tilt is needed. The value at x is zero. Thus there is a strict positive boundary gap for Q plus a fixed linear tilt, which remains true after small perturbations of the linear slope. It follows that for every slope in a nonempty open ball of E, the corresponding tilted restriction of Q to the slice ball has an interior minimizer, so its E-gradient takes that slope as a value. The strict boundary gap also persists when the whole slice ball is translated slightly in E^\perp, by continuity of Q on a compact neighborhood and translation of the same affine tilt.

Since the ambient rank restriction holds a.e., Fubini's theorem selects one of these nearby parallel slices on which the restricted Hessian, i.e. the compression to E, has rank at most r a.e. in dimension r+1. More explicitly the ambient second derivative exists almost everywhere because \nabla Q is locally Lipschitz; on a.e. parallel slice at almost every point where it exists, it is the derivative of the restricted Lipschitz E-gradient in tangent directions. Its determinant is therefore zero a.e. on the chosen slice. The area formula for that Lipschitz gradient map forces its image to have (r+1)-dimensional Lebesgue measure zero. This contradicts the open ball of attained slopes just established. The lemma follows.

Apply Lemma 6.1 to Q with r=|J_*| to obtain local affine disks at all points, using the same subset I=J_*∪{n}. This proves the requisite non-extremality in the locally C¹,¹ subclass independently of the distributional fiber argument in §5. The main C¹ result is stronger; Lemma 6.1 does not give an alternative proof for a merely C¹ function with potentially singular Hessian measure.

## 7. Source and exact scope

* R. van Handel and S. Wang, *On Minkowski's monotonicity problem*, arXiv:2507.20082v1, https://arxiv.org/html/2507.20082v1. Definition 1.14 and Conjecture 1.15 give (1) and (3) verbatim in functional form. Corollary 1.16 supplies the general upper inclusion and the repeated-function full equality; this is our essential prior for the direction not reproved. Remark 1.12 explains explicitly why the smooth mixed-area case is not a trivial matrix characterization. Section 1.4.2 gives (2), cites Trudinger–Wang's weak continuity theorem and explains the equivalence with mixed area measures. Section 1.5 identifies a genuine failure of naive projection induction in higher dimensions. Our proof avoids it by a fixed analytic tight subset and distributional gradient transport.
* The constant-rank theorem, convex supporting contacts, analytic identity theorem, Hall–Rado independent-subspace criterion, polarization and local-uniform weak continuity of convex Monge–Ampère measures, and the area formula in the optional C¹,¹ lemma are standard ingredients. They have been supplied or explicitly invoked above; no new general theorem for them is asserted.
* In the geometric interpretation, the affine planes of the analytic subset also carry the affine restriction of the remaining C¹ function, not merely a zero determinant at the point. The result is for n−1 analytic functions and one C¹ on the open domain. The argument does not extend automatically to several arbitrary C¹ functions, switching smooth rank-defect subsets, or a discontinuous last gradient; no claim for these remaining cases or for the unrestricted higher-dimensional Schneider conjecture is made.

Current exact-source screening: the primary arXiv:2507.20082v1 Conjecture 1.15 and Corollary 1.16 were directly checked, and current related sources were screened for the analytic-plus-one-C¹ scope. Full live registry scans at 06:58 UTC on 2027-01-02 covered 14,045 WRS and 5,356 AIRR records and returned no exact alias match. The independent director's broad current canonical repository gate passed. Four independent cold mathematical reconstructions (director and three reviewers) found no gap in the 28,805-byte mathematical manuscript, including the distributional Hessian transport and the independent rank-slice argument. These are internal proof reconstructions, not external peer review or formal proof certification.
