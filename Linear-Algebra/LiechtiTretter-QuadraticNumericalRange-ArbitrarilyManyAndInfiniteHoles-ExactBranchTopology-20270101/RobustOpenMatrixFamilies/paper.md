# Arbitrarily many quadratic numerical range holes persist under arbitrary matrix perturbations

Blake Stone — January 1, 2027

## Abstract

In the preceding exact branched-coefficient construction, quadratic numerical ranges of matrices with just two blocks have arbitrarily many holes and bounded operators can have infinitely many, even when both blocks are nonscalar. We now establish a separate robustness result: for every \(h\ge1\) and every finite block size \(p\ge h+2,\ q\ge1\), there is a nonempty open set in the space of **all** complex \((p+q)\times(p+q)\) matrices, with that fixed two-block decomposition, whose quadratic numerical ranges have at least \(h\) distinct holes. In particular the phenomenon does not depend on retaining diagonal or rank-one blocks, exact eigenvalue coincidences at fixed compressions, or an equality constraint on the entries. The proof slightly expands the convex coefficient polygon to make each prescribed double-root compression transverse, continues the compression by the real implicit function theorem under arbitrary matrix perturbation, and constructs continuous root loops whose winding numbers keep the formerly excluded midpoints in distinct bounded complementary components. We include the two-vertex degenerate polygon case, where transversality must use both coefficients rather than a fixed-apex-weight argument.

## 1. Scope and statement

For a complex matrix with the fixed orthogonal decomposition \(\mathbb C^p\oplus\mathbb C^q\), let
\[
 M=\begin{pmatrix}A&B\\ C&D\end{pmatrix},\qquad
 W^2(M)=\bigcup_{\|f\|=\|g\|=1}
 \sigma\left(
 \begin{pmatrix}
 \langle Af,f\rangle &\langle Bg,f\rangle\\
 \langle Cf,g\rangle &\langle Dg,g\rangle
 \end{pmatrix}\right).
 \tag{1}
\]
The inner product is linear in its first argument. The union is compact in finite dimensions. A hole means a bounded connected component of its planar complement.

Liechti–Tretter [LT] settled the longstanding existence question for a hole in a QNR in December 2026 (actual Theorem 2.2 and Proposition 2.5); they also give many holes in higher-block numerical ranges (actual Propositions 3.6 and 3.9 for three blocks). The previous two-block paper [S] gives exact \(h\) holes on \(\mathbb C^{h+2}\oplus\mathbb C\), at least \(h\) holes with arbitrary larger blocks, and countably infinitely many in bounded operators with only two blocks. Those results are prior to this companion. We use their circular separators and excluded points as proven ingredients. The new question here is the stability of the multiple-hole construction under unrestricted entrywise perturbations, not another existence proof for a single hole or a new exact finite count.

**Theorem 1 (open multiple-hole families).** For every integer \(h\ge1\) and integers \(p\ge h+2,\ q\ge1\), there exist a matrix \(M_*\) with this fixed two-block decomposition and a number \(\eta>0\) such that for every complex matrix \(M\) on the same space,
\[
 \|M-M_*\|_{\rm op}<\eta
 \quad\Longrightarrow\quad
 \#\{\text{holes of }W^2(M)\}\ge h .
 \tag{2}
\]
The perturbation can alter every entry, including all off-diagonal blocks; it need not preserve adjoint symmetry, normality, rank or any original coefficient convention. Thus the set of such matrices has nonempty interior (and positive Lebesgue measure in the ambient real vector space). The result includes fixed block sizes with both \(p,q\ge2\).

We prove no upper bound on the perturbed hole number, and no claim about minimal dimensions or stability of infinitely many holes at once. The radius in (2) is for a fixed finite construction, with no quantitative uniformity as \(h\) increases.

## 2. Recall of the exact circular seed

