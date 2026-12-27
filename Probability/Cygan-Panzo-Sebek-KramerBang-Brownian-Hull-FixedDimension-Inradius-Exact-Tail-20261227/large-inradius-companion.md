# Exact opposite-tail rate for Brownian hull inradius: shortest enclosure curves and Schilder transfer

Prior-derived stochastic companion, 27 December 2026. Related source program: Cygan–Panzo–Šebek, *Bounds on the size of the convex hull of planar Brownian motion and related inverse processes*, JKMS 62 (2025), 1265–1295, arXiv:2307.09440; Kramer-Bang–Panzo–Šebek, *Improved bounds on the inradius and inverse inradius process of the convex hull of planar Brownian motion*, arXiv:2607.26944v1, physical p.2 Eq. (1). Our separate small-inradius Hersch–Protter manuscript gives the exact opposite (small radius/large inverse-time) coefficient, not the coefficient here. This note computes the large-radius/short inverse-time logarithmic coefficient and the forward upper-envelope iterated-logarithm law by transferring explicitly credited deterministic geometry. No new shortest-curve theorem or source conjecture disproof is claimed.

## 1. All fixed dimensions: exact variational coefficient

Let \(r(K)\) be the free-center Euclidean inradius of a nonempty compact convex set. For any fixed d≥1 define
\[
L_d^{o}=\inf\{\operatorname{length}(\gamma):\gamma:[0,1]\to\mathbb R^d\text{ rectifiable continuous},\ r(\operatorname{conv}\gamma)\ge1\},
\]
and \(L_d^{c}\) by requiring additionally \(\gamma(0)=\gamma(1)\). These infima are unchanged if \(\gamma(0)=0\) is required, by translation invariance of free-center inradius. Both infima are finite and positive, and attained: for finiteness visit finitely many vertices of a suitably scaled cube, closing the path if needed; positivity follows because the path's diameter is at least 2 and at most its length. Translate to start at zero and use constant-speed reparameterization of a minimizing sequence, uniformly Lipschitz bounded; Arzelà–Ascoli, lower semicontinuity of length, and continuity of the inradius functional give an admissible minimizer. Every minimizer has inradius exactly 1, by rescaling otherwise.

Let \(B\) be standard d-dimensional Brownian motion (generator Δ/2), started at 0, with fixed horizon T>0, or instead standard Brownian bridge from 0 to 0 of length T. Let \(R_T=r(\operatorname{conv}B[0,T])\), where the type label \(\eta=o,c\) refers respectively to motion and bridge. Then
\[
\boxed{\lim_{u\to\infty}u^{-2}\log\mathbb P(R_T\ge u)=
-\frac{(L_d^{\eta})^2}{2T}.}\tag{1}
\]
The same limit holds with strict \(R_T>u\). For actual motion write \(R(t)=r(\operatorname{conv}B[0,t])\), \(\Theta(y)=\inf\{t:R(t)>y\}\) (y>0). Thus
\[
\boxed{\lim_{t\downarrow0}t\log\mathbb P(\Theta(y)<t)=
-\frac{y^2(L_d^o)^2}{2},\quad
\limsup_{t\to\infty}\frac{R(t)}{\sqrt{2t\log\log t}}=\frac1{L_d^o}\quad\text{a.s.}}\tag{2}
\]
Also
\[
\liminf_{y\to\infty}\frac{\Theta(y)\log\log y}{y^2}=\frac{(L_d^o)^2}{2}\quad\text{a.s.}\tag{3}
\]
The inverse-time limit is for the actual growing hull of Brownian motion, not a family of separately sampled Brownian bridges.

The deterministic constants explicitly known in low dimensions give:
\[
\begin{array}{c|c|c|c}
d,\text{type}&L_d^\eta&\lim u^{-2}\log\mathbb P(R_T\ge u)&\text{constant-speed minimizing trace}\\
1,\text{motion}&2&-2/T&\text{segment of length 2}\\
1,\text{bridge}&4&-8/T&\text{segment traversed twice}\\
2,\text{motion}&\pi+2&-(\pi+2)^2/(2T)&\text{unit semicircle with two unit tangent legs}\\
2,\text{bridge}&2\pi&-2\pi^2/T&\text{unit circle}\\
3,\text{bridge}&4\pi&-8\pi^2/T&\text{Ghomi–Wenk baseball curve}
\end{array}\tag{4}
\]
All curves may be translated to start at 0. The d=1 result is classical from the range distribution; here it is included only for completeness. The d=3 open-curve exact constant and d≥4 exact constants are not determined by this note.

