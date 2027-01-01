# Exact reduction of the Kobayashi complex zero-set problem to prism-free convex bodies

Blake Stone — January 1, 2027

## Abstract

The preceding hyperplane-skeleton theorem for the complex Fourier–Laplace transform of an arbitrary convex body identifies all its affine interval factors from complete complex hyperplane zeros. We show here that the rest of the zero set recovers the affine direction of the residual body, and that global one-sided zero-set inclusion forces *exactly the same* interval directions on both bodies, not merely the inclusion of the corresponding hyperplane families. The interval lengths of the larger zero set are positive integer multiples of those of the smaller, the two residual bodies lie in parallel affine spaces, and inclusion reduces exactly to intrinsic Fourier–Laplace zero-set inclusion for those prism-free residual bodies. The reduction also applies to equality, without multiplicities. This identifies the irreducible geometric part of the historical Kobayashi question with the unrestricted problem on prism-free bodies; it does not claim to settle that remaining problem.

## 1. Source and exact theorem

For a full-dimensional convex body \(K\subset\mathbb R^d\), write
\[
 F_K(z)=\int_K e^{\langle z,x\rangle}\,dx,\qquad
 Z_K=\{z\in\mathbb C^d:F_K(z)=0\},
\]
with the complex bilinear pairing. Kobayashi's 1986 question, restated as Bianchi [1, Problem 2], asks whether \(Z_K\) determines \(K\) up to translation. No zero multiplicities are part of the data. We study the related one-sided inclusion relation.

The companion [2, Theorem 2] classifies all complete complex affine hyperplanes lying in \(Z_K\). It proves that there are linearly independent real unit vectors \(e_1,\ldots,e_k\), giving **all** unoriented prism directions of \(K\), and positive chord lengths \(L_1,\ldots,L_k\), such that
\[
 K=B_K+\sum_{j=1}^k[0,L_j e_j].
 \tag{1}
\]
Here \(B_K\) lies in a complementary affine space of dimension \(d-k\), has relative interior, and has no further prism direction within that affine space. A prism in a direction means a Minkowski sum of an interval in that direction and a transverse affine base; the decomposition (1) is an affine direct product, not a claim about orthogonal axes. The choice of signs of the direction representatives fixes the lower base. The complete hyperplanes in \(Z_K\) are exactly
\[
 \mathscr H_K
 =\left\{\{z:\langle z,e_j\rangle=2\pi i m/L_j\}:
          1\le j\le k,\quad m\in\mathbb Z\setminus\{0\}\right\}.
 \tag{2}
\]
In particular the directions and actual chord lengths are already recovered by [2]; they are not claimed anew here.

Use the intrinsic \((d-k)\)-dimensional Lebesgue measure on the base affine space in defining \(F_{B_K}\), including unit mass at a point when \(d-k=0\), and allow its ambient complex frequency \(z\in\mathbb C^d\). Write \(Z_{B_K}\) for its ambient zero set, and \(V_K=\operatorname{span}_{\mathbb R}(B_K-B_K)\) for the linear direction of its affine hull.

**Theorem.**
1. The complete ambient residual zero set and the residual direction are determined by \(Z_K\), without multiplicity data:
\[
 Z_{B_K}=\overline{Z_K\setminus\bigcup_{H\in\mathscr H_K}H},
 \qquad V_K^\perp
   =\{u\in\mathbb R^d:Z_{B_K}\cap\mathbb C u=\varnothing\}.
 \tag{3}
\]
The closure is in \(\mathbb C^d\). For \(u=0\), the line on the right means the singleton \(\{0\}\).

2. Let \(P,Q\subset\mathbb R^d\) be arbitrary full-dimensional convex bodies. Then \(Z_Q\subseteq Z_P\) if and only if they satisfy all of the following:
   * They have exactly the same unoriented prism directions \(e_1,\ldots,e_k\).
   * With their shared orientations, the interval lengths in (1) satisfy \(L_{P,j}=m_j L_{Q,j}\) for positive integers \(m_j\).
   * Their residual directions coincide: \(V_P=V_Q=V\). After translating their base affine hulls into this common linear space, the intrinsic residual zero sets satisfy \(Z_{B_Q}^{\rm int}\subseteq Z_{B_P}^{\rm int}\) in \(V\otimes_{\mathbb R}\mathbb C\).

   Thus inclusion permits no new prism direction. The residual affine direction is the same even if it is not orthogonal to any of the interval directions.

