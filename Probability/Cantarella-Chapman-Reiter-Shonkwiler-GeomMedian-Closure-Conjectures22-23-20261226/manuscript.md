# Geometric-median closure of random polygons: exact total-variation limit, length-heterogeneity obstruction, and asymptotic local equivalence

**Review status:** Independently checked by separate internal mathematical audit(s); original frozen source SHA256 `51c70f857236c4cfdbcc5a558a09affc9623831eee08140714da3d5f71fa69ce`. No external peer review or settled priority. 

Internally audited research theorem, 26 December 2026. Source: J. Cantarella, K. Chapman, P. Reiter and C. Shonkwiler, *Open and closed random walks with fixed edgelengths in R^d*, arXiv:1806.00079, J. Phys. A 51 (2018), 434002, DOI 10.1088/1751-8121/aade0a. Current primary PDF https://arxiv.org/pdf/1806.00079, Defs3–4 pp4–5 and §6 pp22–25. The source's Conjecture22 p23 asks convergence of the geometric-median closure pushforward from the open-arm product measure to the standard closed-polygon measure, explicitly defined as induced Riemannian volume p22. Conjecture23 p25 concerns local knotting of short arcs. Their numerical examples are equilateral, but the literal statement uses arbitrary length vector w. We establish total-variation convergence for equilateral and uniformly asymptotically equilateral length sequences, and the exact obstruction for a heterogeneous bounded length array. We also obtain uniform asymptotic equivalence of all short-arc events, proving the local-event assertion in the rigorous k=o(n) regime for bounded positive lengths, without relying on Conjecture22.

Related prior: Cantarella–Schumacher, *CoBarS: Fast reweighted sampling for polygon spaces in any dimension*, arXiv:2310.19134, SIAM J. Appl. Algebra Geom. (2024), DOI10.1137/23M1620740, develops an exact importance weighting for the different Möbius/conformal-barycenter closure map. Their earlier conformal barycenter work arXiv:2004.03958 is also distinct. We credit these as adjacent inverse-coordinate and reweighting methods; our map is the original Euclidean geometric median, not Möbius. Conventional exact author/title/conjecture searches and exact internal GitHub arXiv ID search produced no identical result; MathDB entry 339399 lists the conjecture. Comprehensive specialist priority remains provisional; no external acceptance asserted.

## 1. Statement

Fix d≥2. For each n take lengths w_i=w_{ni} satisfying fixed 0<a≤w_i≤b<∞. Write
\[
 m_{1,n}=n^{-1}\sum_iw_i,\quad m_{2,n}=n^{-1}\sum_iw_i^2,
 \qquad c_n=m_{1,n}^2/m_{2,n}.
\]
Let U_i be iid uniform directions on S^{d−1}, and let x be the weighted geometric median minimizing ∑w_i|U_i−x|. When it is unique and not a sample point, define V_i=(U_i−x)/|U_i−x|; then ∑w_i V_i=0. This agrees with the source (their normalization of weights by total length does not affect the minimizer). Denote by P_n the pushforward of the restricted product probability under this map, i.e. a subprobability on the closure manifold M_n. Denote by Q_n the normalized induced Riemannian volume for the original edge vectors (w_i V_i), as in the source. The metric on direction coordinates is ∑w_i² |dv_i|². For n sufficiently large the regular part of M_n has positive finite volume; measure-zero singularities are handled below.

Along every subsequence on which c_n→c∈(0,1],
\[
 P_n(M_n)\to1,\qquad
 d_{\mathrm{TV}}(P_n/P_n(M_n),Q_n)\to
 1-E\min\{1,c^{d/2}\exp((1-c)Z/2)\},
 \tag{1}
\]
where Z has chi-square law with d degrees of freedom. Equivalently the limit is one half E|c^{d/2}e^{(1-c)Z/2}−1|. In particular convergence in total variation occurs if and only if c_n→1, equivalently the length variance divided by second moment tends to zero. Equilateral arrays give exactly c_n=1. For half the edges of length 1 and half of length 2, c_n→9/10; (1) is strictly positive. This is a counterexample to the literal heterogeneous-length convergence conjecture, including a bounded test distinguishing the models, not just a failure of a strong metric (see §6). In the absence of a limit c_n the conclusion holds subsequentially and completely classifies vanishing total variation for these bounded arrays.

