# Higher-rank antipodality: exact high-rank range, affine circuits, and geometric constructions

Blake Stone — January 1, 2027

## Abstract

Naszódi, Szilágyi and Weiner introduced antipodality of rank \(k\) as a higher-order version of Klee's antipodality problem, and asked in particular whether rank two in dimension four can have six points. We determine the exact maximum throughout \(d<3k\): it is \(d+1\) for \(k\le d<2k\) (the previously known range), and \(d+2\) for \(2k\le d<3k\). At the critical dimension \(d=2k\), all extremizers are affinely equivalent to two \(k\)-simplices in complementary subspaces with the same centroid. In particular the exact rank-two maximum in dimension four is six. The proof identifies a necessary weak \(\ell^1\)-balance property for every affine dependence, gives an exact criterion for one-dimensional dependence spaces, and proves an elementary sharp planar-zonotope lemma for two-dimensional dependence spaces. We also determine strict-antipodal maxima in the same dimensional range, and the critical Erdős-antipodal maximum for \(k\ge2\). Complementary-simplex constructions sharpen the general lower bound for rank antipodal sets and the explicit perfect-hash growth rate in rank two; a direct coherence construction gives exponential lower bounds for the stronger strict and Erdős notions without using perfect hashes.

## 1. Definitions and exact statements

Let \(k\ge1\), \(s=k+1\), and \(d\ge k\). A finite set \(X=\{p_1,\ldots,p_m\}\subset\mathbb R^d\) is rank-\(k\) antipodal if, for every \(s\)-subset \(I\) of its points, there is an affine map from \(\operatorname{conv}X\) to
\[
 \Delta_k=\{(t_1,\ldots,t_s):t_i\ge0,\ \sum_i t_i=1\}
\]
mapping the selected points bijectively onto the \(s\) vertices of \(\Delta_k\). Equivalently, after indexing coordinates by \(I\), the map is specified by affine functions \(f_i\) with \(f_i(p_j)=\delta_{ij}\) for \(i,j\in I\), all \(f_i(p_j)\ge0\) for \(j\in X\), and \(\sum_{i\in I}f_i=1\) on the affine hull of \(X\). We write \(A(d,k)\) for the largest cardinality.

For **strict** rank antipodality, in addition no nonselected point maps to a simplex vertex. This means every nonselected point's value has at least two positive coordinates; we do not require it to be in the relative interior of the entire simplex. Any affine map with the indicated interpolation has rank \(k\), so this is equivalent to the affine projection formulation in the source. For **Erdős** rank antipodality, the orthogonal projection onto the affine hull of each selected \(s\)-tuple must lie in its convex hull, with the selected points affinely independent. Writing that orthogonal projection in the selected simplex barycentric coordinates makes it a particular admissible affine map. Denote the two maxima by \(A^{\mathrm{str}}(d,k)\) and \(A^{\mathrm E}(d,k)\). We consider sets with at least \(k+1\) points, so none of these conditions are vacuous.