For all d in both types there are universal c,C>0 with \(c\,d^{3/2}\le L_d^\eta\le C\,d^{3/2}\), so the fixed-d rate coefficients have sharp dimension order d³. The lower is the Nazarov estimate cited and proved in the appendix of Ghomi–Wenk's paper (Theorem 5.1 in arXiv2209.05988v2; applies to arbitrary curves). For the upper, the scaled cross-polytope with vertices ±√d e_i contains the unit ball because \(\sum|x_i|\le\sqrt d |x|\); visit its 2d vertices in any order, then close if required. Each intervertex edge has Euclidean length at most 2√d, so length ≤4d^(3/2). This reproduces a known geometric order, not a new bound on deterministic inspection curves. The probability limits here are ordered: first u→∞ or t↓0 at each fixed d, not a high-dimensional joint-scale LDP.

## 2. Exact deterministic inputs and physical matching

For d=1, diameter is twice inradius. A continuous path enclosing unit interval has length ≥2, and a closed path must traverse between extremal points and back, hence length ≥4; these are attained.

For d=2 motion, use Vance Faber, Jan Mycielski and Paul S. Pedersen, *On the shortest curve which meets all the lines which meet a circle*, Ann. Polon. Math. 44 (1984), 249–266, DOI 10.4064/ap-44-3-249-266. Their result gives exact minimal rectifiable path length π+2 to intersect every line meeting the unit circle, attained by a semicircle with tangent unit legs. Primary publisher entry https://www.impan.pl/en/publishing-house/journals-and-series/annales-polonici-mathematici/all/44/3/104539/on-the-shortest-curve-which-meets-all-the-lines-which-meet-a-circle directly checked, but its full-PDF link could not be retrieved through the search tool. The exact theorem and minimizing shape are stated in the zbMATH review https://portal.mardi4nfdi.de/wiki/On_the_shortest_curve_which_meets_all_the_lines_which_meet_a_circle and in the recent independent primary preprint Dave Goel, *The Miranda–Paolini–Stepanov (2006) Horseshoe Conjecture Is True*, Hexagon 2612.00770v2, physical p.4 Corollary 1.2, https://hexagonmath.org/pdf/2612.00770v2, which reproduces the lower and credits FMP's uniqueness. We rely on the classical FMP theorem, not acceptance of the recent horseshoe-conjecture solution.

The precise equivalence needed is elementary. For a continuous path Γ, every scalar projection u·Γ is a closed interval by the intermediate-value property. If the unit disk centered at c belongs to its convex hull, then this interval contains [u·c−1,u·c+1] for every unit u. Thus the original path, even if it does not touch the disk itself, intersects every line with normal u through the disk. Conversely line intersection for all such lines implies these projection inclusions and hence disk containment by support halfspaces. Lines intersecting the circle are exactly those intersecting its closed disk. Translating the arbitrary center to c=0 puts us in the literal classical theorem. An explicit minimizing horseshoe is the lower unit semicircle from (−1,0) to (1,0) plus vertical tangent legs up to (−1,1),(1,1). Its hull contains the full unit disk, its length is π+2, and its inradius cannot exceed 1 (the entire hull lies between y=−1 and y=1). No requirement that the Brownian origin be the disk center is imposed. A fixed-origin inradius would be a meaningfully different rare event.