3. In the equality case both interval length lists coincide, and the intrinsic residual zero sets are equal in their common residual affine direction. In particular the arbitrary-convex-body uniqueness question for equal complex zero sets is equivalent, in all dimensions, to its restriction to convex bodies with **no affine interval factor**. Any affirmative results for the residual class, whether smooth or polyhedral or another class, automatically extend to its affine products with intervals.

We use the term prism-free only in this geometric sense. It does not assert anything about analytic irreducibility of the residual transform or its zeros.

## 2. A zero-free projection lemma

Let \(B\) be a nonempty compact convex subset of an affine space \(b_0+V\subseteq\mathbb R^d\), with relative interior, and let \(X\) have its normalized uniform measure in that affine space. When \(\dim V=0\), take the point mass. For any real \(u\) consider the one-variable entire function
\[
 f(t)={\mathbb E}e^{t\langle u,X\rangle}.
\]
We claim
\[
 f\text{ is zero-free on }\mathbb C
 \quad\Longleftrightarrow\quad u\in V^\perp.
 \tag{4}
\]
The converse follows directly because then \(\langle u,X\rangle\) is a constant.

For the other implication, compact support implies \(|f(t)|\le e^{M|t|}\) for some finite \(M\ge0\). If it is zero-free, it has an entire logarithm \(g\) with \(g(0)=0\), since \(f(0)=1\) and the complex plane is simply connected. In particular \(\Re g(t)=\log|f(t)|\le M|t|\). We recall explicitly the elementary order-one zero-free consequence often obtained from Hadamard factorization. Write \(g(t)=\sum_{j\ge0}a_jt^j\). The mean of \(\Re g(Re^{i\theta})\) on a circle of radius \(R>0\) is \(\Re g(0)=0\). The nonnegative function \(MR-\Re g(Re^{i\theta})\) therefore has mean \(MR\). Each of its Fourier coefficients has absolute value at most this mean; for positive index \(j\) that coefficient equals \(-a_jR^j/2\). Thus \(|a_j|\le 2M R^{1-j}\). Sending \(R\to\infty\) gives \(a_j=0\) for \(j\ge2\). Hence \(g\) is linear. On the real axis \(g''(0)=f''(0)-f'(0)^2=\operatorname{Var}(\langle u,X\rangle)\), and its being zero says the projection is almost surely constant. Since the measure has full support on \(B\), the continuous real projection is constant on all of \(B\). Its relative affine hull is \(b_0+V\), so \(u\in V^\perp\), proving (4). This includes the point-mass case and requires no genericity of \(u\).

This is solely a standard elementary fact about compactly supported positive measures. The new use below is to detect a residual *geometric* direction from a residual complex zero set.

## 3. Recovering the residual zero set by stripping complete hyperplanes

Under (1), affine product integration gives
\[
 F_K(z)=J\,F_{B_K}(z)\prod_{j=1}^k
          \frac{e^{L_j\langle z,e_j\rangle}-1}
               {\langle z,e_j\rangle},\qquad J>0.
 \tag{5}
\]
The coefficient \(J\) is the constant Euclidean Jacobian of the affine direct-product coordinates; each apparent singularity is removable with value \(L_j>0\). The base and intervals are unique in their relative supporting directions as in [2], but no explicit value of \(J\) matters. Equation (5) gives \(Z_K=Z_{B_K}\cup\bigcup_{H\in\mathscr H_K}H\).

The ambient zero set \(Z_{B_K}\) contains no complete affine complex hyperplane. If \(s=\dim V_K>0\), translating the base into \(V_K\) expresses \(F_{B_K}\) as a nonzero exponential factor times its intrinsic transform evaluated at the complex extension of the real orthogonal projection onto \(V_K\). The ambient zero set is the inverse image of the intrinsic one under this complex-surjective rank-\(s\) map. The image of an ambient affine hyperplane under this map has dimension at least \(s-1\), since its direction has codimension one. If its dimension is \(s\), the intrinsic transform would vanish everywhere, impossible at the origin. If it has dimension \(s-1\), it is an intrinsic affine hyperplane. The residual base is prism-free, so [2, Theorem 2] in its relative dimension forbids this. For \(s=0\), the residual transform is a nowhere-zero exponential and the claim is immediate.

We prove the stripping equality, including a version useful for inclusion, by an elementary local complex-analytic lemma.

**Lemma.** Suppose \(F\) is a nonzero entire function on \(\mathbb C^d\) whose zero set \(Z_F\) contains no complete complex affine hyperplane. If \(\mathscr H\) is any locally finite family of complete complex affine hyperplanes, then
\[
 \overline{Z_F\setminus\bigcup_{H\in\mathscr H}H}=Z_F.
 \tag{6}
\]
"Locally finite" means each compact subset of \(\mathbb C^d\) meets only finitely many family members.

**Proof.** Closedness of \(Z_F\) gives one inclusion. Suppose the opposite inclusion fails at \(z_0\in Z_F\). Then there is a neighborhood of \(z_0\) such that every zero there belongs to the union of the finitely many hyperplanes which meet a sufficiently small closed ball about \(z_0\). Denote these \(H_1,\ldots,H_N\). Choose a complex direction \(v\) transverse to all \(H_i\) such that the line restriction \(F(z_0+t v)\) is not identically zero. This is possible because \(F\) has a first nonzero homogeneous Taylor term at \(z_0\), itself a nonzero polynomial in \(v\), and the finitely many transversality constraints remove only proper linear hyperplanes. For a small radius \(\delta>0\), the restriction has its zero at \(t=0\) and no zeros on \(|t|=\delta\); choose it small enough that the closed disk lies inside the ball. Choose a complex linear complement \(E\) to \(\mathbb C v\). For every \(y\) in a sufficiently small open subset of \(E\) near zero, the function \(t\mapsto F(z_0+y+t v)\) has a zero in \(|t|<\delta\), by uniform continuity on the circle and Rouché's theorem, and its disk lies in the same neighborhood.

Each affine hyperplane \(H_i\) meets such a line at a unique point \(z_0+y+t_i(y)v\), with \(t_i(y)\) affine in \(y\), by transversality. Thus for every such \(y\), at least one holomorphic function \(y\mapsto F(z_0+y+t_i(y)v)\) vanishes. Their finite product vanishes identically on an open set. By the holomorphic identity theorem and the absence of zero divisors in holomorphic functions on a connected ball, one factor vanishes identically on that ball. The affine map \(y\mapsto z_0+y+t_i(y)v\) is a complex affine isomorphism from \(E\) onto \(H_i\). Therefore \(F\) vanishes on a relatively open subset of \(H_i\), hence on all of that hyperplane by holomorphic identity, a contradiction. For \(d=1\), the assumption already implies \(Z_F\) is empty because hyperplanes are points, so the lemma is also immediate. This proves (6). \(\square\)

The family (2) is locally finite: there are finitely many directions, and their nonzero intercepts form discrete imaginary lattices, only finitely many of whose hyperplanes can intersect a given bounded set. Apply (6) to \(F_{B_K}\) and \(\mathscr H_K\). Equation (5) gives the first equality in (3). The second follows by applying the real projection lemma (4) to \(B_K\), since its ambient transform on the line \(\mathbb C u\) is a positive constant multiple of \(f(t)\). This proves part 1.

## 4. Exact one-sided inclusion reduction

Assume \(Z_Q\subseteq Z_P\). Every complete hyperplane in \(Z_Q\) is therefore one in \(Z_P\). By (2), each unoriented prism direction of \(Q\) is also one of \(P\). In each such direction the lattice of nonzero imaginary intercepts for \(Q\) is a subset of that for \(P\), so the first nonzero intercept of \(Q\) belongs to the lattice for \(P\). This says \(L_{P,j}/L_{Q,j}\) is a positive integer. Write \(k_Q,k_P\) for the numbers of prism directions; we so far know \(k_P\ge k_Q\).

The essential additional point is that residual inclusion holds even when the two hyperplane families are different. If \(z\in Z_{B_Q}\setminus \bigcup_{H\in\mathscr H_P}H\), then (5) implies \(z\in Z_Q\subseteq Z_P\) and \(z\) is outside every interval-factor zero of \(P\). Applying (5) to \(P\) yields \(z\in Z_{B_P}\). The residual \(Z_{B_Q}\) contains no complete hyperplane, so (6) also applies using the larger family \(\mathscr H_P\). Taking closures gives
\[
 Z_{B_Q}\subseteq Z_{B_P}.
 \tag{7}
\]
Now if \(u\in V_P^\perp\), equation (3) shows that the line \(\mathbb C u\) has no zero in \(Z_{B_P}\), hence none in \(Z_{B_Q}\). Equation (3) for \(Q\) then says \(u\in V_Q^\perp\). Thus
\[
 V_P^\perp\subseteq V_Q^\perp,\qquad
 V_Q\subseteq V_P .
\]
Their dimensions are \(d-k_Q,d-k_P\) respectively. The first prism argument gave \(k_P\ge k_Q\), so the direction inclusion can hold only if \(k_P=k_Q\). It follows that the complete lists of unoriented prism directions agree and that \(V_P=V_Q\). In particular larger zero sets cannot acquire extra prism factors. Using the common real orthogonal projection onto \(V=V_P=V_Q\), the ambient residual transforms are nonzero exponential multiples of the respective intrinsic transforms, so (7) is equivalent to intrinsic inclusion after translating the affine bases into \(V\).

Conversely all three conditions of part 2 imply both the interval hyperplane inclusion and the residual inclusion, and hence their combined ambient inclusion by (5). This establishes necessity and sufficiency without any multiplicity information.

If \(Z_Q=Z_P\), applying the one-sided conclusion in both directions shows that all integer length ratios equal one, and the residual intrinsic zero sets are equal in their common direction. If the residual problem has a positive uniqueness answer in its dimension, the residual bodies are translates in their common affine direction, up to translating their base affine spaces; reinserting their identical interval factors in (1) gives \(P,Q\) translates in the original ambient dimension. Conversely any statement covering all convex bodies necessarily covers the prism-free class. This proves part 3. When the residual dimension is zero the residual bases are singletons and the conclusion is immediate, recovering the parallelotope uniqueness scope of [2]; when it is positive all the remaining difficulty is precisely that of the prism-free residual comparison.

## 5. References and scope

- [1] T. Kobayashi, *The null variety of the Fourier–Laplace transform of the characteristic function of a bounded domain*, Seminar Reports of Unitary Representation 6 (1986), 1–18; precise English restatement in G. Bianchi, *The covariogram and Fourier–Laplace transform in \(\mathbb C^n\)*, Proc. Lond. Math. Soc. 113 (2016), 1–23, DOI 10.1112/plms/pdw020, https://arxiv.org/pdf/1312.7816 , Problem 2.
- [2] B. Stone, *Complete planar Fourier-zero inclusion and the hyperplane skeleton of arbitrary convex bodies*, January 1, 2027, Theorem 2, immutable reviewed companion: https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Geometry/Kobayashi-ComplexFourierZeroSet-AllConvexPolytopes-RittNewtonSquarefreeness-MinkowskiDivisibility-20270101/CompletePlanarDivisibility-HyperplaneSkeleton-PrismRigidity/paper.md . Its geometric prism characterization and hyperplane skeleton are the prerequisite, not asserted as new here.
- [3] B. Stone, *Complex Fourier zero sets determine convex polytopes: the Kobayashi problem in all polyhedral dimensions*, January 1, 2027, immutable source https://github.com/blakestone-x/math/blob/3233a48ad9e51feb8c6bbd0c363c15987032ab92/Geometry/Kobayashi-ComplexFourierZeroSet-AllConvexPolytopes-RittNewtonSquarefreeness-MinkowskiDivisibility-20270101/paper.md . This is a separate polytope result, not needed for the factor reduction itself.
- [4] S. Chen, *Solutions to Bianchi's covariogram problem and Kobayashi's Fourier zero-set problem for \(C^2_+\) convex bodies*, Hexagon 2611.00679v2, https://hexagonmath.org/pdf/2611.00679v2 , Theorem 1.3 for the positive antipodal area-density class; the reduction above can be used when the residual bodies happen to lie in that class.

Current and historical targeted searches for Kobayashi zero sets, prism/cylindrical factors, hyperplane components, exact decomposition and one-sided inclusion found adjacent transform-value and zero-subset results, not this full prism-free reduction. The elementary zero-free exponential type lemma, Fourier factorization on direct products, and Rouché/identity arguments are standard tools. The distinct theorem is that one-sided zero-set inclusion imposes the same interval directions and the same residual affine direction, and exactly reduces the arbitrary convex-body question after stripping the complete hyperplanes. No assertion is made that the general prism-free comparison is already solved.
