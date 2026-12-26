# Unit-weight log-concave likelihood: linear sample upper bounds for arbitrary cell complexity

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 0f63b33116294b15c82f699430e0fe589e8f691205378b17ffaeb492d39350ba.

## 1. Source and statement

Robeva, Sturmfels and Uhler (RSU), *Geometry of Log-Concave Density Estimation*, Discrete Comput. Geom. 61 (2019), 136–160, arXiv:1704.01910v2, https://arxiv.org/pdf/1704.01910 , Problem 5.7 (p.21), asks for upper and lower bounds on the minimum number \(n(c,d)\) of equally weighted data points in \(\mathbb R^d\) whose log-concave maximum likelihood estimator has at least \(c\) full-dimensional cells in its regular subdivision. Their Theorems 5.1 and 5.3 prove \(n(2,d)=d+3\) for \(d\ge2\); in \(d=1\), the flat subdivision is still optimal for every four-point configuration (their discussion following Theorem 5.3). Problem 5.8 is a different question, which combinatorial simplicial polytope types can be realized with unit weights. We do not claim that classification.

We work with **distinct data points** spanning \(\mathbb R^d\), each weight \(1/n\), and count maximal full-dimensional linearity regions of the fitted log-density, not an arbitrary triangulation refining its affine cells. Repeated points appear only temporarily in the construction and are then replaced by genuinely distinct points, preserving the lower cell count.

**Theorem.** For every \(d\ge1\) and \(c\ge1\), let \(q\) be the smallest positive odd integer with \(q\ge c\). Then
\[
 n(c,d)\le 2q+d-1\le2c+d+1.                                    \tag{1}
\]
For \(c=1\) this is exact: \(n(1,d)=d+1\). A general lower bound is
\[
 n(c,d)\ge d+1,\qquad n(c,d)\ge C_d\,c^{1/\lfloor(d+1)/2\rfloor}, \tag{2}
\]
with a positive constant \(C_d\) depending only on dimension. In particular \(n(c,1)=\Theta(c)\) and \(n(c,2)=\Theta(c)\) as \(c\to\infty\); in dimension two one can take the explicit lower bound \((c+4)/2\) for \(c\ge2\). The source's exact \(c=2\) values are not improved and remain credited. For \(d\ge3\), the exponent gap between (1) and (2) is not resolved here. The new upper bound has coefficient two independent of dimension, with only an additive \(d-1\), not a product-grid cost proportional to \(d c\).

The construction uses a full-dimensional simplex with one base edge carrying \(q+1\) knots and \(d-1\) apex vertices. A piecewise affine concave log-density on the simplex is designed by inverse likelihood equations: base endpoint and apex observations have multiplicity one, base interior knots multiplicity two. Reflection symmetry permits solving every base hat-function mass equation exactly. A common apex log-height then adjusts all apex masses simultaneously by a one-parameter intermediate-value argument. Strict base slopes survive the small height perturbation. Finally a stability argument moves the doubled samples apart, retaining at least \(q\) cells in the actual estimator.

## 2. A fixed triangulation likelihood certificate

Let \(p_1,\dots,p_m\) be a finite spanning point configuration, \(P=\operatorname{conv}\{p_i\}\), equipped with a triangulation in which each listed point is a vertex. For each \(i\), let \(b_i\) be the continuous piecewise-affine hat function equal to \(1\) at \(p_i\), zero at other vertices, and affine on each simplex; these nonnegative functions sum to one on \(P\). Given a vector of heights \(y_i\), set \(H_y(x)=\sum_i y_i b_i(x)\) on \(P\), regardless of whether this function is concave.

Suppose there are positive target raw weights \(w_i\) such that the chosen heights satisfy
\[
 \int_P b_i(x)e^{H_y(x)}dx=w_i\quad\text{for every }i,              \tag{3}
\]
and \(H_y\) is concave on \(P\). Put \(W=\sum_i w_i=\int_P e^{H_y}\). Then the normalized density \(f=e^{H_y}/W\) on \(P\), zero off \(P\), is the log-concave MLE for the sample with probability weights \(w_i/W\).

