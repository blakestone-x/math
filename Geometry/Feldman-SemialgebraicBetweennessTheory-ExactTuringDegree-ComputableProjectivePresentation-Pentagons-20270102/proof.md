# The exact Turing degree of a semialgebraic betweenness theory

## 1. Statement and source

David Victor Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v2 (18 August 2026), https://arxiv.org/html/2607.25064v2, studies the first-order theory of a convex body in the finite language with only the ternary relation \(B(a,x,b)\), meaning ordinary closed-segment membership. His Proposition 5.3 proves decidability of the pure betweenness theory for semialgebraic bodies defined over the real algebraic numbers, by translating into the real closed field. He leaves the further decidability question P6, especially beyond semialgebraic bodies.

We sharpen the semialgebraic decidability statement to an exact computability invariant, allowing arbitrary real coefficients, and exhibit every Turing degree already among planar convex pentagons. The result uses the companion parameter-free interpretation of ambient projective geometry and its variable-frame ordered field in pure betweenness. We do not assert decidability or classification for arbitrary non-semialgebraic bodies, so the entire P6 beyond the semialgebraic setting remains open.

For a finite real tuple \(t=(t_1,\ldots,t_m)\), write \(\deg_{\rm T}(t)\) for the Turing degree of the join of the strict rational lower cuts
\[
 D(t_i)=\{q\in\mathbb Q:q<t_i\}.
\]
Rationals and their finite tuples have the usual fixed effective encodings. For fixed tuples this is equivalently their least Cauchy-approximation degree, in the following nonuniform sense: the joined cuts give rational approximations with arbitrarily small prescribed errors, and any oracle computing a fast Cauchy approximation of a fixed tuple computes its strict cuts after hardcoding which coordinates are rational and their rational values. For an irrational coordinate no hardcoding of its value is needed, because approximating it separates it from every given rational eventually. Defining the degree by the cuts avoids assigning a degree to an arbitrarily redundant Cauchy name.

For a convex set K write \(\operatorname{Th}_{\rm B}(K)\) for its complete pure betweenness theory, treated as a set of natural numbers using any standard effective encoding of first-order sentences in the single finite relation language.

By a *semialgebraic projective presentation* of K we mean a finite ordered tuple of real parameters t and a fixed finite Boolean combination \(T(x,t)\) of polynomial equations and strict/weak inequalities with rational coefficients in x and the parameter variables, such that the resulting set \(\{x:T(x,t)\}\) in a finite affine chart is a projective copy of K. This can represent open, closed, bounded or unbounded convex sets, provided the given copy remains in its finite chart. No arbitrary real coefficients are hidden in the template: every such coefficient can be named as a coordinate of t. Templates and finite rational data have ordinary finite descriptions.

**Theorem A (exact degree).** Let \(K\subset\mathbb R^n\), \(n\ge2\), be a semialgebraic convex set with nonempty interior, with arbitrary real coefficients. Then
\[
 \deg_{\rm T}\bigl(\operatorname{Th}_{\rm B}(K)\bigr)
 =
 \min\left\{\deg_{\rm T}(t):
    t\text{ is the parameter tuple of a semialgebraic projective presentation of }K\right\}.
 \tag{1}
\]
The minimum exists and is attained. In particular the pure betweenness theory is decidable if and only if K has a projectively equivalent semialgebraic presentation with computable real coefficients. This is a theorem about each fixed presentation and fixed theory; it does not claim a uniform decision procedure given an arbitrary index for computable real coefficients.

**Theorem B (all degrees among pentagons).** Every Turing degree of a subset of the natural numbers occurs as
\[
 \deg_{\rm T}\bigl(\operatorname{Th}_{\rm B}(P)\bigr)
\]
for a compact full-dimensional convex pentagon \(P\subset\mathbb R^2\). In particular there exist semialgebraic convex polygons with undecidable pure betweenness theories, and there is no general decision theorem for the class with arbitrary real coefficients.

The result concerns pure betweenness, which is a finite first-order language. There is no use of an uncountable family of operation symbols as input to a decision problem. We credit the source's decidability theorem over algebraic coefficients, standard effective real closed field quantifier elimination, Hilbert basis/Gröbner ideal membership, and semialgebraic frontier dimension. The new contribution is combining these facts with the exact interpreted projective template parameter sets to obtain the optimal Turing degree up to projective presentation.

