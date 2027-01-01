# Convexity of Riemann's Nobili streamlines in a finite or infinite cylinder

Blake Stone — January 1, 2027

## Abstract

For the axisymmetric mixed-boundary Green function in Riemann's 1855 electrostatic problem, every regular interior streamline has nonnegative signed curvature in the downward convention. In fact, there are no interior critical points, all streamlines are analytic, and their curvature can vanish only at isolated points. Thus no streamline has a sign-changing inflection. This answers the original at-most-one-inflection question, including finite cylinders, arbitrary source height, and the infinite slab. We do not assert that curvature never vanishes. The mechanism is a convexity theorem for a normalized streamfunction: if \(w\) is its complementary flux fraction, then \(r/\sqrt{w(r,z)}\) is convex. A Bessel time reversal turns the radial absorbing diffusion into the norm of a four-dimensional Gaussian bridge, and the inverse hitting-time law gives an exact Student measure to which the Borell–Brascamp–Lieb inequality applies.

## 1. Problem and statement

In *Zur Theorie der Nobili'schen Farbenringe* (Annalen der Physik und Chemie 95 (1855), 130–139), Bernhard Riemann considers current flow between an axial point source and the bottom conducting plate. On p. 56 of his collected works, he remarks that the streamlines have at most one inflection point. The original paper is available in the Trinity College Dublin historical archive:

https://www.maths.tcd.ie/pub/HistMath/People/Riemann/Nobili/Nobili.pdf

The modern formulation in *Forgotten open questions II: Twenty more problems from classical works, al-Battani to Ernst Steinitz*, Problem 8, pp. 17–18, December 2026, https://hexagonmath.org/pdf/2612.08091v1#page=17, separates the original inflection question from the stronger strict-curvature question. We use its notation and curvature convention.

Let \(0<\alpha\leq\beta<\infty\), \(c\in(0,\infty]\), and let \(u(r,z)\) be the axisymmetric potential of a positive point source on the axis at height \(\alpha\), above a grounded bottom and with insulating top and side. In the physical cylinder
\[
D_+=(0,c)\times(0,\beta)
\]
the equations are
\[
u_{rr}+r^{-1}u_r+u_{zz}=0,\qquad
u(r,0)=0,\quad u_z(r,\beta)=0,\quad u_r(c,z)=0. \tag{1}
\]
The final boundary condition is omitted for \(c=\infty\), when the physical Green function is bounded at radial infinity. The axis has regularity except at the source, with the usual reflected point singularity when \(\alpha=\beta\). The source lies outside the open meridian domain \(D_+\). Let \(v\) be the streamfunction, defined up to a constant by
\[
v_r=r u_z,\qquad v_z=-r u_r.
\tag{2}
\]
These equations are compatible by (1). Normalize \(v=0\) on the axis below the source. There is a constant \(C>0\), the entire flux in the meridian normalization, and the top and side carry \(v=C\).

**Theorem.** Put \(w=1-v/C\). Extend \(w\) evenly across \(z=0\) to
\[
D=(0,c)\times(-\beta,\beta).
\]
Then \(0<w<1\) on \(D\), and
\[
(r,z)\longmapsto F(r,z)=\frac{r}{\sqrt{w(r,z)}}
\quad\text{is convex on }D. \tag{3}
\]
In particular, \(\nabla v\ne0\) there, every superlevel set of \(w\) is convex, and
\[
\kappa=
\frac{v_{rr}v_z^2-2v_{rz}v_rv_z+v_{zz}v_r^2}
{(v_r^2+v_z^2)^{3/2}}
\geq0. \tag{4}
\]
Each interior streamline is an analytic curve; its curvature zeros, if any, are isolated along it. Consequently there is no sign-changing inflection point. This proves the at-most-one-inflection assertion of Problem 8.1 in the sign-change sense, but does not resolve the stronger strict pointwise assertion of Problem 8.2.

