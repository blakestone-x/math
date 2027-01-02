# A single betweenness sentence characterizes ellipsoids: Feldman’s Conjecture 9.17

## 1. Source and theorem

David Victor Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v1 (27 July 2026), https://arxiv.org/html/2607.25064v1, distinguishes elementary equivalence in an affine barycentric language from elementary equivalence in the pure projective betweenness language. The latter has just one ternary relation \(B(a,x,b)\) meaning \(x\in[a,b]\). His general projective categoricity assertion is Conjecture 1.2, and the particular case of the unit ball is explicitly Conjecture 9.17:
\[
 K\equiv_{\mathcal L_{\rm B}}\overline{B}^{\,n}
 \quad\Longleftrightarrow\quad
 \partial K\text{ is a quadric}
 \qquad(n\ge2)
 \tag{1}
\]
for every compact full-dimensional convex body \(K\subset\mathbb R^n\).

We prove the full Conjecture 9.17, in fact by a single first-order sentence for each dimension (and one common sentence if ambient dimension is merely assumed to be at least two).

**Theorem.** Let \(n\ge2\) and let \(K\subset\mathbb R^n\) be a compact convex body with nonempty interior. There is a parameter-free sentence \(\Theta\) in the language consisting solely of \(B\), independent of n, such that
\[
 K\models\Theta
 \quad\Longleftrightarrow\quad K\text{ is an affine image of the closed Euclidean unit ball}.
 \tag{2}
\]
Consequently (1) holds. The result does not assume smoothness, strict convexity, semialgebraicity or a compact projective automorphism group.

The key geometric observation addresses the specific obstruction identified in Feldman §9, where the three Pascal intersections of a cyclically ordered convex hexagon inscribed in a circle lie outside the disk. One need not use the cyclic ordering: the classical Pascal theorem applies to any ordering of six distinct points on a conic. There is a single permutation of any six cyclically ordered strictly convex boundary points that makes all three opposite-side pairs cross **inside** the convex body. Thus the full Pascal converse is available within the betweenness structure itself. No cross-ratio thresholds, exterior points or limiting boundary constructions are needed for this particular conjecture.

We credit the classical direct and converse Pascal theorem. The novelty is the order-selection mechanism that makes all the needed incidences internal and yields the first-order separation requested in Conjecture 9.17. We make no claim here about the full projective categoricity Conjecture 1.2 for arbitrary pairs of non-ellipsoidal convex bodies.

## 2. Parameter-free planar definitions

Let \(C\) be a compact convex planar body with nonempty interior. In its betweenness structure define
\[
 \begin{split}
 \operatorname{SBet}(a,x,b)&:\Longleftrightarrow
       B(a,x,b)\ \wedge\ x\ne a\ \wedge\ x\ne b,\\
 \operatorname{Ext}(x)&:\Longleftrightarrow
       \neg\exists a\,\exists b\ \operatorname{SBet}(a,x,b).
 \end{split}
\]
The latter is exactly the geometric extreme-point condition. Define collinearity by the disjunction that one of the three points is between the other two, allowing repetitions; for three pairwise distinct points, this is exactly the ordinary collinearity relation:
\[
 \operatorname{Coll}(a,b,c)\Longleftrightarrow
 B(a,b,c)\vee B(b,a,c)\vee B(a,c,b).
\]
The following also is a first-order formula:
\[
 \operatorname{Int}_2(x)\Longleftrightarrow
 \exists a,b,c,z\,
 \bigl(\neg\operatorname{Coll}(a,b,c)\wedge
 \operatorname{SBet}(b,z,c)\wedge\operatorname{SBet}(a,x,z)\bigr).
 \tag{3}
\]
It expresses membership in the interior of a nondegenerate triangle contained in C. Every such point belongs to the Euclidean interior of C; conversely every interior point of C lies in a sufficiently small nondegenerate triangle in C and satisfies the formula. Indeed strict membership in the two nested segments is precisely membership with all three barycentric coordinates positive.

The sentence
\[
 \Sigma_{\rm str}:\quad
 \forall x\,[\operatorname{Ext}(x)\vee\operatorname{Int}_2(x)]
 \tag{4}
\]
therefore holds exactly when every boundary point of C is extreme, or equivalently C is strictly convex. To see the equivalence, if a boundary point is in an open segment joining two points of C, then any supporting line at that point contains the whole segment, so it is a boundary segment. Conversely a boundary segment contains nonextreme points. Interior points are always nonextreme and satisfy (3).