## 2. Upper bound from any semialgebraic presentation

Fix a presentation \(T(x,t)\) of a projective copy of K. The copy is isomorphic to the original pure betweenness structure: a projective equivalence identifies exactly the point sets in their finite affine charts, and its denominator is nonzero and keeps a constant sign on each connected convex body, so it preserves actual finite closed segments. Hence their complete theories coincide.

A first-order betweenness sentence has an effective translation to the language of ordered fields with the tuple t treated as constants. Replace any quantified vector variable over K by n real-coordinate variables restricted by the formula T. Replace an atomic betweenness predicate by
\[
 B(a,x,b)\quad\Longleftrightarrow\quad
 \exists\lambda\;(0\le\lambda\le1\ \land\
      x=(1-\lambda)a+\lambda b).
\]
Vector equality is coordinatewise equality. The formula after translation uses only the finite real parameter tuple t and integer/rational coefficients. Treat t as free variables and apply effective quantifier elimination for real closed fields; the truth of the original sentence reduces to a finite Boolean combination of assertions
\[
 f(t)=0,\qquad f(t)>0
 \tag{2}
\]
for explicitly computable rational polynomials f. This is the standard Tarski transfer used by Feldman Proposition 5.3; the following observation handles arbitrary coefficient oracles.

Let
\[
 I_t=\{f\in\mathbb Q[X_1,\ldots,X_m]:f(t)=0\}
\]
be the polynomial vanishing ideal of the fixed tuple t. It is an ideal in a Noetherian polynomial ring, hence is generated by finitely many polynomials with rational coefficients by Hilbert's basis theorem. Fix one such generating list. These polynomials are ordinary finite data, so they may be hardcoded in a Turing reduction for this fixed tuple. A standard effective Gröbner basis algorithm over \(\mathbb Q\) decides membership of any input polynomial f in the fixed ideal generated by this list. Consequently equality in (2) is decidable with no oracle beyond that finite hardcoded data.

If f is not in the ideal, \(f(t)\ne0\). From an oracle for the joined rational cuts of t one can compute rational approximations to t with any prescribed accuracy, and hence approximations to the polynomial value with arbitrarily small prescribed errors. Approximating until the enclosing interval lies on one side of zero then decides its sign and must terminate. Thus every truth value in (2) is decidable relative to the tuple cut oracle.

It follows that for every semialgebraic projective presentation,
\[
 \deg_{\rm T}\operatorname{Th}_{\rm B}(K)
 \le \deg_{\rm T}(t).
 \tag{3}
\]
This is a nonuniform statement for fixed t: the vanishing ideal's finite generating list need not be discoverable uniformly from an arbitrary Cauchy-name oracle or a computable description of t. Such uniformity is neither needed nor asserted in the degree comparison. For example testing whether an arbitrary computable real is zero is not uniformly decidable; the finite fixed ideal is what resolves exact zero tests in this theorem.

In particular if some projective presentation has computable real coefficients, the theory of K is decidable. This extends the source's algebraic-coefficient sufficient condition (every algebraic real is computable), but not by pretending that arbitrary semialgebraic coefficients are uniformly decidable.

## 3. A presentation of minimum degree from the theory

Fix any initial semialgebraic template \(T(x,t)\) for K, with some parameter tuple \(t_0\). We recall the precise parameter set \(\mathcal A_K\) from the companion all-semialgebraic projective categoricity theorem:
\[
 \mathcal A_K=\{t\in\mathbb R^m:
   \exists\text{ projective frame }F\quad
   \text{the original entire set }K\text{ is exactly the }F\text{-coordinate set }T(x,t)\}.
 \tag{4}
\]
The coordinate membership assertion includes that K lies in the finite affine chart of F; points at infinity of that chart must not belong to K. Thus any \(t\in\mathcal A_K\) gives a semialgebraic projective presentation in the sense of §1.

Two properties of (4) are exactly proved in the companion virtual-projective interpretation article (§§2–7 and §9 for noncompact sets):