We prove (3) probabilistically and then derive (4).

## 2. Flux function and absorbing displacement

Equation (2) gives
\[
Lv=0,\qquad L=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}.
\tag{5}
\]
We record the boundary information needed to identify its bounded solution. Away from the source, the axisymmetric potential is regular across the axis in three-dimensional Cartesian coordinates; hence \(v\) extends to constant traces on each of the two axis segments. For an interior source, its local singular part has the form \(a/\sqrt{r^2+(z-\alpha)^2}\) with \(a>0\). In (2) the corresponding singular streamfunction, with lower-axis trace zero, is
\[
a\left(1+\frac{z-\alpha}{\sqrt{r^2+(z-\alpha)^2}}\right).
\]
The regular part has continuous streamfunction with no jump. The upper-axis constant is therefore \(C=2a>0\). The insulating boundaries imply that \(v\) is constant along the top and side, with the same value \(C\) by continuity at the off-source axis/top and top/side intersections. For \(c=\infty\) the side is absent.

For a top source \(\alpha=\beta\), even reflection of the potential across the insulating top gives the corresponding doubled point singularity. The same displayed singular streamfunction has top trace \(a\) and lower-axis trace zero, so in this case \(C=a>0\), where \(a\) is the coefficient of the reflected local singular potential. Again the top is constant by (2), and hence so is the side when present. This argument needs no choice of units for the total current. Off the source, standard reflection across the bottom (odd) and top (even) and regularity at the cylindrical Neumann boundary give continuous streamfunction traces also at the mixed-boundary corners. At the bottom, \(u_r=0\), so \(v_z=0\); the even extension in \(z\) solves (5) smoothly through the bottom for \(r>0\).

These observations give the boundary data for \(w\):
\[
w(0,z)=\mathbf 1_{\{|z|<\alpha\}},\qquad
w(r,\pm\beta)=0,\qquad w(c,z)=0\quad(c<\infty).
\tag{6}
\]
The axis condition is asserted away from \(|z|=\alpha\) and the strip endpoints. The function is bounded, since the source streamfunction is bounded and the other finite boundaries are regular. For clarity, boundedness at infinity in the open slab also follows directly from the assumed bounded Green potential. Fix a radius \(R>0\). Its vertical sine coefficients in the Dirichlet–Neumann basis
\[
\sin(k_m z),\qquad k_m=(m+1/2)\pi/\beta,\quad m\ge0
\]
solve the radial modified Bessel equation. Boundedness excludes the growing \(I_0\) solution, so the coefficients at \(r\ge R\) equal their values at \(R\) times \(K_0(k_m r)/K_0(k_mR)\). The coefficients at \(R\) are uniformly bounded. From \(K_0(x)=\int_0^\infty e^{-x\cosh t}\,dt\) the ratio is at most \(e^{-k_m(r-R)}\). Consequently the sine expansion and its first vertical derivative converge uniformly for \(r\ge R+1\), and \(u_z\) decays exponentially as \(r\to\infty\), uniformly in \(z\). Integrating \(v_r=r u_z\) along a radial line proves boundedness of \(v\).

Let \(R_t\) be a Bessel process of dimension zero, started at \(r>0\), absorbed at zero. Before absorption it satisfies \(dR_t=dW_t-(2R_t)^{-1}dt\). Independently, let \(Z_t\) be a one-dimensional standard Brownian motion started at \(z\). Write
\[
T=\inf\{t:R_t=0\},\quad
T_c=\inf\{t:R_t=c\},\quad
T_\beta=\inf\{t:|Z_t|=\beta\},
\]
with \(T_c=\infty\) for the infinite slab. The generator before exiting \(D\) is \(L/2\). The zero hitting time is finite almost surely and has law
\[
\Pr_r(T\le t)=e^{-r^2/(2t)},\qquad
f_t(r)=\frac{r^2}{2t^2}e^{-r^2/(2t)}. \tag{7}
\]
For example this distribution follows by solving the one-dimensional backward hitting equation, or from the squared-Bessel transition law including its atom at zero.

