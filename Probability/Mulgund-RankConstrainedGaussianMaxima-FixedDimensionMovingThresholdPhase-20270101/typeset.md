# Fixed-rank Gaussian maxima: the complete moving-threshold asymptotic phase diagram

Blake Stone — January 1, 2027

## Abstract

For n standard Gaussian coordinates of covariance rank at most d, where d is fixed and n tends to infinity, we determine the minimum common-threshold distribution function to its first nontrivial order for every threshold sequence. A low-threshold regime is governed by the quadratic quantization constant of the sphere, even when the threshold tends to zero or to infinity. A high-threshold regime has asymptotically disjoint one-coordinate exceedances. At the intermediate scale the optimal exceedance is a universal Euclidean periodic nearest-center Gaussian reward at unit density. This reward is explicit in dimensions d=2 and 3 (respectively a unit interval and a unit-area regular hexagon). The general intermediate-dimensional constant has an exact periodic variational formula. This resolves the asymptotic fixed-rank form of Mulgund's Problem 7.2, not the unrestricted finite-n minimizer classification. Classical quantization, Fejes Tóth's moment theorem, and fixed-threshold weighted polytope approximation are credited.

## 1. Source, notation and the theorem

A. Mulgund, *Stochastic Domination of Gaussian Maxima by the Regular Simplex*, arXiv:2609.28452v2, Section 7, Problem 7.2, asks about the extremal common-threshold maximum for a Gaussian vector of covariance rank at most d<n−1 (https://arxiv.org/pdf/2609.28452). Equivalently one selects n directions on the unit sphere in R^d, with coincident directions allowed. The source explicitly records the elementary d=1 and d=2 solutions and the optimal octahedron and icosahedron in d=3 at n=6 and 12, using Fejes Tóth's earlier spherical moment bound. We consider fixed d and n tending to infinity. No claim is made here about the exact optimal arrangement for every finite n and d≥3.

Write m=d−1, A=area(S^m)=2π^{d/2}/Γ(d/2), σ for uniform probability on S^m, and

\[
s_n=(n/A)^{1/m},\qquad d\ge2.
\]

Let G be standard normal in R^d, and let R=|G| have distribution F_R, density
\[
f_R(t)=\frac{2^{1-d/2}}{\Gamma(d/2)}t^{d-1}e^{-t^2/2},\quad t>0.
\]
For an n-point list of directions P put \(M_P=\max_{u\in P}\langle G,u\rangle\) and define
\[
U_n(t)=\max_{|P|\le n}\Pr\{M_P>t\},\qquad
D_n(t)=1-U_n(t)-F_R(t).
\]
A list may be padded by repeated points without changing its maximum. Compactness of (S^m)^n and dominated convergence at every fixed threshold (each nondegenerate Gaussian scalar projection has a continuous law) give attainment. Necessarily D_n(t)≥0 for t≥0. For t≤0 the minimum CDF is exactly zero for n≥2, by using opposite directions.

Let Q_m be the classical Euclidean quadratic quantization constant:
\[
Q_m=\lim_{N\to\infty}N^{2/m}\inf_{|P|\le N}
       \int_{[0,1]^m}\mathrm{dist}(x,P)^2\,dx.
\]
This limit exists and is strictly positive. In dimension one Q_1=1/12 and in dimension two Q_2=5/(18√3).

For L>0 write T_L^m=R^m/(LZ)^m with its usual flat metric, and define
\[
H_m(\lambda)=
\sup_{\substack{L>0,\ P\subset T_L^m\\1\le |P|\le L^m}}
\frac1{L^m}\int_{T_L^m}
\exp\bigl(-\lambda^2 \mathrm{dist}(x,P)^2/2\bigr)\,dx
\quad(\lambda>0).
\tag{1}
\]
The supremum allows arbitrary motif size and cell period, and is not restricted to Bravais lattices.

**Theorem 1.** For every positive sequence t_n, as n tends to infinity at fixed d≥2:

(i) If t_n/s_n→0, then
\[
D_n(t_n)\sim\frac{Q_m}{2s_n^2}\,t_n f_R(t_n).
\tag{2}
\]

(ii) If t_n/s_n→λ∈(0,∞), then
\[
U_n(t_n)\sim \bar F_R(t_n)H_m(\lambda).
\tag{3}
\]

(iii) If t_n/s_n→∞, then
\[
U_n(t_n)\sim n\bar\Phi(t_n),
\tag{4}
\]
where Φ is the standard one-dimensional Gaussian CDF.

The function H_m is continuous, positive and strictly below one for λ>0, and
\[
1-H_m(\lambda)\sim (Q_m/2)\lambda^2\quad(\lambda\downarrow0),
\qquad
H_m(\lambda)\sim (2\pi)^{m/2}\lambda^{-m}\quad(\lambda\to\infty).
\tag{5}
\]
Moreover,
\[
H_1(\lambda)=\int_{-1/2}^{1/2}e^{-\lambda^2 x^2/2}\,dx,\qquad
H_2(\lambda)=\int_{\mathcal H}e^{-\lambda^2 |x|^2/2}\,dx,
\tag{6}
\]
where \(\mathcal H\) is the centered regular hexagon of area one in R². These integrals give explicit intermediate curves for Gaussian rank two and three. All statements are about optimal values; in rank two the equally spaced directions also attain the exact finite-n optimum for every positive threshold.

For d=1, once n≥2, both available directions give M_P=|G| identically and there is no intermediate scaling. Every sequence with positive thresholds has subsequences within one of the three regimes in the theorem; no additional scaling regime is needed.

## 2. Exact reduction to a nearest-direction reward

Write G=Rθ, where θ is independent of R with law σ, and let
\[
r_P(\theta)=\min_{u\in P}\mathrm{dist}_{S^m}(\theta,u)\in[0,\pi].
\]
Then M_P=R cos r_P(θ), and for t>0,
\[
\Pr\{M_P>t\}=\int_{\{r_P<\pi/2\}}\bar F_R(t/\cos r_P)\,d\sigma.
\tag{7}
\]
Define the radial loss l_t(r) on [0,π] by
\[
\ell_t(r)=
\begin{cases}
F_R(t/\cos r)-F_R(t),&r<\pi/2,\\
\bar F_R(t),&r\ge\pi/2 .
\end{cases}
\]
It is continuous and nondecreasing. Thus \(D_n(t)=\inf_P\int\ell_t(r_P)\,d\sigma\). The elementary radial-density identity
\[
\frac{\ell_t(r)}{t f_R(t)}
 =\int_1^{\sec r}y^{d-1}
             \exp[-t^2(y^2-1)/2]\,dy \quad (0\le r<\pi/2)
\tag{8}
\]
will give the low-threshold regime including arbitrary t→0. Formula (7) will give the intermediate and high-threshold regimes.

## 3. Subcritical thresholds, uniformly up to a diverging scale

By the Riemannian quantization theorem of Iacobelli, *Asymptotic quantization for probability measures on Riemannian manifolds*, ESAIM COCV 22 (2016), 770–785, arXiv:1412.4026, Theorem 1.4 (https://arxiv.org/pdf/1412.4026),
\[
\inf_{|P|\le n}\int r_P^2\,d\sigma\sim Q_m s_n^{-2}.
\tag{9}
\]
Indeed the sphere is compact and smooth, its probability density relative to its area is the constant 1/A, and the right side of that theorem is Q_m A^{2/m} n^{-2/m}. This is a classical antecedent, not a new quantization theorem. See also P. M. Gruber, *Optimum quantization and its applications*, Adv. Math. 186 (2004), 456–497, which treats Riemannian quantization and applications to circumscribed polytopal approximation. A sequence of exact minimizing codes for (9) has covering radius tending to zero: if a point had nearest-center distance at least a fixed ε>0, the geodesic ball of radius ε/2 about it would contribute a fixed positive lower bound to the objective because the nearest-distance function is 1-Lipschitz.

For this sequence use (8) and exp(−t²(y²−1)/2)≤1. On r bounded by its vanishing covering radius, \(\int_1^{\sec r}y^{d-1}\,dy=(1+o(1))r^2/2\) uniformly, independent of t. This proves the upper bound in (2), for all t>0.

The issue in the lower bound is that for moving, large t the loss saturates at a scale comparable to 1/t, and a small mean loss does not directly bound the maximal hole. We remove that obstruction by adding a vanishing fraction of centers.

Fix t_n=o(s_n), choose η_n↓0 so slowly that
\[
r_0=\eta_n/\max(1,t_n)\quad\text{satisfies}\quad s_n r_0\longrightarrow\infty.
\]
Such a choice exists since max(1,t_n)/s_n→0. For r≤r_0, uniformly along the sequence, \(\sec r=1+r^2/2+O(r^4)\); \(0\le t_n^2(y^2-1)=O(t_n^2 r_0^2)=O(\eta_n^2)\) throughout (8); and y^{d−1}=1+o(1). By monotonicity of the loss for larger r,
\[
\ell_{t_n}(r)/(t_n f_R(t_n))
 \ge(1-o(1))\min(r^2,r_0^2)/2
\quad (0\le r\le\pi).
\tag{10}
\]

Take an optimal P for D_n(t_n); the upper bound and (10) give
\(\int \min(r_P^2,r_0^2)\,d\sigma=O(s_n^{-2})\).
Take a maximal r_0-separated subset of the hole set \(\{r_P>r_0\}\), finite by compactness (the set need not be closed; greedily adding separated points must terminate by total boundedness). Its balls of radius r_0/3 are disjoint and lie in \(\{r_P>2r_0/3\}\), by the 1-Lipschitz property. Each has σ-mass at least c_m r_0^m for small r_0, and the latter set has mass O(s_n^{-2}r_0^{-2}). Hence the number k of chosen centers is
\[
k=O(s_n^{-2}r_0^{-(m+2)})=o(n),
\]
using \(n=A s_n^m\) and \(s_n r_0\to\infty\). The enlarged code P' has r_{P'}≤min(r_P,r_0) everywhere: outside the hole set this follows from old centers; inside it the added points form an r_0-net because of maximality. Therefore by (9)
\[
\int \min(r_P^2,r_0^2)\,d\sigma
 \ge\int r_{P'}^2\,d\sigma
 \ge (1-o(1))Q_m s_n^{-2}.
\]
Combine with (10) and the preceding upper bound. This proves (2) including sequences t_n→0 and t_n→∞ with t_n/s_n→0.

For fixed positive t, the weighted circumscribed-polytope approximation viewpoint is classical. Indeed \(\{M_P\le t\}\) is a polyhedron tangent to the radius-t ball, with volume measured by Gaussian density; the coefficient for a fixed smooth ball in a positive continuous weight can also be approached through the classical weighted polytopal approximation framework, e.g. Besau–Ludwig–Werner, *Weighted floating bodies and polytopal approximation*, arXiv:1611.04132, Theorem 1.5 (https://arxiv.org/pdf/1611.04132), and the circumscribed-approximation literature cited there. Their displayed theorem uses weighted symmetric difference and permits moving facets; we do not assert that its constant for unrestricted approximation is the same as for circumscribed tangent approximation. Equation (9) and the proof above give the fixed-t result directly. The distinct feature of (2) is the uniform moving-threshold domain, where a fixed-weight approximation theorem does not supply the estimates.

## 4. Supercritical thresholds: disjoint exceedances to first order

The upper bound \(U_n(t)\le n\bar\Phi(t)\) is the union bound. We show that an appropriately separated spherical code attains it asymptotically in regime (iii).

There is a δ_n-separated code of n points with δ_n=c_m n^{-1/m}, where c_m>0 is small and fixed. To see this take a maximal δ_n-separated code on the sphere; its δ_n balls cover the sphere, their areas are at most C_m δ_n^m, and hence at least n points are available when c_m is small. Select any n. The same cap area estimates and disjoint δ_n/3-balls give for each code point u and integer j≥1,
\[
\#\{v\in P:j\delta_n\le\mathrm{dist}_{S^m}(u,v)<(j+1)\delta_n\}
       \le C_m(j+1)^m.
\tag{11}
\]
For large j such that (j+2)δ_n exceeds π, the total sphere area still satisfies the needed upper bound C_m((j+2)δ_n)^m; thus (11) holds throughout the finite set of nonempty shells.

If two directions have angular distance θ∈(0,π), their simultaneous exceedance forces
\[
\langle G,(u+v)/|u+v|\rangle>t/\cos(\theta/2).
\]
The simultaneous exceedance probability is zero at θ=π. For a≥1 and t≥0,
\[
\bar\Phi(at)/\bar\Phi(t)\le \exp[-(a^2-1)t^2/2].
\tag{12}
\]
Indeed write \(\bar\Phi(at)=\int_t^\infty \phi(x+(a-1)t)\,dx\); the pointwise ratio to φ(x) is at most exp[−(a²−1)t²/2] since x≥t. Using \(\tan(\theta/2)\ge\theta/2\), the joint probability divided by \(\bar\Phi(t)\) is at most \(\exp(-t^2\theta^2/8)\).

Consequently (11) bounds the sum of pair-probability ratios for every fixed u by
\[
C_m\sum_{j\ge1}(j+1)^m e^{-t_n^2\delta_n^2j^2/8}=o(1)
\]
as \(t_n\delta_n\to\infty\), by dominated convergence on the series. The sum of all pair probabilities is \(o(n\bar\Phi(t_n))\). Bonferroni's inequality proves (4).

## 5. Thermodynamic nearest-center reward on a smooth compact manifold

We prove the periodic transfer needed in the intermediate regime. Fix a smooth compact connected m-dimensional Riemannian manifold M without boundary, of volume V>0. For s_n=(n/V)^{1/m}, use the scaled metric s_n times its geodesic distance and scaled volume measure \(s_n^m\,dv\), whose total mass is n. Define
\[
J_n(\lambda)=\sup_{|P|\le n}
     \frac1n\int_M e^{-\lambda^2 s_n^2\mathrm{dist}_M(x,P)^2/2}s_n^m\,dv(x).
\]
Then
\[
\lim_{n\to\infty}J_n(\lambda)=H_m(\lambda)\quad(\lambda>0).
\tag{13}
\]
This elementary thermodynamic reduction is stated separately from the Gaussian problem because it applies directly to other local nearest-center rewards with uniform continuity under small multiplicative distance distortions and vanishing tails.

For precision introduce \(H(\rho,\lambda)\) by replacing the constraint in (1) with \(1\le |P|\le\rho L^m\), ρ>0. A uniform rescaling of each motif and period gives
\[
H(\rho,\lambda)=H_m(\lambda \rho^{-1/m}).
\tag{14}
\]
The Gaussian reward \(k_\lambda(r)=e^{-\lambda^2r^2/2}\) for \(r\ge0\) has the property
\(\sup_{r\ge0}|k_\lambda(cr)-k_\lambda(r)|\to0\) as c→1, by uniform continuity on compact intervals and uniformly small tails. In particular H_m is continuous on (0,∞), and H(ρ,λ) is continuous jointly in those parameters. Allow empty motifs with score zero when convenient; this does not change the positive supremum. Positivity follows from any periodic nonempty pattern of density at most one. Strict inequality from one follows from a volume bound: for any motif of density at most one the fraction within distance b of a center is at most ω_m b^m, since torus balls of radius b have volume at most ω_m b^m. Fix b>0 so small that ω_m b^m≤1/2. The mean score is then at most \(1-\tfrac12(1-e^{-\lambda^2 b^2/2})<1\).

Here are geometric details for the proof of (13). Fix ε∈(0,1/10). There is a finite family of compact coordinate cubes C_j in M with disjoint interiors, covering all except at most εV of volume, such that in each cube the metric tensor in Euclidean coordinates compares with the standard Euclidean metric by length factors 1±ε, and the same comparison holds in an open slightly larger coordinate neighborhood. In particular the Riemannian volume density is between (1−ε)^m and (1+ε)^m. To construct them, choose a finite covering by sufficiently small normal coordinate neighborhoods with these comparisons and relatively compact smaller neighborhoods that still cover M. Use greedily finitely many closed axis-aligned coordinate cubes compactly contained in the part of each neighborhood not occupied by the preceding compact cubes, with interiors disjoint. At each step one can exhaust the open remainder by a countable family of interiors of dyadic coordinate cubes with compact closures there and disjoint interiors, up to a volume-zero union of grid boundaries: select maximal cubes in a fine dyadic grid. A finite subfamily misses less than εV divided by the number of neighborhoods. The previously chosen finite families have null boundaries. This gives the assertion. A cube may be taken small enough that all coordinate comparisons hold in its larger chart. Intrinsic paths within a subcube have length comparable to Euclidean coordinate distance. For a point separated by coordinate distance b from the boundary, any path exiting the subcube has length at least (1−ε)b, by its initial section within the subcube. These two facts, not a global distance comparison for arbitrary endpoints, suffice below.

In scaled coordinates (multiply coordinates by s_n), tile each of the finitely many cubes with Euclidean cubes of side l_n, where l_n→∞ and l_n/s_n→0, starting at a corner and omitting uncovered outer slivers. The omitted scaled volume is o(n), since the original cube family is fixed and finite. Denote the number of selected small cubes by B_n; it tends to infinity since \(B_n\ell_n^m\) is comparable to n. Their total coordinate volume satisfies
\[
\frac{(1-\epsilon)n-o(n)}{(1+\epsilon)^m}
  \le B_n\ell_n^m\le \frac{n}{(1-\epsilon)^m}.
\tag{15}
\]
Each cube carries a Euclidean coordinate system translated to [0,l_n]^m. Its scaled manifold measure has density between (1±ε)^m.

First take an arbitrary P with at most n points on M. Allocate points in the interior of each little cube to that cube; assign boundary points to at most one adjacent cube, and omit those outside selected cubes. Fix R_0>0. Outside a boundary band of coordinate width 2R_0 in each little cube, any path from x to outside the cube costs at least \((1-\epsilon)2R_0>R_0\). If the manifold nearest-point distance (scaled) is below R_0, a minimizing path stays within the cube and its point is an allocated interior point; the distance differs from its Euclidean nearest allocated-point distance by at most multiplicative 1±ε unless an even nearer Euclidean point has a straight path within the cube, in which case the same comparison still holds. More directly, the chosen minimizing path gives \(r_{\rm Eucl}\le r_{\rm Man}/(1-\epsilon)\), and every inside straight segment gives \(r_{\rm Man}\le(1+\epsilon)r_{\rm Eucl}\). If r_Man≥R_0, the manifold reward is at most \(k_\lambda\)(R_0). Thus in all cases the manifold reward is at most the Euclidean within-cube reward plus the uniform error
\[
e_\epsilon=\sup_{r\ge0}|k_\lambda((1-\epsilon)r)-k_\lambda(r)|
       +k_\lambda(R_0).
\]
Empty allocated sets give score zero. Boundary bands occupy o(n) volume at fixed R_0 and ε; use trivial score ≤1 there and on uncovered regions (mass at most εn+o(n)).

Arrange all B_n coordinate cubes as distinct slots in a flat torus of side \(q_n\ell_n\), \(q_n=\lceil B_n^{1/m}\rceil\), with unused slots empty. Since B_n→∞, \(q_n^m/B_n\to1\), including m=1. Place the allocated centers translated into their respective slots; if a duplicate occurs on the common boundary it can be omitted. Torus distance to the total set of centers is at most within-cube Euclidean distance. Consequently total within-cube coordinate reward is at most the torus reward, whose average is bounded by \(H(\rho_n,\lambda)\), \(\rho_n=n/(q_n^m\ell_n^m)\). By (15) its density constraint obeys \(\limsup\rho_n\le (1+\epsilon)^m/(1-\epsilon)\), and the torus volume satisfies \(\limsup q_n^m\ell_n^m/n\le(1-\epsilon)^{-m}\). The volume comparison in each cube and the previous error bounds therefore imply
\[
\limsup_n J_n(\lambda)
 \le \epsilon+e_\epsilon(1+\epsilon)^m(1-\epsilon)^{-m}
     +(1+\epsilon)^m(1-\epsilon)^{-m}
       H((1+\epsilon)^m/(1-\epsilon),\lambda).
\]
Continuity, first R_0→∞ then ε→0, gives \(\limsup J_n\le H_m(\lambda)\). The constants were independent of the competitor P.

For the lower bound fix ρ<1 and choose any finite period-L Euclidean motif of density \(|P_0|/L^m\le\rho\) and positive cardinality. Choose ε so small that \(\rho/(1-\epsilon)^m<1\). In each original scaled coordinate cube, place copies of its full period cells (whole L-cubes aligned with the chart corner); choose motif coordinates in a half-open fundamental cell to count without multiplicities. Then the number of centers used is at most \(\rho\) times the total chart coordinate volumes, at most \(\rho n/(1-\epsilon)^m<n\). Unused directions can be arbitrary. The outer slivers of width O(L+R_*) occupy o(n) scaled volume, where \(R_*=\sqrt m L\) bounds the periodic covering radius. Away from these slivers a nearest periodic center is one of the placed centers, and the straight segment between the two points stays in the coordinate cube, so manifold reward is at least \(k_\lambda((1+\epsilon) r_{\rm per})\). Integrating over all full periods and using the lower volume density bound, the uniform multiplicative-continuity bound, and the lower coordinate-volume bound in (15) (now without the small-cube tiling slivers), yields
\[
\liminf_n J_n(\lambda)
\ge (1-\epsilon)^m\frac{1-\epsilon}{(1+\epsilon)^m}
 \left[
 L^{-m}\int_{T_L^m}k_\lambda(d(x,P_0))\,dx
 -\sup_{r\ge0}|k_\lambda((1+\epsilon)r)-k_\lambda(r)|
 \right]
\]
if the bracket is nonnegative; if not, the bound is trivial. Let ε→0, then take the supremum over motifs satisfying density≤ρ. It follows \(\liminf J_n\ge H(\rho,\lambda)\); now ρ↑1 and (14) prove (13).

The proof uses explicit finite-coordinate boxes and bounded vanishing-tail scores, not an assumption that optimal arrangements must form a lattice or that equidense local patterns maximize a nonconcave density functional. The periodic supremum in (1) already admits arbitrarily inhomogeneous motifs. It includes thermodynamic mixtures of regions with different local densities via very large periods. This point is important in dimensions where no optimal lattice theorem is known.

## 6. Intermediate Gaussian thresholds

The classical χ-tail asymptotic, obtained by one integration by parts or l'Hôpital's rule, is
\[
\bar F_R(t)\sim f_R(t)/t
   = c_d t^{d-2}e^{-t^2/2}\quad(t\to\infty),
\quad c_d=2^{1-d/2}/\Gamma(d/2).
\tag{16}
\]
In regime (ii) t_n→∞. Uniformly for \(0\le r\le\pi\), define the ratio \(L_t(r)=\bar F_R(t/\cos r)/\bar F_R(t)\) when \(r<\pi/2\), and zero otherwise. Then
\[
\sup_r |L_{t_n}(r)-k_\lambda(s_n r)|\longrightarrow0.
\tag{17}
\]
For bounded \(t_n r\), r→0 uniformly; (16) is uniform over tail arguments at least t_n since relative errors tend to zero uniformly on [t_n,∞). We obtain
\[
L_{t_n}(r)=(1+o(1))(\sec r)^{d-2}
             e^{-t_n^2\tan^2 r/2}
          =e^{-(t_n r)^2/2}+o(1)
\]
uniformly on that bounded-product range. For the rest of r<π/2, (16) bounds the ratio by \(C(\sec r)^{d-2}e^{-t_n^2\tan^2 r/2}\le Ce^{-t_n^2 r^2/4}\) for all sufficiently large t_n: use \(\log(\sec r)\le\tan^2 r/2\) and \(\tan r\ge r\). At r≥π/2 the ratio is zero. The limiting reward also has uniformly small tails when t_n r is large, since \(t_n/s_n\to\lambda>0\); and the replacement of \(e^{-t_n^2r^2/2}\) by \(k_\lambda(s_n r)\) is uniformly valid by multiplicative continuity. This proves (17).

By (7) the optimal exceedance divided by \(\bar F_R(t_n)\) differs by o(1) from \(J_n(\lambda)\) on M=S^m. Apply (13) and positivity of H_m to obtain (3).

## 7. Endpoints of the universal critical profile

Continuity and elementary nontriviality of H_m were proved in Section 5. We now derive its sharp two asymptotics from the uniform outer regimes. This also ensures the correct constants matching across the three scales without assuming a priori that the order of large volume and extreme λ limits can be interchanged.

For any sequence λ_j↓0, take n_j increasing sufficiently fast that t_j=λ_j s_{n_j}→∞ and
\[
|U_{n_j}(t_j)/\bar F_R(t_j)-H_m(\lambda_j)|=o(\lambda_j^2).
\]
This is possible by (3) applied at each fixed λ_j, choosing n_j separately. Applying (2) along this diagonal sequence and (16),
\[
1-U_{n_j}(t_j)/\bar F_R(t_j)
 =D_{n_j}(t_j)/\bar F_R(t_j)
 \sim(Q_m/2)t_j^2s_{n_j}^{-2}=(Q_m/2)\lambda_j^2.
\]
As λ_j was arbitrary, the first limit in (5) follows.

For any sequence λ_j→∞ take n_j similarly large so that, with t_j=λ_j s_{n_j}, the difference in the last display's absolute error condition is now o(λ_j^{-m}). Apply (4) along this diagonal sequence and (16) together with \(\bar\Phi(t)\sim(2\pi)^{-1/2}t^{-1}e^{-t^2/2}\). We find
\[
\frac{U_{n_j}(t_j)}{\bar F_R(t_j)}
 \sim \frac{n_j}{\sqrt{2\pi}\,c_d\, t_j^m}
 =\frac{A}{\sqrt{2\pi}\,c_d}\lambda_j^{-m}
 =(2\pi)^{m/2}\lambda_j^{-m}.
\]
The chosen error and arbitrary λ_j give the second limit in (5).

## 8. Exact critical curves in ranks two and three

The one-dimensional case is immediate. For a periodic set of k points on a one-dimensional length-L circle, list consecutive gaps g_i>0 summing to L. Its integrated reward is
\(\sum_{i=1}^k 2\int_0^{g_i/2}k_\lambda(r)\,dr\).
The function of g in this sum is concave since its first derivative is \(k_\lambda(g/2)\), a decreasing function. Jensen yields a maximum for equal gaps. Under k≤L the equal spacing is L/k≥1, and its normalized integral equals
\(\int_{-1/2}^{1/2}k_\lambda((L/k)|x|)\,dx\le\int_{-1/2}^{1/2}k_\lambda(|x|)\,dx\).
Equality is attained at a unit-spaced motif. The rank-two finite-n result is already explicitly recorded by Mulgund after Problem 7.2. The same argument using (7) and the nonincreasing angular reward, extended by zero beyond π/2, gives the exact finite-n optimum of equally spaced directions on the rank-two unit circle for every positive t (no claim of uniqueness, since the reward has a flat zero part).

For m=2, the exact formula is a consequence of Fejes Tóth's classical theorem on sums of moments, not a new Euclidean honeycomb theorem. See P. M. Gruber, *A short analytic proof of Fejes Tóth's theorem on sums of moments*, Theorem (1), direct author's PDF https://www.dmg.tuwien.ac.at/gruber/gruber_arbeiten/short1.pdf. It states: for any nondecreasing radial penalty f and planar convex polygon C of at most six sides and any k centers in R², the integral of the smallest penalty over C is at least k times the integral of f(|x|) over a centered regular hexagon of area |C|/k. We apply this to the bounded penalty \(f(r)=1-k_\lambda(r)\).

Take any motif on T_L² of density ρ≤1 and lift it periodically to R². Restrict to centers in a large square of side T which is an integer multiple of L, enlarged by a fixed margin 2L on all sides. The number of centers k_T satisfies \(k_T/T^2\to\rho>0\); moreover every point of the original square has the same nearest distance to this finite set as to the periodic set, since a nearest periodic center is at distance at most √2 L. The theorem on the original square gives
\[
T^{-2}\int_{[0,T]^2}k_\lambda(d(x,P_{\rm per}))\,dx
 \le \frac{k_T}{T^2}\int_{\mathcal H_T}k_\lambda(|x|)\,dx,
\]
where \(\mathcal H_T\) is a centered regular hexagon of area \(T^2/k_T\). The left side is exactly the motif average (T is a multiple of L). The right side tends
\(\int_{\mathcal H} k_\lambda(\rho^{-1/2}|x|)\,dx\le\int_{\mathcal H}k_\lambda(|x|)\,dx\).
Take the supremum over motifs for the upper bound.

Conversely, take a triangular lattice with Voronoi cells regular hexagons of area 1/ρ for fixed ρ<1. Its whole-plane mean reward is exactly \(\int_{\mathcal H}k_\lambda(\rho^{-1/2}|x|)\,dx\), by integration on a fundamental cell. Place in a square period of side T all its centers in the square, using half-open boundaries. The number is \(\rho T^2+O(T)<T^2\) for sufficiently large T; the estimate follows by including or excluding only lattice Voronoi cells that intersect an O(1)-width boundary band, their diameters being fixed. On the inner square away from a fixed-width margin, nearest lattice centers are available, hence torus reward is at least the lattice reward. The area of the boundary band is o(T²), and averaging over full interior cells likewise gives the lattice mean up to o(1). Thus \(H_2(\lambda)\ge\int_{\mathcal H}k_\lambda(\rho^{-1/2}|x|)\,dx\). Let ρ↑1. This proves (6).

The classical values Q_1 and Q_2 also follow from the interval and hexagonal moment calculations. The second is verified directly using six triangles of a hexagon of apothem a, where area \(2\sqrt3\,a^2=1\). In polar coordinates the integral of |x|² is
\[
6\cdot\frac{a^4}4\int_{-\pi/6}^{\pi/6}\sec^4\theta\,d\theta
=\frac{3a^4}2\cdot 2\left(\frac1{\sqrt3}+\frac1{9\sqrt3}\right)
=\frac5{18\sqrt3}.
\]
The Fejes Tóth theorem for f(r)=r² and triangular-lattice approximation on the Euclidean square gives the matching classical quantization constant; for the upper bound clip a slightly lower-density triangular lattice inside a square and add a sufficiently dense but o(N) boundary band of centers, using fixed positive slack in density before rescaling. Equivalently use the ordinary established planar quantization constant.

## 9. Scope and historical antecedents

The original Gaussian problem is Mulgund's Problem 7.2 in the cited 2026 preprint. Fixed rank with increasing number of coordinates is a natural asymptotic regime of that question. We determine all threshold sequences and give an exact thermodynamic critical variational formula, fully evaluated for ranks two and three. The Euclidean optimization in dimensions m≥3 is not evaluated here, and there is no finite-n optimizer classification in Gaussian rank d≥3. In particular no claim about spherical crystallization or a particular higher-dimensional lattice is made.

Iacobelli's Riemannian quantization theorem supplies the classical quadratic constant, and weighted polytopal approximation is a substantial antecedent for fixed thresholds. Fejes Tóth's planar moment inequality supplies the exact hexagonal critical reward. The fixed-threshold quantization limit and rank-two finite-n optimum are classical consequences, not priority claims. The new combination is the moving-threshold hole-repair lower bound, the sharp disjoint-exceedance high-threshold argument, and the thermodynamic local Gaussian reward identifying and matching the entire transition. Asymptotic facility location and quantization theory provide related large-domain ideas; e.g. G. Bouchitté, C. Jimenez and M. Rajesh, *Asymptotic analysis of a class of optimal location problems*, J. Math. Pures Appl. (2011), https://cvgmt.sns.it/media/doc/paper/3622/rev.location.pdf, concerns a rescaled Wasserstein distance under constraints on atomic masses; our bounded nearest-center reward has no mass assignment or atom-size constraint.

All proofs are deterministic apart from explicit Gaussian tail identities and the union/Bonferroni bounds. The exact variational profile permits mixtures and general periodic motifs and so avoids an unjustified assumption that a candidate lattice uniquely optimizes it.

## 10. Macroscopic distribution of asymptotically optimal codes

The phase diagram also distinguishes the spatial distribution of asymptotically optimal codes. Here an asymptotically optimal sequence P_n of n labeled directions means its loss in (2), or exceedance in (3)/(4), has the stated asymptotic value, respectively. Directions may repeat; the empirical probability of the n labels is denoted \(\nu_n\).

**Theorem 2.** In the subcritical regime the empirical measures of all asymptotically optimal codes converge weakly to σ, in every fixed rank d≥2. This also holds in the critical regime for rank two and three. In the supercritical regime, by contrast, every probability measure ν on the sphere is the weak limit of the empirical measures of some asymptotically optimal codes.

For subcritical codes the hole repair of Section 3 applies identically to any asymptotically optimal sequence: add o(n) centers, and the resulting lists P'_n have n+o(n) labels and
\[
s_n^2\int r_{P'_n}^2\,d\sigma\to Q_m.
\tag{18}
\]
Their empirical probabilities have the same possible weak limits as \(\nu_n\). Their covering radii tend to zero by the ball argument following (9). Suppose a subsequential weak limit ν differs from σ. Then there is a geodesic open ball B with \(\nu(\partial B)=\sigma(\partial B)=0\), \(v=\sigma(B)\in(0,1)\), and \(b=\nu(B)\ne v\). Indeed if the measures agreed on all such balls, take the radii increasing to any given radius through continuity radii (for each center there are only countably many excluded radii), giving agreement on every open metric ball. On the sphere one may then conclude equality by cap transforms, or by the following direct approximate-identity argument: for any sufficiently small r the function \(u_r(x)=\nu(B(x,r))\) would equal \(\sigma(B(x,r))\), the common constant \(v_r>0\). Integrating against any continuous test φ under σ and exchanging integrals gives \(\int v_r^{-1}\int_{B(y,r)}\phi(x)\,d\sigma(x)\,d\nu(y)=\int\phi\,d\sigma\). The inner normalized average tends uniformly to φ(y) by uniform continuity and sphere homogeneity, proving ν=σ. Thus a distinguishing continuity ball exists.

Let \(K_\delta\subset B\) be the compact set of points at distance at least δ>0 from B's complement, and let \(L_\delta\subset S^m\setminus\overline B\) be its analogue in the opposite open region. For every sufficiently large n the covering radius of P'_n is below δ, so the nearest directions to points of \(K_\delta\) must lie in B, and those to points of \(L_\delta\) in its opposite open region. The number of relevant labels in B divided by n tends to b, and the number in the opposite open region divided by n tends to 1−b; this uses weak convergence and null boundary. Apply the compact-support Riemannian quantization theorem to the finite restricted measures \(\sigma|_{K_\delta}\) and \(\sigma|_{L_\delta}\), normalized to probabilities when the mass is positive. The quantization error for a restricted measure of mass w with density 1/A on its set, allowing k centers anywhere on the sphere, is asymptotic to \(Q_m A^{2/m}w^{1+2/m} k^{-2/m}\). This follows by normalizing by w in Theorem 1.4 and then multiplying the objective by w. If w>0 but k/n→0 the rescaled lower bound diverges: along k→∞ use the same asymptotic; along bounded k, compactness gives a fixed positive quantization error for a positive-area set. Thus, adding the two lower bounds for \(K_\delta\) and \(L_\delta\) and letting δ↓0,
\[
\liminf s_n^2\int r_{P'_n}^2\,d\sigma
\ge Q_m\{v^{1+2/m} b^{-2/m}
        +(1-v)^{1+2/m}(1-b)^{-2/m}\}.
\tag{19}
\]
The right side is infinite at b=0 or 1 and otherwise is strictly greater than Q_m if b≠v, by strict convexity of \(x\mapsto x^{-2/m}\) and the weighted mean identity \(v(b/v)+(1-v)((1-b)/(1-v))=1\). This contradicts (18). Every subsequential limit is σ, proving the assertion.

For critical codes first extend the density profile continuously to ρ=0 by H(0,λ)=0. For all ρ>0 we have
\[
H(\rho,\lambda)\le \rho\int_{\mathbb R^m}k_\lambda(|x|)\,dx
       =\rho(2\pi)^{m/2}\lambda^{-m}.
\tag{20}
\]
For each periodic motif, its largest individual reward at x is bounded by the sum of rewards of all periodic lifts of all centers. Integrating over one period and summing lifts gives the right side, establishing (20).

We need the localized upper consequence of Section 5. For an open region B of the sphere with boundary null for σ and for a subsequential limit ν of \(\nu_n\), write v=σ(B)>0 and b=ν(B). Given t_n/s_n→λ, formula (17) allows use of just the scaled Gaussian nearest-center reward \(k_\lambda\). Then
\[
\limsup_n\int_B k_\lambda(s_n r_{P_n})\,d\sigma
       \le v H(b/v,\lambda)
\tag{21}
\]
along the subsequence. To see this exhaust all but arbitrarily small area ε of B by the same finite coordinate-cube construction as in Section 5, now demanding their closures lie in B. In each small normal chart use metric factors 1±ε and scaled Euclidean cubes of side l_n, with the same boundary-strip omission and torus slot assembly. The total coordinate volume divided by n lies between \((v-\epsilon-o(1))/(1+\epsilon)^m\) and \(v/(1-\epsilon)^m\); the allocated center count is at most the number of labels in B, which divided by n tends to b. The per-region error from uncovered volume is ≤ε+o(1), the band at fixed scaled width 2R_0 is o(1), and pointwise local distortion error is at most \(\sup_r|k_\lambda((1-\epsilon)r)-k_\lambda(r)|+k_\lambda(R_0)\), exactly as in Section 5, whether competing centers are in B or outside B. The torus density has limsup at most \(b(1+\epsilon)^m/(v-\epsilon)\), and its total volume divided by n has limsup at most \(v/(1-\epsilon)^m\). For an empty motif the score is zero. Monotonicity and continuity of H, including (20) at zero, give (21) by R_0→∞ and ε→0. The same statement holds on the exterior open region with v replaced by 1−v and b by 1−b, since the boundary is σ-null and ν-null.

In m=1 and 2, (6) and rescaling give for every ρ>0
\[
H(\rho,\lambda)=\int_\Omega k_\lambda(\rho^{-1/m}|x|)\,dx
 =\frac{\rho}{m}\int_{S^{m-1}}\int_0^{R_\Omega(\theta)^m/\rho}
                  e^{-\lambda^2 u^{2/m}/2}\,du\,d\theta,
\tag{22}
\]
where \(\Omega\) is the unit-volume interval or hexagon, dθ is ordinary angular area (counting measure on S⁰), and \(R_\Omega\) is its radial function. The change of variables is \(u=r^m/\rho\) in polar coordinates. The primitive \(F(w)=\int_0^w e^{-\lambda^2 u^{2/m}/2}du\) is strictly concave for \(w>0\), and has finite positive limit at infinity. For each a>0, the perspective \(\rho F(a/\rho)\) is strictly concave on \((0,\infty)\): the argument at \(\rho=\theta\rho_1+(1-\theta)\rho_2\) is the strictly weighted average of \(a/\rho_1\) and \(a/\rho_2\), with normalized weights \(\theta\rho_1/\rho\), \((1-\theta)\rho_2/\rho\); if \(\rho_1\ne\rho_2\), strict concavity of F gives strict inequality after multiplying by ρ. At the endpoint ρ=0 its continuous value is zero, and strict concavity against the endpoint follows because \(F(a/\rho)>F(a/\rho_2)\) when \(0<\rho<\rho_2\). Since \(R_\Omega>0\), integration gives strict concavity of H(ρ,λ) on \([0,\infty)\).

If a weak limit ν differs from σ, choose a distinguishing continuity ball as above. By (21) on both sides its total limsup reward is at most
\[
v H(b/v,\lambda)+(1-v)H((1-b)/(1-v),\lambda)
       < H(1,\lambda)
\]
by strict concavity, since the two density arguments have weighted average one but are distinct. This contradicts asymptotic optimality. Thus in critical rank two or three all asymptotically optimal empirical laws converge to σ. We make no strict-concavity or optimizer-distribution claim at criticality in higher ranks.

For the supercritical construction write
\(\delta_n=(s_n t_n)^{-1/2}\). Then \(s_n\delta_n\to0\) and \(t_n\delta_n\to\infty\). Let \(v_{n,1},\ldots,v_{n,n}\) be any deterministic lists with empirical probabilities converging weakly to the prescribed ν; such lists exist by compactness and finite partition approximation, or almost surely by the law of large numbers for iid samples with law ν. Choose directions \(u_{n,i}\) greedily at distance at least δ_n from the previous chosen directions and at distance at most \(C n^{1/m}\delta_n\) from \(v_{n,i}\). This is possible for all large n: the candidate cap has small radius \(C n^{1/m}\delta_n\to0\), so area at least \(c_m C^m n\delta_n^m\). The union of the previous at most n forbidden caps of radius δ_n has area at most \(C_m n\delta_n^m\). Choose the fixed constant C so the former lower bound exceeds the latter upper bound. Some candidate remains; hence all directions are δ_n-separated. Their perturbations from the prescribed list tend uniformly to zero, giving empirical convergence to ν. The separated-code shell estimate (11) and subsequent proof of (4) apply with this δ_n as well: shell packing has the same constant at any sufficiently small δ and only uses sphere geometry and separation, and \(t_n\delta_n\to\infty\). Thus the constructed lists achieve the optimal leading exceedance. In particular even a point mass is an admissible macroscopic limit in the supercritical regime.

These optimizer statements address macroscopic distributions, not local cells or exact finite-n arrangements. The subcritical argument relies on classical quantization and extends it to moving thresholds through the hole repair; the critical argument in ranks two and three relies essentially on the classical moment theorem through the explicit profile.