1. \(\mathcal A_K\ne\emptyset\), and it is semialgebraic. In original homogeneous coordinates, an arbitrary projective frame is represented by an invertible real \((n+1)\times(n+1)\) matrix. The condition that membership in K coincide everywhere with the fixed template in its frame is a first-order real-field formula with the semialgebraic membership formula of K, so the parameter set is semialgebraic by Tarski–Seidenberg.
2. For every open rational-coordinate box \(U\subset\mathbb R^m\), the assertion \(\mathcal A_K\cap U\ne\emptyset\) is expressible in the original pure betweenness language by a parameter-free sentence \(\sigma_U\), uniformly effectively constructible from U, n, and the fixed rational template T. In the interpreted projective space quantify a frame and its field tuple t, constrain t to the rational box, and universally require the coordinate membership equivalence over all virtual points of the ambient projective space. The virtual point/field formulas are fixed finite first-order constructions for each n; replacing any abbreviation by those fixed formulas is an effective syntactic operation. Thus the hit predicate for rational boxes is decidable relative to the oracle \(\operatorname{Th}_{\rm B}(K)\).

We show how this oracle computes *some* parameter tuple \(t_*\in\mathcal A_K\), rather than a possibly degenerate limit of frames or an exterior boundary coefficient. This is the decisive minimum-attainment issue.

Let \(A=\mathcal A_K\), \(C=\overline A\). This is a nonempty semialgebraic set and its closure. By the classical semialgebraic dimension theorem, if the frontier part \(C\setminus A\) is nonempty, it has strictly smaller dimension than A and hence than C; its closure also has that strictly smaller dimension. Thus there is a point of \(C\setminus\overline{C\setminus A}\). Equivalently, there exists an open neighborhood U of some point of C with \(C\cap U\subset A\). If the frontier part is empty this assertion is immediate. Choose a rational open box \(U_0\) of finite diameter meeting A and with closure inside such a neighborhood. Then
\[
 U_0\cap A\ne\emptyset,\qquad \overline{U_0}\cap C\subset A .
 \tag{5}
\]
We may hardcode this one finite rational box in a nonuniform Turing reduction for K and the fixed template. We do not assume its isolation from the frontier can be discovered uniformly from the theory. Existence is all that is required.

Using the theory oracle and property 2, construct nested rational open boxes \(U_1,U_2,\ldots\) such that
\[
 \overline{U_k}\subset U_{k-1},\qquad
 \operatorname{diam}U_k\le2^{-k},\qquad U_k\cap A\ne\emptyset .
 \tag{6}
\]
For each stage effectively enumerate all rational boxes satisfying the first two constraints, and query \(\sigma_U\) until finding a hit. The search terminates because \(U_{k-1}\cap A\) contains a point, around which there exists a sufficiently small rational box with closure in \(U_{k-1}\). All computations of containments and diameter bounds concern rational endpoints, and can be performed effectively (use per-coordinate side lengths small enough for the Euclidean diameter bound).

The nested nonempty compact closures in (6) and shrinking diameters have a unique common point \(t_*\). Since every \(U_k\) meets A, choose any witness point in each box, which necessarily converges to \(t_*\); thus \(t_*\in C\). By (5) it belongs to A itself, not just its closure. Computing the rational centers of the nested boxes yields a fast Cauchy approximation to \(t_*\) relative to the theory oracle. As explained in §1, the finite tuple's strict cut degree is at most that oracle degree: if any coordinate is rational its value can be one further finite hardcoded datum, while any irrational coordinate separates from all the rational queries by approximation. Consequently
\[
 t_*\in\mathcal A_K,\qquad
 \deg_{\rm T}(t_*)\le\deg_{\rm T}\operatorname{Th}_{\rm B}(K).
 \tag{7}
\]
For m=0 no selection is needed; the empty parameter list is already the unique presentation tuple and the same conclusion is immediate.

By (4), \(t_*\) is the parameter tuple of an actual semialgebraic projective presentation of K. Inequality (3) applies to it as well as every other presentation. Combining (3) and (7) yields equality at \(t_*\) and the minimum characterization (1). In particular theory decidability (the zero Turing degree) produces a computable parameter tuple of an actual projective presentation, and conversely any such presentation gives decidability. This proves Theorem A.

Notice why the semialgebraic assumption matters at this step: it supplies a rational box whose closure avoids the omitted frontier of the parameter set, so a computable limiting choice actually belongs to the parameter set. We make no analogous selection claim for arbitrary non-semialgebraic domains.

