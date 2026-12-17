# A uniform small-share comparison for all ellipsoids

17 December 2026. Author freeze v2; supersedes the three-dimensional v1.

**Theorem.** For each dimension \(d\ge2\) there is \(c_d>0\) such that every nonspherical ellipsoid \(O\subset\mathbb R^d\) of the same volume as the unit ball \(B^d\) satisfies
\[
 I_O(c)<I_{B^d}(c)\quad(0<c<c_d\text{ or }1-c_d<c<1),
 \qquad I_\Omega(c)=\inf_{|E|=c|\Omega|}P(E;\Omega).
\]
The constant is uniform over all ellipsoid axes and does not require separation from the round ball. We prove no connection to the independent central-share band, and no all-share result for general ellipsoids in \(d>2\).

Write \(m=d-1,\ \omega_j=|B^j|,\ V_0=\omega_d/2\). Use target physical volume \(V\) and the reference volume radius \(R=(V/V_0)^{1/d}\), so the half-space reference perimeter is \(dV_0R^{d-1}\). Write the ellipsoid semiaxes as \(a,b_1,\ldots,b_m\), with \(a=\max(a,b_1,\ldots,b_m)>1\) and \(a\prod_i b_i=1\). In inward coordinate \(x\) and transverse coordinate \(y\) at an axial tip of length \(a\), the near wall graph and opposite wall are
\[
 f(y)=a\left(1-\sqrt{1-\sum_i y_i^2/b_i^2}\right),\qquad
 2a-f(y).
\]
The principal curvatures at the tip are \(\kappa_i=a/b_i^2\).

## 1. Bounded axes, including arbitrarily near the sphere