Here is a self-contained verification of this certificate. For a candidate log-concave density \(g\), write \(z_i=\log g(p_i)\). If any \(z_i=-\infty\), its weighted log-likelihood is \(-\infty\), inferior to the constructed density. Otherwise concavity implies \(\log g(x)\ge H_z(x)\) on each simplex. The modified normalized log-likelihood
\[
 \mathcal L(g)=\sum_i (w_i/W)z_i-\int_{\mathbb R^d}g
\]
equals ordinary log-likelihood minus one. It is at most
\[
 \Psi(z)=\sum_i(w_i/W)z_i-\int_P e^{H_z(x)}dx .
\]
The function \(\Psi\) is differentiable concave on all of \(\mathbb R^m\) (fixed hat functions, compact \(P\)). Equation (3) gives \(\nabla\Psi(y-\log W)=0\), since subtracting the constant \(\log W\) from all heights divides the exponential by \(W\). Thus \(\Psi(z)\le\Psi(y-\log W)=\mathcal L(f)\), proving optimality. Standard uniqueness of the log-concave MLE for a spanning empirical measure makes this the actual fit; one can alternatively infer uniqueness almost everywhere from strict concavity of the normalized criterion over log-densities with the exponential integral penalty. No assertion that the interpolation of every height vector is concave is needed for this argument.

This is the usual fixed-triangulation gradient criterion underlying RSU Eq. (19), used here with unknown point positions and integer weights.

## 3. Base-edge simplex geometry and mass coefficients

Let \(k=q+1\) be even. For \(d\ge2\), use coordinates \((x,z)\in\mathbb R\times\mathbb R^{d-1}\), base points \(p_i=(t_i,0)\) with \(t_1<\cdots<t_k\), and apices \(a_j=(0,e_j)\), \(1\le j\le d-1\), where \(e_j\) are the coordinate vectors in \(\mathbb R^{d-1}\). For \(d=1\) there are just the base points. Fix \(t_1=0\); interval lengths \(\ell_i=t_{i+1}-t_i\) will be determined. The convex hull is the full \(d\)-simplex with the base edge between the endpoints and the indicated apices. It has a triangulation into \(k-1\) simplices, the \(i\)-th one with base interval \([p_i,p_{i+1}]\) and all apices.

Let \(\Delta\) be the canonical \(d\)-simplex written using barycentric coordinates \(\lambda_0,\lambda_1,\lambda_2,\ldots,\lambda_d\ge0\), \(\sum\lambda_h=1\), with Lebesgue measure \(d\lambda_1\cdots d\lambda_d\) on the standard simplex \(\sum_{h=1}^d\lambda_h\le1\), \(\lambda_0=1-\sum_{h=1}^d\lambda_h\). Its volume is \(1/d!\). The affine map to cell \(i\) sends the two first vertices to \(p_i,p_{i+1}\) and the rest to the apices. The Jacobian absolute determinant is \(\ell_i\): the first column is \((\ell_i,0)\), and the bottom \((d-1)\times(d-1)\) block of the other columns is the identity. This also covers the interval case \(d=1\).

Give base vertex \(i\) height \(h_i\) and every apex the common height \(a\) (no such parameter is needed for \(d=1\)). Define the positive quantities
\[
 \begin{aligned}
 A_i&=\int_\Delta \lambda_0
  \exp(h_i\lambda_0+h_{i+1}\lambda_1+aS)\,d\lambda,\\
 B_i&=\int_\Delta \lambda_1
  \exp(h_i\lambda_0+h_{i+1}\lambda_1+aS)\,d\lambda,\\
 C_i&=\int_\Delta \lambda_2
  \exp(h_i\lambda_0+h_{i+1}\lambda_1+aS)\,d\lambda
  \qquad (d\ge2),                                                \tag{4}\\
 S&=\lambda_2+\cdots+\lambda_d .
 \end{aligned}
\]
The third definition is the same for each apex by symmetry. The symbols \(A_i,B_i,C_i\) do not include cell determinant factors. These factors are exactly \(\ell_i\), so the raw masses in (3) at base endpoints, base interior and each apex respectively are
\[
 \ell_1 A_1,\quad
 \ell_{i-1}B_{i-1}+\ell_i A_i\ (2\le i\le k-1),\quad
 \ell_{k-1}B_{k-1},\qquad
 \sum_{i=1}^{k-1}\ell_i C_i\quad(d\ge2).                           \tag{5}
\]
Each integral in (4) is continuous in the heights and strictly positive.

We shall set the first and last base target masses equal to one, all interior base targets equal to two, and each apex target equal to one. These are integer raw weights of total
\[
 W=2k-2+(d-1)=2q+d-1.                                            \tag{6}
\]

## 4. Solving the base equations exactly by reflection