By Itô's formula on compact exhaustions of \(D\), optional stopping for the bounded function \(w\), and dominated convergence at the finite exit time, (6) implies
\[
w(r,z)=\Pr_{r,z}(T<T_c,\ T<T_\beta,\ |Z_T|<\alpha).
\tag{8}
\]
Indeed the exceptional boundary coordinates have probability zero: \(T\) and the radial path are independent of \(Z\); at each deterministic positive time \(Z_t\) has an atomless law, and the vertical first exit time has an atomless law. The radial upper and lower boundaries cannot be reached simultaneously. On compact exhaustions the exit times increase to the actual exit time by continuity (there is no explosion in finite time). These facts justify the limit of the stopped boundary values even when \(\alpha=\beta\).

The right side is strictly positive. For finite \(c\), \(R_t^2\) is a martingale until the first hit of 0 or \(c\), and optional stopping yields \(\Pr_r(T<T_c)=1-r^2/c^2>0\); for infinite \(c\) this probability is 1. At any positive deterministic \(t<\infty\), the Brownian motion killed at \(\pm\beta\) has a strictly positive transition density between interior positions, so it has positive probability of survival to \(t\) and ending in \((-\alpha,\alpha)\). Integrating over the independent radial law proves positivity. It is less than 1 because at every positive deterministic time there is positive probability of vertical exit; \(T>0\) almost surely. Finally, for \(c=\infty\) and fixed \(|z|<\beta\),
\[
w(r,z)\longrightarrow0\quad(r\to\infty). \tag{9}
\]
Indeed (7) makes \(T\to\infty\) in probability, while the independent vertical exit time is finite almost surely.

## 3. Exact reversal of the radial path

The useful feature of (8) is that the radial side constraint may be read backwards in time. Given \(T=t\), the reversed dimension-zero Bessel path has the law of a dimension-four Bessel bridge from 0 to \(r\) of duration \(t\). This is the classical Bessel bridge reversal relation of J. Pitman and M. Yor, *A decomposition of Bessel bridges*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 59 (1982), 425–457, especially §5, DOI 10.1007/BF00532802, https://link.springer.com/article/10.1007/BF00532802. We include the density calculation to fix normalizations and the conditioning.

For \(x,y>0\) denote by \(p_s^0(x,y)\) the transition density on the positive half-line of dimension-zero Bessel killed at zero, and by \(p_s^4(x,y)\) the dimension-four radial transition density. In terms of the modified Bessel function \(I_1\), they are
\[
p_s^0(x,y)=\frac{x}{s}e^{-(x^2+y^2)/(2s)}I_1(xy/s),\qquad
p_s^4(x,y)=\frac{y^2}{xs}e^{-(x^2+y^2)/(2s)}I_1(xy/s).
\]
The entrance density is \(p_s^4(0,y)=y^3e^{-y^2/(2s)}/(2s^2)\). Thus
\[
p_s^0(x,y)=\frac{y}{x}p_s^4(y,x),\qquad
f_s(y)=p_s^4(0,y)/y.
\tag{10}
\]
For \(0<t_1<\cdots<t_k<t\) and values \(y_1,\ldots,y_k>0\), the density of \(R_{t_i}\) conditional on \(T=t\) equals
\[
\frac{p_{t_1}^0(r,y_1)p_{t_2-t_1}^0(y_1,y_2)\cdots
p_{t_k-t_{k-1}}^0(y_{k-1},y_k)f_{t-t_k}(y_k)}
{f_t(r)}.
\]
Substituting (10) cancels the telescoping factors \(y_k/r\), \(1/y_k\), and \(1/r\) in the denominator. The resulting expression is exactly the bridge density with transitions \(p^4\), from 0 at reversed time zero to \(r\) at reversed time \(t\). These finite-dimensional identities determine the continuous path law.

