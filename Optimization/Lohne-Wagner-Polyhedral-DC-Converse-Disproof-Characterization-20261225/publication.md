# A sharp obstruction and constructive characterization for DC decompositions with a polyhedral component

Blake Stone (AI-assisted mathematical candidate), December 25, 2026.

## Source and precise scope

Andreas Löhne and Andrea Wagner, *Solving DC programs with a polyhedral component utilizing a multiple objective linear programming solver*, Journal of Global Optimization 69 (2017), 369–385, DOI 10.1007/s10898-017-0519-8, arXiv:1610.05470v2, https://arxiv.org/pdf/1610.05470v2. The final paragraph before acknowledgements (PDF p.17) asks whether the following necessary condition is also sufficient: a function finite on a domain covered by finitely many convex polyhedra with disjoint interiors, convex on each piece and locally Lipschitz on its domain interior, is the difference of two convex functions \(g-h\) with \(h\) polyhedral. The dual question negates the function and exchanges the convex summands. The authors also ask for an algorithm. We provide counterexamples to the converse, including an everywhere-finite piecewise convex quadratic and a continuous compact-domain example. We then give a necessary-and-sufficient condition on arbitrary finite polyhedral decompositions of a convex polyhedron, and an effective decomposition for rational semialgebraic descriptions. The requirement that the domain be convex is natural for a decomposition with both functions convex and is already satisfied by our counterexamples.

Prior literature: Bauschke, Lucet and Phan, *On the convexity of piecewise-defined functions*, arXiv:1408.3771 (ESAIM COCV 2016), establishes convex gluing tests (notably Theorem 5.1 using compatible subdifferentials); these are credited as general background. Classical continuous piecewise affine functions admit polyhedral DC decompositions (Kripfganz–Schulze 1987; see also Rockafellar–Wets and the 2020 article *Polyhedral DC Decomposition and DCA Optimization of Piecewise Linear Functions*, Algorithms 13, 166). Here the pieces need not be affine or differentiable. Indexed searches December 25, 2026 by exact source title, authors, arXiv ID and the phrases piecewise convex polyhedral subtractand, bounded slope jumps, DC with polyhedral component found no exact matching characterization. LTS direct arXiv endpoint returned 404 and its ID search 28 unrelated entries; first 200 broad targeted results had no exact match. Priority remains provisional.

## 1. Negative resolution of both original implications

A polyhedral convex function finite on a convex polyhedron \(D\) is the maximum of finitely many affine functions on \(D\). In particular its restriction to \(D\) has a finite global Lipschitz constant \(L\), equal to at most the largest norm of these affine slopes. This standard representation also follows by isolating the vertical variable in an epigraph halfspace description. If \(f=g-h\) on \(D\) with \(g\) convex and \(h\) polyhedral convex and finite there, then on any segment through \(x\) in the unit direction \(u\) lying locally in \(D\), the right derivative minus left derivative of \(f+h\) at \(x\) is nonnegative whenever both derivatives are finite. Since the analogous jump for \(h\) is bounded by \(2L\), any negative derivative jump of \(f\) is bounded in magnitude by \(2L\).

**Counterexample 1.** On \(\mathbb R^2\), put
\[
f(x,y)=(|x|-|y|)^2=\min\{(x-y)^2,(x+y)^2\}.
\]
On each of the four closed quadrants it is a convex quadratic; it is locally Lipschitz everywhere. It is even DC in the ordinary sense, since the minimum of two finite convex functions equals their sum minus their maximum. Along a horizontal line at height \(y\ne0\) the left derivative at zero is \(2|y|\) and the right derivative is \(-2|y|\). The jump \(-4|y|\) is unbounded below. Thus no such polyhedral convex \(h\) exists. Negating \(f\) gives the same negative answer for piecewise concave functions and a polyhedral \(g\).

**Counterexample 2.** On \(D=[-1,1]\times[0,1]\), put \(f(x,y)=-\sqrt{y+|x|}\). It is continuous on \(D\), convex on each half box \(x\ge0\) and \(x\le0\) (the function \(-\sqrt t\) is convex on \([0,\infty)\), composed with an affine map), locally Lipschitz on the interior of \(D\), and finite. At \(x=0\), \(0<y<1\), its left and right horizontal derivatives are \(1/(2\sqrt y)\) and \(-1/(2\sqrt y)\), so the negative jump \(-1/\sqrt y\) is unbounded when approaching the boundary. This disproves even the continuous compact-domain version, without global Lipschitz continuity.

The following theorem also describes exactly how to repair the original conjecture.

## 2. Full face-sensitive characterization