For d=2 bridge, a closed path's length is at least perimeter of its convex hull: integrate the elementary variation bound \(\operatorname{Var}(u\cdot\gamma)\ge2(\max u\cdot\gamma-\min u\cdot\gamma)\) over directions, and use Cauchy's perimeter formula and the identity \(\int_0^\pi|u_\theta\cdot v|d\theta=2|v|\). A convex hull containing a unit disk has perimeter at least 2π by the same support-width formula, attained by the circle. Equality in the lower bound on perimeter forces all widths equal to the disk's widths; since containment holds, both opposed supports must agree with the disk in each direction, hence the hull is the disk. Its extreme circle points all belong to the compact trace. Therefore a closed rectifiable length-2π minimizer traces the circle once (up to orientation and constant-speed parametrization), rather than an interior excursion. One can also avoid asserting uniqueness and use the set of all shortest curves in the shape argument below.

For d=3 bridge, Mohammad Ghomi and James Wenk, *Shortest closed curve to contain a sphere in its convex hull*, Bull. London Math. Soc. (2024), DOI 10.1112/blms.13066, arXiv:2209.05988v2 physical p.1 Theorem 1.1, https://arxiv.org/pdf/2209.05988. Their theorem gives L≥4πr for **any** closed rectifiable curve, where r is the inradius of its convex hull. It drops the earlier Zalgaller-inspection restriction that the curve itself stay outside the inscribed sphere. The equality curve is the baseball curve consisting of four successive length-π semicircles on a sphere of radius √2. This is exactly the unconstrained Cameron–Martin curve class used for the bridge here. No extension to open spatial curves is inferred from the closed theorem. The appendix's all-d Nazarov bound and cross-polytope construction are separately prior.

## 3. Stochastic transfer and limiting optimal shapes

For any continuous path x, the Hausdorff distance of its image hull from that of y is at most \(\|x-y\|_\infty\): couple each convex combination of x(t_i) to the same combination of y(t_i). Inradius is 1-Lipschitz for compact convex sets in Hausdorff distance, directly from the representation \(r(K)=\sup_c\inf_{|v|=1}(h_K(v)-c\cdot v)\). Thus the radius is a continuous functional of the whole path, including degenerate hulls.

Schilder's classical Gaussian LDP on \(C([0,T],\mathbb R^d)\) for B/u, at speed u², has good rate
\[
I(h)=\tfrac12\int_0^T|\dot h(s)|^2ds
\]
for absolutely continuous h with h(0)=0 and square-integrable derivative, infinite otherwise. For a standard bridge, apply the continuous linear map \(h(s)\mapsto h(s)-(s/T)h(T)\) to standard motion and contract. Given an absolutely continuous candidate g with g(0)=g(T)=0, the preimages are \(g(s)+(s/T)v\), whose energy is \(I(g)+|v|^2/(2T)\) because the integral of \(\dot g\) is zero. Therefore the bridge rate is the same energy with the return constraint.

On either class, Cauchy–Schwarz implies \(I(h)\ge\ell(h)^2/(2T)\). For a radius-at-least-1 path this lower is \((L_d^\eta)^2/(2T)\). Translate a shortest deterministic curve to start at zero and parameterize it with constant speed over [0,T]; this attains the energy bound, with radius exactly 1. Scaling by (1+δ) gives radius strictly greater than 1 at energy arbitrarily close to the minimum. The closed LDP upper and open LDP lower thus match in both threshold conventions, proving (1). This is precisely the classical geometry-to-Schilder bridge; the rare event is not confused with area/perimeter or a fixed-origin disk constraint. If the covariance is σ²I instead of I for scalar σ>0, the displayed tail coefficients divide by σ², and the Strassen upper constant multiplies by σ. No explicit all-d anisotropic shortest-ellipsoid value is claimed.

Moreover, conditional on \(R_T\ge u\), the normalized random path B/u concentrates in supremum norm near the nonempty compact set \(\mathcal M\) of constant-speed shortest paths starting at zero with the appropriate endpoint constraint. To prove this, for any fixed δ>0 minimize the good rate on the closed set \(\{r\ge1,\operatorname{dist}_\infty(h,\mathcal M)\ge\delta\}\). Its infimum is strictly greater than the global minimum, since an approximating sequence of bounded rate has a convergent subsequence and the limit would be a shortest constant-speed curve. The LDP upper on this set divided by the probability asymptotic (1) is exponentially small at speed u². The same conclusion holds conditional on strict \(R_T>u\). This identifies the actual minimizing traces of (4) where deterministic equality is established. It does not assert concentration on a single orientation or phase, nor a prefactor or fluctuation scale.