For planar compact convex bodies, define the following universally quantified sentence, whose displayed condition is its antecedent:
\[
 \Sigma_{\rm P}:\quad
 \begin{array}{l}
 \forall a,b,c,d,e,f,x,y,z:\quad
 [\,a,b,c,d,e,f\text{ are pairwise distinct extreme points},\\
 \quad \operatorname{SBet}(a,x,b)\wedge\operatorname{SBet}(d,x,e),\\
 \quad \operatorname{SBet}(b,y,c)\wedge\operatorname{SBet}(e,y,f),\\
 \quad \operatorname{SBet}(c,z,d)\wedge\operatorname{SBet}(f,z,a)\,]\\
 \hfill\Longrightarrow \operatorname{Coll}(x,y,z).
 \end{array}
 \tag{5}
\]
All phrases in square brackets are finite conjunctions of the displayed first-order formulas. If desired, pairwise distinctness of x,y,z can also be included in the antecedent without changing the argument. We do not assert that every ordering permits witnesses; the sentence asserts collinearity whenever all three opposite-side chord intersections lie in the relative interiors of the paired chords.

Every closed ellipse satisfies (4) and (5). Strict convexity gives (4). For (5), any six pairwise distinct extreme points of an ellipse lie on its nondegenerate conic, so by Pascal's theorem the three intersections \(ab\cap de\), \(bc\cap ef\), \(cd\cap fa\), whenever realized by such internal witnesses, are collinear. There are no hidden exterior witnesses.

## 3. One crossing order makes the converse internal

We prove that a compact planar convex body C satisfying both sentences is an ellipse. By (4), all its boundary points are extreme and its boundary has no segment. Any six distinct boundary points \(v_0,v_1,\ldots,v_5\) can be numbered in cyclic order along the boundary. The line segments joining four distinct boundary points of a strictly convex planar body cross in their relative interiors exactly when their two pairs alternate in cyclic order: indeed the four points form a convex quadrilateral with no three collinear, and its diagonals cross. There are no three distinct collinear boundary points in a strictly convex body.

Use the order
\[
 (a,b,c,d,e,f)=(v_0,v_2,v_4,v_1,v_5,v_3).
 \tag{6}
\]
All three opposite-side pairs now alternate:
\[
 \begin{array}{c|c|c}
 \text{opposite sides}&\text{cyclic order of the four indices}&
       \text{crossing}\\ \hline
 ab=02,\quad de=15 & 0<1<2<5 & \text{yes}\\
 bc=24,\quad ef=53 & 2<3<4<5 & \text{yes}\\
 cd=41,\quad fa=30 & 0<1<3<4 & \text{yes}.
 \end{array}
\]
Let x,y,z be their respective intersection points. Each belongs to the relative interiors of both its chords, hence to C. In fact strict convexity puts them in the interior of C. They are pairwise distinct: equality of x and y would force the intersection to be b, as lines ab and bc meet only at b; equality of y and z similarly forces c, and equality of z and x forces the common vertex d of lines cd and de (or another adjacent-vertex contradiction). All these vertices lie on the boundary, not in the interior of the paired chords. Thus the classical Pascal converse applies nondegenerately.

Sentence (5) now gives that the three intersections are collinear. The converse of Pascal's theorem (often called the Braikenridge–Maclaurin theorem) states that six distinct points in the projective plane, no three collinear, whose three opposite-side intersections are collinear lie on a single conic. Hence the arbitrary six-point set \(v_0,\ldots,v_5\) lies on one conic.

For completeness, the precise converse can also be proved quickly without a separate citation. In homogeneous coordinates, let \(L_{ab},L_{bc},L_{cd},L_{de},L_{ef},L_{fa}\) be nonzero linear forms defining the six side lines. The two cubic forms
\[
 U=L_{ab}L_{cd}L_{ef},\qquad V=L_{bc}L_{de}L_{fa}
\]
vanish at all six vertices and at the three opposite-side intersections. The line through the three distinct opposite-side intersections is not a side line, since each intersection lies in the interior of chords and adjacent opposite intersections do not lie on the same side. Each cubic restricted to that projective line has three distinct roots, so those restrictions are proportional (both are nonzero binary cubic forms). For a suitable nonzero real scalar \(\lambda\), \(U-\lambda V\) vanishes identically on the line and is divisible by its linear defining form. Its quadratic quotient vanishes at each of the six vertices, none of which lies on the line: a vertex on the line would force the line through an adjacent opposite-side intersection to be a side line. The quotient is not zero because the side-line factors of U and V are distinct. No three vertices are collinear, so the resulting conic is nondegenerate (a singular real quadratic conic is either a pair of lines, whose union could contain at most four such points, or has at most one real point in the non-split case). This proves exactly the converse used here.