Fix \(A>1\). On \(a\le A\) write \(a=e^t,\ b_i=e^{\lambda_i t}\), where \(0\le t\le\log A\), \(\sum_i\lambda_i=-1\), and \(-m\le\lambda_i\le1\). The lower bound follows since the other \(m-1\) entries are at most one. At fixed \(\lambda\), define \(H(t)=\sum_i\kappa_i=\sum_i e^{(1-2\lambda_i)t}\), with \(H'(0)=m+2\) and \(H''\ge0\). All bounds below for each fixed \(A,d\) are uniform over this compact parameter set, with their first \(t\) derivatives.

Use \(E_r=O\cap B_r((-\delta(r),0))\), where \(\delta(r)=\sqrt{1+r^2}-1\). At \(t=0\) this is a classical orthogonal ball cap, since the distance between the two ball centers is \(\sqrt{1+r^2}\). For sufficiently small \(r>0\) the transverse ball projection lies strictly within the wall-graph domain and its sphere cannot meet the opposite wall, uniformly in the compact parameters. Scaling by \(r\) about the trial-ball center, the near-wall condition becomes \(x>G_{r,t}(y)\), where
\[
 G_{r,t}(y)=\delta(r)/r+r^{-1}f(ry)
           =\tfrac r2(1+\textstyle\sum_i\kappa_i y_i^2)+O(r^3).
\]
The coefficients and remainders are smooth on a common parameter neighborhood of \(r=0\), including negative \(r\) for analytic extension of the expressions, by the positive square root and the lower bounds on \(b_i\). In particular all errors here are uniform after a \(t\) derivative and boundedly many transverse derivatives on \(|y|\le1\).

On the scaled sphere use \(x=s,\ y=\sqrt{1-s^2}\,\theta\), \(\theta\in\mathbb S^{m-1}\), with area element \((1-s^2)^{(d-3)/2}\,ds\,d\theta\). This parametrization also gives both semicircles when \(d=2\), with the two-point counting measure on \(\mathbb S^0\); the latitude density is smooth near \(s=0\) in all dimensions. Any rim occurs at \(s=O(r)\), by the bound on \(G\). On that neighborhood the derivative in \(s\) of \(s-G_{r,t}(\sqrt{1-s^2}\theta)\) is \(1+O(r^2)>0\), and the function switches sign across the neighborhood given a sufficiently large uniform radius constant. Thus there is a unique rim latitude, smooth at \(r=0\) by the implicit function theorem, with
\[
 s_*=\tfrac r2(1+\textstyle\sum_i\kappa_i\theta_i^2)+O(r^3).
\]
The wall includes exactly \(s>s_*\). Relative perimeter is the spherical area inside the open ellipsoid, with no cost on the ellipsoid itself. Integration over latitude and use of \(\int_{\mathbb S^{m-1}}\theta_i^2\,d\theta=\omega_m\) give
\[
 P(E_r;O)=r^{d-1}\big[dV_0-p_1r+O(r^3)\big],
 \qquad p_1=\omega_m(m+H)/2.                                           \tag{1}
\]

For volume, in each transverse azimuth the scaled projected rim is at \(\rho_*=\sqrt{1-s_*^2}=1-O(r^2)\). The scaled volume is the integral of \(\sqrt{1-\rho^2}-G_{r,t}(\rho\theta)\) for \(0\le\rho\le\rho_*\) with polar factor \(\rho^{m-1}\,d\rho\,d\theta\). Indeed \(G\ge0\) grows in \(\rho\), and the lower hemisphere is below the wall. The integrand vanishes at \(\rho_*\). Extending the integral to \(\rho=1\) produces \(O(r^3)\) error because the omitted annulus has width \(O(r^2)\) and both terms there are \(O(r)\). After \(t\) differentiation the boundary term at \(\rho_*\) vanishes, and the annulus estimate follows also for the differentiated integrand since \(\partial_tG=O(r)\). Thus, using \(\int_{B^m}y_i^2\,dy=\omega_m/(m+2)\),
\[
 |E_r|=r^d\big[V_0-v_1r+O(r^3)\big],
 \qquad v_1=\tfrac{\omega_m}2(1+H/(m+2)).                              \tag{2}
\]
Smoothness through \(r=0\) of the bracket in (2) can be justified directly: the missing hemisphere portion \(\int_{\rho_*}^1 \rho^{m-1}\sqrt{1-\rho^2}\,d\rho\) is \(\int_0^{s_*} s^2(1-s^2)^{(m-2)/2}\,ds\), a smooth function of the signed upper limit near zero, even when \(m=1\). The wall term integrates a smooth integrand up to the positive smooth upper radius \(\rho_*\). For the area in (1), the analogous missing latitude integral has density smooth near zero. These checks give uniform first \(t\)-derivative asymptotics throughout, including near \(t=0\).

For exact volume \(V\), the map \(r\mapsto r\big((|E_r|/r^d)/V_0\big)^{1/d}\) has derivative one at zero and admits a uniformly smooth local inverse \(r=R+(v_1/(dV_0))R^2+O(R^3)\). Substitution into (1) gives the exact-volume trial perimeter
\[
 dV_0R^{d-1}+(m v_1-p_1)R^d+O(R^{d+1})
 =dV_0R^{d-1}-\frac{\omega_m H}{m+2}R^d+O(R^{d+1})
\]
with the same \(C^1\)-in-\(t\) control. Because \(H'\ge m+2\), this is strictly decreasing along each fixed-\(\lambda\) path for all sufficiently small positive \(R\), uniformly. The trial at \(t=0\) is a sharp ball minimizer. This proves the comparison for \(1<a\le A\), with no lower bound on \(a-1\).

## 2. Unbounded axes

For any \(a\), now center the trial ball **at the tip itself**. Its intersection volume with \(O\) is continuous in \(r\) by dominated convergence (a sphere has zero volume), starts at zero and reaches \(|O|\) for sufficiently large finite radius. Choose any \(r\) giving exact \(V\). Let \(\rho(r)\) be the surface measure of directions on \(\mathbb S^{d-1}\) whose point at distance \(r\) is inside \(O\). Convexity and the tip in \(\overline O\) imply each direction stays inside on an initial interval or never enters, so \(\rho\) is nonincreasing. The tangent supporting half-space gives \(\rho\le dV_0\). For every radius, the relative perimeter of \(O\cap B_r\) is precisely \(r^{d-1}\rho(r)\): on the open domain \(O\) its indicator is the restriction of the indicator of the trial ball, whose variation there is spherical area on \(O\). This remains true if the wall intersects or is tangent to the sphere. By polar integration \(V=\int_0^r u^{d-1}\rho(u)\,du\), so \(r\ge R\) and \(V\ge \rho(r)r^d/d\). It follows that
\[
 \frac{P(O\cap B_r;O)}{dV_0R^{d-1}}
       \le \left(\frac{\rho(r)}{dV_0}\right)^{1/d}.                      \tag{3}
\]

Put \(\kappa=\max_i\kappa_i\ge a^{1+2/m}\), since a shortest transverse semiaxis is at most \(a^{-1/m}\). The exact inequality \(1-\sqrt{1-u}\ge u/2\) forces every point inside \(O\) to obey \(x\ge \kappa y_{\rm short}^2/2\). In latitude coordinates \(s=\omega_x,\ \omega_{\rm short}=\sqrt{1-s^2}\theta_{\rm short}\), the inward hemisphere therefore omits the entire region
\[
 0<s<\min(\kappa r/8,1/4),\qquad |\theta_{\rm short}|\ge3/4.
\]
Indeed \(\omega_{\rm short}^2\ge(15/16)(9/16)>1/4\) there. The angular set in \(\mathbb S^{m-1}\) has positive measure depending only on \(d\) (both points when \(m=1\)); the latitude density has a strictly positive minimum on \([0,1/4]\). Thus the omitted solid angle is at least \(K_d\min(\kappa r,1)\) for some fixed \(K_d>0\). Applying \((1-u)^{1/d}\le1-u/d\) to (3) and using \(r\ge R\) gives
\[
 P(O\cap B_r;O)/(dV_0R^{d-1})\le1-C_d\min(a^{1+2/m}R,1)
\]
with \(C_d=K_d/(d^2V_0)>0\). The sharp ball expansion from §1 at \(t=0\) gives \(I_{B^d}(V/\omega_d)/(dV_0R^{d-1})\ge1-D_dR\) for some \(D_d>0\) and all small positive \(R\). Choose \(A\) with \(C_d A^{1+2/m}>D_d\), and then choose \(R<C_d/D_d\), also satisfying the compact-axis restriction from §1 for this \(A\). For \(a\ge A\) the deficit is strictly larger than \(D_dR\) whether \(a^{1+2/m}R\le1\) or above one. This completes the all-axis comparison for small shares. Complementation gives the other endpoint band.

The classical sharp orthogonal ball-cap input is in Burago and Zalgaller, *Geometric Inequalities*, Springer (1988), Theorem 9.26, [monograph](https://doi.org/10.1007/978-3-662-07441-1), attributed to Burago and Maz'ya; see [Xia–Zheng, §1](https://arxiv.org/html/2611.11728v1). The full planar ellipse and all-dimensional prolate comparisons are separate [batch 3532](https://github.com/blakestone-x/math/blob/79887f74ef96b61bef033e811df54ccf8b267a00/Square-Partitions/prolate-all-share-relative-isoperimetry-3532/theorem.md). No assertion of external peer review or of resolving the all-convex comparison is made.
