# A computable convex body with undecidable pure betweenness theory

## 1. Statement and source

David Victor Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v1, 27 July 2026, https://arxiv.org/html/2607.25064v1, proves decidability of the pure betweenness theory for semialgebraic bodies defined with real algebraic coefficients (Proposition 5.3). His Problem P6 in §12 (HTML lines 1041–1042) asks about decidability beyond the semialgebraic setting, mentioning subanalytic or o-minimally definable boundaries and the distinction between geometric tameness and an effective theory.

In the companion semialgebraic degree theorem we characterized the exact Turing degree of the theory of every semialgebraic convex set by the minimal coefficient-tuple degree among its projective presentations. That gives undecidable theories for semialgebraic bodies with genuinely noncomputable data. The present result is different: we construct a **computable compact convex body** whose pure betweenness theory is undecidable.

**Theorem.** There is a compact convex set \(K\subset\mathbb R^2\) with nonempty interior, computable as a compact set in the Euclidean Hausdorff metric, such that its pure betweenness theory \(\operatorname{Th}_{\rm B}(K)\) is not decidable. In fact the halting set many-one reduces to that theory. The boundary consists of five straight segments and one computable \(C^\infty\) strictly convex graph arc, joined at six corner points. No uncomputable boundary coordinate or coefficient is supplied as an oracle.

Moreover, choosing a fixed noncomputable computably enumerable set with infinitely many elements in the construction gives a definable infinite discrete subset of K (with finitely many frame parameters) in the pure betweenness language. Thus even computable convex compact sets need not have the geometric tameness of the semialgebraic case.

The proof uses our companion parameter-free full projective interpretation: the pure betweenness structure of any full-dimensional convex set interprets the entire ambient projective space, its variable-frame real field and coordinates, and the original-body membership predicate. We use this precise result to query rational-coordinate points in a frame canonically identified up to mirror reversal by four flat-corner vertices. No external point, coordinate system or additional predicate is available to the original language.

This is a concrete limitation on general effective decidability in P6 beyond semialgebraic bodies. We do not claim a counterexample within an arbitrary prescribed subanalytic or o-minimal definability class; the infinitely many encoded bumps are used to go beyond that setting.

## 2. A computable strictly convex smooth graph encoding halting

Fix the standard halting set \(\mathscr H\subseteq\mathbb N_{\ge1}\) for some chosen effective enumeration of machines run on their designated inputs. Let \(h_k\ge1\) be the first halting stage for machine k when it halts, and put \(h_k=\infty\) otherwise. Use the convention \(2^{-\infty}=0\).