For any selection of k_n=o(n) edge indices, let the projection of Q_n onto those directions be Q_{n,I}. Then
\[
 d_{\mathrm{TV}}(Q_{n,I},\sigma^{\otimes k_n})\longrightarrow0,
 \tag{2}
\]
uniformly over the selected indices, with σ the uniform sphere probability. Consequently the probabilities of any event depending only on a k_n-edge subarc of a randomly closed versus open arm differ by o(1), uniformly over events and index choices. This includes the source's r-local knot event defined on the subarc in d=3, for any r (even n-dependent). If a different knot event involves unselected edges, (2) does not claim its convergence. This is absolute difference convergence, not necessarily a ratio when both probabilities vanish.

## 2. Uniform local central limit theorem and the bridge measure

Let A be any subset of m indices, \(\mathcal S_A=\sum_{i\in A}w_i U_i\), \(V_A=\sum_{i\in A}w_i^2\). For m tending to infinity, uniformly in choices of weights in [a,b], the density p_A satisfies
\[
 \sup_{y\in\mathbb R^d}\left|
 V_A^{d/2}p_A(\sqrt{V_A}\,y)
 - \left(\frac d{2\pi}\right)^{d/2}e^{-d|y|^2/2}
 \right|\to0.
 \tag{3}
\]
In particular sup p_A≤C m^{−d/2} for large m. Here is a proof. The sphere characteristic function φ(t)=E e^{it·U} is real, even, equals 1−|t|²/(2d)+O(|t|⁴) near zero, and |φ(t)|<1 for t≠0 because t·U is continuously distributed when d≥2. The spherical Fourier integral (or the elementary Bessel formula \(φ(t)=\Gamma(d/2)(2/|t|)^{d/2-1}J_{d/2-1}(|t|)\)) gives |φ(t)|≤C_d(1+|t|)^{-(d-1)/2}. The elementary large-argument Bessel bound follows, for example, from its standard fixed-order stationary-phase asymptotic; only this upper estimate is used. The product of these characteristic functions is integrable for sufficiently large m. Under Fourier scaling by √V_A, bounded t converges to exp(−|t|²/(2d)) uniformly in length arrays, because the fourth-order error sum is O(|t|⁴/m). On the range |t|≤δ√V_A a Gaussian upper dominates, by the near-zero estimate uniformly for all w_i. On the remaining unscaled-frequency compact annulus δ≤|t|≤R one has a uniform factor <1 to power m, times only polynomial scaling. On |t|>R take R large and use C'|t|^{-(d−1)/2}; integration is exponentially small after multiplying by V_A^{d/2} (choose C'R^{-(d−1)/2}<1/2, then integrate radial powers). Hence scaled characteristic functions converge in L¹ to the Gaussian, which proves the uniform density statement (3). All constants depend only on a,b,d.