A dimension-four Bessel process from 0 is the radial part of standard Brownian motion in \(\mathbb R^4\). Conditional on radial endpoint \(r\), the norm path has the same distribution as conditional on the vector endpoint \(r e_1\), by rotational invariance and the Gaussian bridge disintegration. Let \(E\) be exponential of mean 1, let \(B\) be standard scalar Brownian motion on \([0,1]\), and let \(\mathcal B\) be a centered standard four-dimensional Brownian bridge on \([0,1]\). Take all three independent. Equation (7) says \(T=r^2/(2E)\) in distribution. The conditional Brownian scaling and bridge representation therefore give the following simultaneous law for the two paths in (8):
\[
Z_{Ts}\ \overset d=\ z+\frac{r B_s}{\sqrt{2E}},
\qquad
R_{T(1-s)}\ \overset d=\ r\left\|s e_1+\frac{\mathcal B_s}{\sqrt{2E}}\right\|,
\qquad 0\le s\le1.
\tag{11}
\]
The equality here is for the pair jointly, together with the represented duration. Conditional independence follows from the original independence of the radial process and the vertical Brownian motion. Although the radial path is reversed and the vertical path is not, their joint survival event in (8) only tests the maximum radial coordinate, the maximum vertical absolute coordinate, and the vertical endpoint. It does not match radial and vertical positions at corresponding times. Thus (11) can be used in that event without reversing the vertical endpoint.

## 4. The Student measure and convexity

Recall the precise measure form of the Borell–Brascamp–Lieb theorem: if a probability density \(f\) on \(\mathbb R^d\) is \(s\)-concave for \(-1/d<s<0\), then for measurable sets \(A,B\) of positive measure,
\[
\mu(\eta A+(1-\eta)B)\ge
\left[\eta\mu(A)^{s/(1+ds)}
 +(1-\eta)\mu(B)^{s/(1+ds)}\right]^{(1+ds)/s},
\quad 0<\eta<1.
\tag{12}
\]
Here \(s\)-concavity of a positive density means that \(f^s\) is convex. See C. Borell, *Convex set functions in d-space*, Periodica Mathematica Hungarica 6 (1975), 111–136; H. J. Brascamp and E. H. Lieb, *On extensions of the Brunn–Minkowski and Prékopa–Leindler theorems, including inequalities for log concave functions, and with an application to the diffusion equation*, Journal of Functional Analysis 22 (1976), 366–389.

Fix a finite grid \(0<s_1<\cdots<s_m=1\). Keep the Gaussian coordinates \(B_{s_i}\) for \(1\le i\le m\) and \(\mathcal B_{s_j}\) for \(1\le j<m\). (The bridge is deterministic at time 1 and is omitted there.) Their joint Gaussian vector \(G\in\mathbb R^d\) is centered with positive definite covariance \(\Sigma\); this follows from the positive definite Brownian increment covariance and, for the bridge, the positive definite interior conditional covariance of Brownian motion given its endpoint. The common scale in (11) gives the vector
\[
Y=G/\sqrt{2E}.
\]
By integrating the conditional Gaussian density against the exponential law of \(E\), its density is
\[
f(y)=a_\Sigma (1+y^{\mathsf T}\Sigma^{-1}y)^{-(d+2)/2}.
\tag{13}
\]
Indeed the integrand is a constant times \(e^{d/2}\exp(-e(1+y^{\mathsf T}\Sigma^{-1}y))\) for exponential variable \(e>0\). Since \(\sqrt{1+y^{\mathsf T}\Sigma^{-1}y}\) is convex, \(f\) is \(s\)-concave with \(s=-1/(d+2)\). Formula (12) therefore applies with exponent
\[
\frac{s}{1+ds}=-\frac12. \tag{14}
\]
The exponent is independent of the number of grid points.