Put \(m=h+1\ge2\) and choose
\[
 0<a\le r_1<\cdots<r_m\le b<1,\qquad b<2a.
\]
For example use distinct rational numbers in \([1/2,3/4]\). Define
\[
 t_j=r_j^2,\quad q_j=\frac{t_j}{1-t_j},\quad
 w_j=-q_j+2i\sqrt{q_j(1+q_j)}
                    =\frac{-t_j+2ir_j}{1-t_j}.
 \tag{3}
\]
The first block of the seed is \(\operatorname{diag}(1,w_1,\ldots,w_m)\), with extra copies of any \(w_j\) if \(p>m+1\). Let the resulting list of non-apex entries, including repetitions, be \(w_1^0,\ldots,w_{p-1}^0\). Off-diagonal blocks are \(B_0=e_0^{(p)}(e_0^{(q)})^*\), \(C_0=B_0^*\), where \(e_0^{(l)}\) denotes the first standard unit vector in \(\mathbb C^l\). For \(q=1\) take \(D_0=0\); for \(q\ge2\) take \(D_0=\operatorname{diag}(0,\epsilon+iL,\ldots,\epsilon+iL)\) with the large positive \(L\) and sufficiently small positive \(\epsilon\) given by [S, §5]. Let \(M_0\) denote this matrix.

We will always use \(g=e_0^{(q)}\) when exhibiting loops. For \(f\) with squared moduli \(v=(v_0,\ldots,v_{p-1})\), \(v_i\ge0,\ \sum v_i=1\), its compressed characteristic polynomial at the seed is
\[
 P_{0,v}(\lambda)=\lambda^2-z(v)\lambda-t(v),\qquad
 t(v)=v_0,\quad z(v)=v_0+\sum_{i\ge1}v_i w_i^0 .
 \tag{4}
\]
All such \(v\) are attainable and the pair \((t,z)\) ranges over the convex hull of \((1,1)\) and the points \((0,w_i^0)\). At the coefficient \((t_j,2ir_j)\) the polynomial is \((\lambda-ir_j)^2\), by (3). For adjacent indices the convex segment consists of the polynomials
\[
 (1-s)(\lambda-ir_j)^2+s(\lambda-ir_{j+1})^2,\qquad 0\le s\le1.
 \tag{5}
\]
Writing \(d_j=r_{j+1}-r_j>0\), the roots are
\[
 \lambda^\pm_{0,j}(s)=i(r_j+s d_j)\pm d_j\sqrt{s(1-s)} .
 \tag{6}
\]
They trace the two semicircles of diameter \([ir_j,ir_{j+1}]\). Write
\[
 \xi_j=i(r_j+r_{j+1})/2,\qquad R_j=d_j/2,\qquad
 \Gamma_j=\{|\lambda-\xi_j|=R_j\}.
\]
Thus \(\Gamma_j\subset W^2(M_0)\). The midpoint \(\xi_j\) is excluded from the **entire** QNR, by [S, Lemma 3] when \(q=1\), and the uniform real-offset padding exclusion [S, Eq. (22), §5] when \(q\ge2\). We use these actual excluded points, not merely absence from one family of compressed eigenvalues. The consecutive closed disks have disjoint interiors and any \(\xi_l\), \(l\ne j\), is strictly outside the disk of \(\Gamma_j\).

We record explicitly the elementary continuity property needed to preserve those exclusions.

**Lemma 2.** For fixed finite \(p,q\), the map from matrices \(M\) to \(W^2(M)\) is continuous for the Hausdorff metric on nonempty compact subsets of the plane. If \(\xi\notin W^2(M_0)\), then \(\xi\notin W^2(M)\) for every matrix \(M\) sufficiently close to \(M_0\).

*Proof.* The entries of each compressed matrix are uniformly continuous in \(M,f,g\), and the unit spheres of \(f,g\) are compact. The two roots of a monic quadratic depend continuously as an unordered multiset on its coefficients. One elementary quantitative proof uses the formula \(\lambda=(T\pm\sqrt{\Delta})/2\) with \(T\) the trace and \(\Delta=T^2-4D_{\rm et}\), where \(D_{\rm et}\) is the determinant. For square roots \(u^2=\Delta,\ v^2=\Delta'\), choose the sign of \(v\) so that \(|u-v|\le |u+v|\); then \(|u-v|^2\le |(u-v)(u+v)|=|\Delta-\Delta'|\). The two paired roots differ by at most \((|T-T'|+\sqrt{|\Delta-\Delta'|})/2\). Trace and determinant are uniformly Lipschitz on bounded coefficient sets. Applying this at the *same* \(f,g\) for two matrices and taking both Hausdorff directions proves continuity. The distance of a point outside a compact set is strictly positive, yielding the exclusion. \(\square\)

## 3. Slightly expanded coefficient polygon

