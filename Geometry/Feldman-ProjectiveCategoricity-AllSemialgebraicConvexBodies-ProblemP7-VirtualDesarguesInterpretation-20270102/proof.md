# Projective categoricity of all semialgebraic convex bodies from pure betweenness

## 1. Source and results

In *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v1 (27 July 2026), https://arxiv.org/html/2607.25064v1, David Victor Feldman asks whether two standard compact full-dimensional convex bodies \(K,K'\subset\mathbb R^n\), \(n\ge2\), that are elementarily equivalent in the language with only the betweenness relation \(B(a,x,b)\), must be projectively equivalent (Conjecture 1.2). The paper proves the complete analogue in the affine barycentric language. In pure betweenness it proves projective categoricity of planar polygons (Proposition 9.12), and analytic positively curved nonconic planar bodies (Theorem 9.31), and poses **Problem P7** of extending polygon categoricity to polytopes in every dimension. Its §9 develops interior cross-ratios, but identifies recovery of higher-dimensional boundary configurations and compact definable frame selection as the remaining obstacles.

We give an alternative interpretation rather than attempting to select compact frames inside the convex body. The interpretation recovers the **entire ambient projective space**, including points outside the body and points at infinity, by first-order equivalence classes of secant-line pairs. It then recovers the ordinary real field in a variable projective frame. A semialgebraic parameter-set argument circumvents the frame compactness problem altogether.

**Theorem A (ambient projective interpretation).** Fix \(n\ge2\). Uniformly for every compact full-dimensional convex \(K\subset\mathbb R^n\), the pure betweenness structure on K interprets the projective incidence structure \(\mathbb{RP}^n\) together with the unary predicate for the points of K embedded in its standard affine chart. In particular the entire projective point set, its collinearity relation, and the predicate K have parameter-free first-order definitions on a definable quotient of finite tuples of points of K.

In this interpretation, every projective frame supplies a first-order coordinatization by the ordinary ordered real field with its usual \(0,1,+,\cdot,<\). The interpretation works even when the projective frame or the points being coordinatized lie outside K.

