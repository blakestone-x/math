# A four-dimensional universal affine host for all convex hexagons

Blake Stone — 1 January 2027

## Abstract

Klee's 1960 Problem K22 explicitly asks whether the least possible dimension of a fixed bounded convex polyhedron admitting similar or affinely equivalent proper sections of all target polytopes of a prescribed facet count can be determined. In the affine case it singles out the unknown quantity \(A_f(2,5)\), namely the least host dimension for all planar convex hexagons. We prove
\[
 \boxed{A_f(2,5)=\xi^{a,f}(2,5)=4,}
\]
where the second function allows an arbitrary compact convex host rather than necessarily a polytope. A specific optimal host is the polar of a four-dimensional iterated pyramid over a square, translated so that the six vertices have centroid zero. The geometric ingredient is a strict covering lemma for every convex hexagon: its interior is covered by six open triangles, each spanned by one boundary edge and the intersection of the two diagonals of the complementary four-vertex quadrilateral. This covering produces the positive weights satisfying both the fixed signed circuit equation and the centroid equation needed for an exact affine section of the single host. The proof allows arbitrary convex hexagons, including parallel sides and all non-generic intersections permitted by six extreme vertices.

## 1. Source and exact problem

Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, Problem K22, printed p. 56 ([primary reproduced PDF, page 60](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=60)), defines \(A_f(n,r)\) to be the smallest possible dimension of a fixed bounded convex polyhedron \(P\) such that every \(n\)-dimensional convex polyhedron having \(r+1\) maximal faces is affinely equivalent to a proper section of \(P\). A proper section is the intersection with a flat meeting the relative interior of the host. The corresponding similarity version is \(S_f(n,r)\). Klee explicitly identifies \(A_f(2,5)\) as unknown. The typographical value in the problem text is corrected in Grünbaum's comments on printed p. 57 ([PDF page 61](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=61)): the known bounds were four and five.