For \(x\in[-1,1]\), let the rational polynomial baseline be
\[
 f_0(x)=-1-\frac14(1-x^2),
\]
so that \(f_0(\pm1)=-1\), \(f_0'(\pm1)=\pm1/2\), and \(f_0''=1/2\). Let
\[
 x_k=2^{-(k+1)},\qquad w_k=2^{-(k+5)},\qquad
 a_k=10^{-6}w_k^{k+3},\qquad k\ge1 .
 \tag{1}
\]
The closed intervals \(I_k=[x_k-w_k,x_k+w_k]\) are pairwise disjoint within the positive half of \((-1,1)\) and accumulate only at zero. Indeed \(w_k=x_k/16\) and \(x_{k+1}=x_k/2\); hence the upper endpoint of \(I_{k+1}\) is \(17x_k/32\), whereas the lower endpoint of \(I_k\) is \(15x_k/16\).

Use the fixed nonnegative smooth bump
\[
 \psi(s)=
 \begin{cases}
 \exp\!\left(1-\dfrac1{1-s^2}\right),&|s|<1,\\[4pt]
 0,&|s|\ge1.
 \end{cases}
\]
It has \(\psi(0)=1\), is strictly positive on \((-1,1)\), and all its derivatives vanish at the two endpoints. It is a computable smooth function with \(0\le\psi\le1\). In particular \(\|\psi''\|_\infty\le4000\): in the support interior, putting \(u=(1-s^2)^{-1}\ge1\), direct differentiation gives absolute second derivative bounded by
\[
 e^{1-u}(4u^4+8u^3+2u^2)\le 4000
\]
using \(u^r e^{-u}\le r^r\) and \(e<3\); outside the support it is zero.

Define
\[
 f(x)=f_0(x)+\sum_{k\ge1}a_k\,2^{-h_k}
                   \psi\!\left(\frac{x-x_k}{w_k}\right).
 \tag{2}
\]
At most one summand is nonzero at any x. Its second derivative has absolute magnitude at most \(4000 a_k/w_k^2\le4000\cdot10^{-6}\), since \(w_k<1\) and \(k+1>0\). Consequently wherever the derivatives are computed off zero the full \(f''\) is bounded below by
\[
 \frac12-4000\cdot10^{-6}>\frac14.
 \tag{3}
\]
For each fixed derivative order r, the absolute r-th derivative size of the kth perturbation is at most
\[
 \|\psi^{(r)}\|_\infty\,10^{-6}w_k^{k+3-r},
\]
which tends to zero faster than any fixed power of \(x_k\), because \(x_k=16w_k\). Therefore all derivatives of the perturbation extend continuously to zero with value zero. To see that these extensions really are derivatives there, use induction on r: on every support interval the ratio of the absolute (r−1)-st derivative size to \(|x|\) tends to zero as \(k\to\infty\), since \(|x|\ge15x_k/16\); outside the intervals the derivative is zero. The derivative at zero of each extended lower-order derivative is thus zero. This proves \(f\in C^\infty([-1,1])\) and (3) also at zero. In particular the graph is strictly convex, with no nontrivial affine segment.

The crucial computational fact is that f is computable in the uniform norm despite the encoded halting set. To approximate it within \(2^{-N}\) (or any smaller given tolerance by increasing N), simulate the first N machines for N stages. Include exactly their bumps for those observed to halt, with the exact rational coefficients \(a_k2^{-h_k}\); set all other simulated coefficients temporarily to zero. Unsettled machines among the first N, if they ever halt, have \(h_k>N\), so their omitted amplitudes are at most \(a_k2^{-N}\le2^{-N}\). For k>N, \(a_k\le w_k<2^{-N}\). Since the support intervals are disjoint, the uniform error from all missing terms is at most \(2^{-N}\), not a sum of undecidable terms. The resulting finite sum is a computable continuous function. The standard computability of \(\psi\) at endpoints follows also directly from its explicit formula, continuity and a computable derivative bound (the same derivative expression gives a finite uniform bound on \(|\psi'|\), so approximating input points by nearby rational points is effective; evaluation at a rational point is computable). Hence this procedure gives effective uniform approximants to f.

In particular f has a computable modulus of continuity: for example its derivative is uniformly bounded in absolute value by 2, from the baseline slope bound \(1/2\), the explicit bound on \(\psi'\) and the very small \(a_k/w_k\). One can take \(\|\psi'\|_\infty\le 24\) by \(|\psi'|\le 2e u^2 e^{-u}\) and \(u^2e^{-u}\le4\); a larger fixed constant is equally valid. Then \(a_k/w_k\le10^{-6}\) makes the bound 2 evident. Consequently its values can be uniformly approximated by piecewise linear rational functions on effective fine rational grids.

The code is exact, not asymptotic or probabilistic:
\[
 f(x_k)>f_0(x_k)\quad\Longleftrightarrow\quad k\in\mathscr H,
 \qquad
 f(-x)=f_0(-x)=f_0(x)\quad(0\le x\le1).
 \tag{4}
\]
Indeed only the kth bump can be nonzero at \(x_k\), and its maximum value there is exactly \(a_k2^{-h_k}\). There are no bumps on the nonpositive half-axis.

## 3. The computable convex body and its four marked corners

Use ordinary Euclidean coordinates \((x,y)\) in \(\mathbb R^2\). For \(-2\le x\le2\) define
\[
 g(x)=
 \begin{cases}
 -x-2,&-2\le x\le-1,\\
 f(x),&-1\le x\le1,\\
 x-2,&1\le x\le2,
 \end{cases}
 \qquad
 u(x)=
 \begin{cases}
 x+2,&-2\le x\le-1,\\
 1,&-1\le x\le1,\\
 2-x,&1\le x\le2 .
 \end{cases}
\]
Let
\[
 K=\{(x,y):-2\le x\le2,\quad g(x)\le y\le u(x)\}.
 \tag{5}
\]
The joins of g at \(\pm1\) are continuous because there are no bumps near those endpoints; the left slope \(-1\), graph endpoint slopes \(-1/2,1/2\), and right slope \(1\) are in increasing order. Together with (3) this makes g convex. The function u is concave because its consecutive slopes \(1,0,-1\) are in decreasing order. On every x in the projection interval the lower value g is at most u, and there is a nonempty positive-width interior. On the middle interval f remains negative and well below u=1: for instance \(f_0\le-1\) and perturbations are at most \(10^{-6}\). Thus K is a compact full-dimensional convex body, the intersection of the epigraph of g and hypograph of u over the projection interval.

Its boundary consists of the strictly convex smooth graph on \([-1,1]\) and the five straight sides of the unperturbed rational hexagon:
\[
 \begin{gathered}
 A=(-2,0),\quad B=(-1,1),\quad C=(1,1),\quad D=(2,0),\\
 E=(-1,-1),\quad F=(1,-1),\\
 \text{straight sides }AB,\ BC,\ CD,\ DF,\ EA.
 \end{gathered}
 \tag{6}
\]
The graph joins E to F and has no straight subinterval by (3). There are no additional vertical sides at \(x=\pm2\), because lower and upper values coincide there. The four points \(A,B,C,D\) are exactly the corners at which two noncollinear straight boundary sides meet. At E and F a single straight side meets the strictly convex graph, so only one straight direction along the boundary is available. In the relative interior of any of the five straight sides there is only one boundary line. On the strict graph there are no nontrivial straight segments. These facts also show there are no other marked vertices under the precise first-order definition below.

We verify computability of K in the standard Hausdorff sense. We have effective uniform approximations to f and a computable Lipschitz bound. Choose a rational grid of sufficiently fine mesh on \([-1,1]\), including the endpoints; approximate its f-values by rational values to sufficiently small error, then interpolate piecewise linearly, fixing endpoints exactly at −1. The interpolant differs from f uniformly by at most the grid mesh times the known Lipschitz bound plus the approximation error. Keep all other pieces of g and u fixed. For small enough errors the approximated lower graph lies below u, and the resulting rational polygonal compact region has Euclidean Hausdorff distance from K at most that uniform error: compare the vertical intervals at each x, whose lower endpoints differ by at most the error and whose upper endpoints agree. For any required \(2^{-N}\) tolerance we thus produce an explicit rational polygonal compact set approximating K within that tolerance. If a finite rational point-net representation is preferred, such a polygonal region itself has effectively computable finite rational nets of arbitrarily small mesh. The approximants need not be convex for this Hausdorff representation; if desired their convex hulls are rational polytopes and retain the same Hausdorff error bound, because convex hull is 1-Lipschitz for the Euclidean Hausdorff metric and K is convex. This proves computability with no halting oracle.

## 4. Internal marking of the projective frame

We now give a parameter-free first-order way to identify precisely the four vertices in (6) that will serve as a frame, up to one mirror symmetry.

In pure betweenness the predicate \(\operatorname{Int}_2(p)\) for interior of a planar convex body is definable by strict inclusion in a nondegenerate triangle (as in the companion results), and \(\operatorname{Bd}(p)=\neg\operatorname{Int}_2(p)\) defines the boundary for our closed set K. Define
\[
 \begin{split}
 \operatorname{Flat}(p,q)\Longleftrightarrow\
 &p\ne q\ \land\ \operatorname{Bd}(p)\land \operatorname{Bd}(q)\\
 &{}\land \forall r\,(B(p,r,q)\Rightarrow\operatorname{Bd}(r)).
 \end{split}
 \tag{7}
\]
This expresses a nontrivial segment contained in the boundary, exactly, for any planar convex body. Define
\[
 \operatorname{Mark}(p)\Longleftrightarrow
 \exists q,r\,[\operatorname{Flat}(p,q)\land\operatorname{Flat}(p,r)
                   \land\neg\operatorname{Coll}(p,q,r)] .
 \tag{8}
\]
Thus marked points are exactly those with two noncollinear nontrivial straight boundary segments issuing from them.

For K in (5), we claim
\[
 \{p:\operatorname{Mark}(p)\}=\{A,B,C,D\}.
 \tag{9}
\]
Each of A,B,C,D has the two adjacent noncollinear straight sides in (6), so is marked. Conversely every nontrivial straight segment of the boundary belongs to one of the five listed straight sides. Indeed the boundary is exactly the graph pieces of g and u; any segment with varying x-coordinates in the strict graph interior would contradict \(f''>0\), and a nontrivial vertical boundary segment is impossible because the top and bottom graphs are strictly separated in the projection interval except at the two extreme x-values where the vertical interval is a point. A straight segment cannot continue through a corner with changed slope between adjacent pieces. This exhausts the possibilities. On a single listed side all straight directions are collinear; at E,F exactly one such side meets the point. Thus (9) follows, with no possibility of additional straight corners caused by the bumps, whose graph remains strictly convex throughout.

Among these four marked points, relation \(\operatorname{Flat}\) is precisely the simple undirected path
\[
 A-B-C-D .
 \tag{10}
\]
The three consecutive pairs in that path are the actual straight sides. All other pairs are nonadjacent along the boundary and do not form any of the listed straight sides, hence do not satisfy (7).

Define a *marked frame* as any ordered list of four pairwise distinct points \(e_0,e_1,e_2,e_*\) all satisfying \(\operatorname{Mark}\), with consecutive pairs satisfying \(\operatorname{Flat}\). By (9)–(10) this order must be either
\[
 (e_0,e_1,e_2,e_*)=(A,B,C,D)
 \quad\text{or}\quad(D,C,B,A).
 \tag{11}
\]
Both are valid projective frames: no three of these four vertices are collinear. This is immediate from their rational coordinates in (6) (equivalently they are a strict convex quadrilateral). No unspecified extra frame choices are possible. The projective coordinate frames of the two orders in (11) are carried into one another by the affine reflection
\[
 R(x,y)=(-x,y).
 \tag{12}
\]
It maps A to D, B to C, C to B, and D to A. We do **not** assert it is an automorphism of K; in fact the positive-side bumps break reflection symmetry. Only its action on the four points and the resulting coordinate systems is used.

In either frame the projective hyperplane at infinity for normalized frame coordinates is the line \(e_1e_2\), here the ordinary line \(y=1\). The points \((x_k,f_0(x_k))\) and their reflected points lie off this line and are therefore finite in either frame. The normalization of frame coordinates described in the earlier virtual-projective article is unique; consequently the same numerical frame-coordinate tuple represents reflected ordinary points when the two frames in (11) are exchanged.

## 5. Rational frame queries recover halting

For each k let
\[
 b_k=(x_k,f_0(x_k))
\]
be the rational ordinary-coordinate point on the baseline graph at the kth bump center. Its ordinary coordinates are rational by (1) and the polynomial definition of \(f_0\). Its normalized affine coordinates \((\alpha_k,\beta_k)\) in the projective frame \((A,B,C,D)\) are rational and effectively computable from k: all four frame points are rational, the rescaled homogeneous basis is obtained by rational linear algebra, and its first coordinate for \(b_k\) is nonzero because \(b_k\notin BC\). Standard projective coordinate extraction is just rational division in a fixed rational matrix. There is no uncomputable parameter in this coordinate computation.

Using the full virtual-projective interpretation and its ordered field coordinates in the pure betweenness structure, define the following parameter-free sentence \(\Xi_k\):
\[
 \exists e_0,e_1,e_2,e_*\
 \exists P\ \Bigl[
    (e_0,e_1,e_2,e_*)\text{ is a marked frame}
    \ \land\
    P\text{ is finite in that frame and has coordinates }
                  (\alpha_k,\beta_k)
    \ \land\ \neg\operatorname{InK}(P)
 \Bigr].
 \tag{13}
\]
Here P is a virtual projective point represented by the finite code of the companion theorem. The marked-frame condition is given by (7)–(11) in the original pure B language. The rational-coordinate condition is first-order by the virtual field operations and coordinate extraction in the companion; its rational constants have finite defining formulas using field 0, 1, addition and multiplication. The predicate \(\operatorname{InK}(P)\) is the original membership predicate recovered in that interpretation, defined by existence of an original point incident with the virtual point's two representing lines. Therefore its negation is a legitimate internal first-order assertion that the represented projective point is not in K, even though it is not an original quantified point. All abbreviations can be expanded effectively into a finite pure betweenness formula. Because \((\alpha_k,\beta_k)\) is effectively computable rational data, \(k\mapsto\Xi_k\) is an effective mapping of indices to first-order sentences.

For the first frame order in (11), the unique virtual point with these frame coordinates is \(b_k\). By (4)–(5),
\[
 b_k\notin K\quad\Longleftrightarrow\quad k\in\mathscr H :
\]
the lower boundary value at \(x_k\) sits strictly above the baseline exactly when the kth bump is present. The point is always below the upper value and within the x-projection interval, so there is no other cause of nonmembership.

For the reversed frame order, the same frame-coordinate tuple represents \(R(b_k)=(-x_k,f_0(x_k))\), by (12). This point always belongs to K (it lies on the negative-side lower boundary), since no bumps occur there and \(f_0\) is even. There are no further frame orders by (11). Consequently the existential sentence (13) is true in K exactly when the first ordering gives an excluded point, namely
\[
 K\models\Xi_k\quad\Longleftrightarrow\quad k\in\mathscr H.
 \tag{14}
\]
This is a many-one reduction of the undecidable halting set to the complete theory of the single fixed computable compact convex body K. It proves the main assertion. Importantly the definability of the frame uses only its four marked points and the chain adjacency, and the rational query uses their normalized field coordinates; it does not assume any coordinate origin or real-valued symbol in the original language.

## 6. Failure of the stronger geometric tameness in this example

The same construction with any infinite computably enumerable indexing set \(\mathscr H\) gives a definable infinite discrete set of actual body points using a fixed marked frame as finitely many parameters. We spell this out to distinguish the conclusion from the undecidability reduction.

Fix the orientation \((A,B,C,D)\) as parameters; there is no need for the reversal-insensitive existential test here. The interpreted real coordinate field permits one to refer to the ordinary rational coordinate chart \((x,y)\): the four vertices' original coordinates in (6) are fixed rational values, so their frame-to-original projective transformation is rational, and its formula is definable by field arithmetic on virtual points. In particular the original-coordinate polynomial graph \((x,f_0(x))\) for \(0<x<1\) is definable. Define a subset of the interpreted real line by asking which x in this interval have the corresponding baseline point outside K. By (2) and (5), this subset is exactly
\[
 U=\bigcup_{k\in\mathscr H}(x_k-w_k,x_k+w_k).
\]
The topology of the interpreted real line is definable by its order; in particular the boundary of U is definable by the ordinary first-order interval test (every open interval about the point meets both U and its complement). Inside \((0,1)\), those boundary points are precisely the two endpoints of each displayed interval. The intervals are disjoint with only possible accumulation at zero, and \(\psi\) is strictly positive at every interior point of a present bump and zero at its endpoints. Thus the endpoint set is infinite and discrete in \((0,1)\) if \(\mathscr H\) is infinite.

The baseline graph points above these endpoints belong to K, since the bump is zero exactly at those endpoints. Mapping the endpoint set by the definable rational polynomial coordinate formula and then taking the corresponding original membership witnesses yields an infinite discrete subset of the actual body K, definable in the original pure betweenness language with the fixed four frame parameters. Discreteness holds in the original Euclidean topology because the endpoint intervals accumulate only at x=0, the boundary of the queried real interval (0,1), and the corresponding graph point on the boundary of K is not one of the selected endpoints. This shows that the no-infinite-discrete-definable-set conclusion of the semialgebraic source (Corollary 5.2) need not hold for an arbitrary computable compact convex body. Indeed the real set U above has infinitely many connected components, so K cannot be definable in any o-minimal expansion of the real field: inverse images under the rational polynomial baseline graph would then be definable and have finitely many components. We claim no negative analogue within the o-minimal category.

## 7. Sources and exact scope

Primary source: Feldman arXiv:2607.25064v2 (18 August 2026), https://arxiv.org/html/2607.25064v2 , Proposition 5.1, Corollary 5.2, Proposition 5.3, and Problem P6 in §12. The source gives ordinary semialgebraic tameness and algebraic-coefficient decidability and asks about decidability beyond that setting. The present example proves explicitly that computability of a compact convex body, even with one computable \(C^\infty\) strictly convex graph arc and only finitely many marked corner features, does not imply decidability of its betweenness theory. It is a limitation for general computable convex sets, not a resolution of the particular positive questions for subanalytic or other o-minimally definable bodies. Those categories are not claimed to contain this example. The construction uses only classical halting undecidability, computable real approximation, and the companion interpreted projective field.

The earlier virtual-projective interpretation theorem is the exact geometric/logical dependency: https://github.com/blakestone-x/math/blob/849e7540e5ddc14a4069fac91411bda87596c2d2/Geometry/Feldman-ProjectiveCategoricity-AllSemialgebraicConvexBodies-ProblemP7-VirtualDesarguesInterpretation-20270102/proof.md . The root, combinatorial, discovery and prior-art lanes independently cold-reconstructed the mathematical proof (22,555 UTF-8 bytes before editorial/source edits) and returned HARD receipts; all agreed on the o-minimal scope limitation. Fresh raw WRS 14,045 and AIRR 5,377 records screened at 11:23 UTC, 2 January 2027, yielded no exact computable-convex-body halting/betweenness result. The latest primary v2 §12 P6 was directly verified, as were its unchanged Propositions 5.1 and 5.3 and Corollary 5.2. No Lean verification claim.