Choose symmetric base heights
\[
 h_i=-\varepsilon\left(i-\frac{k+1}{2}\right)^2,\quad
 i=1,\ldots,k,\quad \varepsilon\ge0.                              \tag{7}
\]
Write \(k=2m\). For fixed \(a,\varepsilon\), solve forward only to the central interval:
\[
 \ell_1=A_1^{-1},\qquad
 \ell_i=(2-\ell_{i-1}B_{i-1})/A_i\quad(2\le i\le m).
\]
Reflect to define \(\ell_{k-i}=\ell_i\) for all \(1\le i\le m-1\). At \(m=1\) this means just \(\ell_1=A_1^{-1}\). By the reflection of heights and swapping \(\lambda_0,\lambda_1\) in (4),
\[
 A_{k-i}=B_i,\quad B_{k-i}=A_i,\quad
 A_m=B_m,\quad C_{k-i}=C_i
\]
(the \(C\) equations only when \(d\ge2\)). Thus exactly the symmetric target base equations in (5) hold, including both middle vertices, both endpoints, and all reflected internal rows. At \(\varepsilon=0\), every base height is zero and \(A_i=B_i=A_0(a)>0\) independent of \(i\); all recursively chosen lengths equal \(L(a)=A_0(a)^{-1}\). For sufficiently small \(\varepsilon\ge0\) they remain positive by continuity. More precisely this positivity and convergence \(\ell_i\to L(a)\) are uniform for \(a\) in any prescribed compact interval: the recursion consists of finitely many continuous operations with denominators bounded away from zero there. For \(d=1\) set the absent \(aS=0\), in which case \(A_0=1/2\) and \(L=2\).

When \(\varepsilon>0\) is sufficiently small, the piecewise-linear base function of heights \(h_i\) at positions \(t_i\) has strictly decreasing slopes, provided \(k\ge3\):
\[
 \frac{h_{i+1}-h_i}{\ell_i}
   =\varepsilon\frac{k-2i}{\ell_i}.
\]
The successive differences of the rescaled slopes tend at \(\varepsilon=0\) to \(-2/L(a)<0\). Because there are finitely many intervals and \(L(a)\) is bounded above and below by positive constants on any compact interval, strict slope decreases hold uniformly there for all sufficiently small positive \(\varepsilon\). When \(k=2\) there is simply one affine interval. This confirms strict base knots as well as the exact raw mass equations at base vertices.

## 5. A single apex parameter closes every remaining equation

For \(d\ge2\) we still need the common apex mass in (5) to be one. At \(\varepsilon=0\), the quantity
\[
 G(a,0):=\sum_{i=1}^{k-1}\ell_i C_i
        =q\,C_0(a)/A_0(a)
\]
depends only on the ratio of two barycentric integrals for the density proportional to \(e^{aS}\) on \(\Delta\). Under the uniform probability law on \(\Delta\) the barycentric vector is Dirichlet\((1,\ldots,1)\); hence \(S\) has Beta\((d-1,2)\) distribution. Symmetry of the two base coordinates and of the \(d-1\) apex coordinates, conditional on \(S\), gives
\[
 \frac{C_0(a)}{A_0(a)}
  =\frac{2}{d-1}\frac{\mathbb E_a S}{1-\mathbb E_a S},                \tag{8}
\]
where \(\mathbb E_a\) is expectation under the exponential tilt \(e^{aS}\) of that beta law. This mean is strictly increasing in \(a\), since its derivative is \(\operatorname{Var}_a(S)>0\). As \(a\to-\infty\) it tends to zero: for any fixed \(\delta>0\), the tilted probability of \(S\ge\delta\) is bounded by a constant times \(e^{a\delta/2}\) using the positive un-tilted probability of \(S\le\delta/2\). At \(a=0\) the beta mean is \((d-1)/(d+1)\), so the ratio in (8) is one. Therefore if \(q>1\) there is a finite negative \(a_*\) with ratio exactly \(1/q\); if \(q=1\) take \(a_*=0\). In either case strict monotonicity provides a fixed compact bracket \([a_-,a_+]\) about \(a_*\) where \(G(a_-,0)<1<G(a_+,0)\). For \(q=1\) choose the upper bracket with \(a_+>0\); the ratio strictly increases past one.

For small positive \(\varepsilon\), the recursively constructed interval lengths are positive uniformly on this bracket and their base slopes have the strict decreases of Section 4. The quantity \(G(a,\varepsilon)=\sum_i\ell_i C_i\) is continuous in \(a,\varepsilon\). The strict inequalities at the bracket endpoints persist for all sufficiently small \(\varepsilon>0\). The intermediate-value theorem therefore supplies \(a=a_\varepsilon\) inside the bracket with \(G(a_\varepsilon,\varepsilon)=1\). All the apex raw equations have now been solved at once, with no perturbative approximation of the weights. For \(d=1\) no apex equations exist and the previous section already suffices.