## 4. Every Turing degree via one five-vertex family

We give explicit convex pentagons whose pure betweenness theories recover a prescribed real parameter up to its exact degree. For
\[
 \frac12<t<\frac32,
\]
let \(P_t\) be the convex hull of the five points
\[
 a=(0,0),\quad b=(2,0),\quad
 c=(0,2),\quad d=(2,2),\quad p=(t,-1).
 \tag{8}
\]
These are exactly its five distinct extreme vertices, in the cyclic order \(a,p,b,d,c\). For example, the consecutive edge vectors of that order are \((t,-1),(2-t,1),(0,2),(-2,0),(0,-2)\). Consecutive signed cross products are \(2,\ 2(2-t),\ 4,\ 4,\ 2t\), all strictly positive. The polygon is simple: its two lower slanted edges have interiors below the line of the square's lower side, and meet only at p, while the other three edges are sides of the square. Equivalently it is the union of the square and the triangle with base the square's bottom side and tip p; the tilt conditions ensure the resulting boundary is convex. All five points are extreme, and no three of them are collinear (also immediate from their strict convex position). The one-parameter family is semialgebraic with parameter t, for instance its finite convex-hull description is a real-field formula with t and rational constants.

Consider the ordered projective frame
\[
 (e_0,e_1,e_2,e_*)=(a,b,c,d).
\]
Its first three homogeneous representatives in standard coordinates are
\[
 A=(1,0,0),\quad B=(1,2,0),\quad C=(1,0,2),
\]
and \(D=(1,2,2)=-A+B+C\). In the normalized frame basis \((-A,B,C)\), the last frame point is their sum. The homogeneous vector \((1,t,-1)\) representing p has coordinate vector
\[
 \left(-\frac{3-t}{2},\frac t2,-\frac12\right)
\]
in this normalized basis. Its first coordinate is nonzero throughout the parameter interval. Consequently p has second finite affine-frame coordinate
\[
 y_t=\frac{1}{3-t}.
 \tag{9}
\]
The inverse \(t=3-1/y_t\) is rational and effectively computable on this positive interval.

The pure betweenness language defines extreme points exactly by the absence of a strict segment representation. Its structure on \(P_t\) therefore defines the set of exactly five vertices. By the companion virtual-projective theorem, it can existentially select any ordered frame of four distinct such vertices, select the remaining fifth vertex, require it to be finite in that frame's chart, and test a rational interval condition on its second coordinate.

Let \(Y_t\) be the finite set of resulting real second-coordinate values over all these ordered frame choices with finite remaining point. Every four distinct extreme vertices here are a projective plane frame (no three are collinear), but some frames can send the remaining fifth point to infinity, and such choices are simply excluded. In particular \(Y_t\) contains the value \(y_t\) in (9). It is finite because there are only finitely many ordered four-vertex choices. For every rational open interval J the statement \(Y_t\cap J\ne\emptyset\) is a parameter-free pure betweenness sentence, effectively constructible from J by the just-described frame and coordinate formulas. Its truth is decidable with oracle \(\operatorname{Th}_{\rm B}(P_t)\).

Choose a rational open interval J containing the particular value \(y_t\) and no other distinct value of \(Y_t\); this is possible because the set is finite. Hardcode J, which is finite rational data. For any rational q, decide whether \(y_t<q\) by the oracle sentence testing whether \(Y_t\cap J\cap(-\infty,q)\ne\emptyset\). Equivalently its strict rational lower cut is computable: to test \(q<y_t\), use \(Y_t\cap J\cap(q,\infty)\ne\emptyset\). These interval conditions are definable by ordered-field comparisons; empty intersections are trivially recognized. Thus the complete theory computes the cutoff \(y_t\), and (9) computes t with arbitrarily accurate rational approximation. As before this gives the strict lower-cut degree of t (if t is rational its cut is computable independently). Hence
\[
 \deg_{\rm T}(t)\le \deg_{\rm T}\operatorname{Th}_{\rm B}(P_t).
\]
The reverse inequality follows from (3), since (8) is a semialgebraic presentation with the single real coefficient parameter t. Therefore
\[
 \deg_{\rm T}\operatorname{Th}_{\rm B}(P_t)=\deg_{\rm T}(t).
 \tag{10}
\]
The finite-frame isolation avoids any claim that the particular frame in (8) is parameter-free uniquely definable; this is unnecessary for Turing reduction with one fixed finite hardcoded rational interval.