Let \(c=(p-1)^{-1}\sum_{i\ge1} w_i^0\) be the centroid with repetitions, and for a small positive real number \(\delta\) put
\[
 w_i' = c+(1+\delta)(w_i^0-c),\quad i=1,\ldots,p-1.
 \tag{7}
\]
Construct \(M_*\) by replacing the non-apex first-block diagonal entries of \(M_0\) by these \(w_i'\), leaving all other entries unchanged. By Lemma 2 choose \(\delta>0\) so small that every \(\xi_j\) remains excluded. Because there are finitely many midpoints, a single such \(\delta\) works.

For each \(j\), the original \(w_j\) lies in the relative interior of the expanded polygon: indeed take one index \(i(j)\) with \(w_{i(j)}^0=w_j\), and use the representation
\[
 w_j=\frac{w_{i(j)}'}{1+\delta}
               +\frac{\delta}{1+\delta}c,\qquad
 c=\frac1{p-1}\sum_{i\ge1}w_i'.
 \tag{8}
\]
This convex combination assigns a strictly positive weight to **every** \(i\ge1\). Set \(v_0^j=t_j\) and multiply the weights of (8) by \(1-t_j>0\) to define \(v_i^j,\ i\ge1\). Every coordinate of \(v^j\) is strictly positive and these coordinates sum to one. The coefficients at \(M_*,v^j,g=e_0\) are still exactly \((t_j,2ir_j)\), so the selected compressions remain double-rooted, and the interpolation \((1-s)v^j+s v^{j+1}\) still gives (5) at \(M_*\).

The expansion is needed to vary the squared-coordinate weights locally in both signs. At \(M_0\) a branch point would lie on a boundary segment and need not survive an arbitrary perturbation within the same compression parameter family.

## 4. Transversality and persistence of the compressed double roots

Let \(\mathcal S^\circ=\{v\in(0,\infty)^p:\sum v_i=1\}\) be the open probability simplex in its affine hull. Set \(f(v)=(\sqrt{v_i})_{i=0}^{p-1}\) with positive real coordinates, and continue to keep \(g=e_0^{(q)}\) fixed. For an arbitrary complex matrix \(M\), write \(P_{M,v}\) for the monic characteristic polynomial of this \(2\times2\) compression. Its coefficients depend smoothly on \((M,v)\) (matrix entries considered as real and imaginary parts). Let
\[
 \mathscr D(M,v)=T(M,v)^2-4D_{\rm et}(M,v)\in\mathbb C
 \tag{9}
\]
be its discriminant.

**Lemma 3 (two real independent directions).** At every \((M_*,v^j)\), the derivative of the map \(v\mapsto\mathscr D(M_*,v)\), restricted to the tangent space of \(\mathcal S^\circ\), has real rank two.

*Proof.* At \(M_*\), put \(t=v_0\), \(z=t+\sum_{i\ge1}v_iw_i'\), so (9) equals \(z^2+4t\). At \(v^j\) we have \(t=t_j,z=2ir_j\ne0\).

When \(m\ge3\), the \(w_j\)'s are not collinear: the graph \(Y=2\sqrt{q(1+q)}\) is strictly concave in \(q>0\), so any three points with distinct \(q\)'s are noncollinear. Homothety preserves this property. Varying two weights among three noncollinear entries while conserving their sum and fixing \(t\) gives two independent real directions in \(dz\in\mathbb C\). The differential \(2z\,dz\) is a real isomorphism on those directions, proving rank two.

For \(m=2\) the fixed-\(t\) slice is merely a line, so a different argument is needed. In a neighborhood of each positive simplex vector we may independently vary \(t\) and the averaged entry \(w=z-t\) divided by \(1-t\) along the chord direction \(d=w_2^0-w_1^0\ne0\). More explicitly, hold the positive ratios among repeated entries within each group fixed; varying the total weights of the two groups, together with \(v_0=t\), gives a two-dimensional smooth local parameterization
\[
 z=t+(1-t)w,\quad w\in w_j+\mathbb R d
\]
near \(t_j,w_j\). The derivative in \(w\) of the discriminant \(D(t,w)=(t+(1-t)w)^2+4t\) is multiplication by \(2z(1-t)\ne0\). Its positive-imaginary double-root locus in the full \((t,w)\) domain is the smooth curve
\[
 W(t)=\frac{-t+2i\sqrt t}{1-t},\qquad D(t,W(t))=0,\quad 0<t<1.
\]
Thus the two restricted derivatives, in \(t\) and along \(d\), are proportional by the same nonzero complex factor to \(-W'(t_j)\) and \(d\), respectively. They are real-linearly independent: in coordinates \((q,Y)\) with \(q=t/(1-t)\), this compares the tangent to the strictly concave differentiable graph \(Y=2\sqrt{q(1+q)}\) at an endpoint of a chord with the chord itself. The chord slope between two distinct arguments lies strictly between the two endpoint derivatives (integrate the strictly decreasing derivative); hence is not equal to either. The transformation \(q(t)\) has strictly positive derivative, and flipping the sign of the real coordinate is immaterial to independence. This establishes the result for \(m=2\). \(\square\)

By Lemma 3 select two tangent parameter directions at each branch point and use them as local coordinates on a two-dimensional smooth slice of \(\mathcal S^\circ\), through \(v^j\). The real implicit function theorem applied to the real and imaginary parts of (9) gives, on a neighborhood of \(M_*\) in the full real vector space of complex matrices, a smooth choice \(v^j(M)\) of positive simplex vectors with
\[
 v^j(M_*)=v^j,\qquad \mathscr D(M,v^j(M))=0 .
 \tag{10}
\]
The perturbation variable consists of all \((p+q)^2\) complex entries; no preserved structure is assumed. By taking the intersection of the finitely many neighborhoods we have (10) simultaneously for all \(j\). Shrink it also to preserve the exclusions \(\xi_j\notin W^2(M)\) by Lemma 2. The roots at (10) need not stay at \(ir_j\); their trace halves are continuous and converge to those points.

## 5. Persistent root loops and their winding numbers

For each \(j=1,\ldots,m-1\), let
\[
 v_j(M,s)=(1-s)v^j(M)+s v^{j+1}(M),\quad 0\le s\le1 .
 \tag{11}
\]
All coordinates stay strictly positive on a common neighborhood of \(M_*\) and all \(s\in[0,1]\), since the finite list of base endpoints is strictly positive. Thus the compressed coefficients are jointly smooth in \((M,s)\) on that neighborhood. In particular the discriminant
\[
 \Delta_{M,j}(s)=\mathscr D(M,v_j(M,s))
\]
and its first \(s\)-derivative converge uniformly to their base counterparts as \(M\to M_*\), by compactness of \([0,1]\). By the exact base polynomials (5),
\[
 \Delta_{*,j}(s)=4d_j^2 s(1-s),\qquad
 \Delta_{M,j}(0)=\Delta_{M,j}(1)=0
 \tag{12}
\]
where the endpoint equalities for all \(M\) are from (10).

A continuous square-root choice along a perturbed segment is now particularly simple; we need not assume that a root label is globally continuous in the whole matrix space. On the base subinterval \([0,1/4]\), the real derivative in (12) is at least \(2d_j^2\), and on \([3/4,1]\) at most \(-2d_j^2\). For close \(M\), the derivative of the real part retains these signs with margins \(d_j^2\). Integrating from the exact endpoints proves strict positivity of \(\operatorname{Re}\Delta_{M,j}(s)\) on \((0,1/4]\cup[3/4,1)\). On \([1/4,3/4]\) its base minimum is \(3d_j^2/4>0\), so uniform closeness gives strict positivity there too. Hence
\[
          \operatorname{Re}\Delta_{M,j}(s)>0
               \quad (0<s<1).
 \tag{13}
\]
The principal square root is continuous on this half-plane and extends continuously as zero at both endpoints. The two actual compressed roots
\[
 \lambda^\pm_{M,j}(s)=
 \tfrac12\big(T(M,v_j(M,s))\pm\sqrt{\Delta_{M,j}(s)}\big)
 \tag{14}
\]
are therefore continuous paths on \([0,1]\) with common start and common end, and each belongs pointwise to \(W^2(M)\). They converge uniformly to (6): the traces converge uniformly, and the principal square root on the closed right half-plane, including zero, is continuous and uniformly continuous on the common bounded image. Define the loop \(\gamma_{M,j}\) by traversing the plus path forward then the minus path backward. It is closed because of (10). At \(M_*\) it traces \(\Gamma_j\) exactly once with a fixed orientation; self-intersections after perturbation need not be excluded.

Because the midpoints \(\xi_l\) are finitely many and each has positive distance from every base circle \(\Gamma_j\), uniform convergence of the loops implies that their winding numbers about each \(\xi_l\) equal those of the base circles for all sufficiently small perturbations. To see this directly, interpolate the two parameterized loops pointwise by linear segments; if the sup norm discrepancy is smaller than the minimum base distance to \(\xi_l\), this is a homotopy through loops avoiding \(\xi_l\). Hence for all \(j,l\),
\[
 \operatorname{wind}(\gamma_{M,j},\xi_l)=
 \begin{cases}
 \pm1,&l=j,\\
 0,&l\ne j .
 \end{cases}
 \tag{15}
\]
The sign is fixed by the orientation chosen in (14) and irrelevant. This proof does not require the perturbed loop to remain a geometrically circular or simple curve.

For any continuous closed planar loop, winding number is constant on each component of its complement, and is zero in its unbounded component. Our loop is contained in the full QNR, so the winding number is also constant on any connected component of \(\mathbb C\setminus W^2(M)\). Because each \(\xi_j\) lies outside the full QNR, the nonzero diagonal of (15) implies its complementary component is bounded. The off-diagonal zeros show two different midpoints cannot belong to the same component: the loop indexed by either one has distinct winding numbers on the two. This gives \(m-1=h\) distinct holes.

All restrictions obtained in §§2–5 are open neighborhoods of the one fixed finite matrix \(M_*\), and there are only finitely many selected branch points, loops and tests. Their intersection therefore contains an operator norm ball of some positive radius \(\eta\), proving (2). No exact upper count is inferred for arbitrary matrices in that ball.

## 6. Exact finite diagnostic

The companion diagnostic (`QNRRobust-Diagnostic.js` in the publication folder) checks exact rational discriminants and real Jacobian determinants for the two-vertex and three-vertex fixtures, using expansion factor \(1+1/1000\), midpoint roots, and rational interpolation parameters. It reports 615 exact checks passed. The two-vertex determinants are \(-143/125,1001/1000\), both nonzero; the three-vertex determinants are \(11011/125000,1860859/20480000,539539/8000000\). This is a check of the stated formulas and transversality, not a numerical verification of perturbative stability.

## 7. Discussion

The decisive point is that a double root need not persist at a *fixed* compression parameter. In the enlarged polygon, it persists after changing the unit vector \(f\) in two explicit real directions. Those directions are available even when the original coefficient set is only a triangle (\(h=1\)). The exact root coincidence at the continued endpoints, together with the \(C^1\) control of the discriminant along each interpolating compression family, is what allows the loop to survive every small matrix perturbation. A bare Hausdorff bound on the QNR would not by itself prove persistence of a hole, since a tiny gap in a formerly closed curve could connect its interior to the exterior. Our argument rules out that failure by constructing actual closed loops in the perturbed range.

The result gives open sets of arbitrary complex block matrices with at least \(h\) holes, in contrast to constructions requiring exact adjoint off-diagonal symmetry or a diagonal graph in coefficient space. Genericity in the whole matrix space, the exact number of holes of almost all matrices in these neighborhoods, and minimal total dimension for a given hole count are not claimed.

## References and scope

[LT] M. Liechti and C. Tretter, *Holes in the quadratic numerical range (QNR)*, arXiv:2612.32526v1, https://arxiv.org/html/2612.32526v1 . Actual Definition 2.1, Theorem 2.2 and Proposition 2.5 concern the original QNR and settle the existence of a hole; Proposition 3.6 and Proposition 3.9 give multiple/infinite holes with three blocks. These are explicitly prior.

[S] Blake Stone, *Arbitrarily many holes in a quadratic numerical range with two blocks: an exact branched-polynomial construction*, January 1, 2027. https://github.com/blakestone-x/math/blob/b4e685a2360c0af859c4e59efe6a5a6c1f265804/Linear-Algebra/LiechtiTretter-QuadraticNumericalRange-ArbitrarilyManyAndInfiniteHoles-ExactBranchTopology-20270101/paper.md . Lemma 3 gives the exact imaginary-axis exclusion and circular separators; §4 gives exact finite count for a scalar second block, and §5, in particular Eq. (22), gives the small positive real-offset padding when the second block is nonscalar. This manuscript is a separate finite-dimensional robustness deduction using those precise results.

Classical ingredients here are the real implicit function theorem and planar winding number homotopy invariance. The closed-loop and multiple distinct-hole assertions under arbitrary matrix perturbations are established above. Prior searches on the source identifier, authors, two-block numerical range holes, and robustness/perturbation wording found the source results as immediate relevant prior; an independent current and source-priority pass, including the WRS and AIRR raw title/source catalogs and broad own-repository perturbation queries, found no matching multiple-hole open matrix neighborhood theorem. Independent cold proof review confirmed both transversality cases and the actual winding argument. We do not claim a first perturbation theorem for numerical ranges generally.