Choose five distinct boundary points of C. They lie on a unique nondegenerate conic, because no three are collinear; this is the standard five-point uniqueness for projective conics, or follows from Bézout for two distinct nonsingular conics. For any other boundary point, the preceding six-point argument places it on that same conic. Thus the entire boundary lies on a nondegenerate real conic.

We include an elementary argument that this conic is an ellipse and bounds C. Translate an interior point to the origin. A nonzero quadratic polynomial vanishes on the boundary; its constant term cannot be zero, since a line through the origin meets the boundary at two distinct nonzero points on opposite rays, and the additional root at zero would make the polynomial vanish identically on every such line and hence identically on the plane. Normalize the constant term to \(-1\), so the polynomial is \(Q(x)+L(x)-1\), with Q homogeneous quadratic and L homogeneous linear. On every line \(\mathbb R u\) through the origin the two boundary points give one positive and one negative root of \(Q(u)t^2+L(u)t-1\). The quadratic coefficient is positive (the product of the two roots is negative). Thus Q is positive definite. The quadratic sublevel \(\{Q(x)+L(x)\le1\}\) is an ellipse, and on each ray from the origin its unique positive boundary root equals that of C. Since both compact convex sets contain the origin in their interiors, equality of their radial functions proves equality of the sets. We have proved the planar statement using only the two parameter-free sentences \(\Sigma_{\rm str}\wedge\Sigma_{\rm P}\).

## 4. Relativization to every dimension and the global quadratic form

Planar sections are definable in the pure betweenness language, uniformly in the ambient dimension. This is Feldman's Proposition 4.8, directly recorded as a relativization scheme. One can verify the necessary special case here explicitly.

For three noncollinear points \(p,q,r\in K\), their triangle \(T=\operatorname{conv}\{p,q,r\}\) is defined by
\[
 x\in T \Longleftrightarrow
 \exists y\,[B(q,y,r)\wedge B(p,x,y)].
\]
Their affine plane inside K is then defined by the formula
\[
 \operatorname{Plane}_{pqr}(x)\Longleftrightarrow
 \exists y,z\,[\,y,z\in T,\ y\ne z,\ \operatorname{Coll}(x,y,z)\,].
 \tag{7}
\]
Every line through two points of T lies in that plane. Conversely, any x in the plane can be joined by a line to an interior point of the nondegenerate triangle T, and the line contains two distinct points of T by relative interior. Thus (7) defines exactly \(K\cap\operatorname{aff}\{p,q,r\}\). All its quantified variables lie in K because T is contained in K.

Let \(\Sigma=\Sigma_{\rm str}\wedge\Sigma_{\rm P}\). In \(\Sigma\), restrict every existential quantifier to the domain (7), and restrict every universal quantifier by implication from (7). Denote the resulting formula in parameters p,q,r by \(\Sigma^{pqr}\). The single sentence
\[
 \Theta:\quad \forall p\,\forall q\,\forall r\,
 \bigl(\neg\operatorname{Coll}(p,q,r)\Longrightarrow\Sigma^{pqr}\bigr)
 \tag{8}
\]
is independent of the dimension. It holds precisely when every nondegenerate planar section of K is an ellipse. The forward implication uses the planar theorem; the reverse follows because its planar sentence holds on every ellipse. In particular every Euclidean ellipsoid satisfies (8), since each nondegenerate affine planar section of an ellipsoid is an ellipse.

