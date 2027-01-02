# A uniform seven-percent density-contrast obstruction to monostable nine-simplices

## Abstract

Every nondegenerate nine-dimensional simplex, with any positive essentially bounded mass density whose essential supremum is at most 1.07 times its essential infimum, has at least two strictly stable facets. More generally, this holds for any prescribed interior center whose barycentric vector differs from the uniform vector by Euclidean norm at most 1/290. The statement is uniform over all shapes, including arbitrarily flat simplices. It is a certified lower bound on the density contrast needed for monostability, not the optimal threshold. The proof is finite and exact: two integer positive-definiteness tests for each of the 719 rooted unlabeled ten-vertex trees. The attached certificate and standalone verifier require only integer arithmetic.

## 1. Prior scope

Papp–Regős–Domokos–Bozóki, “The smallest mono-unstable convex polyhedron with point masses has 8 faces and 11 vertices,” EJOR 310 (2023), 511–517, [arXiv:2302.04252v2](https://arxiv.org/pdf/2302.04252v2), Theorem 7 and Corollary 6, give a stronger dimension-free homogeneous vector obstruction than the nine-simplex consequence. Their §3.2 proposes a rooted-tree reduction. The previous [719-tree exact reproduction](https://github.com/blakestone-x/math/tree/3a57de50c95dfae0ad7517ebf022bcf02c0ada22/Geometry/DawsonFinbow-MonostableSimplex-DimensionNine-Negative-Exact719RootedTreeCertificates-20270102) implements that reduction and makes the nine-simplex consequence explicit. No first priority is claimed for the homogeneous result.

Almádi–Dawson–Domokos, “Weighting convex bodies,” [arXiv:2612.20133v1](https://arxiv.org/pdf/2612.20133v1), §§2,4, study the minimal density contrast needed to move the center of mass into desired loading zones of a fixed convex body. Our estimate is instead a shape-uniform quantitative obstruction for the entire class of nine-simplices. We strengthen an initially certified ratio 4001/4000 (from the unmodified homogeneous weights) to 107/100 using a rank-one perturbation test and 136 revised weight rows. No claim of optimality is made.

## 2. Weighted center and rooted forest

Let S be a nondegenerate nine-simplex with interior center at the origin. Its barycentric functions have the unique form

\[
\lambda_i(x)=\alpha_i(1-v_i\cdot x),\quad i=0,\ldots,9,
\qquad \alpha_i>0,\quad \sum_i\alpha_i=1 .
\]

The vectors v_i are nonzero and span R^9, since the affine barycentric functions determine x. Any two v_i are distinct: if they were equal, the corresponding affine barycentric functions would be proportional, contrary to their different values at the vertices. The identity sum lambda_i=1 gives

\[
\sum_i \alpha_i v_i=0. \tag{1}
\]

Facet i is in the hyperplane v_i·x=1; the perpendicular foot from the center is x_i=v_i/||v_i||². It belongs to the relative interior of the facet precisely when

\[
v_i\cdot v_j<\|v_i\|^2\quad(j\ne i). \tag{2}
\]

Such a facet is a strictly stable equilibrium. If facet i does not satisfy (2), choose a parent p(i) different from i with

\[
\|v_i\|^2-v_i\cdot v_{p(i)}\le0. \tag{3}
\]

Cauchy–Schwarz gives ||v_{p(i)}||≥||v_i||; equality would force v_{p(i)}=v_i, which is impossible. Thus each edge increases norm strictly. At least one stable facet exists: a vector of maximal norm satisfies (2), since the vectors are distinct. If there is exactly one strictly stable facet, every other i has a parent and iterating parents reaches the unique stable facet. The resulting rooted tree has ten vertices. Relabel them in preorder with root 0. Equation (3) is weak and hence includes possible boundary-foot degeneracies at the other facets.

## 3. A robust algebraic obstruction

For any rooted tree T with parents p(i), and nonnegative integer weights w_i for 1≤i≤9, put

\[
Q(x)=\sum_{i=1}^9 w_i(x_i^2-x_ix_{p(i)}),\qquad
b=\sum_{i=1}^9w_i(e_i-e_{p(i)})\in\mathbb R^{10}.
\]

Write alpha=(1/10)1+δ, δ·1=0. For x in alpha-perpendicular decompose x=y+c1 with y·1=0. Then c=−δ·y, and exact expansion gives

\[
Q(x)=Q(y)-(\delta\cdot y)(b\cdot y). \tag{4}
\]

Indeed the constant-square terms cancel edge by edge, and the coefficient of c is b·y. If x≠0 then y≠0, since alpha·1=1.

Use free coordinates z=(y_1,...,y_9), y_0=−sum z. Let E be the 10×9 matrix of this substitution, G=E^T E=I+11^T, B=E^T b, and C the integer symmetric matrix of 2Q(Ez). In particular C is formed by adding 2w_i to the i-th free diagonal, subtracting w_i from both off-diagonal parent entries if p(i)>0, and adding w_i to every element of the i-th row and column if p(i)=0. The last operation correctly replaces −2w_i y_i y_0 by 2w_i z_i sum z_j.

**Certificate lemma.** For each of the 719 rooted unlabeled ten-vertex trees there are nonnegative integer weights w_i and a positive integer a for which both matrices

\[
10^6 C-aG,\qquad 290^2 a C-4\cdot10^6 B B^T \tag{5}
\]

are strictly positive definite.

Here and below these are genuine strict integer matrix tests, not numerical tolerances. Put N=290, D=10^6. For any z≠0, (5) implies

\[
z^TCz>\tfrac aD\|Ez\|^2,\qquad
z^TCz>\tfrac{4D}{N^2a}|B\cdot z|^2 .
\]

Taking the geometric mean yields Q(y)>||y|| |b·y|/N if b·y≠0, and Q(y)>0 otherwise. Thus whenever ||δ||≤1/N, (4) gives Q(x)>0 for every nonzero x in alpha-perpendicular.

Now apply this to each ambient coordinate list x=(v_{0,k},...,v_{9,k}), which belongs to alpha-perpendicular by (1). At least one such list is nonzero. Summing Q over all nine coordinate lists therefore gives a strictly positive result. But this sum equals

\[
\sum_{i=1}^9 w_i(\|v_i\|^2-v_i\cdot v_{p(i)})\le0
\]

by (3). Contradiction. This proves the claimed barycentric ball obstruction, including equality at its closed boundary.

## 4. Exact reproduction of the certificate lemma

The attached JSON contains 719 rows, each with nine nonnegative weights and one positive integer a. It is indexed by lexicographically sorted balanced-parenthesis encodings of rooted unlabeled trees with ten vertices. A leaf is encoded by (). A tree with child codes c_1≤...≤c_k is encoded by their sorted concatenation surrounded by parentheses. Enumerating all multisets of smaller tree codes of total size n−1 therefore enumerates each rooted unlabeled n-vertex tree exactly once, by induction on n. For n=1,...,10 the counts are 1,1,2,4,9,20,48,115,286,719.

The standalone Node.js verifier reconstructs the parent arrays and both matrices (5) exactly. It uses fraction-free Bareiss elimination on each symmetric integer matrix with its natural ordering. Positive successive pivots are precisely positive leading principal determinants, by the determinant identity underlying Bareiss elimination. By Sylvester's criterion this proves positive definiteness. It checks exact divisibility as well as positivity, and does not rely on a floating-point solver. Its output is:

```
PASS 719 exact two-matrix certificates at N=290
```

The weights were located by numerical eigenvector-cut linear programming, and rounded to integers, but numerical computation is not a premise of the certificate lemma. The final weights, a values, tree enumeration and every matrix test are entirely integral.

## 5. From bounded density to barycentric displacement

Let X be uniformly distributed over any nine-simplex, with barycentric vector Λ. Under any affine parametrization from the standard simplex this has the Dirichlet(1,...,1) distribution, independently of the shape. Integrating degree-two monomials gives

\[
\mathbb E\Lambda_i=1/10,\qquad
\mathbb E\Lambda_i^2=2/110,\qquad
\mathbb E\Lambda_i\Lambda_j=1/110\quad(i\ne j).
\]

Consequently Cov(Λ)=(I−11^T/10)/110. For any measurable density ρ with 0<m=ess inf ρ≤ess sup ρ=M<∞, the center's barycentric vector is alpha=E[ρΛ]/Eρ, since barycentric functions are affine. For each unit vector h in R^10,

\[
|h\cdot\delta|=\frac{|\operatorname{Cov}(\rho,h\cdot\Lambda)|}{\mathbb E\rho}
\le \frac{M-m}{2m\sqrt{110}}.
\]

We used Cauchy–Schwarz, the exact covariance formula, and the elementary variance bound Varρ≤(M−m)^2/4 (the mean minimizes expected squared deviation, so compare with the midpoint of the range). Taking the supremum over unit h yields ||δ||≤(M/m−1)/(2√110). For M/m≤107/100 this is strictly less than 1/290: squaring the rational inequality is equivalent to 203²<44000, i.e. 41209<44000. The barycentric vector has positive entries, so the center is interior. The result follows.

## 6. Scope and verification

The outcome concerns equal gravitational field and positive density throughout a nondegenerate simplex. It rules out having only one strictly stable facet, even with degenerate contacts on other facets. It is not an upper construction at larger density contrast, a sharp ratio, or a result about arbitrary polyhedra. All 719 two-matrix tests have been replayed exactly by the author and the Director (1,438 integer positive-definiteness tests). Two independent reviewers regenerated all 719 rooted-tree codes by leaf insertion and exact canonical sorting, reconstructed the matrices directly from the coordinate substitution (rather than the published matrix-update implementation), and independently verified all 1,438 tests with BigInt Bareiss elimination. Both also independently audited the geometric reduction and density estimate. A current-source and registry review at 02:22 UTC on January 2, 2027 screened the complete 14,045 WRS and 5,307 AIRR records and the cited current primary literature; no matching uniform weighted-density bound was located. The repository's existing homogeneous paper is explicitly credited above. This is a mathematical and exact computational audit, not external peer review or a Lean formalization.

Certificate SHA-256: `938d78c3edfb4f78e0095c38632e96e63ce79223975392de2ef210178bf3da50`. Verifier SHA-256: `f14f78700486f2cef81857569aab424603d8245e4ada63a1a3478aa287e008df`.