## 4. Inverse small-time and upper-envelope path law

The radius process for actual motion is continuous and nondecreasing by continuity of the path and the Hausdorff Lipschitz inradius property. With the source's strict-exceedance inverse, \(\{\Theta(y)<t\}=\{R(t)>y\}\): if exceedance occurs at or before a time strictly earlier than t, monotonicity suffices, and if R(t)>y, continuity ensures exceedance already before t. The same equivalence follows directly from the definition of the infimum and openness of the exceedance set. Brownian scaling gives \(R(t)\overset d=\sqrt t R(1)\). Substitute u=y/√t into (1) to get exactly the first limit of (2). For nonstrict inverse events the same logarithmic coefficient follows by sandwiching between nearby strict-time events and letting the time factor tend to one.

The classical functional Strassen LIL for standard d-dimensional Brownian motion says that almost surely the cluster set of paths \(s\mapsto B(ts)/\sqrt{2t\log\log t}\), s∈[0,1], in the uniform norm as t→∞ is the compact unit energy ball \(\{h(0)=0,\ \int_0^1|\dot h|^2\le1\}\), with relative compactness. The radius functional is continuous, so its upper envelope is the maximum of the radius over this ball. By Cauchy–Schwarz every such h has length at most 1, hence radius at most \(1/L_d^o\) by the definition and homogeneity. A constant-speed length-L_d^o minimizing curve scaled by 1/L_d^o belongs to the energy ball and attains that radius. Thus (2)'s second limit follows. This is the usual upper-envelope Strassen normalization; the opposite Chung-type lower-envelope was established separately via Hersch–Protter small-ball bounds rather than claimed from Strassen.

For (3), combine the just-proved upper-envelope with the lower-envelope positive bound of the separate Hersch–Protter note (or any eventual polynomial lower: finite-support radius tail gives this via geometric-time Borel–Cantelli). In particular almost surely \(c\sqrt{t/\log\log t}\le R(t)\le C\sqrt{t\log\log t}\) eventually, so \(R(t)\to\infty\) and \(\log\log R(t)/\log\log t\to1\). For \(s=\Theta(y)<\infty\), continuity gives R(s)=y, including a possible plateau at the threshold. The upper-envelope bound \(R(s)\le(1/L_d^o+\delta)\sqrt{2s\log\log s}\) eventually yields \(\liminf \Theta(y)\log\log y/y^2\ge (L_d^o)^2/2\). For the reverse, take times t_n→∞ along the forward limsup and let y_n=(1−1/n)R(t_n). Then Θ(y_n)<t_n by strict exceedance and continuity, and \(\log\log y_n/\log\log t_n\to1\). Hence the inverse liminf is at most (L_d^o)^2/2. Choosing y_n strictly below the radius, rather than equal, is essential because of the strict inverse and possible plateaus.

## 5. Prior and disposition

The entire deterministic shortest-curve input is prior: Faber–Mycielski–Pedersen (1984), Ghomi–Wenk (2024), Nazarov's estimate in their appendix, and classical planar perimeter inequalities. Schilder and Strassen are also prior, and Akopyan–Vysotsky, *Large deviations of convex hulls of planar random walks and Brownian motions*, AHL (2021) DOI10.5802/ahl.100 provides a directly related variational method for area/perimeter. The present note only assembles a prior-derived exact stochastic inradius coefficient, corresponding conditional minimizing shapes, and inverse/LIL consequences. Conventional search and live repo searches for Brownian-hull inradius Schilder, large-tail or inverse-small-time and source IDs found no exact result matching these formulas, but this is not exhaustive priority certification. The high-dimensional order and nonsharp bounds in the separate Dec26 Panzo–Socher manuscript are prior within this program. The recent Hexagon opaque-disk corollary is expressly credited as an independent primary record of the classical 1984 value; no claim to solve the horseshoe conjecture. This note does not count as a new geometry theorem, a named-source solution, or external peer-reviewed evidence. No public action.