## 6. Concave tent and exact weighted fit

Let \(\phi\) be the strictly concave piecewise-linear (when \(k\ge3\), meaning strict successive slope changes, not strict concavity within the intervals) interpolation of the base heights on \([t_1,t_k]\). The piecewise affine interpolation on the full simplex \(P\) can be written, with \(\sigma=\sum_j z_j\) and \(\sigma<1\), as
\[
 H(x,z)=(1-\sigma)\phi\big(x/(1-\sigma)\big)+a_\varepsilon\sigma. \tag{9}
\]
Indeed \(z_j\ge0\), \(0\le\sigma\le1\), and at fixed \(z\) the permitted base coordinate \(x/(1-\sigma)\) lies in the base interval. The first term is the perspective of a concave function, hence concave jointly in \(x,z\) on \(\sigma<1\), by the weighted Jensen inequality. At the apex facet \(\sigma=1\), \(x=0\), define \(H=a_\varepsilon\); continuity follows because the bounded \(\phi\) is multiplied by \(1-\sigma\). Concavity extends there by continuity. This is precisely the triangulation interpolation: on cell \(i\), the base argument lies in \([t_i,t_{i+1}]\), where \(\phi\) is affine. For \(d=1\), formula (9) reduces to just \(\phi\). Since \(H\) is itself concave and agrees with all assigned heights, and every candidate concave majorant must dominate each simplex's affine interpolation, it is the actual tent function of these heights.

The masses in (5) equal the raw integer weights in (6). Section 2 therefore proves that \(f=e^H/W\) on \(P\), zero outside, is the exact log-concave MLE for the weighted sample. Its full-dimensional subdivision has exactly \(q=k-1\) cells: on each interval simplex the first coordinate derivative of \(H\) equals the corresponding base slope, and these derivatives change strictly across each adjacent boundary for \(k\ge3\). Thus no neighboring affine cells merge, and, because the slopes are strictly ordered, none of these full-dimensional affine pieces share the same affine function. At \(k=2\) the full simplex is one cell.

## 7. From multiplicities to distinct unit-weight data

Represent each interior base weight two by two identical observations, and all endpoints and apices by one observation. This gives \(W\) observations of equal probability weight, but temporarily repeated interior points. For every interior \(p_i\), replace the pair by \((t_i-\eta,0),(t_i+\eta,0)\) for sufficiently small \(\eta>0\), retaining all other vertices. In dimension one do the analogous replacement. These are distinct points because the original neighboring gaps are positive and \(\eta\) may be less than one third of their minimum. They all lie in the same full-dimensional simplex \(P\) whose extreme vertices are unchanged. The corresponding empirical probability measures \(Q_\eta\) converge in first-Wasserstein (Mallows \(D_1\)) distance to the multiplicity empirical measure \(Q\), by coupling each perturbed observation with its original version, with distance at most \(\eta\).