Let \(D\) be a nonempty convex polyhedron, working in its affine hull. Let \(f:D\to\mathbb R\) be finite and convex on each member of a finite cover of \(D\) by closed convex polyhedra \(P_1,\dots,P_s\). Their interiors may overlap harmlessly, because the same function is restricted to each piece. We do not assume continuity at the domain boundary.

Fix a finite list of distinct ambient affine hyperplanes \(H\) containing all nontrivial boundary hyperplanes in halfspace descriptions of the \(P_i\). Equalities are treated as a pair of halfspace inequalities; vacuous ones can be omitted. Write \(H=\{x:n_H\cdot x=b_H\}\) with unit ambient normal \(n_H\). All these hyperplanes are taken relative to \(\operatorname{aff} D\).

For each nonempty face \(F\) of \(D\), including \(D\) itself, let \(T_F\) denote the vector space parallel to its affine hull. Restrict the hyperplanes to \(\operatorname{aff} F\), discarding empty intersections and those containing the entire affine hull, identifying duplicate restrictions. Denote the resulting finite arrangement of affine hyperplanes by \(\mathcal A_F\). A regular crossing point \(x\in\operatorname{relint} F\) lies in exactly one member \(A\in\mathcal A_F\). Choose either unit normal \(v\) to \(A\) within \(T_F\), and define the symmetric one-sided slope jump
\[
J_F(x,A)=
\lim_{t\downarrow0}\frac{f(x+tv)-f(x)}{t}
+\lim_{t\downarrow0}\frac{f(x-tv)-f(x)}{t}.
\]
It is independent of the orientation of \(v\). If \(f\) is locally Lipschitz on \(\operatorname{relint}F\), both limits are finite: each normal ray is locally in one side chamber, where \(f\) is convex; the closed chamber shares its boundary value because it is contained in a closed source piece. More precisely, in a small neighborhood of a regular crossing point, each open half-ball lies in one source piece. This follows because all defining halfspace signs are fixed there, so membership in any \(P_i\) is constant in that chamber. The closure belongs to the same closed piece.

**Theorem.** The following are equivalent.

(i) There exist finite convex functions \(g,h\) on \(D\) with \(f=g-h\), and \(h\) polyhedral convex on \(D\).

(ii) On the relative interior of every nonempty face \(F\) of \(D\), \(f\) is locally Lipschitz, and there exists a finite \(B\ge0\) such that
\[
J_F(x,A)\ge -B
\]
at every regular crossing point, for all faces and their restricted arrangements.

In the theorem the polyhedral function can moreover be chosen as an everywhere finite sum of absolute affine functions, constructed explicitly from any bound \(B\) in (ii). If desired, \(g=f+h\) is extended by \(+\infty\) outside \(D\) to represent a convex extended-real objective. No lower semicontinuity of \(g\) is assumed when the input function is not lower semicontinuous.

**Necessity.** Convex finite \(g\) is locally Lipschitz on the relative interior of any face, including the entire \(D\); \(h\), being finite polyhedral, is globally Lipschitz on \(D\) by the finite max-affine representation. Their difference is therefore locally Lipschitz on every such relative interior. In a regular normal direction \(v\), convexity of \(g\) gives a nonnegative symmetric derivative jump. The symmetric jump for \(h\) is at most \(2L\), so \(J_F(x,A)\ge-2L\). This works at all regular crossing points, not only almost every one.

**Sufficiency.** For an ambient hyperplane \(H\) whose restriction to \(\operatorname{aff}F\) is a nonempty hyperplane, set
\[
a_{F,H}=\|\operatorname{proj}_{T_F}n_H\|>0.
\]
There are finitely many faces and hyperplanes, so the minimum \(a_*>0\) of all such numbers exists unless there are none; in the latter trivial case take \(a_*=1\). Let \(c=B/(2a_*)\) and define the globally finite polyhedral convex function
\[
h(x)=c\sum_H|n_H\cdot x-b_H|.
\]
It is a finite maximum of affine functions by expanding all sign choices. At a regular crossing point in \(F\), each ambient hyperplane inducing its unique restricted hyperplane contributes a normal jump \(2c a_{F,H}\ge B\). Additional terms have nonnegative directional jumps. In particular, write \(G=f+h\); we will prove \(G\) convex.

Fix a face \(F\) of positive dimension \(d\) and let \(U=\operatorname{relint}F\), open in \(\operatorname{aff}F\). On each chamber cut out in \(U\) by \(\mathcal A_F\), \(G\) is convex, and \(G\) is locally Lipschitz on \(U\). At a regular crossing point \(x\) on \(A\), its restriction to a neighborhood in \(A\cap U\) is locally Lipschitz and convex (the trace is contained in a closed source piece). By Rademacher's theorem, the trace of \(f\) is differentiable tangentially at almost every such point in \(A\), with respect to \((d-1)\)-dimensional measure. For \(d=1\) this means the zero-dimensional trace, automatically differentiable.