Write \(y_i^v\) for the scalar coordinates and \(y_j^r\in\mathbb R^4\) for the bridge blocks of \(y\). For any \((r,z)\in D\), the grid event is the convex open set
\[
A(r,z)=
\left\{y:\ |z+r y_i^v|<\beta\ (1\le i\le m),\
 |z+r y_m^v|<\alpha,\
 \|r(s_j e_1+y_j^r)\|<c\ (1\le j<m)\right\}.
\tag{15}
\]
For \(c=\infty\) omit the last constraints; the Gaussian bridge coordinates may still be included harmlessly. The endpoint radial constraints are automatic, because the reversed path runs from 0 to \(r<c\). Define \(w_{\rm grid}(r,z)=\mu(A(r,z))\). The actual event (8) is contained in each grid event, so \(w_{\rm grid}\ge w>0\).

Take two points \(x_i=(r_i,z_i)\in D\), and write \(\bar x=(\bar r,\bar z)=(1-\lambda)x_1+\lambda x_2\), \(0<\lambda<1\). Put
\[
\eta=\frac{(1-\lambda)r_1}{\bar r},\qquad 1-\eta=\frac{\lambda r_2}{\bar r}.
\]
For \(y_i\in A(r_i,z_i)\), the vertical expressions at \(\eta y_1+(1-\eta)y_2\) and parameters \((\bar r,\bar z)\) are exactly convex combinations with weights \(1-\lambda,\lambda\) of those in the two original events. Likewise, for each bridge block,
\[
\bar r(s_j e_1+\eta y_{1j}^r+(1-\eta)y_{2j}^r)
=(1-\lambda)r_1(s_j e_1+y_{1j}^r)
+\lambda r_2(s_j e_1+y_{2j}^r).
\]
The norm triangle inequality consequently establishes
\[
\eta A(r_1,z_1)+(1-\eta)A(r_2,z_2)\subseteq A(\bar r,\bar z).
\]
Using (12)–(14) yields
\[
w_{\rm grid}(\bar r,\bar z)^{-1/2}
\le \eta w_{\rm grid}(r_1,z_1)^{-1/2}
 +(1-\eta)w_{\rm grid}(r_2,z_2)^{-1/2}.
\]
Multiply by \(\bar r\). We have proved that \(r/\sqrt{w_{\rm grid}}\) is convex on \(D\) for every finite grid.

Now take increasing grids with dense union in \([0,1]\), all including time 1. The probabilities decrease to \(w(r,z)\). To verify the last assertion, by continuity of paths the only possible extra samples satisfy the boundary inequalities with equality at a non-grid time but never cross. On the original path representation the event of a first hit of the finite radial wall \(c\) strictly before absorption at 0 is followed almost surely by radial values above \(c\) arbitrarily soon: the drift is bounded on a small neighborhood of \(c>0\), so the process locally has law absolutely continuous relative to Brownian motion, which oscillates immediately on either side. The strong Markov property at the first hit gives the claim, and absorption occurs strictly later by continuity. The analogous assertion for either vertical wall follows from Brownian oscillation and the strong Markov property. The equality of a vertical wall hitting time with \(T\), or of the endpoint vertical value with \(\pm\alpha\), has probability zero by independence and the atomless deterministic-time distributions. The initial positions lie strictly inside, and the radial endpoint is zero. This proves that the intersection of the decreasing grid events agrees almost surely with (8). It is important here that reversal changes only the time ordering of the radial wall condition; the radial crossing assertion is on the original process and hence transfers to the reversed path.

The positive limit permits pointwise passage to the convexity inequality. This proves (3).

## 5. Curvature and absence of singular streamlines