Use the standard continuity theorem of Dümbgen–Samworth–Schuhmacher, *Approximation by log-concave distributions, with applications to regression*, Ann. Statist. 39 (2011), 702–730, DOI 10.1214/10-AOS853, Theorem 2.15 and Remark 2.16 (https://projecteuclid.org/journals/annals-of-statistics/volume-39/issue-2/Approximation-by-log-concave-distributions-with-applications-to-regression/10.1214/10-AOS853.full). It states continuity of the log-concave projection for \(D_1\)-convergent laws whose limit has finite first moment and full-dimensional convex support, and in Remark 2.16 uniform convergence of the fitted densities on each closed subset of continuity points of the limiting density. These hypotheses hold even though \(Q\) is discrete: its convex support is the full simplex, and it is bounded. In particular the fitted densities \(f_\eta\) converge uniformly on every compact subset of \(\operatorname{int}P\) to \(f=e^H/W\) there. The latter is continuous and strictly positive in the interior, so their logarithms converge uniformly on each such compact subset as well. This is a stability theorem for the actual MLE, not merely a statement about continuity of a fixed triangulation's objective. The source RSU itself uses a point-splitting argument for \(c=2\); here it is applied to a whole sequence of strict knots with an explicit compact-interior stability argument.

To retain at least \(q\) cells, take a line parallel to the base edge inside \(P\). If \(d\ge2\), fix every apex barycentric coordinate equal to \(1/[2(d-1)]\), so \(\sigma=1/2\), and vary the base first coordinate \((1-\sigma)t\). At interior values \(t_1<t<t_k\), this line is strictly inside \(P\): both endpoint barycentric coefficients in the full simplex and all apex ones are positive. In \(d=1\) use the base interval's own interior. Along the line the limiting log-density is a positive multiple of \(\phi(t)\) plus a constant. At each of the \(k-2\) interior knots, choose a small closed interval centered on that knot, lying strictly in the interior and disjoint from the other chosen intervals. Strict base slope changes give a strict midpoint Jensen inequality on each interval. Uniform log-density convergence preserves these finitely many strict inequalities for sufficiently small positive \(\eta\). Thus \(\log f_\eta\) is not affine on any of the \(k-2\) pairwise disjoint intervals.

Each full-dimensional maximal affine cell of \(\log f_\eta\) is convex (a region where the supporting affine plane equals the concave piecewise-affine tent). Its intersection with the test line is an interval or empty. The line is covered by these cells' intersections, and the function is affine on each. Consequently the number of distinct maximal affine intervals of the log-density restricted to this line is at most the number of cells: for each nondegenerate affine interval at least one cell contains a nondegenerate subinterval of it, and no convex cell can contain such subintervals in two distinct maximal affine intervals without the whole intervening segment being affine. The \(k-2\) disjoint strict midpoint inequalities force at least \(k-2\) distinct slope breakpoints in the restricted piecewise-affine concave function, hence at least \(k-1=q\) maximal affine intervals. Therefore the actual unit-weight MLE for the perturbed distinct spanning configuration has at least \(q\ge c\) full-dimensional cells. When \(k=2\) no splitting or breakpoint argument is required. Counting its distinct points using (6) proves (1).

## 8. Combinatorial lower bounds

Any \(n\)-point spanning configuration in \(\mathbb R^d\) has \(n\ge d+1\); the simplex with \(d+1\) vertices has a one-cell fit (indeed its tent is affine, and uniform weights give the constant log-density). The usual regular subdivision construction uses the upper hull of the lifted points \((p_i,y_i)\in\mathbb R^{d+1}\) at their fitted heights. If the lifted convex hull is \(d\)-dimensional, the full support tent is affine and there is one cell. Otherwise its dimension is \(d+1\), its number of vertices is at most \(n\), and the full-dimensional affine cells are projections of its appropriate upper facets. In particular their count is at most its total number of facets, whether these facets are simplicial or not. McMullen's classical upper-bound theorem for convex polytopes states that a \((d+1)\)-dimensional polytope with at most \(n\) vertices has at most as many facets as a cyclic polytope of that dimension with \(n\) vertices, of order \(O_d(n^{\lfloor(d+1)/2\rfloor})\). This gives (2) for fixed dimension; the \(c=1\) case is covered by adjusting constants if needed. In \(d=2\), Euler's bound on a convex polyhedron with \(n\) vertices gives at most \(2n-4\) facets for \(n\ge4\), hence \(c\le2n-4\) when \(c\ge2\). In \(d=1\), a tent with \(n\) distinct ordered sample points has at most \(n-1\) affine intervals, so \(n\ge c+1\). These elementary and classical lower bounds are credited and are not claimed new polyhedral inequalities. Together with (1) they yield sharp order in dimensions one and two, and a general quantitative pair of bounds responding to RSU Problem 5.7.

## 9. Prior and limits

Original RSU Theorems 1.2, 5.1, 5.3, and Problem 5.7 directly checked in arXiv1704.01910v2 (2022 revision). Their weighted subdivision surjectivity theorem is prior, and their proof of Theorem 5.3 splits one double-weight point to get at least two cells. We use the same legitimate perturbation principle across arbitrarily many points, but supply an inverse-length construction giving the specific raw integer weights \(1,2,\ldots,2,1\) and apex weights one, and prove persistence of an unbounded cell count. Standard log-concave MLE existence/uniqueness, fixed-triangulation likelihood gradients, perspective concavity, Dirichlet simplex integration, projection continuity and McMullen's theorem are explicitly prior.

Live exact repository search for 1704.01910 returned zero before investment. Conventional current exact searches for Problem 5.7, \(n(c,d)\), the minimum equally weighted cell count, and author follow-ups find the primary source and general log-concave MLE knot/continuity literature, not this explicit arbitrary-cell upper construction. MathRepo's current source-problem list includes Problem 5.8 (a different question), and is not a certificate of current unresolved status. Specialty searches and full archives remain incomplete; no first-priority or external-acceptance claim. No exact optimal constant or exact value of \(n(c,d)\) for general \(c>1\) is claimed, nor the sharp large-\(c\) exponent in \(d\ge3\). The construction deals with genuine fitted cells, not refined triangulations, and every final observation is distinct and equally weighted.