Here is the slope comparison at any such tangentially differentiable point. For the convex function \(f\) restricted to either closed local half-ball, its one-sided directional derivative \(D_{\pm}(w)\), defined for directions in the corresponding halfspace tangent cone, exists and is finite by Lipschitz continuity. These directional derivatives are positively homogeneous and subadditive: the latter follows by writing \(x+t(w_1+w_2)\) as the midpoint of \(x+2tw_1\) and \(x+2tw_2\), then passing to the right derivatives. For a tangential vector \(z\), differentiability of the trace gives \(D_\pm(z)=\ell(z)\) for the same linear form \(\ell\) on the tangent hyperplane, and \(D_\pm(-z)=-\ell(z)\). Applying subadditivity first to \(w,z\), then to \(w+z,-z\), yields
\[
D_\pm(w+z)=D_\pm(w)+\ell(z).
\]
Consequently, for a transverse directed line with velocity \(u\), write \(u=sv+z\) with \(z\) tangential, orienting unit normal \(v\) so \(s>0\). Its right-minus-left slope jump for \(f\) is
\[
D_+(u)+D_-(-u)=s(D_+(v)+D_-(-v))=sJ_F(x,A)\ge-sB.
\]
The compensator \(h\) has a jump at least \(sB\) on that same line, so the slope jump for \(G\) is nonnegative.

For completeness, this almost-everywhere crossing calculation implies convexity on every segment in \(U\). Fix any nonzero direction \(u\in T_F\). Parameterize parallel lines by their intercept in \(u^\perp\cap T_F\). For any hyperplane of \(\mathcal A_F\) not parallel to \(u\), orthogonal projection onto this intercept space is an affine linear isomorphism from that hyperplane; hence it carries its measure-zero exceptional trace points to a measure-zero set. Intersections of distinct hyperplanes have dimension at most \(d-2\) and their projections are null too. For any parallel hyperplane, the intercepts of lines contained in it also form a null set. Since the arrangement is finite, almost every parallel line crosses only single hyperplanes at good points. On every compact segment in \(U\) of such a line, the restriction of \(G\) is continuous, convex on each of finitely many subintervals, and the adjacent one-sided slopes do not decrease at their junctions. The elementary one-dimensional convex gluing lemma therefore implies convexity on the segment: its one-sided slopes are nondecreasing throughout, or equivalently successive secant slopes are ordered by the slope inequalities within and between intervals. For any segment in \(U\), translate it by arbitrarily small perpendicular intercept perturbations to good lines, keeping the endpoints in \(U\). Continuity of \(G\) on \(U\) passes the convexity inequality to the original segment. If \(d=1\), there is only the single line, all crossings are good as noted, and the finite-interval argument applies directly. Thus \(G\) is convex on \(\operatorname{relint}F\) for every positive-dimensional face.