We now show that a compact convex body with nonempty interior in \(\mathbb R^n\), \(n\ge2\), satisfying (8) is itself an ellipsoid. Place its interior point at the origin. Every two-dimensional linear subspace P meets the interior and has a nondegenerate planar section K∩P, hence an ellipse. Write \(\rho(u)>0\) for the radial extent of K in the direction of a unit vector u. Set
\[
 q(u)=\frac{1}{\rho(u)\rho(-u)},\qquad
 \ell(u)=\frac1{\rho(u)}-\frac1{\rho(-u)}
\]
on the unit sphere, and extend them to all vectors by degree-two and degree-one homogeneity respectively, with value zero at the origin. More explicitly, \(q(tu)=t^2 q(u)\) and \(\ell(tu)=t\ell(u)\) for real t, which is consistent because q is even and \(\ell\) is odd. Radial functions of a compact convex body containing 0 in its interior are positive and continuous, so these are continuous functions.

For each plane P through 0, the ellipse K∩P has a quadratic defining polynomial \(Q_P(x)+L_P(x)-1\), with \(Q_P\) positive definite and \(L_P\) linear; normalization is possible because the origin is interior. Its positive and negative line roots have product \(-1/Q_P(u)\) and sum \(-L_P(u)/Q_P(u)\), so the preceding definitions give exactly \(q|_P=Q_P\) and \(\ell|_P=L_P\). In particular \(\ell\) is additive on every pair of vectors (the pair lies in some plane P, including linearly dependent pairs), so it is a global linear form. Likewise q satisfies the parallelogram identity for every pair of vectors and is homogeneous of degree two. For clarity, define the polarization
\[
 b(x,y)=\frac14\bigl(q(x+y)-q(x-y)\bigr).
\]
The parallelogram identity implies \(b(x+z,y)+b(x-z,y)=2b(x,y)\), by adding/subtracting the relevant q parallelogram identities. Together with oddness in x this implies Jensen additivity, and continuity gives linearity in x. Symmetry gives linearity in y. Thus \(q(x)=b(x,x)\) is a quadratic form, and it is positive definite because \(q(u)>0\) for every unit u.

The expression \(q(x)+\ell(x)-1\) vanishes at every boundary point, by the line root formulas. Its sublevel \(\{q(x)+\ell(x)\le1\}\) is an ellipsoid, and the same positive radial root in every direction shows that it equals K. This proves (2) in every dimension, without any regularity assumption.

Finally if \(K\equiv_{\mathcal L_{\rm B}}\overline B^n\), the ball satisfies (8), so K satisfies it and is an ellipsoid. Conversely every ellipsoid is an affine image of the ball, hence their betweenness structures are isomorphic and in particular elementarily equivalent. This is precisely Feldman Conjecture 9.17.

## 5. Scope and direct-source check

Feldman's arXiv:2607.25064v1, §9.1 opening discussion (HTML lines 514–516) explicitly notes the external Pascal-intersection obstruction for a cyclically ordered convex hexagon; Conjecture 9.17 (lines 723–728) explicitly leaves the positive ellipsoid characterization in the pure betweenness language open. The all-dimensional planar-section relativization is Proposition 4.8 in that source, and (7)–(8) also give a direct elementary construction in the present case. The present proof uses classical Pascal/converse and the crossing reorder, not the source's interior von Staudt calculus or the compact-gauge reconstruction. It therefore settles exactly its Conjecture 9.17, not Conjecture 1.2 for all arbitrary pairs. The complete own repository tree at main 5b27be21 was independently searched with broad Feldman/Pascal/projective/betweenness geometry aliases, finding only unrelated graph betweenness branching and no matching geometry manuscript. Current priority and cold audits pending. No Lean verification claim.
## Final verification and priority receipts (January 2, 2027)

All four independent cold mathematical audits (director, comb, discovery, prior) reconstructed the complete 16,384-byte proof without a gap. The crossing permutation 02/15, 24/53, 41/30, strict interior intersections and distinctness, elementary cubic Pascal converse and side/vertex nondegeneracy, first-order extreme and triangle-interior conditions, parameter-free plane definability and relativization, the five-point conic uniqueness, and the global radial/polarization ellipsoid reconstruction were all independently checked. The live 10:51 UTC topic-wide WRS (14,045 records) and AIRR (5,373 records) raw search, and current direct primary and topic searches for Feldman/projective categoricity/betweenness/Pascal/conic aliases, found no exact later result. The literal primary Conjecture 9.17 and its external-intersection obstacle were directly read. Only Conjecture 9.17 is resolved, not arbitrary projective categoricity Conjecture 1.2. These are independent internal mathematical and scoped priority checks, not external peer review or a machine-checked formalization.