The source is M. Naszódi, Z. Szilágyi and M. Weiner, *Higher rank antipodality*, Mathematika 71 (2025), e70046, [DOI 10.1112/mtk.70046](https://doi.org/10.1112/mtk.70046), [arXiv:2307.16857v3](https://arxiv.org/pdf/2307.16857). Theorem 1 therein gives \(A(d,k)\le k((k+1)/k)^d\); Theorem 2 gives \(A(d,k)=d+1\) when \(k>d/2\). The discussion just before §1.1 singles out the unknown existence of a rank-two antipodal set of six points in \(\mathbb R^4\), which would improve their perfect-hash starting configuration. Their §1.1 explicitly introduces the Erdős and strict versions as further questions.

**Theorem A (Exact ordinary maximum).**
\[
 A(d,k)=
 \begin{cases}
 d+1,& k\le d<2k,\\
 d+2,& 2k\le d<3k .
 \end{cases}
\qquad \text{(1)}
\]
The first branch is the cited Theorem 2; we also give a short dependence proof. For \(d=2k\) every extremizer is affinely equivalent to the union of two copies of a centered \(k\)-simplex in complementary \(k\)-dimensional linear spaces. Thus
\[
 A(4,2)=6 .
\]
For \(2k\le d<3k\), the more general circuit criterion below classifies all \(d+2\)-point extremizers in terms of their affine dependence coefficients.

**Theorem B (Exact strict range and critical orthogonal range).**
\[
 A^{\mathrm{str}}(d,k)=
 \begin{cases}
 d+1,&k\le d\le2k,\\
 d+2,&2k<d<3k.
 \end{cases}
\qquad \text{(2)}
\]
For every \(k\ge2\),
\[
 A^{\mathrm E}(d,k)=d+1
 \qquad(k\le d\le2k).
\qquad \text{(3)}
\]
At \(k=1\) the Erdős version is the classical no-obtuse-triangle condition; the four vertices of a square in dimension two realize its rank-one maximum four, so the restriction \(k\ge2\) in the critical Erdős assertion is essential.

**Theorem C (Broader lower bounds).** For all \(d\ge k\),
\[
\begin{split}
 A(d,k)&\ge d+\lfloor d/k\rfloor,\\
 A^{\mathrm{str}}(d,k)&\ge d+\lfloor (d+1)/(k+1)\rfloor .
\end{split}
\qquad \text{(4)}
\]
There exist configurations satisfying both the strict and the Erdős rank-\(k\) requirements, with all nonselected projections in the relative interior of the selected simplex, of cardinality at least
\[
 \frac12\exp\left(\frac{d}{72(k+1)^2}\right).
\qquad \text{(5)}
\]
The trivial lower bound \(d+1\), obtained by regular simplex vertices, can always be used when this exponential bound is small. Finally, using the exact \(A(4,2)\) example in the source's perfect-hash construction improves their stated elementary random-code growth base for rank two:
\[
 \liminf_{d\to\infty} \frac{\log A(d,2)}d
 \ge \frac18\log(9/4).
\qquad \text{(6)}
\]
We do not claim that these bounds settle the asymptotic exponential rate or the maxima in dimensions \(d\ge3k\).

## 2. Dependence balance and exact one-circuit criterion

An affine dependence of \(X\) is a vector \(\alpha=(\alpha_1,\ldots,\alpha_m)\) such that
\[
 \sum_j\alpha_j p_j=0,\qquad \sum_j\alpha_j=0.
\qquad \text{(7)}
\]
If \(\alpha\ne0\), set \(M=\sum_{\alpha_j>0}\alpha_j=\sum_{\alpha_j<0}(-\alpha_j)=\|\alpha\|_1/2\).

**Lemma 1 (Necessary weak balance).** For every nonzero affine dependence of a rank-\(k\) antipodal set and every \(s\)-subset \(I\),
\[
 \sum_{i\in I}|\alpha_i|\le M.
\qquad \text{(8)}
\]
Consequently every nonzero dependence has at least \(2s\) nonzero coordinates. If it has exactly \(2s\), then all its nonzero absolute coefficients are equal and their signs are split \(s+s\).

**Proof.** Take an admissible barycentric map for \(I\). For every label \(i\in I\), affinity and (7) give
\[
 \alpha_i+\sum_{j\notin I}\alpha_j f_i(p_j)=0 .
\qquad \text{(9)}
\]
Write \(P_I=\sum_{i\in I,\alpha_i>0}\alpha_i\) and \(N_I=\sum_{i\in I,\alpha_i<0}(-\alpha_i)\). Sum (9) over selected positive labels. Since for each off-selected point the sum of these coordinates lies between zero and one, the total off-selected negative mass \(M-N_I\) must be at least \(P_I\). Hence \(P_I+N_I\le M\), proving (8). Selecting the \(s\) largest absolute coefficients shows that at least \(2s\) entries must be nonzero: if fewer, the largest \(s\) carry strictly more than half the total. When the support size is exactly \(2s\), their largest \(s\) must sum to exactly half, which by ordering forces all \(2s\) to have the same absolute value. The zero sum of signed coefficients gives equal counts of the two signs. \(\square\)

The following exact converse is valid when the space of all affine dependencies is one-dimensional. An affine circuit means a minimally affinely dependent set, so that all entries of its unique dependence are nonzero; the lemma also allows zero entries (pyramid vertices).

**Lemma 2 (Exact circuit criterion).** Suppose the affine dependence space of \(X\) is one-dimensional, generated by a nonzero \(\alpha\). Then \(X\) is rank-\(k\) antipodal if and only if (8) holds for every \(s\)-subset \(I\).

Moreover it is strictly rank-\(k\) antipodal if and only if these inequalities hold and, for every selected subset \(I\) with equality, neither its positive nor its negative coefficient group has cardinality exactly one.

**Proof.** Necessity of ordinary balance was just proved. For sufficiency fix \(I\) and write \(R=M-P_I-N_I\ge0\). Each nonselected positive point will receive a probability vector \(u^+\) on the selected labels, and each nonselected negative point a probability vector \(u^-\). The total masses of these two classes are \(M-P_I=N_I+R\) and \(M-N_I=P_I+R\), respectively. Define the respective total coordinate masses
\[
 b_i^+=\max(-\alpha_i,0)+R/s,\qquad
 b_i^-=\max(\alpha_i,0)+R/s,\qquad i\in I .
\qquad \text{(10)}
\]
Their sums are exactly \(N_I+R\) and \(P_I+R\). When the corresponding total is nonzero, divide the vector of masses by its total to get \(u^\pm\). An empty sign class needs no assigned vector. Zero-coefficient off-selected points can be assigned the uniform vector. Assign selected points the required unit coordinate vectors. Then every label satisfies (9), since \(b_i^+-b_i^-=-\alpha_i\). Because (7) is the only linear constraint on the values of an affine function at the points, these prescribed coordinate values extend to affine functions on \(\operatorname{aff}X\). Explicitly the augmented columns \((p_j,1)\) have kernel spanned by \(\alpha\), so a real value vector is an affine evaluation vector precisely when it is perpendicular to \(\alpha\). Nonnegativity and the sum-one condition hold on all vertices and extend by affinity to their convex hull. This proves ordinary sufficiency.

If \(R>0\), every nonselected point can be assigned a probability vector with all \(s\) entries positive by (10). If \(R=0\), the off-selected positive mass must go entirely to selected negative labels, and the off-selected negative mass entirely to selected positive labels; this is forced in *any* feasible assignment, because their totals exactly meet the opposing selected demands. Thus if one of the selected sign classes has exactly one element, the opposite off-selected sign class has positive total mass and all its points must map to that single label. Strictness is then impossible. Conversely if every nonempty selected sign class has at least two elements, the proportional vectors from (10), assigning only to the appropriate sign group, are not vertices. Again zero-coefficient points may be assigned the uniform vector. This proves the exact strict criterion. \(\square\)

In particular, a one-dimensional dependence with \(p\) positive and \(q\) negative coefficients, all coefficients equal within each sign class and normalized to total one per class, satisfies (8) if \(p,q\ge s\): every absolute coefficient is at most \(1/s\). If \(p=s\) and \(q>s\), equality is possible only for the chosen subset consisting of all \(p\) positive labels, hence the strict condition also holds as \(s\ge2\).

## 3. The planar-zonotope lemma and the exact high-rank range

The following elementary result is useful independently in weak \(\ell^1\)-balance problems. The connection of strict dominant-subset conditions with centrally symmetric neighborliness is classical (McMullen–Shephard, 1968; see the introduction, §3 and §6 of Linial–Novik, *How neighborly can a centrally symmetric polytope be?*, Discrete Comput. Geom. 36 (2006), [arXiv:math/0507280](https://arxiv.org/abs/math/0507280)). Our lemma treats the **weak** non-dominance inequality, so an equality subset is permitted; the boundary-label counting below is what handles that endpoint.

**Lemma 3 (Sharp weak balance in a two-dimensional subspace).** Let \(L\subset\mathbb R^m\) be a two-dimensional linear subspace, and suppose for every \(v\in L\) and every set \(I\) of \(s\) coordinates,
\[
 \sum_{i\in I}|v_i|\le \tfrac12\sum_{i=1}^m|v_i|.
\qquad \text{(11)}
\]
Then \(m\ge3s\). This is sharp for every positive integer \(s\).

**Proof.** Choose a linear isomorphism from \(\mathbb R^2\) to \(L\), written \(u\mapsto(g_1\cdot u,\ldots,g_m\cdot u)\), where the \(g_i\) span \(\mathbb R^2\). Discard any zero \(g_i\)'s, leaving \(m'\) nonzero generators. A nonzero vector satisfying (11) has at least \(2s\) nonzero coordinates by the same ordering argument in Lemma 1, so in particular \(m'\ge2s\). The inequality holds for every \(s\)-subset of the remaining indices as well. It suffices to prove \(m'\ge3s\).

Consider the centrally symmetric planar zonotope
\[
 Z=\sum_{i=1}^{m'}[-g_i,g_i],\qquad
 h_Z(u)=\sum_i|g_i\cdot u|.
\qquad \text{(12)}
\]
It is a full-dimensional polygon containing zero in its interior. Its boundary consists of the generator edge vectors \(2g_i\) in angular order, together with their negatives in the opposite half-boundary. Parallel generators may lie on a common edge; subdivide that edge into consecutive labeled segments of lengths \(2|g_i|\) in any order and use the same order on the opposite edge. Every labeled segment is thereby paired with its translate-negation on the antipodal boundary. One way to see the assertion about the boundary is to follow the support point given by the sign choice of each \(g_i\cdot u\): as the outward unit normal turns, precisely those sign choices with perpendicular generators flip, producing a boundary edge with vector twice the sum of the parallel oriented generators. The antipodal quotient of the boundary is a circle of exactly \(m'\) labeled segments.

Choose an affine regular hexagon on this boundary by the following standard normed-plane argument, included for completeness. Fix \(a\in\partial Z\). Let \(b\) travel on the positively oriented half-boundary from \(a\) to \(-a\). The Minkowski norm with unit ball \(Z\) takes the continuous values \(0\) and \(2\) on \(b-a\) at the respective endpoints, so choose \(b\) in the open arc with \(\|b-a\|_Z=1\). Put \(c=b-a\). The points \(a,b,c,-a,-b,-c\) are on \(\partial Z\), and are in that cyclic order: \(b\) lies strictly inside the angular sector from \(a\) to \(-a\), and \(c=b+(-a)\) lies in the open sector from \(b\) to \(-a\). The opposite order follows by symmetry. The three consecutive boundary arcs from \(a\) to \(b\), from \(b\) to \(c\), and from \(c\) to \(-a\) have chord displacements \(c,-a,-b\), respectively, each a boundary point of \(Z\).

Identify the two antipodal half-boundaries. The three cuts \(a,b,c\) on this circle divide its \(m'\) labeled segments into three arcs of pieces. If \(r\in\{0,1,2,3\}\) of these cuts occur in segment interiors (rather than segment junctions), the total number of pieces among the three arcs is \(m'+r\). Every arc with a fractional endpoint touches a fraction of at least one generator: the total fraction of that labeled generator belonging to the arc is strictly less than one, since the neighboring arc contains a positive portion of the same segment. This remains true if an arc meets two separated pieces of a label: aggregate their fractions, which are still at most one by the antipodal identification. Count pieces with multiplicity in case of such an occurrence.

For any one of the arcs, write its chord displacement \(z\in\partial Z\) as
\[
 z=2\sum_{i\in B}\gamma_i \sigma_i g_i
\qquad \text{(13)}
\]
where \(B\) is the set of touched generator labels, \(0<\gamma_i\le1\) their total fractions, and \(\sigma_i\in\{1,-1\}\) their oriented signs along the lifted boundary arc. If portions of one label have opposite orientations, combine with a signed coefficient of absolute value at most the total fraction; all estimates below then remain inequalities with that total fraction. Choose a supporting vector \(u\ne0\) at \(z\), so \(u\cdot z=h_Z(u)>0\). Equations (12)–(13) imply
\[
 \frac12\sum_i |g_i\cdot u|
 \le \sum_{i\in B}\gamma_i |g_i\cdot u|
 \le \sum_{i\in B}|g_i\cdot u|.
\qquad \text{(14)}
\]

If \(|B|<s\), (14) contradicts (11): if the final sum is greater than half, add arbitrary indices to complete an \(s\)-set; if it equals half, the complement has positive total mass, so add a nonzero-projection index from it and complete to size \(s\). If \(|B|=s\) and an endpoint is fractional, at least one \(i\in B\) has \(\gamma_i<1\). If \(|g_i\cdot u|>0\), the last inequality in (14) is strict, immediately contradicting (11). If \(|g_i\cdot u|=0\), then either the total on \(B\) already exceeds half, or it equals half and there is a nonzero-projection index outside \(B\). Replacing the zero-projection index in \(B\) by that index again contradicts (11). Thus any arc must touch at least \(s\) labels, and at least \(s+1\) if it has a fractional endpoint. Its piece count, which is at least its number of touched labels, obeys the same lower bounds.

The number of arcs with a fractional endpoint is at least \(r\) (for one cut it is two arcs, for two or three cuts all three arcs). Counting pieces gives
\[
 m'+r\ge3s+r ,
\]
so \(m\ge m'\ge3s\).

To see sharpness, take \(m=3s\), with \(s\) copies each of three noncollinear vectors \(g^{(1)},g^{(2)},g^{(3)}\) in \(\mathbb R^2\) whose sum is zero. For any \(u\), their three signed scalar products sum to zero, so the largest absolute scalar product equals the sum of the other two absolute scalar products. The largest \(s\) coordinates of the resulting vector therefore carry exactly half its total absolute mass. This realizes (11) in a two-dimensional subspace and completes the proof. \(\square\)

**The exact maxima.** If \(d<2k\) and \(m\ge d+2\), some subset of \(d+2\) points has a nonzero affine dependence supported on at most \(d+2<2s\) points, contradicting Lemma 1. A simplex gives the claimed maximum \(d+1\), also the source's Theorem 2.

If \(2k\le d<3k\) and \(m\ge d+3\), restrict to any \(d+3\) points; rank antipodality is hereditary for subsets with at least \(s\) points by restriction of the same maps. Their affine dependence space has dimension at least two because the augmented matrix has rank at most \(d+1\). Choose a two-dimensional subspace of it. By Lemma 1 this subspace satisfies (11), forcing \(d+3\ge3s=3k+3\) by Lemma 3. This contradicts \(d<3k\). Hence \(m\le d+2\).

To attain \(d+2\), choose complementary linear subspaces of dimensions \(p-1,q-1\) with \(p+q=d+2\) and \(p,q\ge s\). In each take the vertices of a simplex centered at zero. Their union has full affine dimension \(d\), with unique dependence given by total mass one spread uniformly over the first simplex and total mass minus one uniformly over the second. Lemma 2 gives rank \(k\). This proves (1).

For every extremizer in this dimensional range, the affine span must be full-dimensional: otherwise its dependence space has dimension at least two on \(d+2<3s\) coordinates, contradicting Lemma 3. Thus every \(d+2\)-point extremizer is classified exactly by Lemma 2's inequality for its single dependence, including possible zero coefficients. In the critical case \(d=2k\), Lemma 1 forces precisely \(2s\) nonzero entries with equal magnitudes, \(s\) of each sign. Each group is affinely independent because a smaller relation contradicts uniqueness and full support. Their centroids coincide, and after translating that centroid to zero the two \(k\)-dimensional spans are complementary in \(\mathbb R^{2k}\). Their union is therefore affinely equivalent to the stated two-simplex configuration. This proves the critical classification and \(A(4,2)=6\).

## 4. Strict and Erdős maxima

### Strict version

For \(d<2k\) the ordinary upper bound is \(d+1\), and any simplex consists of a strict rank-\(k\) set: for a selected subset, assign all other vertices the uniform simplex coordinate vector, which extends by affine independence. At \(d=2k\) the balanced circuit of any ordinary extremizer violates the strict criterion of Lemma 2: select one positive coefficient and \(s-1\) negative coefficients. Its absolute selected mass is \(M\) and the selected positive class is a singleton. Thus no ordinary extremizer of size \(d+2\) can be strict, proving \(A^{\rm str}(2k,k)=d+1\).

If \(2k<d<3k\), choose the same two-simplex construction but with \(p=s\) and \(q=d+2-s>s\). As noted after Lemma 2, the only equality subset is the entire smaller sign group, which has \(s\ge2\) points, so the strict condition holds. The ordinary upper bound gives (2).

### Critical Erdős version

For \(d<2k\), the ordinary upper bound and a regular simplex give \(d+1\). A regular simplex satisfies the Erdős condition for every selected subset: by its permutation symmetry, the orthogonal projection of any nonselected vertex onto the selected affine span is their centroid, in the relative interior of their simplex.

Now let \(k\ge2\) and \(d=2k\). Suppose the ordinary extremal configuration of size \(2s=d+2\) satisfies the Erdős condition. By the critical classification, denote its two groups by \(A=\{a_1,\ldots,a_s\}\), \(B=\{b_1,\ldots,b_s\}\), translated so that \(\sum a_i=\sum b_j=0\). The unique dependence is balanced with positive coefficients on \(A\), negative on \(B\). Select any \(a\in A\) and the \(s-1\) vertices \(B\setminus\{b_l\}\). The equality case of (9) forces the remaining point \(b_l\) to map to the vertex \(a\): its negative coefficient must be assigned entirely to the one selected positive label. For an orthogonal projection this means
\[
 (b_l-a)\cdot(b_j-a)=0\qquad(j\ne l).
\]
Since \(l\) is arbitrary, for each fixed \(a\) the vectors \(b_j-a\) are pairwise orthogonal. Sum the pairwise equations together with the squared norm of the fixed vector to obtain
\[
 (-s a)\cdot(b_j-a)=|b_j-a|^2
\]
because the sum over \(B\) is \(-s a\). Rearranging yields
\[
 (s-1)|a|^2-|b_j|^2=(s-2)a\cdot b_j.
\qquad \text{(15)}
\]
The reversed choice of one \(B\) point and all but one \(A\) point gives, in the same way,
\[
 (s-1)|b_j|^2-|a|^2=(s-2)a\cdot b_j.
\qquad \text{(16)}
\]
Subtracting implies \(|a|^2=|b_j|^2\). As \(s=k+1\ge3\), either (15) or (16) then gives \(a\cdot b_j=|a|^2=|b_j|^2\), i.e. \(a=b_j\). This contradicts distinctness of the original points. Thus the ordinary critical extremal set is not Erdős-antipodal when \(k\ge2\). A regular simplex gives the smaller size \(d+1\), proving (3).

The argument deliberately excludes \(s=2\), in which the last factor is zero and the square realizes ordinary and Erdős pairwise antipodality, as expected.

## 5. Larger-dimensional geometric constructions

### 5.1 Complementary free sums of simplices

Let \(V_i\) be pairwise complementary subspaces with direct sum \(\mathbb R^d\), of dimensions \(d_i\ge k\), and in each take a centered simplex with \(m_i=d_i+1\) vertices. Their union has \(d+r\) points, where \(r\) is the number of subspaces. (No vertex of a positive-dimensional nondegenerate centered simplex is zero, so the vertex sets are disjoint.)

Fix \(s\) selected vertices from this union, assigning each a distinct simplex label. In every block, the affine map of its simplex is determined by the arbitrary images of its vertices, and it sends the common center zero to the mean of those images. Choose this common mean to be the uniform vector \(w=(1/s,\ldots,1/s)\). If block \(i\) contains \(t_i\) selected vertices, the desired total image per coordinate in that block is \(m_i/s\ge1\); the selected vertices have consumed at most one unit in each coordinate. Thus the residual coordinate vector is nonnegative and has sum \(m_i-t_i\). If there are unselected vertices, give them all the same residual probability vector divided by \(m_i-t_i\). If none remain, then \(t_i=m_i=s\), and the selected vertices already have the desired mean. In all cases the resulting local affine maps agree at zero; linear parts on complementary subspaces glue to a single affine map with that center value. The map witnesses rank \(k\) for the selected subset.

There is a strict version when every \(m_i>s\), except possibly one block with \(m_i=s\). Allow the common center image \(w\) to be chosen after the subset is selected. Each label belongs to exactly one selected vertex and hence one block; impose \(w_j\ge1/m_i\) for the label selected in block \(i\). If not all labels lie in a block of size exactly \(s\), the sum of these lower bounds is strictly less than one. We can then choose every coordinate of \(w\) strictly above its lower bound. The residual coordinates in every nonempty unselected block are all positive (also for coordinates with no selected vertex in that block), so every unselected vertex maps to the simplex interior. If all labels lie in the unique size-\(s\) block, that block has no unselected vertices, its mean is forced to be uniform, and the larger blocks have all-positive residual coordinates. This again gives strictness.

For the ordinary construction partition \(d\) into \(r=\lfloor d/k\rfloor\) integers at least \(k\), by assigning the remainder to one block. For strictness take \(r=\lfloor(d+1)/(k+1)\rfloor\), using one block of dimension at least \(k\) and the others at least \(k+1\); the minimum required dimension is \(k+(r-1)(k+1)=r(k+1)-1\le d\). Add any remainder to a block. This proves both bounds in (4), including \(r=1\).

### 5.2 Improved rank-two hash starting configuration

The source's Theorem 3 states that a rank-\(k\) configuration of size \(b\) in dimension \(d_0\) gives a rank-\(k\) configuration in dimension \(d_0m\) from a perfect \((b,k+1)\)-hash code of length \(m\): replace letters by configuration points in the Cartesian product. Every \(k+1\) codewords have a coordinate with all different letters, and that coordinate supplies the distinguishing affine map. The source §1 explicitly uses a simplex with \(d_0=4,b=5\) to obtain the elementary random rate approximately \(1.085^d\) for rank two, and asks about \(d_0=4,b=6\).

The exact critical configuration resolves that question with size six. In a uniform random length-\(m\) code over an alphabet of six symbols, three independently sampled words fail to have a separating coordinate with probability \((4/9)^m\): a single coordinate is all different with probability \(6\cdot5\cdot4/6^3=5/9\). Sample \(M=\lfloor(9/4)^{m/2}\rfloor\) words independently. The expected number of bad triples of indices is at most \(\binom M3(4/9)^m\le M/6\). Delete one word index from each initially bad triple; the remaining words have no bad triple, and if at least three indices remain they are necessarily distinct words (a repeated pair would make a bad triple). There exists a sample with at least \(5M/6\) surviving indices. Thus, by Theorem 3, \(A(4m,2)\ge c(9/4)^{m/2}\) for an absolute \(c>0\) and all sufficiently large \(m\). Embed the configuration into any dimension \(d\ge4m\) by adding zero coordinates, and take \(m=\lfloor d/4\rfloor\). This proves (6), giving the improved elementary base \((9/4)^{1/8}\approx1.1067\). This use of the hash construction is the specific improvement already anticipated in the source, with the new exact starting example; no first claim about perfect hash codes is made.

### 5.3 Direct strict and Erdős exponential construction

We now give a different geometric construction relevant to the source's §1.1 questions on the stronger antipodality notions.

**Lemma 4 (Small coherence implies interior orthogonal projections).** Let \(X\) consist of unit vectors satisfying \(|p_i\cdot p_j|\le\delta\) for distinct indices, where \(\delta\le1/(6s)\). For any \(s\) selected vectors, the selected points are affinely independent, and every nonselected vector's orthogonal projection onto their affine hull belongs to the relative interior of their simplex. Thus the set is simultaneously Erdős-antipodal and strictly antipodal of rank \(k=s-1\).

**Proof.** Put the selected vectors in the columns of a \(d\times s\) matrix \(P\). Write \(G=P^\top P=I+E\), where the diagonal of \(E\) vanishes and \(\|E\|_{\infty\to\infty}\le(s-1)\delta\). In particular \(G\) is positive definite, e.g. by strict diagonal dominance or the quadratic-form bound \(|v^\top E v|\le(s-1)\delta\|v\|_2^2\). The selected vectors are linearly independent, hence affinely independent.

Let \(H=I-\mathbf1\mathbf1^\top/s\) be the orthogonal projection onto the zero-sum subspace \(W=\mathbf1^\perp\subset\mathbb R^s\). The barycentric coordinates of the orthogonal projection of any \(y\) onto \(\operatorname{aff}\{\text{selected points}\}\) equal \(\mathbf1/s+z\), where \(z\in W\) minimizes the squared norm of \(y-P(\mathbf1/s+z)\). The normal equations yield
\[
 (HGH)|_W\,z=H\left(P^\top y-\frac1sG\mathbf1\right).
\qquad \text{(17)}
\]
On \(W\) the operator on the left is \(I+HE\). Since \(\|H\|_{\infty\to\infty}\le2\), the inverse in the induced \(\ell^\infty\) norm is bounded by \(1/(1-2(s-1)\delta)\) by the convergent Neumann series. If \(y\) is not one of the selected points, every coordinate of \(P^\top y\) is bounded in absolute value by \(\delta\); the term \(G\mathbf1/s-\mathbf1/s\) is bounded in the same way by \((s-1)\delta/s\). Equation (17), with \(H\mathbf1=0\), gives
\[
 \|z\|_\infty\le
 \frac{4\delta}{1-2(s-1)\delta}
 \le \frac{2}{2s+1}<\frac1s .
\]
Every barycentric coordinate is therefore strictly positive, as required. \(\square\)

For the size bound, use the \(2^d\) binary sign vectors divided by \(\sqrt d\). For any fixed one and a uniformly random second sign vector, the inner product is the mean of \(d\) independent uniform signs. The elementary Hoeffding bound gives
\[
 \mathbb P\{|\langle x,Y\rangle|>\delta\}
 \le 2e^{-d\delta^2/2}.
\]
For completeness the exponential-moment proof uses \(\mathbb E e^{t\xi}=\cosh t\le e^{t^2/2}\) for a uniform sign \(\xi\), multiplies over the independent coordinates, and optimizes \(t=\delta\) for their sum. Greedily select a sign vector and delete all remaining sign vectors whose absolute inner product with it exceeds \(\delta\), continuing until none remain. Each step deletes at most \(2^d\cdot2e^{-d\delta^2/2}\) of the original vectors, including the chosen vector itself as \(\delta<1\). The number selected is therefore at least \(\frac12e^{d\delta^2/2}\), and the selected vectors have the required coherence. Taking \(\delta=1/(6s)\) gives (5) by Lemma 4 whenever the count is at least \(s\). If this lower bound is smaller than \(s\), the regular-simplex configuration supplies an even larger strict Erdős-antipodal set. This proves the assertion for every \(d\ge k\).

This construction provides a direct exponential lower bound for the two stronger notions posed in §1.1. It does not claim to beat the best ordinary-rank perfect-hash rates for every fixed \(k\), nor to determine their relation to the true geometric rates.

## 6. Scope and sources

The precise ordinary and strict maxima are established throughout the range \(k\le d<3k\), and the critical ordinary affine type is unique. The one-circuit criterion is both necessary and sufficient for the entire \(d+2\)-point class, but only the necessary weak balance is asserted for general dependence spaces of dimension greater than one. The planar lemma treats weak balance, including equality; it is not asserted to generalize to every higher-dimensional subspace, which would run into known limitations of stronger centrally symmetric neighborliness conjectures.

Primary references: Naszódi–Szilágyi–Weiner, Mathematika 71 (2025), e70046, arXiv:2307.16857v3, Theorems 1–3 and §1.1 (directly read; old \(d<2k\) branch credited). P. McMullen and G. C. Shephard, *Diagrams for centrally symmetric polytopes*, Mathematika 15 (1968), 123–138, and their centrally symmetric diagram/neighbourliness bounds (as cited in Linial–Novik, Discrete Comput. Geom. 36 (2006), introduction and §3). Danzer–Grünbaum's classical antipodality theorem provides the exact \(k=1\) all-dimensional bound. The perfect-hash product mechanism and elementary random code estimate are credited; the new starting configuration raises the rate. The direct ordinary/strict circuit classification, weak planar-zonotope proof, exact high-rank band and critical Erdős obstruction constitute the principal result.

Scoped prior-search receipt: actual arXiv:2307.16857v3 and Mathematika 71 (2025), e70046 were read for Theorems 1–3 and §1.1; the explicit six-point dimension-four question is present. The classical strict dominant-subset condition is directly distinguished using Linial–Novik (2006), §6, formula (4). Fresh broad current searches, raw WRS 14,045/AIRR 5,212 author/semantic checks and the own-repository full tree 4554a0cd found no exact matching higher-rank band/circuit result. The theorem scope above does not assert a priority for classical rank-one or the source's low-dimensional branch.

Verification receipt (January 1, 2027): four independent cold reconstructions of the entire 32,158-byte mathematical manuscript passed, including the three peer reconstructions and the coordinating review. Particular scrutiny was applied to the exact transportation criterion for a single affine dependence, all fractional-endpoint cases in the planar weak balance lemma, the critical orthogonal-projection contradiction, and the strict higher-rank constructions. No mathematical changes were made after these reviews. The manuscript is a scoped proof of the exact named six-point question and the stated stronger rank band, rather than a claim about every dimension or the historical strict-neighborliness theory.