The broader primary source is V. Klee, *Polyhedral sections of convex bodies*, Acta Math. 103 (1960), 243–267, [DOI 10.1007/BF02546358](https://doi.org/10.1007/BF02546358). The dimension lower bound recorded in K22, coming from that paper, is
\[
 A_f(n,r)\geq \xi^{a,f}(n,r)
              \geq \left\lceil\frac{n(r+1)}{n+1}\right\rceil.
                                                            \tag{1}
\]
Here \(\xi^{a,f}\) is Klee's version allowing a bounded convex body, not necessarily polyhedral. Thus \(A_f(2,5)\geq\xi^{a,f}(2,5)\geq4\). We give the matching single four-dimensional polyhedral host. Klee's general affine slack-section antecedent (Chandler Davis, 1953), Naumann's regular-host theory (1956), and Lindenstrauss's notes on the universality problem (1966) are credited; no first general affine-section representation theorem is claimed.

Our earlier [facet-count similarity theorem](https://github.com/blakestone-x/math/blob/a97d87454c01e2cf3846bce7bac8974a63234550/Geometry/KleeNaumannShephard-UniversalPolytopeSections-ExactSimplexDimension-AllFacetRegularHost-20270101/paper.md) addresses the exact \(S_f\) dimensions, and our separate \(n+2\)-vertex companion addresses the vertex-count universality question. Neither yields the optimal four-dimensional affine host for all planar hexagons: the general cone assembly for six facet slacks gives dimension five in this divisibility case. The present argument is a distinct construction using both the circuit cancellation and a fixed inhomogeneous centroid section. It closes the expressly stated \(A_f(2,5)\) question without asserting all affine host dimensions at other facet counts. It also answers Klee's expressly accompanying question whether \(A_f(2,5)=\xi^{a,f}(2,5)\): the answer is yes by the same lower bound and the polyhedral upper construction.

A **convex hexagon** here has six vertices that are extreme points of a full-dimensional compact convex polygon. In particular its consecutive sides are genuine facets, and no three of its vertices are collinear. Nonconsecutive sides may be parallel and any concurrence of longer diagonals is allowed.

## 2. A strict six-triangle covering lemma

**Lemma 1.** Let \(v_1,\ldots,v_6\) be the vertices of a convex hexagon in counterclockwise cyclic order; indices are understood modulo six. Define
\[
 d_j=[v_j,v_{j+2}],\qquad
 r_i=d_{i+2}\cap d_{i+3},\qquad
 T_i=\operatorname{conv}\{v_i,v_{i+1},r_i\}.
\]
The intersection defining \(r_i\) is a single point in the relative interior of both segments, namely the crossing of the diagonals of the quadrilateral made of the four vertices other than \(v_i,v_{i+1}\). Then
\[
 \operatorname{int}\operatorname{conv}\{v_1,\ldots,v_6\}
       \subseteq\bigcup_{i=1}^6\operatorname{int}T_i .
                                                            \tag{2}
\]
Here every triangle interior is an ordinary planar interior, not a relative interior of an edge.

We prove this in two parts.

### 2.1 The alternating-triangle intersection and the outer ears

Let \(K\) be the hexagon and put
\[
 H=\operatorname{conv}\{v_1,v_3,v_5\}
       \cap\operatorname{conv}\{v_2,v_4,v_6\}.
\]
These two triangles intersect with nonempty interior. Indeed the six consecutive short diagonals \(d_j\) alternate between sides of the two triangles, and \(d_j,d_{j+1}\) have interleaved endpoints on the strictly convex polygon boundary, hence cross in their relative interiors. Each crossing belongs to both triangles. Crossings on the same side are distinct: adjacent sides of an alternating triangle share a vertex, so a crossing in the relative interior of the side cannot simultaneously be the crossing with both adjacent sides at that vertex. In particular at least three crossings are noncollinear (two on one side and a third on a distinct side, not on the first side). This proves nonempty interior. More explicitly, the two crossings on \(d_j\) are \(d_{j-1}\cap d_j\) and \(d_j\cap d_{j+1}\); they are distinct because \(d_{j-1}\) and \(d_{j+1}\) meet only at their common endpoint \(v_{j+1}\), which is not on \(d_j\). A crossing on \(d_{j+1}\) other than \(d_j\cap d_{j+1}\) cannot lie on the line of \(d_j\).

The intersection \(H\) is cut out within \(K\) by the six halfplanes bounded by the lines of \(d_j\) on the side away from the skipped vertex \(v_{j+1}\). This follows simply from the three halfplane descriptions of the two alternating triangles; the counterclockwise chord direction from \(v_j\) to \(v_{j+2}\) places the skipped vertex on its right and the other triangle vertex of the same parity on its left. Thus each point of \(K\setminus\operatorname{int}H\) belongs to some closed ear
\[
 E_j=\operatorname{conv}\{v_j,v_{j+1},v_{j+2}\}.
\]
Indeed the portion of a convex hexagon on the skipped-vertex closed side of that short diagonal is precisely the indicated ear.

We claim that for every \(j\),
\[
 E_j\cap\operatorname{int}K
        \subseteq \operatorname{int}T_j\cup\operatorname{int}T_{j+1}.
                                                            \tag{3}
\]
Both \(r_j=d_{j+2}\cap d_{j+3}\) and \(r_{j+1}=d_{j+3}\cap d_{j+4}\) lie in \(H\), and strictly on the non-ear side of the line of \(d_j\). To verify strictness, \(d_{j+2}\) meets the line of \(d_j\) only at their shared endpoint \(v_{j+2}\); \(r_j\) lies strictly inside \(d_{j+2}\). Likewise \(d_{j+4}\) meets that line only at their shared endpoint \(v_j\), and \(r_{j+1}\) lies strictly inside \(d_{j+4}\).

At \(v_{j+1}\), the rays toward the other vertices, in their strict angular order within the vertex's interior angle, are those toward
\[
 v_{j+2},\ v_{j+3},\ v_{j+4},\ v_{j+5},\ v_j.
\]
This is a direct consequence of strict convexity of the polygon (every triple of its vertices in cyclic order has the same positive orientation). Because \(r_j\) lies in the relative interiors of the segments \(v_{j+2}v_{j+4}\) and \(v_{j+3}v_{j+5}\), its ray from \(v_{j+1}\) lies strictly between the rays to \(v_{j+3}\) and \(v_{j+4}\). Because \(r_{j+1}\) lies in the relative interiors of \(v_{j+3}v_{j+5}\) and \(v_{j+4}v_j\), its ray lies strictly between those to \(v_{j+4}\) and \(v_{j+5}\). In particular the two rays are distinct and have the strict order just described.

Let \(p_j\) and \(p_{j+1}\) be the points at which the segments \(v_{j+1}r_j\) and \(v_{j+1}r_{j+1}\) cross \(d_j\). Both crossings lie in the relative interior of \(d_j\): the segment joins a vertex of the ear to an interior point of the polygon on the other side of its diagonal, so it leaves the ear across that diagonal and not through either endpoint (an endpoint would be collinear with the common vertex and the interior point along a boundary edge). The angular order above means that the order along \(d_j\) from \(v_j\) toward \(v_{j+2}\) is strictly
\[
 v_j,\quad p_{j+1},\quad p_j,\quad v_{j+2}.
\]
The triangle \(T_j\) intersects the ear in \(\operatorname{conv}\{v_j,v_{j+1},p_j\}\), while \(T_{j+1}\) intersects it in \(\operatorname{conv}\{p_{j+1},v_{j+1},v_{j+2}\}\). The two base intervals \([v_j,p_j]\) and \([p_{j+1},v_{j+2}]\) overlap strictly. Every ear point that is not on either of its two outer boundary sides or an outer vertex therefore lies strictly inside at least one of the full triangles \(T_j,T_{j+1}\). This last statement also includes points of the ear's diagonal \(d_j\) lying in \(\operatorname{int}K\): the relative-interior part of either base interval except its endpoints lies in the interior of the corresponding full triangle because its apex is strictly on the other side of \(d_j\). A point equal to \(p_j\) or \(p_{j+1}\) is strictly inside the other triangle by the strict overlap. For an interior ear point on a ray from the common vertex, the same overlap gives a direction strictly within at least one triangle, and it is inside the triangle before reaching the base or at a permissible base point. This proves (3) and covers all of \(K\setminus\operatorname{int}H\) that lies in \(\operatorname{int}K\), including every inner-boundary point of \(H\).

### 2.2 The inner intersection

Let \(x\in\operatorname{int}H\) and translate \(x\) to zero. Choose lifts of the cyclic argument angles of the vertex rays,
\[
 \theta_1<\theta_2<\cdots<\theta_6<\theta_1+2\pi,\qquad
 \theta_{i+6}=\theta_i+2\pi.
\]
They are well-defined and strictly ordered because the origin lies in the interior of a convex polygon and each ray intersects its boundary exactly once. Since the origin lies strictly on the inner (left) side of every oriented short diagonal \(v_jv_{j+2}\), one has
\[
 0<\theta_{j+2}-\theta_j<\pi.                            \tag{4}
\]
For example, that halfplane condition says \(\det(v_j,v_{j+2})>0\); the cyclicly ordered positive angle difference is smaller than \(2\pi\), so it must be smaller than \(\pi\).

Let \(\phi_i\) be the argument of \(r_i\) lifted so that
\[
 \theta_{i+3}<\phi_i<\theta_{i+4},\qquad
 \phi_{i+6}=\phi_i+2\pi .                                \tag{5}
\]
This is justified by the strict segment interiors: \(r_i\) lies in the relative interior of \(v_{i+2}v_{i+4}\), whose angular aperture is less than \(\pi\) by (4), and also in the relative interior of \(v_{i+3}v_{i+5}\), whose aperture is likewise less than \(\pi\). The intersection of the two open angular intervals is precisely the open interval in (5). In particular every \(r_i\ne0\) (also immediate because \(r_i\) lies on two supporting lines of \(H\) while zero is interior), and the \(\phi_i\) are strictly increasing with \(i\) on the lifted sequence.

The triangle \(T_i\) contains zero in its interior exactly when the opposite ray to \(r_i\) lies strictly between the rays to \(v_i,v_{i+1}\). Indeed the aperture between those two rays is less than \(\pi\), and a ray in their strict positive cone gives a representation \(-r_i=s v_i+t v_{i+1}\) for strictly positive scalars \(s,t\). Then \((r_i+s v_i+t v_{i+1})/(1+s+t)=0\) is a strictly positive barycentric representation. The converse is equally immediate. The triangle is nondegenerate, since its apex lies strictly inside the hexagon and hence off the supporting line of its base edge.

The relevant lift of the opposite argument is \(\psi_i=\phi_i-\pi\). It lies between \(\theta_{i-1}\) and \(\theta_{i+2}\): from (4), \(\theta_{i-1}+ \pi<\theta_{i+3}\) (use the complementary two-step gap from \(i+3\) to \(i+5\)), and \(\theta_{i+4}-\pi<\theta_{i+2}\); combine with (5). Hence no other \(2\pi\)-shift can be needed to test the open interval \((\theta_i,\theta_{i+1})\).

Suppose, contrary to the lemma, that no \(\theta_i<\psi_i<\theta_{i+1}\) occurs. Each \(i\) then has exactly one of the two signs
\[
 -:\ \psi_i\leq\theta_i,\qquad
 +:\ \psi_i\geq\theta_{i+1}.
\]
A plus at \(i\) followed by a minus at \(i+1\) is impossible, since \(\psi_i<\psi_{i+1}\) by (5), whereas these two signs would give \(\psi_i\geq\theta_{i+1}\geq\psi_{i+1}\). This is also true across the cyclic seam by the chosen lifts. Thus all six signs must be the same.

If all are plus, (5) gives
\[
 \theta_{i+4}>\phi_i=\psi_i+\pi\geq\theta_{i+1}+\pi
 \quad\text{for every }i.
\]
But the six three-step gaps \(\theta_{i+4}-\theta_{i+1}\) sum to \(3\cdot2\pi=6\pi\), a contradiction to each being strictly larger than \(\pi\). If all are minus, (5) instead gives
\[
 \theta_{i+3}<\phi_i=\psi_i+\pi\leq\theta_i+\pi
 \quad\text{for every }i,
\]
contradicting that the six gaps \(\theta_{i+3}-\theta_i\) likewise sum to \(6\pi\). Therefore at least one strict interval hit occurs, giving \(0\in\operatorname{int}T_i\). Both alternatives rely on strict inequalities from (5), so cases where a tested ray is exactly aligned with a vertex ray cause no exception.

This proves (2), combining the inner case with (3). The argument used only strictly extreme cyclic vertices and intersections of diagonals with interleaved endpoints; parallel sides, concurrence of other diagonals, or other nongeneric features do not affect it.

## 3. A fixed four-dimensional polyhedral host

Let \(W\subset\mathbb R^4\) be the iterated pyramid over a square, for example before centering
\[
 W_0=\operatorname{conv}\{(1,1,0,0),(-1,1,0,0),
             (-1,-1,0,0),(1,-1,0,0),
             (0,0,1,0),(0,0,0,1)\}.
\]
Translate the mean of these six vertices to zero, and denote the resulting vertices by \(w_1,\ldots,w_6\), in the order shown. This is full-dimensional and all six points are extreme. For example the last two vertices are the successive pyramid apices, and the first four are the square vertices in the base face. Its vertex centroid is interior because it is a positive convex combination of all extreme vertices of a full-dimensional polytope.

As vectors in \(\mathbb R^4\), they satisfy \(\sum_j w_j=0\) and
\[
 w_1-w_2+w_3-w_4=0,\qquad s=(1,-1,1,-1,0,0).
\]
They span \(\mathbb R^4\) linearly, since their affine span is full. Thus these are exactly the two independent linear relations among them: the matrix with rows \(w_j^T\) has rank four, and its image consists of the vectors \(z\in\mathbb R^6\) satisfying
\[
 \sum_j z_j=0,\qquad \sum_j s_j z_j=0.                    \tag{6}
\]
In particular the augmented vertex matrix has rank five and its unique affine dependence is the indicated 2+2 circuit. These elementary properties persist under the centroid translation.

Choose the fixed bounded convex host
\[
 P_*=W^\circ=\{y\in\mathbb R^4:w_j\cdot y\leq1
                    \text{ for all }j\}.                \tag{7}
\]
It is a full-dimensional compact convex polytope because \(W\) is full-dimensional and has zero in its interior. It has six maximal facets, one for each distinct extreme vertex of \(W\), although exact nonredundancy of the host inequalities is not needed for the following section argument.

Let \(K\) be any target convex hexagon. Translate it to have zero in its interior, and write its polar vertices as \(v_1,\ldots,v_6\) in cyclic order. The polar is again a full-dimensional convex hexagon: the six genuine facets of \(K\) correspond to its six polar extreme vertices. Then
\[
 K=\{x\in\mathbb R^2:v_j\cdot x\leq1\text{ for all }j\}.
\]
Apply Lemma 1 to the origin in this polar hexagon. For some adjacent pair of its vertices \(v_i,v_{i+1}\), the origin is strictly inside the triangle formed with \(r_i\), the intersection of the diagonals of the other four polar vertices. Relabel the other four cyclically as \(V_1,V_2,V_3,V_4\), and the adjacent pair as \(V_5,V_6\), in the fixed host order so that the Radon signs on the diagonals are exactly \(s=(1,-1,1,-1,0,0)\). Strict interior intersection of the quadrilateral diagonals gives
\[
 r_i=\alpha V_1+(1-\alpha)V_3
      =\beta V_2+(1-\beta)V_4,\qquad 0<\alpha,\beta<1 .
\]
Strict interior membership of the origin in the triangle gives
\[
 0=t r_i+t_5 V_5+t_6 V_6,\qquad
 t,t_5,t_6>0,\qquad t+t_5+t_6=1 .
\]
Define positive numbers
\[
 \lambda_1=3t\alpha,\quad
 \lambda_3=3t(1-\alpha),\quad
 \lambda_2=3t\beta,\quad
 \lambda_4=3t(1-\beta),\quad
 \lambda_5=6t_5,\quad
 \lambda_6=6t_6.
\]
They satisfy the four exact balancing identities
\[
 \sum_j\lambda_j=6,\quad \sum_j\lambda_j V_j=0,\quad
 \sum_j s_j\lambda_j=0,\quad
 \sum_j s_j\lambda_j V_j=0.                              \tag{8}
\]
The first two follow by averaging the two representations of \(r_i\), and the last two by their equality.

For \(x\in\mathbb R^2\) set
\[
 R_j(x)=1-\lambda_j+\lambda_j V_j\cdot x.
\]
Both exact linear constraints in (6) hold for \(R(x)\), by (8) and \(\sum_js_j=0\). Since the row matrix in (6) is a linear isomorphism between \(\mathbb R^4\) and its four-dimensional image, there is a unique vector \(y(x)\in\mathbb R^4\) satisfying
\[
 w_j\cdot y(x)=R_j(x)\qquad(j=1,\ldots,6).
\]
It depends affinely on \(x\); write \(y(x)=A x+c\). This affine map is injective because equality \(y(x)=y(x')\) would imply \(V_j\cdot(x-x')=0\) for all \(j\), each \(\lambda_j>0\), and the polar vertices span \(\mathbb R^2\).

For each of the six host inequalities in (7) one has exactly
\[
 1-w_j\cdot y(x)=\lambda_j(1-V_j\cdot x).
\]
Since every \(\lambda_j\) is strictly positive, it follows that
\[
 x\in K\quad\Longleftrightarrow\quad y(x)\in P_* .
\]
The affine flat \(y(\mathbb R^2)\) thus intersects the fixed host in exactly \(y(K)\), an affine copy of the target. The section is proper: \(x=0\) yields \(1-w_j\cdot y(0)=\lambda_j>0\) for every \(j\), so \(y(0)\in\operatorname{int}P_*\). As the same fixed four-dimensional host serves every target (the relabeling is only the assignment of its six inequalities), this proves the required upper bound.

**Theorem 2.** The smallest possible dimension of a fixed bounded convex polyhedron, or more generally a compact convex body, admitting every planar convex hexagon up to affine equivalence as a proper section is four.

The constructed polyhedral host (7) gives the upper bound also when nonpolyhedral convex hosts are allowed. Klee's lower bound (1) applies to that larger class and gives four. Consequently
\[
 \boxed{A_f(2,5)=\xi^{a,f}(2,5)=4.}
\]
The same host works for all target hexagons without any metric restriction. This theorem solves both explicitly named affine host questions with six maximal faces, and is independent of the full similarity-dimension theorem for arbitrary facet counts.

## 4. Scope, references, and verification

This proof is analytic and exact throughout. In particular the six-triangle covering uses all possible boundary cases by its strict ear overlap and lifted cyclic angle argument, and the final embedding is affine and proper by its six positive multipliers, not by a limiting or approximate realization. We make no assertion that every lower-dimensional affine universality bound in K22 is sharp, and no claim about the six-facet similarity question beyond the separately established facet-count theorem.

- V. Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, K22, printed p. 56, [primary PDF page 60](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=60); Grünbaum's comments and typographical correction on the next page.
- V. Klee, *Polyhedral sections of convex bodies*, Acta Math. 103 (1960), 243–267, [DOI 10.1007/BF02546358](https://doi.org/10.1007/BF02546358).
- C. Davis, *Remarks on a previous paper*, Michigan Math. J. 2 (1953), 23–25, the affine section construction credited by Klee.
- H. Naumann, *Beliebige konvexe Polytope als Schnitte und Projektionen höherdimensionaler Würfel, Simplizes und Maßpolytope*, Math. Z. 65 (1956), 91–103, [DOI 10.1007/BF01473872](https://doi.org/10.1007/BF01473872).
- J. Lindenstrauss, *Notes on Klee's paper: “Polyhedral sections of convex bodies”*, Israel J. Math. 4 (1966), 235–242, [DOI 10.1007/BF02771638](https://doi.org/10.1007/BF02771638).
- Blake Stone, [*Universal similar sections of polytopes: the exact Klee dimension for every facet count*](https://github.com/blakestone-x/math/blob/a97d87454c01e2cf3846bce7bac8974a63234550/Geometry/KleeNaumannShephard-UniversalPolytopeSections-ExactSimplexDimension-AllFacetRegularHost-20270101/paper.md), 1 January 2027. Earlier facet-count similarity theorem; the present affine hexagon argument is distinct.

Exploratory numerical tests of approximately 19,500 random noncyclic convex hexagons and hundreds of interior points per hexagon supplied a diagnostic before Lemma 1 was proved. The proof does not use those tests as premises. Independent skeptical mathematical reviews reconstructed the complete strict covering lemma, including the ear-diagonal boundary and cyclic angular equality cases, and the fixed rank-four polar host with all positive multipliers and proper affine section. Independent numerical checks also tested additional convex hexagons, as diagnostics only. Current primary-source and broader bibliographic/catalogue checks found no matching exact bounded universal affine hexagon host beyond the credited general antecedents. No external review or formal proof is claimed.