For every real \(\gamma\in(0,1)\) the strict superlevel set
\[
\{w>\gamma\}=\{F-r/\sqrt\gamma<0\}
\tag{16}
\]
is convex; the closed relative superlevel is convex by the analogous non-strict inequality. On \(D\), the coefficients of \(L\) are real analytic and its principal part is the Euclidean Laplacian. Therefore \(w\) is real analytic, by analytic elliptic regularity. It is not constant, by positivity and the top boundary condition.

We first show that no interior critical point is possible. Suppose \(x_0\in D\) has \(\nabla w(x_0)=0\). Let \(P_m\) be the first nonzero homogeneous Taylor term of \(w-w(x_0)\), of degree \(m\ge2\); nonconstancy and analyticity on the connected domain ensure that such a term exists. The lowest-degree term of \(Lw=0\) is \(\Delta P_m\), so \(P_m\) is a nonzero homogeneous harmonic polynomial in two variables. After rotation and multiplication by a positive constant it is \(\operatorname{Re}(x+iy)^m\). For \(m=2\), two opposite unit directions have positive value and midpoint zero. For \(m\ge3\), two consecutive maximum directions with angular separation \(2\pi/m\) have positive values; their midpoint has negative value, since its argument is halfway between them and its length is positive. For sufficiently small \(\epsilon>0\), the two points in those directions at distance \(\epsilon\) from \(x_0\) have \(w>w(x_0)\), while their midpoint has \(w<w(x_0)\) in the latter case and equals \(w(x_0)\) in the former. This contradicts the convexity of the strict superlevel (16). Thus \(\nabla w\ne0\).

Let \(T_0=(w_z,-w_r)\) be tangent to a level curve. Since \(F=r w^{-1/2}\) is twice differentiable and convex, and \(D w[T_0]=0\), differentiation gives
\[
0\le D^2F[T_0,T_0]=-\frac r2 w^{-3/2}D^2w[T_0,T_0].
\]
Thus \(D^2w[T_0,T_0]\le0\). Because \(v=C(1-w)\) and \(C>0\), the Hessian of \(v\) on its nonzero level tangent has the opposite sign, giving exactly (4).

Finally no level curve contains a straight segment. If \(w\equiv\gamma\in(0,1)\) along such a segment, real analyticity along the line makes \(w\) equal to \(\gamma\) on the connected intersection of that line with \(D\). At least one end of that line interval approaches a strip wall or the radial side wall, or, in the unbounded slab, radial infinity; the two ends cannot both be on the axis because the entire line would then lie on the axis. If the end is a corner at the axis and a strip wall, potential discontinuity at the source can be avoided as follows: when one end lies on the axis, the other end necessarily has strictly positive \(r\) (or lies at infinity) and is the one selected. The finite wall trace away from axis is zero by (6), including a top/side corner. In the infinite case an unbounded line staying inside the strip is horizontal, so (9) applies. Every possibility contradicts \(\gamma>0\). The implicit function theorem now makes each regular level locally analytic, and its curvature, an analytic function of a local regular parameter, cannot vanish identically on an interval. Its zeros are isolated; (4) gives the claimed absence of sign changes.

## 6. Scope

The source-at-top open slab is included, as are all interior source heights and all finite positive cylinder radii. The argument is not a numerical check or an asymptotic approximation: the grid inequalities pass to exact continuum probability. The conclusion proves the original sign-changing inflection bound in Riemann's question. The stronger strict inequality \(\kappa>0\) at every point is not asserted; analyticity and the no-line argument exclude intervals of zero curvature, not isolated zeros. 

**Source comparison.** The original German text explicitly includes both the open slab and finite insulating cylinder, with the doubled boundary-source singularity. The December 2026 modern formulation explicitly defines an inflection as a vanishing curvature with a change of sign and separates this from strict positive curvature. The original and modern texts were checked directly, and current targeted literature searches yielded no matching proof of this convexity theorem. The Bessel bridge reversal and the Borell–Brascamp–Lieb inequality are classical inputs, not claims of novelty. The proof of the full sign-change result was independently reconstructed in three mathematical reviews.