Let F(v)=∑w_i v_i on the product of unit spheres. The regular part of F^{-1}(0) is precisely the tuples not all collinear: derivative range is the sum of tangent spaces v_i^\perp, so a vector orthogonal to its image must be parallel to each v_i. For measure calculations first use unit-sphere product metric, its surface measure dσ_unit on the regular fiber, with coarea Jacobian \(J_u(v)=\sqrt{\det(\sum_i w_i^2(I-v_iv_i^\top))}\). Normalization of the ambient product probability contributes \(\omega_{d-1}^{-n}\), where ω_{d-1} is the total surface area of S^{d−1}. Define the probability bridge
\[
 dB_n(v)=\frac{\omega_{d-1}^{-n}}
 {p_{[n]}(0)J_u(v)}\,d\sigma_{\rm unit}(v).
 \tag{4}
\]
Here p_{[n]} is the ordinary density of the weighted sum of independent sphere directions, and p_{[n]}(0)>0 for large n by (3). We justify the exact equality of the fiber normalization to p_{[n]}(0), rather than use generic coarea only at almost every level. Split the indices into two blocks A,C, both of linear size. The critical values of F_C are the finitely many spheres of radii |\sum_{i∈C}\pm w_i| (including possible zero). Since F_A has a density, its negative hits this set with probability zero. On the regular subset where F_C is a submersion, coarea in the C coordinates followed by integration over A gives, at total level 0, integral \(\int p_C(-F_A(v_A))\,d\sigma^{\otimes A}\). This follows in local submersion coordinates directly by Fubini; for regular C values the conditional surface integral equals its continuous density (compact domain, submersion at every point of such a fiber), and the exceptional total A values have zero ambient A probability. The part of the global regular fiber where C is collinear has zero induced surface area: it is contained in the finite choices of signs times a product of A directions and one common C direction, of dimension at most (|A|+1)(d−1), strictly less than n(d−1)−d for large n. It also has zero coarea-weighted area on the regular fiber where J_u>0. Thus the integral is exactly the convolution p_{[n]}(0). The globally singular all-collinear part likewise has Hausdorff dimension ≤d−1 and zero surface measure. These arguments apply to any splitting with both blocks large enough and also give the exact bridge marginal formula
\[
 \frac{d B_{n,A}}{d \sigma^{\otimes A}}(v_A)
 =\frac{p_C(-F_A(v_A))}{p_{[n]}(0)}.
 \tag{5}
\]
For small A and large C, possible exceptional C critical values might carry A-probability (e.g. |A|=1). Formula (5) for such A follows by enlarging A to a block A' of linear size and then integrating its independent remaining coordinates, whose weighted sum has a density. This yields the same convolution density p_C, which is continuous by Fourier integrability. Therefore it is valid also for any k=o(n) selections.

In the actual product metric of edge vectors, the coarea Jacobian of F becomes
\[
 J_w(v)=\sqrt{\det(\sum_i(I-v_iv_i^\top))}.
\]
Indeed each weighted tangent unit vector is 1/w_i times the corresponding unit-sphere tangent, canceling w_i in the derivative. The ambient edge-volume measure differs from the unit product volume by constant ∏ w_i^{d−1}. Thus applying coarea in both metrics on each regular patch yields
\[
 \frac{dQ_n}{dB_n}(v)=\frac{J_w(v)}{E_{B_n}J_w}.
 \tag{6}
\]
The normalization is finite because J_w≤n^{d/2}, and positive on the regular fiber. The particular metric and bridge distinction are essential; (4) alone is not exactly the source's Riemannian volume.

## 3. Bridge concentration and a mixed conditional CLT

Split [n] into two deterministic halves of near-equal size. Formula (5), (3), and p_{[n]}(0)≥c n^{-d/2} show that the law of each half under B_n is bounded in density by a fixed constant relative to its independent product law. Under the latter law, Chebyshev's inequality applied entrywise to matrices v_iv_i^\top and to w_i v_iv_i^\top gives concentration of their sums about \(\sum I/d\) and \(\sum w_i I/d\) respectively, with error o(n) in probability (weights uniformly bounded). Transfer the two half estimates using the density domination and add them. Under B_n,
\[
 n^{-1}\sum_i v_iv_i^\top\to I/d,\qquad
 n^{-1}\sum_i w_i v_iv_i^\top - m_{1,n} I/d\to0
 \tag{7}
\]
in probability. Therefore J_w/n^{d/2}→((d−1)/d)^{d/2} in probability and in L¹ by boundedness. From (6), Q_n and B_n tend to each other in total variation.

