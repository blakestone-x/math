# Universal affine and similar sections for polytopes with \(n+2\) vertices

Blake Stone — 1 January 2027

## Abstract

The vertex-count version of Klee's 1960 Problem K22 explicitly asks for the least dimension of a bounded convex polyhedral host admitting, as proper affine sections up to affine equivalence, all three-dimensional convex polytopes with five vertices. We solve this question and its entire \(n+2\)-vertex generalization. For every \(n\geq2\),
\[
 \boxed{A_v(n,n+1)=n+1,\qquad S_v(n,n+1)=2n,}
\]
where \(A_v\) and \(S_v\) require affine equivalence and Euclidean similarity, respectively. In particular the historical value is \(A_v(3,4)=4\). If the host is additionally required to be a regular simplex, the exact universal similarity dimension for this vertex class is
\[
 \boxed{n-1+\left\lfloor\frac{(n+2)^2}{4}\right\rfloor.}
\]
All three answers remain unchanged if the target family is broadened to polytopes with at most \(n+2\) vertices. The construction exploits the unique signed affine dependence of the vertices, an additive-matrix slack cone of dimension exactly \(n+1\), and the finite convex cone assembly method of our earlier facet-count theorem. No assertion is made here about the optimal arbitrary-host dimensions for more than \(n+2\) vertices.

## 1. The exact historical question

V. Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, Problem K22, printed p. 56 ([reproduced source, PDF page 60](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=60)), defines the facet-count universality functions \(A_f(n,r)\) and \(S_f(n,r)\), then introduces the vertex-count variants \(A_v(n,r),S_v(n,r)\) by replacing "r+1 maximal faces" with "r+1 vertices." Klee explicitly identifies \(A_v(3,4)\) as an unknown example of the vertex-count problem. A section is proper if its affine flat meets the relative interior of the host. The underlying host is a fixed bounded convex polyhedron, as in Klee's [*Polyhedral sections of convex bodies* (1960), pp. 243–267, Acta Math. 103](https://doi.org/10.1007/BF02546358), whose introduction and results treat this bounded proper-section universality problem.

Throughout, a target is a full-dimensional compact convex polytope in \(\mathbb R^n\). Hosts are fixed bounded convex polytopes, and their dimension is their affine dimension; thus one may identify their affine hull with a Euclidean space of that dimension. "Similar" includes translation, positive scalar dilation and a Euclidean rigid motion; it does not include an arbitrary nonsingular linear transformation. The functions are minima over all hosts satisfying the stated property.