**Theorem B (semialgebraic projective categoricity).** Suppose \(K,K'\subset\mathbb R^n\), \(n\ge2\), are compact convex bodies with nonempty interiors, and K is semialgebraic (in its Euclidean coordinates, with arbitrary real coefficients). If
\[
 K\equiv_{\mathcal L_{\rm B}}K',
\]
then K and K' are projectively equivalent. No semialgebraicity assumption is needed on K' beforehand: it follows from elementary equivalence and the proof. The converse is immediate whenever the bodies are projectively equivalent, since their betweenness structures are isomorphic.

In particular, this settles Feldman's Problem P7 for **all polytopes in every dimension**, even when the other compact body is not assumed in advance to be a polytope. It also settles Conjecture 1.2 on the entire semialgebraic class. Our companion elementary Pascal argument settles Conjecture 9.17 (ellipsoid categoricity) without using the heavier projective interpretation; the present theorem also implies that special case. We do not assert the general Conjecture 1.2 for non-semialgebraic bodies.

## 2. Elementary definability inside the convex body

All original variables in the language range over K. Define strict betweenness by
\[
 \operatorname{SBet}(a,x,b) \Longleftrightarrow B(a,x,b)\land x\ne a\land x\ne b ,
\]
and ordinary collinearity \(\operatorname{Coll}(a,b,c)\) by the disjunction of the three possible betweenness orders.

For any fixed finite list of points \(p_0,\ldots,p_j\in K\), membership in their Euclidean convex hull is definable recursively. Write \(\operatorname{Hull}_0(x;p_0)\) for \(x=p_0\), and use
\[
 \operatorname{Hull}_{j+1}(x;p_0,\ldots,p_{j+1})
 \Longleftrightarrow
 \exists y\,[
 \operatorname{Hull}_j(y;p_0,\ldots,p_j)\land B(y,x,p_{j+1})].
 \tag{3}
\]
This is exact because the convex hull of the enlarged list is the union of segments between the old convex hull and the new point. Its witnesses remain inside K.

Membership in the affine span of the same list is also first-order on K, by
\[
 \begin{split}
 \operatorname{Aff}_j(x;\bar p)\Longleftrightarrow&
 \operatorname{Hull}_j(x;\bar p)\ \vee\\
 &\exists y,z\,[\operatorname{Hull}_j(y;\bar p)\land
    \operatorname{Hull}_j(z;\bar p)\land y\ne z\land
    \operatorname{Coll}(x,y,z)].
 \end{split}
 \tag{4}
\]
If the affine span is a point, the first clause is exact. Otherwise every point x of the span lies on a line through two distinct points of the convex hull: join x to a different point in its relative interior, and extend a short distance on both sides of that relative-interior point. Formula (4) follows. In particular affine independence of any list of bounded length is definable by successively excluding affine span membership.

The predicate \(\operatorname{Int}(x)\) of Euclidean interior is definable uniformly in this fixed dimension. It asserts that there are points \(a_1,b_1,\ldots,a_n,b_n\in K\) with \(\operatorname{SBet}(a_i,x,b_i)\) for every i and that \(x,a_1,\ldots,a_n\) are affinely independent, as tested by (4). If x is interior such points may be chosen along independent short segments. Conversely those n segments have x strictly inside each, and their convex hull contains a neighborhood of x: after translating x to zero, each segment contains a small symmetric interval along its independent direction, and the convex hull of these intervals contains a full-dimensional crosspolytope about zero. Hence the predicate is exact. This development uses no prior arithmetic language.

## 3. Secant lines and the internal Desargues concurrency relation

A *secant-line code* is an ordered pair of distinct points of \(\operatorname{Int}K\). It represents their full ambient projective line, not just the chord in K. Two such codes represent the same line exactly when both endpoints of one code are collinear with the other code; this is first-order by \(\operatorname{Coll}\). Membership of an original point \(x\in K\) in the line is likewise given by collinearity with the code's endpoints.

Every projective line that meets \(\operatorname{Int}K\) has such a code; in the original affine chart it contains a small segment around an interior point. Some ambient lines, including the original hyperplane-at-infinity lines, have no secant code. That is why the virtual point construction below is needed.

### 3.1 The uniform concurrency predicate for three distinct secant lines

For three pairwise distinct secant lines \(L_1,L_2,L_3\), define \(\operatorname{Conc}(L_1,L_2,L_3)\) by the following finite first-order existence test. Quantify original interior points \(A_i,B_i\in L_i\) for \(i=1,2,3\), and \(Q_{12},Q_{13},Q_{23}\in\operatorname{Int}K\), and require:

1. the six points \(A_i,B_i\) are pairwise distinct, and each of the two labeled triangles \(A_1A_2A_3\), \(B_1B_2B_3\) is noncollinear;
2. for each \(i<j\), the two side lines \(A_iA_j\) and \(B_iB_j\) are distinct (not both B endpoints on the first line), and \(Q_{ij}\) lies on both, expressed by two collinearity conditions;
3. the three \(Q_{ij}\) are distinct, none equals any of the six triangle vertices, and they are collinear.

The claim is
\[
 \operatorname{Conc}(L_1,L_2,L_3)
 \Longleftrightarrow
 L_1,L_2,L_3\text{ concur at a point of }\mathbb{RP}^n .
 \tag{5}
\]
The right-hand point is not required to be in K or even in the affine chart.

**Soundness.** We give a homogeneous-coordinate proof of the needed nondegenerate Desargues converse, valid whether the two triangles lie in the same projective plane or not. The three distinct collinear side intersections span a projective line \(\mathcal L\) in each triangle's plane. The line avoids all A and B triangle vertices: for example, if it contained A_1, its incidence with Q_{12} would make it the line A_1A_2, whereas Q_{13} also lies on the distinct line A_1A_3; this would force Q_{13}=A_1, forbidden. The same argument works at every vertex. In the projective plane of the A triangle, thus there are nonzero homogeneous representatives \(a_1,a_2,a_3\) of the A vertices, rescaled so that \(\mathcal L\) is the projectivization of the linear subspace of vectors \(\sum_i s_i a_i\) with \(\sum_i s_i=0\). To see this, start with any representatives; a linear functional defining the line has nonzero values on all three because the line avoids the vertices. Divide each representative by its functional value. Hence \(Q_{ij}\) is represented by \(a_i-a_j\). Similarly choose representatives \(b_i\) of the B vertices so that \(Q_{ij}\) is represented by \(b_i-b_j\).

Therefore for each pair \(b_i-b_j=c_{ij}(a_i-a_j)\) for a nonzero real scalar \(c_{ij}\). The sum around the three-edge cycle vanishes. Independence of \(a_1-a_2\) and \(a_2-a_3\), since the A triangle is noncollinear, forces the three scalars equal to a common c. Consequently \(b_i-ca_i\) is the same vector P for all i. This vector is nonzero, since otherwise each \(A_i=B_i\), forbidden by the witnesses. Its projective class lies on each \(A_iB_i=L_i\). This proves soundness without assuming the concurrence point is visible.

**Completeness.** Suppose the three distinct secant lines concur at a projective point \([p]\). Choose original interior points \(A_i\in L_i\), all different from \([p]\), so that the A triangle is noncollinear. This is possible: choose distinct points on the first two lines away from p; their joining line does not equal the third line (it cannot contain p), hence a point on its nonempty open interior interval can avoid that joining line. Distinctness across the three lines is automatic away from p.

Choose Euclidean-chart homogeneous representatives \(a_i=(1,\widetilde a_i)\) for \(A_i\); p may have any nonzero homogeneous representative, including original first coordinate zero. For a small positive \(\varepsilon\) put
\[
 t_1=\varepsilon^3,\quad t_2=\varepsilon^2,\quad t_3=\varepsilon,\qquad
 B_i=[a_i+t_i p].
\]
Each B vertex lies in the interior of K for sufficiently small \(\varepsilon>0\), because it tends to \(A_i\) in the projective topology and each A lies in the open interior chart. It is distinct from \(A_i\) and from p, and no cross-line vertex can coincide with another. The B triangle is noncollinear for small \(\varepsilon\) by independence at the limit.

For \(i<j\), the vector
\[
 q_{ij}=t_j a_i-t_i a_j
 =t_j(a_i+t_i p)-t_i(a_j+t_j p)
 \tag{6}
\]
represents the intersection of the two corresponding side lines. Their distinctness holds because \(p,a_i,a_j\) are linearly independent (otherwise \(L_i=L_j\)). Since \(t_i/t_j\to0\), \(q_{ij}/t_j\to a_i\), so every Q vertex also lies in the interior of K for small positive \(\varepsilon\). Each Q differs from its two A endpoints and its two B endpoints by the same independence of \(p,a_i,a_j\). It differs from the remaining A vertex and the remaining B vertex by noncollinearity of the respective triangles. The three Q are distinct, because distinct sides of the A triangle intersect only in an A vertex. They are collinear: equation (6) gives the linear relation
\[
 t_3q_{12}-t_2q_{13}+t_1q_{23}=0.
\]
All first-order conditions above hold. This proves completeness. Notice the hierarchical perturbations make even the corresponding side intersections internal; no outside Desargues witness is quantified.

## 4. Virtual projective points and incidence with secant lines

We now construct a definable quotient coding all ambient projective points.

For two distinct secant lines \(L,M\), define
\[
 \operatorname{Meet}(L,M)\Longleftrightarrow
 \exists N\,[N\ne L,\ N\ne M,\ \operatorname{Conc}(L,M,N)] ,
 \tag{7}
\]
where N ranges over secant-line codes and equality of line codes means the definable same-line relation. By (5), a positive test forces L and M to intersect projectively, so it excludes skew pairs in \(n\ge3\). Conversely if L and M meet at a projective point P, choose any interior point x outside their union; the line Px meets \(\operatorname{Int}K\) and is a distinct secant line. Thus (7) is exactly projective intersection.

A valid *virtual point code* is an ordered pair \((L,M)\) of distinct secant lines satisfying (7). It represents the unique projective point \(L\cap M\). For such a pair define incidence with another secant line N by
\[
 \operatorname{Inc}((L,M),N)\Longleftrightarrow
 N=L\ \vee\ N=M\ \vee\ \operatorname{Conc}(L,M,N).
 \tag{8}
\]
This is exactly whether the represented point belongs to N, including cases when N is one of the representative lines.

Define an equivalence relation of valid codes by
\[
 (L,M)\sim(L',M')\Longleftrightarrow
 \operatorname{Inc}((L,M),L')\land\operatorname{Inc}((L,M),M').
 \tag{9}
\]
By (7)–(8) this means equality of the represented projective points, so it is a genuine equivalence relation. Every point of \(\mathbb{RP}^n\), finite or infinite, has a valid code: choose two different interior points outside a common line through the point, forming two distinct secant lines through it. More formally pick an interior point not equal to the given point, then a second outside the projective line joining the first to the point; the open interior in dimension \(n\ge2\) permits this. Thus the quotient of the code set by (9) is exactly the ambient projective point set.

Here and below first-order quantification over virtual points is an abbreviation for quantification over finite code tuples satisfying (7), with equality replaced by (9). The definitions are invariant under changing code representatives because they have been proved exact geometrically. There is no extra sort assumed in the original language.

The predicate that a virtual point P equals a given original point \(x\in K\) is definable: x must be collinear with each of the two representing line-code pairs. Consequently the unary predicate \(\operatorname{InK}(P)\) is definable by existence of such an x. It is exactly the original embedded compact convex body, not its projective closure or an exterior extension. The same formula and \(\operatorname{Int}(x)\) define whether a virtual point is an original interior point. Whenever one endpoint is an original interior point, the full line joining it to any distinct virtual point is a secant line; a code can be existentially selected by requiring incidence with both endpoints. We will use this selection in the next construction. Any such selected line is unique as a projective line.

## 5. Defining collinearity of arbitrary virtual points

Incidence (8) so far only tests lines which meet the original interior. We now recover arbitrary lines, including those completely outside K.

### 5.1 Virtual membership in an accessible projective hyperplane

Take n affinely independent original interior points \(E_1,\ldots,E_n\), tested by (4). The projective completion \(\mathcal H\) of their affine hyperplane is a projective hyperplane. For an arbitrary virtual point P define membership in \(\mathcal H\) by existence of a secant line N incident with P whose two line-code endpoints are original interior points in \(\operatorname{Aff}_{n-1}(\,\cdot\,;E_1,\ldots,E_n)\). Since both endpoints lie in the affine hyperplane, the whole projective line is contained in its completion; this proves soundness.

Conversely if P lies in this projective hyperplane, choose a relative-interior point of the simplex of the \(E_i\) different from P (a finite point). It is an interior point of K, as are all convex combinations of interior points. The projective line from it to P lies in \(\mathcal H\) and meets a small interval in the original interior within the affine hyperplane. Therefore a code for it with the required endpoints exists. Here \(n-1\ge1\), so also for \(n=2\) the argument is valid: the hyperplane is a line. This gives the exact virtual membership test.

For any finite set of virtual points and any original open interior, there is such an accessible hyperplane avoiding every point of that finite set. Indeed choose an ordinary affine hyperplane with normal direction avoiding the finitely many conditions that its direction contain an excluded point at infinity. For finite excluded points choose the offset avoiding the finitely many corresponding scalar inner products, while still in the open interval of offsets that cut the interior of K. This is possible; the interior section contains n affinely independent interior points of K generating the hyperplane. This fact is only used for existence of witnesses.

### 5.2 Central homology makes the desired points internal

For three distinct virtual points \(P_1,P_2,P_3\), define \(\operatorname{VCol}(P_1,P_2,P_3)\) by the following finite existence formula; triples with a repeated point are declared collinear.

Choose an original interior point c distinct from all three, and an accessible projective hyperplane \(\mathcal H\), coded as above, avoiding c and all the \(P_i\). For each i select the unique secant line through c and \(P_i\), using (8). Choose original interior points a,b such that:

- a and b are distinct, neither equals c, neither is in \(\mathcal H\);
- a is not on any of the three selected lines through c and \(P_i\);
- c,a,b are collinear in the original sense.

For each i select the unique secant line through a and \(P_i\). Choose a virtual point \(Z_i\in\mathcal H\) incident with that line. Finally choose an original interior point \(P_i'\) on the selected line through c and \(P_i\), also incident with the secant line through b and \(Z_i\); this latter line is selected by (8). Require \(P_1',P_2',P_3'\) to be collinear in the original betweenness sense.

All conditions before the last are either original \(B\)-formulas or the already-defined virtual incidence/equality formulas (7)–(9). In particular no use of \(\operatorname{VCol}\) itself occurs in this definition.

We claim
\[
 \operatorname{VCol}(P_1,P_2,P_3)
 \Longleftrightarrow P_1,P_2,P_3\text{ are projectively collinear}.
 \tag{10}
\]

**Soundness.** By the hypotheses on \(\mathcal H\) and c, write the homogeneous vector space as \(\mathbb R C\oplus H\), where C represents c and H is the linear hyperplane whose projectivization is \(\mathcal H\). Every projective point outside \(\mathcal H\) has a unique representative \(C+w\), \(w\in H\). Normalize a and b to representatives \(C+v\), \(C+\eta v\), respectively, since c,a,b are collinear and a,b are neither c nor on \(\mathcal H\). Here \(\eta\ne0\) and v nonzero. For \(P_i=[C+w_i]\), the condition a not on the line \(cP_i\) means \(w_i\) is not a scalar multiple of v. The unique intersection of \(aP_i\) with \(\mathcal H\) is
\[
 Z_i=[w_i-v].
\]
The two lines \(cP_i\) and \(bZ_i\) are distinct, since b is not on \(cP_i\). Their unique projective intersection is
\[
 P_i'=[C+\eta w_i],
\]
as follows by adding \(\eta(w_i-v)\) to the representative of b. Thus all the \(P_i'\) are images of the same invertible projective transformation induced by the linear map \(C\mapsto C,\ w\mapsto\eta w\) on H. This homology fixes center c and the hyperplane \(\mathcal H\) pointwise. If all three images are collinear, the three original virtual points are collinear. This proves soundness and also shows that the images of distinct virtual points are distinct.

**Completeness.** If the three given virtual points are projectively collinear, choose c in the original interior outside the finite set of points, and choose an accessible hyperplane avoiding c and them as above. Choose a in the interior outside the hyperplane and the finitely many lines \(cP_i\). Since \(n\ge2\), a finite union of projective lines (in the original chart) and a hyperplane cannot cover an open set. Now choose \(\eta>0\) sufficiently small. Then \(b=[C+\eta v]\) and all \(P_i'=[C+\eta w_i]\) lie in the original interior, because they tend to c as \(\eta\downarrow0\). Also b is distinct from c,a and outside \(\mathcal H\). All lines and incidence witnesses just specified in the formula exist, and the three images are collinear by the invertible homology. The \(Z_i\) need not be in K, but they have virtual codes by §4. Hence (10) holds.

This establishes Theorem A's entire ambient projective incidence structure and the exact predicate K, with all original quantifiers confined to the body. The virtual interpretation avoids both the problem of inaccessible exterior intersections and the need to choose an original-body compact frame.

## 6. Ordered real coordinates in a virtual projective frame

We provide explicit incidence constructions for the arithmetic needed in the categoricity proof, rather than assuming access to a field sort.

In the interpreted projective space from §5, a line through two distinct virtual points is definable by \(\operatorname{VCol}\). The projective span of any fixed finite list is definable recursively as the union of lines joining its previous span to the added point, including the spans themselves. In homogeneous coordinates this is exact linear-span membership. In particular the independence of a list is definable by successively excluding its previous span.

A virtual projective frame is a list
\[
 F=(e_0,e_1,\ldots,e_n,e_*)
\]
where the first \(n+1\) points are projectively independent and \(e_*\) is not in the projective span of any n of them. This is a finite first-order condition in the virtual incidence structure. For any such frame, choose homogeneous basis vectors \(v_i\) of the \(e_i\), rescaled so that \(e_*=[v_0+\cdots+v_n]\). This is possible because none of the original coefficients of e_* is zero; the rescaled basis is unique up to a common nonzero scalar. It corresponds to the ordinary normalized projective coordinates of the frame. The affine chart of F is the complement of
\[
 H_\infty=\operatorname{span}(e_1,\ldots,e_n).
\]
The origin is \(O=e_0\); \(e_i\) for \(i\ge1\) are the coordinate-axis infinity points. Define
\[
 U_i=\operatorname{line}(e_0,e_i)\cap
 \operatorname{span}(e_*,\, e_j: j\ne 0,i).
 \tag{11}
\]
This is the unique intersection, represented by \([v_0+v_i]\), and is definable by span and line incidence. We have \(n\ge2\), so use the field domain consisting of virtual points on the first axis \(L_1=\operatorname{line}(e_0,e_1)\) other than \(e_1\). Each point corresponds uniquely to the real scalar t in homogeneous representation \([v_0+t v_1]\); \(O\) is zero and \(U_1\) is one.

Here are explicit pure incidence formulas for its operations, using the plane of the first and second axes. Every intermediate point, possibly exterior to K, belongs to the interpreted space. In this plane, write the ordinary affine coordinates \((x,y)\) coming from F for explanatory purposes only. The infinity point
\[
 D_{12}=\operatorname{line}(U_1,U_2)\cap H_\infty
\]
has affine direction \((-1,1)\). For a point \(X=(x,0)\in L_1\), the unique intersection of \(\operatorname{line}(X,D_{12})\) with \(L_2=\operatorname{line}(e_0,e_2)\) is \((0,x)\). This is a first-order copy operation from axis 1 to axis 2; its inverse uses the same diagonal direction. Degenerate input x=0 causes no problem, because the diagonal infinity point is distinct from both axis infinity points and the diagonal through O still has unique axis intersections.

For addition of \(X=(x,0)\) and \(Y=(y,0)\), copy Y to \((0,y)\) on the second axis. The line through X and infinity point \(e_2\), and the line through that copy and \(e_1\), intersect uniquely at \(P=(x,y)\). The diagonal line through P and \(D_{12}\) then intersects the first axis at \((x+y,0)\). These are all finite constructions with distinct defining lines, also when x or y is zero.

For multiplication copy Y to \((0,y)\) and intersect its horizontal line through \(e_1\) with the vertical line through \(U_1\) and \(e_2\), obtaining \(P=(1,y)\). The line OP is distinct from all vertical lines. Intersect OP with the vertical line through \(X=(x,0)\) and \(e_2\), obtaining \(Q=(x,xy)\). The horizontal line through Q and \(e_1\) meets the second axis at \((0,xy)\), then the inverse diagonal copy gives \((xy,0)\). Again all constructions are valid for every real x,y, including zero values. Each operation is therefore a finite existential incidence formula whose output is unique and equal to the ordinary real operation. The order is definable by
\[
 X<Y\Longleftrightarrow
 \exists Z\ (Z\ne0\ \land\ Y=X+Z\cdot Z).
\]
Known rational constants have first-order definitions using 0, 1, a finite number of additions, multiplications and an inverse of a nonzero integer. Thus the interpreted field is exactly \(\mathbb R\) as an ordered field, not a subfield, because every \([v_0+t v_1]\) is an available virtual point by §4.

Finally every point P finite in the chart of F has a definable coordinate tuple in that field. Its projective representation is \([v_0+\sum_{i=1}^n x_i v_i]\). For each i take the unique intersection of axis \(L_i\) with \(\operatorname{span}(P,e_j:\ j\ne 0,i)\). This is \([v_0+x_i v_i]\). For i=1 it is already the field element. For any \(i>1\), the diagonal infinity point \(D_{1i}=\operatorname{line}(U_1,U_i)\cap H_\infty\) has direction \((-1,1)\) in the (1,i) coordinate plane, so its line through that coordinate point meets L1 at \([v_0+x_i v_1]\), the corresponding field element. All these intersections are unique by independence of the frame. Membership in the affine chart is simply failure of membership in the definable span \(H_\infty\). Thus any fixed finite formula in the language of ordered real fields about frame coordinates and parameter tuples, including polynomial equalities and inequalities with integer/rational coefficients, has a uniform first-order rendering in the interpreted virtual geometry, and therefore in the original pure betweenness language.

This explicit field reconstruction only uses incidence operations in the interpreted projective space; unlike the source's interior cross-ratio calculus, no restrictions on the positions of the auxiliary projective points remain.

## 7. Semialgebraic categoricity without choosing a compact frame

Let K be semialgebraic in its original Euclidean coordinates. There exists a fixed finite semialgebraic template \(T(x,t)\), with \(x\in\mathbb R^n\), \(t\in\mathbb R^m\), such that for some real parameter vector \(t_0\) the formula \(T(x,t_0)\) defines K. We may take T to be a Boolean combination of polynomial equalities and inequalities with integer coefficients in x and t: replace every real coefficient in a given semialgebraic description of K by a parameter. Neither \(t_0\) nor any arbitrary real constants need be named in the betweenness language. Empty parameter list m=0 is also harmless; the argument below includes it (there is only one possible parameter vector).

For any compact full-dimensional convex body L considered as a subset of the original affine chart, define
\[
 \mathcal A_L=
 \left\{t\in\mathbb R^m:
 \begin{array}{l}
 \text{there is a projective frame }F\text{ of }\mathbb{RP}^n\\
 \text{such that }P\in L\text{ iff }P\text{ is finite in the}\\
 \text{affine chart of }F\text{ and }T(x_F(P),t)\text{ holds,}\\
 \text{for every projective point }P
 \end{array}\right\}.
 \tag{12}
\]
Here \(x_F(P)\) denotes the normalized affine coordinates of P in the frame. The universal condition includes projective points at infinity of the chosen chart: these are required not to belong to L.

For each rational open box \(U\subset\mathbb R^m\), the assertion \(\mathcal A_L\cap U\ne\varnothing\) is expressible by a single parameter-free pure betweenness sentence, with n and the finite template T fixed. Indeed existentially quantify a virtual projective frame F and field elements t in that frame's field domain. Require the finitely many rational inequalities defining U, using the exact field operations of §6. Then universally quantify virtual points P, using the quotient interpretation of §§3–5, and require the equivalence in (12). The predicate \(P\in L\) is exactly the definable original-body predicate \(\operatorname{InK}\) from §4; the other side is the definable finite chart and its coordinate formula from §6. All quantifiers are thus finite code quantifiers ranging over L after expansion, and all rational numbers used in the sentence have fixed incidence definitions. For m=0 the same construction simply expresses that there exists a frame in which the template represents L.

The set \(\mathcal A_K\) is nonempty, because the original standard affine frame and \(t_0\) furnish (12). Now suppose \(K\equiv_{\mathcal L_{\rm B}}K'\). Elementary equivalence transfers the existence of a frame satisfying the template, so \(\mathcal A_{K'}\) is nonempty. In particular K' is semialgebraic in its original Euclidean coordinates: the template represents it in some projective affine chart, and a projective map is rational in homogeneous coordinates. More explicitly, after any such frame change, original finite points are characterized by rational chart conditions and \(T\); clearing nonzero denominators with their signs or using a first-order real-field formula gives a semialgebraic set by Tarski–Seidenberg. This does not require K' to have been semialgebraic beforehand.

For every rational box U, elementary equivalence also gives
\[
 \mathcal A_K\cap U\ne\varnothing
 \quad\Longleftrightarrow\quad
 \mathcal A_{K'}\cap U\ne\varnothing .
\]
As rational open boxes form a basis for the Euclidean topology, this proves
\[
 \overline{\mathcal A_K}=\overline{\mathcal A_{K'}}.
 \tag{13}
\]

The key additional observation is that both \(\mathcal A_K\) and \(\mathcal A_{K'}\) are *semialgebraic sets of parameters*. This uses the now established semialgebraicity of the two original bodies. In original homogeneous coordinates, the frame in (12) can equivalently be specified by an invertible real matrix \(A\in GL_{n+1}(\mathbb R)\), whose columns are the rescaled homogeneous basis vectors of F. This matrix gives the projective frame including its last point as the sum of the column vectors. All projective points can be quantified as nonzero homogeneous vectors. The condition (12) then says for every nonzero homogeneous \(z\in\mathbb R^{n+1}\) that the projective point \([Az]\) belongs to the original body L if and only if \(z_0\ne0\) and \(T(z_1/z_0,\ldots,z_n/z_0,t)\) holds. The condition \([Az]\in L\) is likewise a first-order polynomial formula using the original semialgebraic description of L and the nonzero first coordinate of Az. Invertibility of A is a polynomial condition. Division can be expressed by auxiliary field variables or by clearing denominators. Thus (12) is a first-order real-field formula defining its t-set; Tarski–Seidenberg quantifier elimination implies \(\mathcal A_L\) is semialgebraic. This argument applies to both K and K'.

We use the elementary semialgebraic frontier dimension property: if A is a nonempty semialgebraic set, then \(\dim(\overline A)=\dim A\) and the semialgebraic difference \(\overline A\setminus A\), if nonempty, has strictly smaller dimension. This follows from the finite semialgebraic cell decomposition and its frontier property (or the standard semialgebraic dimension theorem). If the two nonempty semialgebraic sets in (13) were disjoint, we would have
\[
 \mathcal A_{K'}\subseteq\overline{\mathcal A_K}\setminus\mathcal A_K,
 \qquad
 \dim\mathcal A_{K'}=\dim\overline{\mathcal A_K}=\dim\mathcal A_K,
\]
contradicting the strict lower frontier dimension. Hence
\[
 \mathcal A_K\cap\mathcal A_{K'}\ne\varnothing .
 \tag{14}
\]
(When m=0, this is immediate.)

Choose a common parameter \(t\) and frames F and F' in (12) for K and K'. There is an invertible projective transformation taking F to F': in homogeneous coordinates it sends the rescaled basis vectors to the corresponding rescaled basis vectors. The two bodies have exactly the same predicate in their respective frame coordinates, because both are defined by the identical formula \(T(x,t)\) and both require finite chart membership. The projective transformation therefore sends K bijectively onto K' as actual full sets of projective points.

There is no orientation or exterior-sign issue: unlike a result matching only a finite vertex set projectively, (12) matches the *entire* compact convex set. In the original affine chart, the resulting projective map has nonzero denominator at every point of K, since all images belong to the original finite K'. By compact connectedness its denominator keeps a constant sign throughout K. It is therefore a well-defined projective equivalence of the original convex bodies, and maps every segment in K to the corresponding segment in K'. This also shows the converse implication on betweenness structures. Theorem B is proved.

Every compact convex polytope is semialgebraic (use its finite supporting halfspace description or a finite convex-hull formula). The theorem therefore applies to any polytope and any elementarily equivalent compact convex body in every dimension, settling Problem P7. More generally no hypothesis of strict convexity, analytic boundary or compact automorphism group appears anywhere in the semialgebraic argument.

## 8. Scope and source

Direct primary reference: David Victor Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v1, 27 July 2026, https://arxiv.org/html/2607.25064v1. Its Conjecture 1.2 asks general projective categoricity; Problem P7 in §12 (HTML lines 1044–1045) explicitly asks for all-dimensional projective categoricity of polytopes and identifies the missing higher-dimensional reconstruction. The source's §§9.1–9.4 develop a different interior cross-ratio calculus and explain the boundary-coordinate and compact gauge obstructions. We credit that work and solve P7 by a different approach: an internal Desargues witness with hierarchical homogeneous perturbations, virtual point codes and central homology, followed by semialgebraic parameter-set closure/dimension. The source's definability of planar sections and affine hull concepts is compatible with (3)–(4), which we prove directly for the present needs. The all-semialgebraic conclusion is stronger than the literal P7 but leaves Conjecture 1.2 unresolved for pairs of arbitrary non-semialgebraic bodies. No compact automorphism or gauge-selection hypothesis is required for semialgebraic bodies here.

The companion Conjecture 9.17 proof is independent and will be linked by immutable repository pin after publication. Its simple crossing Pascal proof avoids the machinery of the present one. Current broad priority and independent mathematical audits pending. No Lean verification claim.
## 9. Noncompact convex sets and the source's P8 cylinder/slab pair

The foregoing interpretation and semialgebraic argument also apply **without compactness**, as we now make explicit. This gives a further partial answer to the source's Problem P8, which asks for elementary classification of noncompact convex subsets in dimension at least three and specifically leaves the cylinder-versus-slab pair open.

**Theorem C.** Let \(L,L'\subset\mathbb R^n\), \(n\ge2\), be arbitrary convex sets with nonempty interiors, with no boundedness or closedness assumption. The full projective interpretation of Theorem A works in their original betweenness structures. If one of L and L' is semialgebraic, then their pure betweenness structures are elementarily equivalent if and only if they are projectively equivalent as subsets of real projective space. In particular the conclusion applies to open bodies, unbounded polyhedral domains, slabs, cylinders, cones, and all other semialgebraic full-dimensional convex subsets, with arbitrary real coefficients.

**Proof.** No step of §§2–6 requires closedness or compactness of the original convex set. The finite convex hulls in (3)–(4) are still contained in it. The interior test uses its open nonempty interior, so remains exact independently of the boundary. Secant-line codes and the hierarchical Desargues construction use only original interior points and their arbitrarily small neighborhoods. Every virtual point still has a code, and the accessible-hyperplane and central-homology choices use only a finite number of witnesses in the nonempty open interior. The predicate \(\operatorname{InK}\) is existence of an original point with the correct code, so it still gives exactly the original set even if the set is open or not closed. All arithmetic occurs in the entire interpreted projective space and is unchanged.

The definition (12) and the rational-box, Tarski–Seidenberg and semialgebraic frontier-dimension arguments in §7 likewise do not use compactness: the template is allowed to describe a noncompact or nonclosed semialgebraic set, and equivalence with membership in the entire affine chart remains one universal formula. A common parameter in (14) gives a projective transformation sending the two entire point sets to each other. Its affine-chart denominator does not vanish anywhere on the source set, because its images lie in the target's original affine chart. Since the source set is convex and hence connected, that continuous denominator keeps a constant sign there, whether or not it approaches zero near a missing boundary or at infinity. Along every actual segment in the source, the usual projective formula with a denominator of constant sign sends the segment bijectively to the segment between its images. Equivalently its inverse has the same property on the target. Thus it preserves pure betweenness exactly, proving also the converse. This establishes Theorem C for the stated noncompact scope, not for general arbitrary non-semialgebraic noncompact sets.

### 9.1 An explicit P8 consequence

For \(n\ge3\) consider the open round cylinder and the open slab, in coordinates \((y,z)\in\mathbb R^{n-1}\times\mathbb R\):
\[
 C_{\rm cyl}=\{(y,z):|y|<1,\ z\in\mathbb R\},\qquad
 C_{\rm slab}=\{(y,z):y\in\mathbb R^{n-1},\ |z|<1\}.
 \tag{15}
\]
They are semialgebraic. We show they are not projectively equivalent, so Theorem C implies that they are elementarily inequivalent in the pure betweenness language.

Write homogeneous coordinates in \(\mathbb{RP}^n\) as \([x_0:y:z]\). The full projective closures of the sets (15) are respectively
\[
 \overline C_{\rm cyl}^{\,\mathbb{RP}^n}
   =\{[x_0:y:z]: |y|^2\le x_0^2\},\qquad
 \overline C_{\rm slab}^{\,\mathbb{RP}^n}
   =\{[x_0:y:z]: z^2\le x_0^2\}.
 \tag{16}
\]
At \(x_0\ne0\) these are the ordinary closed inequalities in the standard affine chart. At \(x_0=0\), the cylinder inequality forces \(y=0\), giving the single projective axial direction, attained by sending z to infinity with \(y=0\). The slab inequality forces \(z=0\), giving all infinity points \([0:y:0]\), each attained by tending to infinity along the corresponding y direction with \(z=0\). This proves (16) including all additional infinity points, since the homogeneous inequalities are closed and their finite points are approximable by the strict inequalities. The projective boundaries are exactly the respective equality loci:
\[
 \partial_{\mathbb{RP}^n}C_{\rm cyl}=\{|y|^2=x_0^2\},
 \qquad
 \partial_{\mathbb{RP}^n}C_{\rm slab}=\{z=x_0\}\cup\{z=-x_0\}.
 \tag{17}
\]
Indeed the strict inequalities necessarily have \(x_0\ne0\) and are the original open sets; the equality points are in their projective closures but not in the open sets. In particular the extra infinity directions lie on the displayed equality loci.

The slab's boundary is a union of two full projective hyperplanes. The cylinder's boundary is a quadratic locus of a homogeneous form of rank n, at least three. It contains no full projective hyperplane: if a homogeneous quadratic polynomial vanishes identically on a real projective hyperplane, then after a linear coordinate change sending that hyperplane to \(x_0=0\), all terms not involving \(x_0\) vanish, so the polynomial is divisible by the defining linear form and is a product of two linear forms. Such a quadratic has matrix rank at most two. This contradicts rank n for \(|y|^2-x_0^2\) when \(n\ge3\). A projective automorphism maps hyperplanes to hyperplanes and maps the full projective boundary of any set to the full projective boundary of its image. Thus these two sets cannot be projectively equivalent. Their elementary inequivalence answers the cylinder/slab pair singled out in Feldman §12 Problem P8 (HTML lines 1047–1048). We do not claim a complete classification of all noncompact convex sets.

## 10. The affine language and the source's P5 open-ball question

Feldman §12 Problem P5 (HTML lines 1037–1039) asks explicitly whether every open convex set in \(\mathbb R^n\) that is elementarily equivalent to the open ball in the affine barycentric language must be an open ellipsoid. The source's full affine categoricity theorem already covers arbitrary compact convex bodies; we claim no improvement of that compact theorem. The following consequence covers the literal open-ball P5 and more generally all semialgebraic convex sets in the affine language as used in the source (with B and the barycentric operations).

**Theorem D.** For \(n\ge2\), let \(L,L'\subset\mathbb R^n\) be arbitrary convex sets with nonempty interiors. Assume at least one is semialgebraic. Then elementary equivalence in the language of Feldman, \(\mathcal L_{\rm aff}=\{B,C_\lambda:\lambda\in[0,1]\}\), implies affine equivalence. Conversely affine equivalence gives isomorphism of those structures. In fact the proof uses only B and \(C_{1/2}\), the midpoint operation.

**Proof.** The projective interpretation above is already available using B alone. The midpoint operation allows us to recognize the original affine chart among all virtual projective charts. For two distinct secant lines L and M, express their original Euclidean parallelism by existence of original interior points \(a,b\in L\), \(c,d\in M\), \(a\ne b,c\ne d\), satisfying
\[
 C_{1/2}(a,d)=C_{1/2}(b,c).
 \tag{18}
\]
This identity means \(d-c=b-a\ne0\), and hence the lines are parallel. Conversely if the distinct lines are parallel, each contains a nonempty relatively open interval in the original interior, so sufficiently short equal displacements in their shared direction give such points. The formula is exact for all semialgebraic or non-semialgebraic convex sets with interior; it is not using any exterior affine point.

A virtual point P lies in the original hyperplane at infinity if and only if it is incident with two distinct secant lines satisfying (18). The forward existence follows by taking two different interior lines parallel to that infinity direction; every nonempty open set of ambient dimension at least two contains points on distinct such lines. The converse follows since distinct parallel affine lines meet projectively precisely at their common point at infinity. Thus the original infinity hyperplane is a parameter-free definable virtual set in this language.

In the template construction (12), restrict the virtual frames F to those with \(e_0\) outside the original infinity hyperplane and \(e_1,\ldots,e_n\) on it. The first \(n+1\) points remain independent and the last frame point remains in general position as before. This extra condition ensures that \(H_\infty=\operatorname{span}(e_1,\ldots,e_n)\) is exactly the original infinity hyperplane. Such frames are precisely the frames obtained from the standard affine one by invertible affine maps, since a projective map preserving the hyperplane at infinity is affine on its complementary chart. Conversely every affine frame can be encoded this way by choosing the projective frame with the corresponding origin, infinity directions, and unit coordinate points as in §6.

Use these restricted frames in the parameter set \(\mathcal A_L^{\rm aff}\) from (12). Every rational-box hitting sentence remains first-order in \(\mathcal L_{\rm aff}\), because the infinity predicate was just defined. Nonemptiness for a semialgebraic L by its original standard chart transfers by elementary equivalence. It implies L' is semialgebraic as before. Both parameter sets are semialgebraic by quantifier elimination; equivalently in the explicit coordinate formula restrict A to invertible matrices preserving the original infinity hyperplane, which is an algebraic block condition. Equal rational-box hits imply their closures agree, hence the same frontier-dimension argument yields a common parameter and two such affine frames. Their frame transformation is affine and sends the entire L onto L'. The converse follows directly from preservation of B and all barycentric operations under affine transformations.

In the source's standing dimensions \(n\ge2\), applying Theorem D with L equal to the semialgebraic open unit ball proves exactly the affirmative answer to Problem P5: the other open convex set is an invertible affine image of that open ball, hence an open ellipsoid. There is no closedness/compactness requirement on the other set. The source's stronger compact affine theorem (for arbitrary compact convex bodies regardless of semialgebraicity) remains explicitly credited.
## Final verification, dependency, and scope receipts (January 2, 2027)

Immutable independent Conjecture 9.17 companion (direct crossing-Pascal ellipsoid characterization): https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Geometry/Feldman-ProjectiveBetweenness-EllipsoidCategoricity-Conjecture917-InteriorCrossingPascal-20270102/proof.md . The present proof does not rely on that result.

All four independent cold audits (research director, comb, prior and discovery) reconstructed the exact 34,827-byte core proof, including Desargues concurrence soundness/completeness with every witness internal, virtual point quotient and skew-line rejection, accessible projective hyperplanes, virtual collinearity via a common central homology, field arithmetic and frame coordinates, and semialgebraic parameter-set closure/frontier dimension. The director and discovery also independently cold reconstructed the integrated 45,326-byte text with §§9–10: arbitrary noncompact semialgebraic scope, exact full projective cylinder/slab boundaries, affine original-infinity detection by midpoint and the P5 open-ball conclusion. No gap was found. Current raw registries again checked at 10:59 UTC (WRS 14,045 and AIRR 5,373 records) with broad Feldman/semialgebraic projective categoricity/betweenness aliases, and recent primary/topic searches, found no exact result. Literal primary Problem P7 (all-dimensional polytopes), P5 (open affine ellipsoid), and the P8 cylinder/slab pair were directly checked. The new result covers all semialgebraic convex sets and any elementarily equivalent full-dimensional convex set in the respective languages, not arbitrary non-semialgebraic pairs. The source's stronger original affine theorem for arbitrary compact bodies remains credited. These are independent internal mathematical and scoped priority checks, not external peer review or machine-checked formalization.
