# An explicit monostable nine-simplex with density contrast below 1.48

## Abstract

There is a nondegenerate nine-dimensional simplex, with a positive bounded two-valued density, having exactly one strictly stable facet and no facet-foot boundary degeneracy. Its density ratio is exactly

\[
\frac{30212096}{20446471}=1.4776190962\ldots<\frac{37}{25}=1.48.
\]

Together with the independently certified uniform obstruction at contrast 107/100, this brackets the smallest achievable density contrast for monostability over all nondegenerate nine-simplices: it is at least 1.07 and at most 1.47762 (the lower endpoint is prohibited, although the infimum could equal it). This is a particular quantitative construction, not a claim that weighting to obtain monostability is new in general or that the optimal ratio has been found.

## 1. Historical context and fixture

Papp–Regős–Domokos–Bozóki [arXiv:2302.04252v2](https://arxiv.org/pdf/2302.04252v2), Theorem 7 and Corollary 6, established the dimension-free homogeneous obstruction. The [credited homogeneous reproduction](https://github.com/blakestone-x/math/tree/3a57de50c95dfae0ad7517ebf022bcf02c0ada22/Geometry/DawsonFinbow-MonostableSimplex-DimensionNine-Negative-Exact719RootedTreeCertificates-20270102) makes its nine-simplex consequence explicit and includes an exact integer realization of the known ten-dimensional double-chain construction. Almádi–Dawson–Domokos, [“Weighting convex bodies”](https://arxiv.org/pdf/2612.20133v1), December 2026, study the required density contrast to move a center of mass into a desired loading zone. We give an explicit bound over all nine-simplex shapes, complementary to the 7% obstruction in the [companion paper](https://github.com/blakestone-x/math/tree/5899e0404aeb19ada781cd21a247d3c7a3fa6521/Geometry/AlmadiDawsonDomokos-NineSimplex-UniformSevenPercentDensityContrastObstruction-20270102).

Start with the positive-chain vectors

\[
\begin{array}{c|rr}
i&x_i&z_i\\\hline
1&406202&212114\\
2&325372&-84747\\
3&210222&-200956\\
4&120384&-242500\\
5&59588&-254053
\end{array}
\]

from the exact double-chain fixture in the credited homogeneous paper. Keep the five positive-chain vectors b_i=(x_i,z_i) and the four reflected vectors b_{5+i}=(-x_i,z_i) for i=1,2,3,4. Delete the last reflected vector and replace the root by

\[
b_0=\left(-\frac{65045}{4},\frac{8188193}{8}\right).
\]

Define positive weights

\[
\alpha_0=\alpha_1=\frac1{11},\qquad
\alpha_i=\frac9{88}\quad(2\le i\le9).
\]

These sum to one, and direct rational arithmetic gives sum alpha_i b_i=0. The parent list for vertices 1 through 9 is

\[
(0,1,2,3,4,0,6,7,8).
\]

The nine exact margins b_i·b_{p(i)}−||b_i||² in that order are

\[
\left(
\frac{2024120711}{4},\ 1141739593,\ 854167496,\
740637792,\ 687637739,\ \frac{54866938891}{4},\
1141739593,\ 854167496,\ 740637792
\right).
\]

They are all greater than 2. The root has squared norm 67063428013349/64, whereas every other squared norm is at most 209992413800. Thus the root is strictly largest, by much more than 2.

## 2. Exact full-dimensional simplex with prescribed weighted center

Let G_0 be the 10×10 planar Gram matrix of b_0,...,b_9. It is positive semidefinite and G_0 alpha=0. Set

\[
G=G_0+I-\frac{\alpha\alpha^T}{\alpha^T\alpha}.
\]

The added matrix is the orthogonal projection onto alpha-perpendicular. Therefore G is positive definite on the nine-dimensional alpha-perpendicular and has precisely the kernel span alpha. It is the Gram matrix of real vectors v_0,...,v_9 spanning R^9 with sum alpha_i v_i=0. Since each alpha_i>0, any nine of the ten vectors are independent: a linear dependence supported on nine coordinates would be a kernel vector with a zero coordinate.

Each entry of an orthogonal projection has absolute value at most one, so the change in any parent margin is at most two. The nine margins remain strictly positive. The root remains strictly larger in squared norm than every other vector.

Consider the intersection S={x∈R^9: v_i·x≤1 for all i}. The functions

\[
\lambda_i(x)=\alpha_i(1-v_i\cdot x)
\]

sum to one and form its affine barycentric coordinates. In fact, for each i the unique point x_i solving the nine equations v_j·x_i=1 for j≠i has lambda_i(x_i)=1 by the sum identity and all other barycentric values zero. The x_i are affinely independent (apply each affine lambda_j to an affine dependence). Every point in S has nonnegative lambda_i summing to one, hence equals sum lambda_i(x)x_i, since the v_i span. This proves S is the nondegenerate simplex with vertices x_i. Its origin has barycentric vector alpha.

For each facet i the foot from the origin is v_i/||v_i||². Strict relative interior is equivalent to v_i·v_j<||v_i||² for every j≠i. For i≥1 the strict parent margin implies v_i·v_{p(i)}>||v_i||², so the foot is strictly outside S and not a boundary contact. For i=0 all the inequalities are strict by Cauchy–Schwarz and the strictly largest root norm. Thus exactly one strictly stable facet exists if the center of mass is at the origin; no other facet foot is even on S.

## 3. A two-valued density that realizes precisely this center

Let Λ=(lambda_0(X),...,lambda_9(X)) for a uniformly chosen point X of S. It has distribution Dirichlet(1,...,1). Set U=Λ_0+Λ_1; this has Beta(2,8) density 72u(1−u)^7 for 0<u<1. The exact integrals

\[
F_0=72\int_0^{1/5}u(1-u)^7\,du
=\frac{1101157}{1953125},
\]
\[
F_1=72\int_0^{1/5}u^2(1-u)^7\,du
=\frac{3146489}{48828125}
\]

follow by the finite binomial expansion. Also EU=1/5.

Put

\[
c=\frac{9765625}{20446471},
\qquad
\rho(x)=1+c\,\mathbf1_{\{\lambda_0(x)+\lambda_1(x)\le1/5\}}.
\]

Both density levels occur on sets of positive Lebesgue measure. By the displayed exact integrals,

\[
\frac{E[\rho U]}{E\rho}
=\frac{1/5+cF_1}{1+cF_0}=\frac2{11}.
\]

Exchangeability of the uniform Dirichlet distribution within the two groups of coordinates, and invariance of rho under these same permutations of barycentric coordinates, give

\[
\frac{E[\rho\Lambda_0]}{E\rho}
=\frac{E[\rho\Lambda_1]}{E\rho}=\frac1{11},
\qquad
\frac{E[\rho\Lambda_i]}{E\rho}=\frac{1-2/11}{8}=\frac9{88}
\quad (2\le i\le9).
\]

These are exactly the alpha_i. Since the barycentric functions are affine and determine position, the weighted center is the origin. The unique strict stable facet proved above is therefore a physical stable facet for this density, in the mathematical uniform-gravity model.

The ratio is 1+c=30212096/20446471<37/25, by integer cross multiplication. This construction uses no numerical optimization or external existence theorem, except elementary Gram realization and the standard simplex monomial integrals; the fixture and every margin are explicitly rational. It says nothing about a homogeneous nine-simplex, minimal number of nonstable equilibria, physical fabrication, contact friction, or optimal density ratio. In particular no claim concerning unstable vertices or other equilibrium types is needed.

## 4. Scope

The novelty sought is this explicit quantitative upper construction, not general existence of a weighted monostable simplex. It is compatible with the loading-zone optimization of Almádi–Dawson–Domokos and credits the earlier homogeneous chain geometry. The attached standard-library Python verifier independently computes the exact weighted sum, all nine strict margins, largest root norm, beta integrals, weighted expectation and ratio, without numerical optimization. It returns `PASS weighted balance, strict margins, root dominance, density ratio`. Three independent mathematical reviewers reproduced the exact integer/rational arithmetic, weighted Gram construction and density formula; the Director independently recomputed the projected Gram margins and all density quantities. The current primary source was inspected: Almádi–Dawson–Domokos Theorem 2.5 and §4 optimize the ratio for a prescribed body and loading zone; no shape-wide quantitative upper bound for nine-simplices was located. Registry and current-source screening at 02:25 UTC on January 2, 2027 found no matching upper result (AIRR 5,309 records; latest successful WRS check 14,045 at 02:22 UTC). These are independent proof audits, not external peer review or Lean formalization.