Finally any Turing degree of a subset \(A\subseteq\mathbb N\) has a real representative in the required parameter interval. For example let
\[
 t_A=1+\sum_{k=0}^\infty \mathbf 1_A(k)\,4^{-(k+1)}.
\]
Then \(1\le t_A\le4/3\), so it lies in \((1/2,3/2)\). The digits are restricted to 0 and 1 in base four. The oracle for A gives arbitrary rational approximations to \(t_A\). Conversely the digits can be recovered successively from a real approximation oracle: after subtracting the previously determined prefix, the remainder is at most \(\tfrac13 4^{-(k+1)}\) if the k-th digit is zero, and at least \(4^{-(k+1)}\) if it is one. Any fixed threshold strictly between these bounds, for example \(\tfrac23 4^{-(k+1)}\), separates the cases with a positive gap, so approximation decides each digit and no ambiguous representation occurs. Thus the degree of \(t_A\) equals that of A (with the rational case again giving zero degree). Equation (10) proves Theorem B for every Turing degree.

## 5. Scope and direct sources

Feldman's actual Proposition 5.3 and proof (v2 HTML lines 310–315) establish decidable pure betweenness theory for semialgebraic bodies over the real algebraic numbers. Its Problem P6 (v2 lines 1228–1229) asks about decidability beyond the semialgebraic regime. Our precise improvement is an optimal decidability/Turing-degree criterion *within* the semialgebraic class for arbitrary real coefficients, and exact realization of all degrees by five-vertex convex polygons. It is not a proof of general decidability in arbitrary o-minimal expansions or for non-semialgebraic bodies.

The key logical input is the companion all-semialgebraic projective categoricity theorem and its full virtual-projective interpretation, especially its definable template parameter sets and rational-box tests; its immutable repository pin will be inserted before final release. The algebraic ingredients used in the degree bound are standard: effective real closed field quantifier elimination, Hilbert basis theorem and effective ideal membership over the rationals (Buchberger's Gröbner algorithm), and semialgebraic frontier dimension. These are not claimed as new. All reductions above are for fixed real parameter tuples or fixed theories; finite hardcoded choices of generators or isolating boxes are explicitly allowed in that nonuniform setting. No uniform coefficient-index or arbitrary computable-real zero-test algorithm is claimed.

No Lean verification claim.

## Final dependency and verification receipts (January 2, 2027)

Immutable exact parent: https://github.com/blakestone-x/math/blob/849e7540e5ddc14a4069fac91411bda87596c2d2/Geometry/Feldman-ProjectiveCategoricity-AllSemialgebraicConvexBodies-ProblemP7-VirtualDesarguesInterpretation-20270102/proof.md .

All four independent cold audits (research director, comb, discovery, prior) reconstructed the complete 20,767-byte proof without a gap. They checked the fixed tuple joined-cut oracle and nonuniform finite rational vanishing ideal, effective sign evaluation and field QE, the semialgebraic frontier dimension and rational box choice, nested theory-hit boxes yielding an actual presentation and attaining the exact minimum degree, strict cutoff oracle for finite frame values in the pentagon, the normalized fifth vertex coordinate \(y_t=1/(3-t)\) and all-degree base-four encoding. The fresh 11:15 UTC WRS (14,045 records) and AIRR (5,377 records) broad Feldman / betweenness / Turing degree / semialgebraic computability scan and direct primary topic searches found no exact arbitrary-real coefficient degree theorem. The actual latest source v2 Proposition 5.3 algebraic-coefficient decidability and §12 Problem P6 beyond semialgebraic scope were directly checked on 2 January 2027 at 11:24 UTC; both are unchanged in the revised version. This paper proves the exact semialgebraic degree criterion with essential nonuniformity, not a uniform coefficient-index zero-test procedure or decidability beyond semialgebraic. A separate computable-body negative example, if released, will address a different general non-semialgebraic scope. These are independent internal mathematical and scoped priority checks, not external peer review or formal verification.