Finally take arbitrary distinct \(x,y\in D\). The open segment between them lies in the relative interior of the smallest face \(F\) containing both: in a halfspace description of \(D\), exactly those inequalities active at both endpoints remain active at any strict convex combination. Therefore the function of \(t\in(0,1)\) given by \(G((1-t)x+ty)\) is convex. It remains only to include endpoints, since input boundary continuity was not assumed. The segment intersects each closed source polyhedron in a closed interval or empty set; finitely many such intervals cover \([0,1]\). At least one interval contains \([0,\varepsilon]\) for some \(\varepsilon>0\), and another contains \([1-\varepsilon',1]\) for some \(\varepsilon'>0\). Convexity of the finite restriction of \(f\) on those respective pieces implies
\[
\limsup_{t\downarrow0} f((1-t)x+ty)\le f(x),\qquad
\limsup_{t\uparrow1} f((1-t)x+ty)\le f(y),
\]
by comparison with the endpoint-to-interior chord inside the corresponding piece. The same bounds hold for \(G\) because \(h\) is continuous. Convexity on \((0,1)\), by taking limits superior in the chord inequality for \(t\) between points tending to 0 and 1, now gives the closed-segment convexity inequality. This proves \(G\) convex on \(D\), and \(f=G-h\) proves (i). QED.

## 3. Consequences and constructive algorithm

**Global Lipschitz replacement.** If \(f\) in the theorem is globally \(L\)-Lipschitz on \(D\), condition (ii) holds with \(B=2L\), and
\[
f(x)+\frac{L}{a_*}\sum_H|n_H\cdot x-b_H|
\]
is convex on \(D\). This directly answers a corrected version of the original implication. On \(D=\mathbb R^n\) the projection factor is \(a_*=1\). Uniform control of normal downward jumps can be substantially weaker than global Lipschitz continuity: a finite convex function may grow quadratically, for example, but has no downward jumps.

**Compact smooth pieces.** On a compact convex polyhedron, suppose \(f\) is given by finitely many continuously differentiable convex functions in open neighborhoods of the respective closed polyhedral pieces, with agreeing values on intersections. Their gradients are bounded on the pieces. Along any segment, splitting into finitely many piece intervals and applying the mean value estimate proves global Lipschitz continuity; hence the explicit polyhedral decomposition exists.

**Effective algorithm for rational semialgebraic input.** Suppose \(D,P_i\) and the graph of finite \(f\) on \(D\) are given by finite formulas over the real closed field of real algebraic numbers (in particular rational semialgebraic input), with the assumed piecewise convexity. There is a decision algorithm for the existence of a decomposition with polyhedral \(h\), and if it exists one may construct a finite explicit sum of absolute affine functions \(h\).

Indeed, enumerate the faces of the given polyhedron by active-constraint subsets and compute the restricted affine hyperplanes by linear algebra. There are finitely many. Local Lipschitz continuity on \(\operatorname{relint}F\) is first-order expressible: for each point \(x\) in that relative interior there exist positive \(r,L\) so that every \(y,z\) in the relative interior within distance \(r\) of \(x\) satisfy \(|f(y)-f(z)|\le L\|y-z\|\). Distances and absolute values are semialgebraic via squared inequalities and nonnegative square roots.

The regular crossing-point predicate is also first-order. Its normal \(v\) may be chosen as the normalized projection of one ambient normal onto \(T_F\), with algebraic coefficients. The two directional derivatives are first-order definable by their limit conditions: for a candidate limit value \(q\), every \(\eta>0\) admits \(\delta>0\) such that all \(0<t<\delta\) sufficiently near the point with \(x\pm tv\in U\) give quotient within \(\eta\) of \(q\). The latter domain guard is automatic for small enough \(t\) at any \(x\in U\). The quotient inequality can be multiplied by positive \(t\) and all values of \(f\) represented by its graph. The theorem's condition is a finite conjunction of these relative-face Lipschitz statements and the existence of a single \(B\ge0\) dominating all negative sums \(q_++q_-\). Quantifier elimination in real closed fields decides this sentence. If true, an integer bound \(B\) can be found by testing successively \(B=0,1,2,\dots\); termination follows from the finite bound's existence. The explicit formula for \(h\) above then has algebraic coefficients, and \(g=f+h\) is a semialgebraic convex function described by a finite formula. An integer coefficient \(c\ge B/(2a_*)\) may be used instead if desired. For rational normals one may equivalently use unnormalized integer affine forms and adjust \(c\) to dominate the finitely many positive projected normal lengths.

This is an existence/construction algorithm for exact finite symbolic descriptions, not a polynomial-time complexity assertion or a black-box-oracle algorithm. It covers piecewise polynomial/quadratic functions and other semialgebraic convex pieces. The counterexamples are themselves semialgebraic, so the uncorrected original implication cannot be repaired merely by semialgebraicity.

**Dual statement.** Apply the theorem to \(-f\) to characterize decompositions of piecewise concave functions with polyhedral convex positive summand. Both original implications fail; the exact corrected condition and constructive algorithm are symmetric under negation.

## References

- A. Löhne and A. Wagner, *Solving DC programs with a polyhedral component utilizing a multiple objective linear programming solver*, J. Global Optim. 69 (2017), 369–385, DOI 10.1007/s10898-017-0519-8; arXiv:1610.05470v2, final paragraph before acknowledgements.
- H.H. Bauschke, Y. Lucet, H.M. Phan, *On the convexity of piecewise-defined functions*, ESAIM COCV 22 (2016), arXiv:1408.3771.
- R.T. Rockafellar and R.J.-B. Wets, *Variational Analysis*, Springer, 1998, convex piecewise linear function representation.
- Classical Rademacher differentiability theorem and Tarski–Seidenberg quantifier elimination for real closed fields.

Status: private mathematical candidate; independent audits and external priority review required. No formal verification or software runtime claim.

## Representation detail for the algorithm

For explicitly supplied finite halfspace-list polyhedra the quantifier-elimination construction applies directly. If given by rational semialgebraic formulas known to describe polyhedra, one may first enumerate finite algebraic halfspace lists and use real-closed-field quantifier elimination to test equivalence; this terminates because finite descriptions over the algebraic reals exist by transfer. If both convex summands are additionally required to be closed, require lower semicontinuity of the input on its closed domain, since the finite polyhedral subtractand is continuous there. These are representational clarifications; the audited face-sensitive criterion is unchanged.