Take a subsequence with m_{1,n}→m_1, m_{2,n}→m_2 (positive and finite). Set G_n=n^{-1/2}\sum_i v_i. Under B_n,
\[
 G_n\Rightarrow G\sim N\left(0,\frac{1-c}{d}I\right),
 \quad c=m_1^2/m_2.
 \tag{8}
\]
The degenerate Gaussian c=1 is permitted. To prove this use the mixed Fourier density at total weighted sum zero:
\[
 E_{B_n}e^{i\theta\cdot G_n}
 =\frac{(2\pi)^{-d}}{p_{[n]}(0)}
 \int_{\mathbb R^d}\prod_i\phi(\theta/\sqrt n+w_i t)\,dt.
 \tag{9}
\]
For exact justification of the fiber evaluation with the exponential test, split into two large blocks as above. The complex-weighted pushforward of each block has a continuous density obtained by its integrable mixed product characteristic function, and agrees with its regular-fiber surface integral by the same submersion argument. Fubini at level zero is valid, exceptional levels null and the collinear-block part negligible. Fourier inversion then gives (9). Under t=z/√n, for fixed θ,z the product tends to
\[
 \exp\left[-\frac{|\theta|^2+2m_1\theta\cdot z+m_2|z|^2}{2d}\right].
\]
The integration tails follow the proof of (3): for |t| small, \(\sum_i|\theta/\sqrt n+w_i t|^2\ge (a^2/2)n|t|^2-|\theta|^2\) by the elementary squared triangle bound, so scaled integrand dominated by \(C_\theta e^{-c'|z|^2}\). On a fixed unscaled annulus away from zero the θ-shift vanishes and the uniform strict characteristic-function gap persists. Beyond a sufficiently large R, |\theta/√n+w_i t|≥a|t|/2, so polynomial decay to power n gives exponential integral tail. The denominator corresponds to θ=0. Completing the square in the Gaussian z integral proves characteristic convergence to exp(−(1−c)|θ|²/(2d)), giving (8).

## 4. Exact inverse geometric-median chart and its density

For v in the regular closed fiber and x in the open Euclidean unit ball set
\[
 z_i=x\cdot v_i,\quad q=|x|^2,\quad
 r_i=\sqrt{1-q+z_i^2}-z_i>0,\qquad u_i=x+r_i v_i.
 \tag{10}
\]
Then |u_i|=1 and \(\sum_i w_i(u_i-x)/|u_i-x|=\sum_iw_i v_i=0\). The function ∑w_i|u_i-x'| of x' is convex, differentiable at x, and has zero gradient there. It is strictly convex along a segment between two distinct minimizers unless all u_i lie on the line of that segment (equality in the triangle inequality at each term). In the latter case their convex hull is a line segment, the minimizer x lies in that hull, and all v_i would be collinear. Hence x is the unique geometric median and the resulting arm is median-closeable. Conversely, the median of a noncollinear cloud lies in the convex hull of its sample points (orthogonal projection strictly reduces distance outside), and if it is not a point of the unit sphere, lies in the open ball. On the sphere the convex hull only contains sample points themselves, by strict convexity of the unit ball. Thus every regular median-closeable arm is recovered uniquely by (10). Collinear original clouds have zero product probability, being contained in a finite set of sign patterns times S^{d−1}; a collinear closed cloud would force all u_i along a line through x, so also has zero product probability. The smoothness of the inverse chart follows from the implicit function theorem, with positive definite Hessian
\[
 H(x,v)=\sum_i\frac{w_i}{r_i}(I-v_iv_i^\top),
 \tag{11}
\]
since not all v_i collinear. This chart covers the support of P_n up to null sets, with no assumption about its total mass.

For fixed x the map v_i→u_i from S^{d−1} to itself is a diffeomorphism, its sphere area Jacobian
\[
 J_i(x,v_i)=\frac{r_i^{d-1}}{\sqrt{1-q+z_i^2}}.
 \tag{12}
\]
Indeed radial projection about x has solid-angle Jacobian \( (u_i\cdot v_i)/r_i^{d-1}\) from the target sphere's tangent area to direction area. This is obtained by projecting the tangent area element onto v_i^\perp (factor |u_i·v_i|) and dividing each of its d−1 dimensions by r_i. Here u_i·v_i=r_i+z_i=√(1−q+z_i²)>0. Its reciprocal is (12).

We record the exact chart measure factor rigorously using local coordinates. For fixed x, let v=(u_i−x)/|u_i−x| and F(v)=∑w_i v_i. The ambient transformation (x,v)↦(x,u) has determinant ∏J_i on product sphere tangent measure, since it is triangular with x unchanged. At a regular fiber choose submersion coordinates (η,z) for v with z=F(v); at z=0 the ambient sphere volume becomes \(d\sigma_{\rm unit}(v)\,dz/J_u(v)\) in this parametrization. On the other hand change (x,u) to (z,u) with z=F(v(x,u)). Its determinant in the x coordinates is the absolute value of det(−H)=det H, as differentiation at fixed u gives derivative of each normalized direction −(I−v_iv_i^\top)/r_i. Thus, comparing the two volume transformations and restricting z=0 gives
\[
 d\operatorname{vol}_{\rm unit}(u)
 =\frac{\det H(x,v)\prod_iJ_i(x,v_i)}{J_u(v)}
   \,dx\,d\sigma_{\rm unit}(v)
\]
on the equal-dimension chart B^d×M_n^{reg}. Concretely the equality follows by writing the volume element in (x,η,z), changing to (u,z), and canceling the common dz factor; all maps differentiable with nonzero local determinants. Multiplying by ω_{d-1}^{−n} and integrating over x yields the exact Radon–Nikodym density of the subprobability P_n relative to B_n:
\[
 f_n(v)=p_{[n]}(0)\int_{|x|<1}\det H(x,v)\prod_iJ_i(x,v_i)\,dx.
 \tag{13}
\]
In particular ∫ f_n dB_n=P_n(M_n)≤1. We do not need a uniform upper bound on this integral over atypical polygons near the chart boundary.

## 5. Local Laplace integral and mass saturation

For fixed R let f_n^R denote (13) restricted to |x|≤R/√n, for n>R². Write x=t/√n. Uniformly on this t-ball and all v_i, Taylor expansion of (10) gives
\[
 \log r_i=\tfrac12\log(1-q)
 -\operatorname{arsinh}(z_i/\sqrt{1-q})
 =-z_i-\tfrac12 q+O_R(n^{-3/2}).
\]
The other denominator term in (12) has log \(\frac12\log(1-q+z_i^2)=(-q+z_i^2)/2+O_R(n^{-2})\). Consequently
\[
 \sum_i\log J_i
 =-(d-1)t\cdot G_n-\frac{d-2}{2}|t|^2
 -\frac12 t^\top\left(n^{-1}\sum_i v_iv_i^\top\right)t
 +O_R(n^{-1/2}).
 \tag{14}
\]
This linear term is unweighted, even though the closure condition is weighted. It vanishes identically in the equilateral case; its nonzero random limit determines the heterogeneity bias.

From (7), uniformly |t|≤R in B_n-probability,
\[
 H(t/\sqrt n,v)/n\to m_1(d-1)I/d,
\]
since r_i=1+O_R(n^{-1/2}) deterministically and weights are bounded. Equations (3), (7), (8), (14) imply joint convergence in distribution
\[
 (G_n,f_n^R)\Rightarrow (G,D_R(G)),
\]
where
\[
 D_R(g)=
 \left(\frac d{2\pi m_2}\right)^{d/2}
 \left(\frac{m_1(d-1)}d\right)^d
 \int_{|t|\le R}
  \exp\left[-(d-1)t\cdot g-\frac{(d-1)^2}{2d}|t|^2\right]dt .
 \tag{15}
\]
Indeed n^{d/2}p_{[n]}(0) tends to the first constant by (3), det H/n^d tends to the second factor by (7), the rescaled dx contributes n^{-d/2}, and the uniform errors vanish on |t|≤R in probability after restricting |G_n| to a sufficiently large fixed compact set (tight by (8)). The remaining integral is continuous in g, proving joint convergence.

The Gaussian integral gives the monotone R→∞ limit
\[
 D(g)=c^{d/2}e^{d|g|^2/2}.
 \tag{16}
\]
For G in (8), d|G|²=(1−c)Z and E D(G)=1 by the chi-square moment generating identity (also when c=1). This identity forces the near-origin lower bound to saturate the total mass. Specifically f_n≥f_n^R≥0, ∫f_n≤1 and by convergence in distribution of f_n^R and nonnegativity,
\[
 \liminf_n E_{B_n} f_n^R\ge E D_R(G).
\]
As R→∞ the latter increases to 1. It follows that P_n(M_n)→1 and \(\limsup_n E(f_n-f_n^R)\le1-E D_R(G)\). For the bounded 1-Lipschitz function min(1,y),
\[
 E\min(1,f_n^R)\le E\min(1,f_n)
 \le E\min(1,f_n^R)+E(f_n-f_n^R).
\]
The outer terms converge or are bounded by (15); passing R→∞ yields E min(1,f_n)→E min(1,D(G)). Replacing f_n by its normalization changes this expression by at most |1−P_n(M_n)|. Thus the total variation distance between normalized P_n and B_n tends to \(1-E\min(1,D(G))\). Equation (6) and (7) transfer it to Q_n, proving (1) along subsequences with both m_{1,n},m_{2,n} convergent. Since those values live in compact positive intervals and the expression only depends on c_n, every subsequence with c_n→c has the same limit by further subsequence extraction. In particular c_n→1 gives zero distance, and if c_n fails to approach 1 there exists a subsequence with c<1, for which D(G) is nonconstant of mean one and the limit is strictly positive. This proves the iff assertion. No global Laplace approximation has been assumed.

## 6. A bounded continuous observable distinguishes heterogeneous weights

The preceding proof also identifies the distribution of \(G_n\) under P_n. For any continuous h with 0≤h≤1, joint convergence (15) and nonnegativity imply liminf E_{B_n} h(G_n)f_n≥E h(G)D_R(G), by applying the bounded truncations of the continuous nonnegative integrand and then Fatou/Portmanteau. Pass R→∞ and use E D=1. Applying the same inequality to 1−h and the mass upper bound gives the matching limsup. Thus the limiting G law under normalized P_n is the tilt of (8) by D, namely
\[
  N\left(0,\frac{1-c}{cd}I\right),
\]
since multiplying the Gaussian density by exp(d|g|²/2) changes its inverse variance to \(dc/(1-c)\). Under Q_n its limit is (8). For c<1 these are different. For example the expectation of the bounded test cos(θ·G_n), θ≠0 fixed, has limits exp(−(1−c)|θ|²/(2cd)) and exp(−(1−c)|θ|²/(2d)) respectively. This family is uniformly Lipschitz in the original edge-vector chordal metric, since \(v_i=\text{edge}_i/w_i\) and Cauchy–Schwarz gives Lipschitz constant ≤|θ|/a for cos(θ·n^{-1/2}∑v_i). Hence the obstruction is visible even in bounded uniformly Lipschitz tests on the changing state spaces; it is not merely a subtle discrepancy on arbitrarily oscillating events. The example with lengths 1 and 2 satisfies every geometric and boundedness assumption.

## 7. Short arcs and local knot probabilities

Take any index selection A of size k=o(n), C its complement. Equation (5) holds when n large. Under the independent product law on A, E|F_A|²=∑_{i∈A}w_i²≤b²k, so |F_A|/√n→0 in probability uniformly in A. Also V_C/V_{[n]}→1 uniformly, and both the density approximation (3) and p_{[n]}(0) asymptotic are uniform over selections and arrays. Hence
\[
 p_C(-F_A)/p_{[n]}(0)\to1
\]
in probability under the independent A-product law, uniformly over selections. This nonnegative density has mean 1 by (5), so its L¹ distance from 1 tends to zero (use E min(1,density)→1, bounded by 1). This proves TV convergence for B_{n,A} to the independent product law, and (6)–(7) add an o(1) TV error for Q_{n,A}. The argument is uniform, meaning any sequence of selections satisfying k=o(n) obeys the bound. This proves (2). Multiplying each direction by its prescribed length and translating the subarc initial vertex are measurable deterministic maps, which preserve the probability comparison for all subarc events.

Source Conjecture23 concerns the probability a length-k subarc is a local knot of radius r, defined by its intersections with the ball boundary and the knotted ball-arc pair. This is a subarc event, so the probability difference tends to zero for k=o(n) in the bounded positive-length regime. The result actually applies to every measurable event of such a subarc, without relying on geometric stability of the local knot under closure. It does not claim relative error for rare events, or the analogous full-chain interaction event.

## Scope

The proof concerns exactly Euclidean geometric-median closure of normalized edge directions with a weighted sum constraint, not a projection in ambient edge coordinates with a different cost, nor the distinct Möbius-based CoBarS method. It rigorously confirms Conj22 for equilateral and asymptotically equilateral sequences of lengths bounded uniformly above and away from zero; refutes its literal heterogeneous extension and gives the exact limiting TV over all such arrays. Conj23 is established in the absolute probability difference sense for k/n→0, fixed d and bounded positive lengths, including constant lengths and any r. No claim for wildly unbounded relative length ranges, changing spatial dimension, or relative errors at vanishing knot probability; no expert verification or final priority claim.
