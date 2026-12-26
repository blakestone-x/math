# An exact eight-vertex counterexample to the minimum-degree transition conjecture for the discrete bi-Laplacian

26 December 2026. Two independent internal mathematical audits passed; external priority remains provisional. Companion to the complete Remark6.2(2) result, exact main SHA336ed7ed991d2b72ad86f500741f700b7a8dae3e33f5f8ee61f9e27507b9197d. The distinct target is Gregorio–Mugnolo, *Bi-Laplacians on graphs and networks*, arXiv:1712.07370v3 https://arxiv.org/pdf/1712.07370, Remark6.2(1), printed p30. Following Proposition6.1 on eventual positivity and its example starting from a degree-one vertex of P3, the authors suggest that the transition time t_max is attained when the initial delta function is at a minimum-degree vertex. Their phrase “from positivity to non-positivity” is reversed relative to the surrounding eventual positivity discussion; we state precisely the natural last-negativity onset interpretation. We do not claim an alternative interpretation of that informal phrase.

For a finite connected graph G, define
\[
T_x=\inf\{T\ge0:(e^{-tL^2}\delta_x)(z)\ge0\ \forall z,\ t\ge T\}.
\]
The same strict comparison below applies if >0 is required instead of ≥0. Define T=max_x T_x, finite by the source proposition. We give an explicit graph G with unique minimum-degree vertex ℓ but T_ℓ<T. Thus the natural minimum-degree conjecture is false.

## 1. Graph and spectrum

Let the eight vertices be c, ℓ, a_−, b_−, d_−, a_+, b_+, d_+. Edges are the two triangles on (a_−, b_−, d_−) and (a_+, b_+, d_+), plus c–a_−, c–a_+, c–ℓ. Degrees are 3 at c and both a connectors, 2 at all four b,d vertices, 1 at ℓ. The unique minimum is ℓ.

The graph Laplacian L is real self-adjoint. Independent transpositions of b_−↔d_− and b_+↔d_+ commute with L; each twin-difference vector is an eigenvector at eigenvalue3. The complementary six-dimensional subspace consists of vectors taking equal values on each twin pair. Reflection interchanging the two triangles further splits this into an antisymmetric two-dimensional and symmetric four-dimensional subspace. This decomposition is orthogonal by the graph symmetries.

An antisymmetric twin-constant function is zero at c,ℓ, takes values x,y,y on one triangle and −x,−y,−y on the other. Its Laplacian in coordinates (x,y) is
\[
\begin{pmatrix}3&-2\\-1&1\end{pmatrix},
\]
with eigenvalues λ_a=2−√3 and 2+√3. The normalized eigenvector at λ_a has x=(1−λ_a)y=(√3−1)y with
\[
y^2=\frac1{4+2(\sqrt3-1)^2}.
\tag{1}
\]
In the symmetric twin-constant subspace use coordinates (z,w,x,y) for center, leaf, both connectors, and all four twins. The Laplacian is represented by
\[
\begin{pmatrix}
3&-1&-2&0\\
-1&1&0&0\\
-1&0&3&-2\\
0&0&-1&1
\end{pmatrix}.
\]
Its characteristic polynomial is λ(λ³−8λ²+17λ−8), as direct expansion verifies. The cubic has one root λ_s in (65/100,66/100), another in (2,3), another in (4,5). These intervals follow by exact substitution: the cubic is negative at .65, positive at .66 and 2, negative at 3 and 4, positive at 5. Degree three shows there are exactly these three roots. The zero eigenvector is constant.

At λ_s, set the twin-coordinate y=1 before normalization. The equations give x=1−λ_s, z=1−4λ_s+λ_s², w=z/(1−λ_s). Hence |z|>117/100 and |w|> (117/100)/(35/100)>334/100 (since z decreases for λ_s∈(.65,.66)). Its squared norm 4+2x²+z²+w² exceeds 4+1.17²+3.34²>16. Thus the actual normalized symmetric λ_s eigenvector has twin-coordinate square <1/16.

We have decomposed all eight dimensions, so all remaining nonzero eigenvalues other than λ_a and λ_s exceed 2.

## 2. Every leaf-origin entry is strictly positive from time 5 onward

The constant unit eigenvector has coordinate 1/√8 at every vertex. The eigenvectors in both antisymmetric modes, including λ_a, and both independent twin-difference modes have zero leaf coordinate. Consequently the spectral theorem gives
\[
\left|(e^{-tL^2})(z,\ell)-\frac18\right|
\le e^{-t\lambda_s^2}\le e^{-5(13/20)^2}<\frac18,
\qquad t\ge5,
\]
using Cauchy–Schwarz on the corresponding eigenvector coefficient products (their total absolute sum at most1). For the final strict bound, 5(13/20)^2=169/80>21/10, and the exponential series through degree six at 21/10 is already >8. Thus all entries from the unique minimum-degree vertex ℓ are strictly positive for t≥5.

## 3. A high-degree-origin entry is still negative at time 5

Consider distinct twins b_− and b_+ on opposite triangles (degree2 > minimum1). In the λ_a mode their coordinates are opposite; the contribution to kernel entry at time5 is −y²e^{-5λ_a²} with (1). The symmetric λ_s contribution is positive but less than (1/16)e^{-5(13/20)^2}<1/128. All remaining nonzero eigenvalue contributions have total absolute value ≤e^{-20} by Cauchy–Schwarz and λ>2. Therefore
\[
(e^{-5L^2})(b_-,b_+)
<\frac18-\frac{1}{5.1}\cdot0.69+\frac1{128}+e^{-20}<0.
\tag{2}
\]
Here are exact elementary certificates for the decimal bounds in (2): √3<1.74 (square comparison) implies the denominator in (1) is <4+2(.74)^2<5.1; √3>1.732 implies λ_a<.268 and 5λ_a²<.36. The positive exponential series at .36 bounded through degree three plus a geometric upper tail starting at degree four with ratio ≤.072 gives e^.36<100/69, hence e^{−5λ_a²}>69/100. Also e^{-20}<2^{-20}<10^{-6}. Finally 1/8+1/128+10^{-6}< (69/100)/(51/10) by rational arithmetic. The spectral inequality is therefore rigorous, not floating-point dependent.

We conclude that T_ℓ≤5 while T_{b_+}>5 (strict negativity at 5 persists a short positive time by continuity). This disproves the minimum-degree onset conjecture in the example. All remaining vertices have degree at least2. As a numerical sanity check independent direct Jacobi diagonalization gives the cross entry ≈−0.00622810323 and the minimum leaf-origin entry ≈0.102418224 at time5, consistent with the strict analytic bounds.

## 4. Scope and source

This result is separate from the universal infinite-graph transition divergence, addresses the preceding source Remark6.2(1) under the precise uniform eventual nonnegativity onset definition above, and may be reported together with Remark6.2(2) under a single source program. Direct source PDF printed p30 and exact current conventional author/title/phrase searches found no matching eight-vertex or other minimum-degree counterexample. Prior status is provisional, no externally accepted erratum or first-priority claim. No claim about first transient sign changes, exact onset numerical value, or graph classes where minimum-degree vertices do attain T.