Our preceding [facet-count paper](https://github.com/blakestone-x/math/blob/a97d87454c01e2cf3846bce7bac8974a63234550/Geometry/KleeNaumannShephard-UniversalPolytopeSections-ExactSimplexDimension-AllFacetRegularHost-20270101/paper.md) determines the universal similarity dimension for every fixed facet count and solves the simplex-vertex case. That theorem does not itself settle the present \(n+2\)-vertex class, because its members have varying and often substantially larger facet counts. We use its cone assembly and Euclidean Gram-completion ideas, and give all needed arguments explicitly here.

The fact that homogeneous configurations of \(n+2\) points with full projective rank have only a signed-circuit degeneracy pattern after independent positive rescaling is classical elementary projective linear algebra and the standard zero-dimensional Gale-diagram classification. See Henk–Richter-Gebert–Ziegler, *Basic properties of convex polytopes*, section on few vertices and affine Gale diagrams, and Padrol (2016), who explicitly states the iterated-pyramid-over-direct-sum-of-two-simplices combinatorial classification. The particular contribution here is its use to construct a single bounded proper-section host of optimal dimension for the entire \(n+2\)-vertex class, and to determine the sharp similarity and regular-host analogues. We do not claim a new classification of projective frames, a first affine slack embedding, or a first general regular-simplex representation theorem. The latter existence theory is due to Naumann (1956), explicitly credited in the preceding paper.

## 2. The additive-matrix circuit cone

Let \(K=\operatorname{conv}\{v_1,\ldots,v_{n+2}\}\) be an \(n\)-dimensional polytope with exactly \(n+2\) distinct vertices, all extreme. Its augmented column vectors \((v_i,1)\) span a space of dimension \(n+1\), so have exactly one linear dependence up to scalar. Permute the vertices to write it as
\[
 \sum_{i=1}^p\alpha_i A_i-\sum_{j=1}^q\beta_j B_j=0,\qquad
 \sum_i\alpha_i=\sum_j\beta_j=1,\quad \alpha_i,\beta_j>0,
                                                            \tag{1}
\]
with \(r=n+2-p-q\) further vertices \(C_\ell\) whose dependence coefficients are zero. The normalization is possible since the augmented dependence has total coefficient sum zero. Necessarily \(p,q\geq2\): if one sign class had a single vertex, (1) would express that vertex as a convex combination of the other sign class, contradicting extremality. The integer types \((p,q,r)\) for fixed \(n\) are finite.

Write an affine coefficient representation of a variable \(x\in\mathbb R^n\) as
\[
 x=\sum_i a_i(x)A_i+\sum_j b_j(x)B_j+
             \sum_\ell c_\ell(x)C_\ell,\qquad
 \sum_i a_i(x)+\sum_j b_j(x)+\sum_\ell c_\ell(x)=1 .       \tag{2}
\]
Such an affine choice of coefficient functions is obtained by a linear right inverse of the surjective augmented vertex matrix. Every other representation of the same \(x\) with coefficient sum one differs from (2) by
\[
 a_i\mapsto a_i+t\alpha_i,\qquad
 b_j\mapsto b_j-t\beta_j,\qquad c_\ell\mapsto c_\ell
 \quad(t\in\mathbb R).
\]
Consequently some representation has all coefficients nonnegative if and only if \(c_\ell(x)\geq0\) for all \(\ell\) and
\[
 \max_i\left(-\frac{a_i(x)}{\alpha_i}\right)
 \leq \min_j\frac{b_j(x)}{\beta_j}.
\]
Equivalently,
\[
 K=\left\{x:z_{ij}(x)=\frac{a_i(x)}{\alpha_i}
                +\frac{b_j(x)}{\beta_j}\geq0\
                \ (\text{all }i,j),\
                c_\ell(x)\geq0\ (\text{all }\ell)\right\}. \tag{3}
\]

The slack map \(x\mapsto (z(x),c(x))\) lands in the fixed linear space
\[
 V_{p,q,r}
  =\{(z,c):z_{ij}=s_i+t_j\text{ for some }s_i,t_j\in\mathbb R,
                         \ c\in\mathbb R^r\}.
\]
Its dimension is \(p+q-1+r=n+1\), because the additive parametrization of the \(p\times q\) matrices has only the one-dimensional redundancy of adding a common constant to all \(s_i\) and subtracting it from all \(t_j\). The ambient linear map in (3) on coefficient vectors has exactly the kernel of the augmented vertex matrix: if every \(z_{ij}\) and every \(c_\ell\) is zero, then all \(a_i/\alpha_i\) coincide and all \(b_j/\beta_j\) are their common negative. In particular the restriction to the affine right inverse in (2) is injective as an affine map of \(x\).

Define the fixed polyhedral cone
\[
 D_{p,q,r}=\{(z,c)\in V_{p,q,r}:z_{ij}\geq0,\ c_\ell\geq0\}. \tag{4}
\]
It is pointed, since a vector belonging to it and its negative has every coordinate zero; it has nonempty relative interior in \(V_{p,q,r}\), since all entries of the matrix and all final coordinates can be chosen strictly positive. Equation (3) proves that the image of \(K\) under the injective slack map is precisely a bounded \(n\)-dimensional affine section of (4). The section is proper: at the centroid of all vertices choose the strictly positive representation, which makes every displayed slack coordinate strictly positive and is unchanged under adding the dependence. This also covers \(r=0\) and all degenerate (zero-coefficient) dependence patterns.

For clarity, the same construction has a coordinate-free quotient description. Positively rescale the augmented columns in (1) by \(\alpha_i,\beta_j\) in the two sign classes, and by 1 on the zero class. Their kernel is then spanned by the fixed sign vector \((1,\ldots,1,-1,\ldots,-1,0,\ldots,0)\). The cone over \(K\) is the linear image of the nonnegative orthant under these rescaled columns, hence is isomorphic to the image of that orthant in the quotient by the fixed one-dimensional kernel. That quotient is exactly the type of pointed full \((n+1)\)-dimensional cone in (4); the additive matrix coordinates are an explicit faithful linear description. The zero-coefficient rows are simply retained orthant coordinates. This is why only finitely many cone types are needed.

For the broadened target class with at most \(n+2\) vertices there is only one additional possibility, an \(n\)-simplex (which necessarily has exactly \(n+1\) vertices). It is an affine section of the standard orthant cone of dimension \(n+1\), so one adds this one cone type.

## 3. A single fixed bounded affine host from finitely many cones

We recall explicitly the finite cone assembly argument used in the preceding facet paper. Let \(D_i\), \(i=1,\ldots,N\), be finitely many full-dimensional pointed polyhedral cones of a common dimension \(d\geq2\), each in its own \(d\)-dimensional vector space. For each choose a linear functional \(\ell_i\) strictly positive on the nonzero part of \(D_i\), and an interior vector \(e_i\) with \(\ell_i(e_i)=1\). The cone admits such a functional because it is pointed and polyhedral. Choose distinct unit vectors \(v_i\in\mathbb R^d\), and an isomorphism \(J_i:\ker\ell_i\to v_i^\perp\).

Every vector of the \(i\)-th space is uniquely written \(te_i+w\), \(w\in\ker\ell_i\). Set
\[
 L_i(te_i+w)=-t v_i+M_iJ_iw ,
\]
an invertible linear map to \(\mathbb R^d\). For each \(j\ne i\), the displacement \(v_j-v_i\) has strictly positive inward-axis coordinate \(t=1-\langle v_i,v_j\rangle>0\). Its inverse image under \(L_i\) is
\[
 te_i+M_i^{-1}J_i^{-1}\big(v_j-v_i+t v_i\big).
\]
For \(M_i\) sufficiently large this belongs to \(\operatorname{int}D_i\), because \(te_i\) lies there and there are only finitely many \(j\). Choose such \(M_i\), and put \(Q_i=v_i+L_iD_i\). Thus every other apex \(v_j\) lies strictly inside \(Q_i\).

For each \(i\), choose a sufficiently small \(\epsilon_i>0\) and truncate its cone by
\[
 P_i=\{x\in Q_i:\langle v_i,v_i-x\rangle\leq\epsilon_i\}.
\]
Its truncating functional is exactly \(\ell_i\) after pulling back by \(L_i\), so \(P_i\) is compact and converges to the singleton apex as \(\epsilon_i\downarrow0\). It is full-dimensional since \(D_i\) is full-dimensional. Because each other \(Q_j\) contains \(v_i\) in its interior, the \(\epsilon_i\) can be chosen so that every \(P_i\) lies entirely inside all \(Q_j\) for \(j\ne i\).

The fixed bounded polytope
\[
 P_0=\operatorname{conv}\bigcup_i P_i
\]
then satisfies \(P_i\subset P_0\subset Q_i\) for every \(i\). The first inclusion is construction; the second holds because every \(P_j\subset Q_i\) and \(Q_i\) is convex.

Suppose \(K_0=D_i\cap E\) is any bounded proper section in the original cone space. Since \(K_0\) is compact, for sufficiently small \(\rho>0\) its contracted image \(v_i+\rho L_iK_0\) lies entirely in the strict truncation \(t<\epsilon_i\). It is exactly
\[
 P_0\cap(v_i+\rho L_iE).
\]
Indeed it is contained in \(P_i\), and no additional point is possible since \(P_0\subset Q_i\) and \(D_i\) is a cone. Moreover an interior point of \(D_i\) in \(K_0\) maps to an interior point of \(P_i\) (strict truncation), hence to an interior point of \(P_0\), proving properness.

Apply this assembly to the finitely many cones (4), and, if desired, to the additional orthant cone. They all have dimension \(d=n+1\). We have constructed **one** bounded polytope \(P_0\) of dimension \(n+1\) that contains, as proper sections up to affine equivalence, every target in the vertex class.

## 4. Exact affine universality dimension and the historical value

**Theorem 1.** For every \(n\geq2\),
\[
 A_v(n,n+1)=n+1.
\]
The upper bound is Section 3. For the lower, no host of dimension less than \(n\) can admit an \(n\)-dimensional section; and an \(n\)-dimensional host admits only itself as a full-dimensional affine section. There are at least two nonaffinely equivalent \(n\)-polytopes with \(n+2\) vertices. For example, use a parallelogram and a nonparallelogram quadrilateral, and take the iterated pyramid over each \(n-2\) times when \(n>2\). These remain nonaffinely equivalent: the unique affine dependence of their vertices has four nonzero coefficients and \(n-2\) zero coefficients; in the parallelogram type the four nonzero coefficients have equal absolute value, whereas a nonparallelogram quadrilateral can be chosen whose dependence does not. Affine equivalence preserves this multiset up to a common nonzero scalar and permutation. Thus dimension \(n\) is impossible.

It follows in particular that the exact value \(A_v(3,4)=4\) in Klee's 1960 problem is attained. The same lower and upper bounds hold for the broader at-most-\(n+2\)-vertex target family.

## 5. Euclidean similarity: exact \(2n\) for the vertex class

**Theorem 2.** For every \(n\geq2\),
\[
 S_v(n,n+1)=2n.
\]

For the upper bound use the fixed host \(P_0\) of Section 3 and form
\[
 P=P_0\times[-1,1]^{n-1},
\]
of dimension \(2n\). For a target \(K\), its affine embedding into one of the cone neighborhoods before the final contraction has a full-rank derivative matrix \(A:\mathbb R^n\to\mathbb R^{n+1}\). Choose \(\lambda=\lambda_{\max}(A^TA)>0\), so the positive semidefinite matrix \(\lambda I-A^TA\) has rank at most \(n-1\). Choose a real matrix \(B\) with \(n-1\) rows and
\[
 B^TB=\lambda I-A^TA .
\]
Translate target coordinates to any fixed point \(x_0\in K\). In the first factor, contract the entire cone section by \(\rho>0\) about its chosen apex, and in the second factor use the added coordinates \(\rho B(x-x_0)\). For sufficiently small \(\rho\), all points of the target are in the strict interior of the cube in the added coordinates and in the strict local truncation in the first factor. The derivative of the combined affine map has Gram matrix
\[
 \rho^2(A^TA+B^TB)=\rho^2\lambda I .
\]
It is a Euclidean similarity. Its affine image flat meets the interior of the product host; the first coordinates alone give the exact target section as proved in Section 3, so the cube coordinates introduce no spurious additional points. This proves the upper bound for the whole class.

Here is a concise lower bound applicable to any family containing the entire affine orbit of one fixed full-dimensional \(n\)-polytope \(K_*\). Choose coordinates so that every outward facet normal \(a_i\) of \(K_*\) has a nonzero first coordinate (a generic rotation achieves this, since the facet normals are finite). Let \(T_t=\operatorname{diag}(t,1,\ldots,1)\), for \(t>0\) tending to zero. Then the unit outward facet normals of \(T_tK_*\) converge, up to their signs, to \(e_1\).

Suppose a fixed bounded \(d\)-polytope \(P\), \(d\leq2n-1\), contains similar images of all these targets as proper sections. Write the similar embeddings along a sequence \(t_j\downarrow0\) as
\[
 x\in T_{t_j}K_*\longmapsto b_j+\eta_j U_jx,
\]
where \(U_j:\mathbb R^n\to\mathbb R^d\) are isometric embeddings and \(\eta_j>0\). Pass to a subsequence with \(U_j\to U\), again an isometric embedding, by compactness of the orthonormal-frame space. The \(\eta_j\) are uniformly bounded because the \(T_{t_j}K_*\) have diameters bounded below (their other coordinate directions have fixed positive extent), and their images lie in the fixed bounded host.

For each target facet choose an ambient facet of \(P\) whose restriction to the section flat defines that facet. Such a facet exists: the section is proper, and the restricted ambient halfspace inequalities describe it, so each facet is supported by at least one of them. Different target facets require different ambient facets because a single inequality cuts out at most one facet of a full-dimensional section. There are only finitely many choices of ambient facets of \(P\), so along a further subsequence the chosen list is fixed, with outward normals \(N_i\) and supporting inequalities \(\langle N_i,y\rangle\leq b_i^*\).

For each \(j\), the nonzero pullback \(U_j^TN_i\) is proportional, by a positive scalar, to the corresponding facet normal of \(T_{t_j}K_*\). These pullbacks are uniformly bounded, and their components in \(e_1^\perp\) therefore tend to zero. It follows that the fixed normal span \(W=\operatorname{span}\{N_i\}\) is orthogonal to \(U(e_1^\perp)\), giving
\[
 \dim W\leq d-n+1\leq n.
\]
On the other hand \(\dim W\geq n\), since the facet normals of every full-dimensional bounded target span its full coordinate space under the pullbacks. Thus \(\dim W=n\). The orthogonal projection \(\pi_W\) is injective on each section direction \(U_j\mathbb R^n\): otherwise a nonzero vector in its kernel would be orthogonal to all selected ambient normals and would annihilate all spanning facet pullbacks. Since both dimensions equal \(n\), this projection maps the affine section flat bijectively to \(W\).

The selected halfspace inequalities alone define the target within its section flat, as they are precisely its facet inequalities. Hence the projected similar copy is the fixed full-dimensional bounded set in \(W\)
\[
 Q_W=\{w\in W:\langle N_i,w\rangle\leq b_i^*\text{ for all }i\}.
\]
But its diameter tends to zero, since it is the projection of the image of \(K_*\) by the linear part \(\eta_j\pi_W U_j T_{t_j}\), and \(\pi_W U_j T_{t_j}\to0\): its first column tends to zero by the factor \(t_j\) and all others because \(\pi_W U(e_1^\perp)=0\). This contradicts the fixed positive diameter of \(Q_W\).

For the present target family one may choose any \(n\)-polytope with \(n+2\) vertices as \(K_*\); all its nonsingular affine images remain in the family. Thus the lower bound is \(2n\). No assumption about the dimension of its affine automorphism group, or about nondegenerate circuit coefficients, is needed. The same lower and upper bounds apply if targets with fewer vertices are included.

## 6. Exact regular-simplex host dimension

The subclass of fixed hosts that are regular simplices has a larger, also exact, universality dimension for the target vertex family.

First count the facets of an \(n+2\)-vertex target of type \((p,q,r)\) in (1). The complete list is given by the \(pq+r\) inequalities in (3). Each inequality \(z_{ij}\geq0\) defines a facet: setting the coefficients of \(A_i,B_j\) to zero and taking positive coefficients of all other vertices gives a point with \(z_{ij}=0\). The \(n\) remaining vertices are affinely independent, because any nontrivial affine dependence of the original vertices must include all indices with nonzero coefficient in (1), including these two omitted vertices. Their hull thus has dimension \(n-1\) in this supporting hyperplane. Similarly \(c_\ell=0\) defines a facet containing all the vertices but the zero-coefficient vertex \(C_\ell\); the \(n+1\) remaining vertices still have exactly the same unique dependence, so their affine dimension is \(n-1\). The incidences with vertices distinguish these facets (the additive coordinate \(z_{ij}\) is strictly positive at each of \(A_i,B_j\) and zero at every other vertex; \(c_\ell\) is positive only at \(C_\ell\)), so all are distinct. There are no other facets because the listed inequalities describe \(K\) completely. Thus the facet count is exactly
\[
 f(K)=pq+r,\qquad p+q+r=n+2,\quad p,q\geq2.
\]
Replacing any positive \(r\) by increasing \(p\) by one increases this expression by \(q-1>0\). Therefore its maximum is
\[
 F_n=\left\lfloor (n+2)^2/4\right\rfloor
\]
at \(r=0\) and as nearly equal \(p,q\) as possible. Such targets exist, taking the convex hull of centered regular simplices with \(p,q\) vertices in complementary orthogonal subspaces of dimensions \(p-1,q-1\). Their vertices are all extreme, and the displayed unique dependence has these signs.

**Theorem 3.** The least possible dimension of a regular simplex universally admitting similar proper sections of all \(n\)-polytopes with \(n+2\) vertices is \(F_n+n-1\).

The upper bound follows from the regular-simplex theorem of the [preceding facet-count paper](https://github.com/blakestone-x/math/blob/a97d87454c01e2cf3846bce7bac8974a63234550/Geometry/KleeNaumannShephard-UniversalPolytopeSections-ExactSimplexDimension-AllFacetRegularHost-20270101/paper.md), which embeds an \(n\)-polytope with \(f\) facets as a similar proper section in a regular simplex of dimension \(f+n-1\). Since \(f\leq F_n\), one can use the single regular simplex of dimension \(F_n+n-1\): a smaller regular simplex is itself similarly a proper section of any larger regular simplex, e.g. in the coordinate model with nonnegative coordinates summing to one, fix each surplus coordinate to a strictly positive constant, leaving a positive common sum for the remaining coordinates. This rescaled coordinate face-flat is a similar regular simplex. An interior point of the smaller proper section has all coordinates positive in the larger simplex, so composing the two embeddings preserves properness exactly.

For completeness, the sharp regular-simplex lower bound applies even to the single affine orbit of a target with \(F_n\) facets. Indeed, model a regular simplex by its \(M\) nonnegative coordinates summing to one (dimension \(M-1\)). Flatten the target as in Section 5. A similar section map has derivative \(A:\mathbb R^n\to\mathbb R^M\) with row gradients \(u_j\) satisfying
\[
 \sum_{j=1}^M u_j=0,\qquad A^TA=s^2I,\quad s>0.
\]
Each target facet is defined by a distinct selected coordinate \(z_j\geq0\). For all sufficiently flat targets the \(F_n\) selected gradients have normalized directions arbitrarily close to either \(e_1\) or \(-e_1\). In particular, for every unit \(v\perp e_1\),
\[
 |u_j\cdot v|\leq\delta\|u_j\|\leq\delta s
\]
for all selected rows, with \(\delta\to0\). If fewer than \(n\) extra coordinates remain, put \(k=M-F_n\leq n-1\). For \(k=0\), choose any such unit \(v\) and the sum of squared row products is at most \(F_n\delta^2s^2\), contradicting \(\|Av\|^2=s^2\). For \(1\leq k\leq n-1\), choose \(v\) also perpendicular to \(k-1\) extra row gradients; since \(\dim e_1^\perp=n-1\), such \(v\) exists. By \(\sum u_j=0\) the remaining extra row product is the negative sum of the selected row products, of magnitude at most \(F_n\delta s\). Thus
\[
 s^2=\|Av\|^2\leq(F_n+F_n^2)\delta^2s^2,
\]
again impossible as \(\delta\to0\). Hence \(M\geq F_n+n\), which is the required lower bound on the regular host dimension. It also applies to the broader target family including the simplex, for which the extra target has fewer facets.

## 7. Scope and attribution

Theorems 1–3 determine the full \(n+2\)-vertex class, including all degenerate affine-dependence types with zero coefficients and the entire affine orbit of every target. In particular they settle the directly stated \(A_v(3,4)\) question of Klee (1960). They do not assert formulas for \(A_v(n,r)\) or \(S_v(n,r)\) at larger vertex counts. The finite projective sign types, positive coefficient characterization, and elementary cone constructions are used as classical linear-algebraic ingredients; the new conclusion is the exact optimal bounded simultaneous host dimension in this particular vertex-count problem.

References:

- V. Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, K22, printed p. 56, [reproduced primary source](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=60).
- V. Klee, *Polyhedral sections of convex bodies*, Acta Math. 103 (1960), 243–267, [DOI 10.1007/BF02546358](https://doi.org/10.1007/BF02546358).
- H. Naumann, *Beliebige konvexe Polytope als Schnitte und Projektionen höherdimensionaler Würfel, Simplizes und Maßpolytope*, Math. Z. 65 (1956), 91–103, [DOI 10.1007/BF01473872](https://doi.org/10.1007/BF01473872). Historical regular-simplex representation antecedent.
- M. Henk, J. Richter-Gebert, and G. M. Ziegler, *Basic properties of convex polytopes*, in the Handbook of Discrete and Computational Geometry, [author text, section on affine Gale diagrams](https://page.math.tu-berlin.de/~henk/preprints/henk%20richter-gebert%20ziegler%26basic%20properties%20of%20convex%20polytopes.pdf). Classical Gale diagram encoding up to projective transformations.
- A. Padrol, *Polytopes with few vertices and few facets*, J. Combin. Theory Ser. A 142 (2016), 177–180, [DOI 10.1016/j.jcta.2016.04.001](https://doi.org/10.1016/j.jcta.2016.04.001). Explicit classical combinatorial classification of d-polytopes with d+2 vertices.
- Blake Stone, [*Universal similar sections of polytopes: the exact Klee dimension for every facet count*](https://github.com/blakestone-x/math/blob/a97d87454c01e2cf3846bce7bac8974a63234550/Geometry/KleeNaumannShephard-UniversalPolytopeSections-ExactSimplexDimension-AllFacetRegularHost-20270101/paper.md), 1 January 2027. Fixed cone gluing, Gram completion and regular-simplex host theorem credited; the vertex-count circuit argument in the present paper is distinct from the facet-count theorem.

Independent cold mathematical reviews reconstructed the unique-dependence slack quotient, exact proper sections and finite cone assembly, affine and Euclidean lower bounds, facet-count identity and regular-simplex host dimension. Current primary and broader bibliographic/catalogue checks found the credited classical projective classification and general section-representation antecedents, but no matching exact universal bounded-host dimensions for the vertex-count class. No first classical classification, external review, or formal proof is claimed.
