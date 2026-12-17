# A moving-axis Wulff inequality and the optimal error in the half-volume law

## Statement

Let \(M^n\) be a connected closed smooth Riemannian manifold,
\(n\ge2\), with ordinary volumes. Fix \(0<t<2\), and let \(I_v(a)\)
be the least energy
\[
        t\,\mathcal H^{n-1}(AB)+P(E),\qquad |A|=a,\quad |E|=v
\]
of a finite-perimeter partition \(A,B,E\), where \(AB\) is the
common reduced boundary. Let \(J\) be the single-volume profile,
\(r=v^{1/n}\), \(\alpha=(n-1)/n\), \(c=t/2\), and
\[
   K_e=B_1(ce)\cap B_1(-ce),\qquad
   k=|K_e|,\qquad \sigma_t=n k^{1/n},
\]
with \(e\) a Euclidean unit vector. The bulk volume ranges over a
compact subset \(K_0\Subset(0,|M|)\). In dimensions \(2\le n\le7\)
there is no further condition. In dimensions \(n\ge8\) assume all
single minimizers at the limiting bulk volumes have smooth boundary.

**Theorem.** Uniformly on \(K_0\),
\[
       I_v(a)=tJ(a+v/2)+\sigma_t v^\alpha+O(r^{n+1}).              \tag{1}
\]
The exponent \(1+1/n\) of \(v\) in the error cannot in general be
increased, even at \(t=1\) on flat tori, in **every** dimension
\(n\ge2\). Moreover, for each minimizer, if \(p_A\) is the multiplier
for varying \(a\) at fixed \(v\), then uniformly for small \(|d|\),
\[
       I_v(a)\ge tJ(a+v/2+d)+\sigma_t v^\alpha
                            -p_A d-C d^2-Cr^{n+1}.               \tag{2}
\]

There is quantitative shape control as well. In orthonormal normal
coordinates at a suitable point and after division by \(r\), the
small region differs in Euclidean measure from a translated,
rotated volume-one lens by \(O(r)\). The Hausdorff error of their
closed supports in those coordinates is \(O(r^{1/n})\).
The proof uses [H] for the local completion of the interface and
[N] for qualitative concentration. The new ingredient is an estimate
for arbitrary bounded finite-perimeter sets, with no regularity
assumption at the rim of a lens.

## 1. A Euclidean signed-axis estimate

Fix a radius \(R\). Let \(F\subset B_R(0)\subset\mathbb R^n\)
have finite perimeter, \(|F|=k\) and barycenter zero. Write \(\nu\)
for its outer normal, \(dS\) for reduced-boundary area, and let
\(\zeta:\partial^* F\to\{-1,1\}\) be any measurable sign. Define
\[
       D=\int_{\partial^* F}(1-c\zeta e\cdot\nu)\,dS-nk\ge0.      \tag{3}
\]
Indeed the integrand dominates the support function of \(K_e\),
and the Wulff inequality applies. We prove for \(D\le1\)
\[
 \begin{split}
  \int_{\partial^* F}|\nu-c\zeta e-x|\,dS&\le C\sqrt D,\\
  \left|\int_{\partial^* F}\zeta\,\nu\cdot(b+Qx)\,dS\right|
                         &\le C(|b|+|Q|)\sqrt D                 \tag{4}
 \end{split}
\]
for every affine field \(b+Qx\) valued in \(e^\perp\). Constants
depend on \(R,n,c\), not the sign, set or axis. In particular if
\[
         N_\varepsilon(x)=e+\varepsilon(b+Qx)+O(\varepsilon^2)
\]
on the boundary, with bounded coefficients and remainder constant,
then for small \(\varepsilon\)
\[
 \boxed{\displaystyle
  \int_{\partial^* F}(1-c\zeta N_\varepsilon\cdot\nu)\,dS
                        \ge nk+\tfrac12 D-C\varepsilon^2.}      \tag{5}
\]
For \(D\le1\) this follows from (4), \(P(F)\le(nk+D)/(1-c)\),
and Young's inequality. For \(D>1\) the error relative to (3)
is at most \(C|\varepsilon|(nk+D)\), which suffices.
In particular take the sign of \(N_\varepsilon\cdot\nu\) to get
a moving-axis bound with an absolute value. Keeping the actual signs
of the two contacts will be useful in the application.

### Transport deficit

Use the Brenier map \(T\) from \(F\) onto \(K_e\) as in
[FMP, proof of Theorem 2.3], with inner trace \(T_*\) on
\(\partial^* F\). We recall the specific facts used: \(T\) is a
bounded gradient of a convex function, with values in the closed
lens, pushes Lebesgue measure on \(F\) to that on \(K_e\), and
\(\det\nabla T=1\) almost everywhere on \(F\). Its matrix derivative
is positive semidefinite as a measure; in particular the singular
part of its divergence dominates the total variation of the singular
matrix derivative in Frobenius norm. The BV divergence formula
[FMP, (2.15)–(2.18), (2.24)–(2.27)] gives
\[
 nk\le\int_F\operatorname{div}T\,dx
     \le \operatorname{Div}T(F^{(1)})
     =\int_{\partial^* F}T_*\cdot\nu\,dS\le nk+D,                \tag{6}
\]
where \(F^{(1)}\) is the set of density-one points, and lowercase
divergence denotes the absolutely continuous density. The trace
lies in the closed lens. Since \(|T_*+c\zeta e|\le1\), (6) gives
\[
              \int_{\partial^* F}|\nu-c\zeta e-T_*|^2\,dS
                                                        \le 2D.  \tag{7}
\]
Also
\[
                        |D(T-\mathrm{id})|(F^{(1)})\le C\sqrt D. \tag{8}
\]
Here \(D(\cdot)\) is the distributional derivative. Indeed the
singular part is bounded by \(D\) by (6). For the eigenvalues
\(\lambda_i\) of \(\nabla T\), the arithmetic-geometric mean
inequality on their square roots gives
\(\sum_i(\sqrt{\lambda_i}-1)^2\le\sum_i\lambda_i-n\).
Use \(|\lambda_i-1|=|\sqrt{\lambda_i}-1|(\sqrt{\lambda_i}+1)\),
Cauchy–Schwarz and (6) for the absolutely continuous part.

### An additive trace estimate

A disconnected or irregular \(F\) need not satisfy an ordinary
uniform trace inequality. The following argument allows an additive
deficit term. Write \(P_K\) for perimeter with the support function
of \(K=K_e\). For \(G\subset F\) of finite perimeter,
\(|G|/k=\xi\le1/2\), let \(J_*\) be its \(K\)-perimeter on
\(\partial^* F\) and \(I_*\) that in \(F^{(1)}\). The usual
finite-perimeter decomposition, with \(K=-K\), gives
\[
 P_K(G)=I_*+J_*,\qquad
                   P_K(F\setminus G)=P_K(F)+I_*-J_*.
\]
Applying Wulff to both pieces and using \(P_K(F)\le nk+D\),
\[
 J_*-I_*\le D+nk[1-(1-\xi)^\alpha]
       \le D+2^{\alpha-1}nk\,\xi^\alpha
       \le D+2^{\alpha-1}(I_*+J_*).
\]
The middle estimate follows from \(1-(1-\xi)^\alpha\le\xi\).
Since \(2^{\alpha-1}<1\), this yields
\[
                          J_*+|G|\le C(I_*+D).                   \tag{9}
\]
For the volume term use Wulff again and \(\xi\le\xi^\alpha\).

Apply (9) to \(G=F\cap\{f>u\}\) above a median of a component
\(f=T_i-x_i\) on \(F\), and to \(G=F\cap\{f<u\}\) below it.
Integrate over the bounded range \([-R-1,R+1]\).
For almost every \(u\), the exterior contact is where the inner
trace \(f_*\) satisfies the same strict inequality, up to a surface-null
set: use the trace limit on the interior half-ball at a reduced
boundary point and exclude \(u=f_*\) by Fubini. Interior perimeter
integrates to at most \(C|Df|(F^{(1)})\) by BV coarea. As the support
function is bounded below by \(1-c\) on unit vectors, layer cake
and (8) give
\[
           \int_{\partial^* F}|f_*-m|\,dS+\int_F|f-m|\,dx
                    \le C\bigl(|Df|(F^{(1)})+D\bigr)
                    \le C\sqrt D
\]
for that median \(m\). Both \(F\) and \(K\) have barycenter zero,
so \(\int_F f=0\) by transport and \(|m|\le C\sqrt D\). Summing
the component bounds yields
\[
      \int_{\partial^* F}|T_*-x|\,dS+\int_F|T-x|\,dx\le C\sqrt D. \tag{10}
\]
Together with (7) this proves the first assertion in (4).

### The signed moment

Set \(w=\nu-c\zeta e\), \(x_e=x\cdot e\), and
\[
           Z(x)=\frac{2x}{1+|x|^2-c^2},\qquad
                       g(x)=x\cdot(b+Qx).
\]
The key identity is \(Z(w)\cdot\nu=1\), since
\(2w\cdot\nu=1+|w|^2-c^2\), for either sign and every unit normal.
Assume \(|b|+|Q|\le1\) by linearity. As \(b+Qx\) is tangent
to \(e^\perp\), \(\nu\cdot(b+Qx)=w\cdot(b+Qx)\). Use
\(c\zeta=\nu\cdot e-w\cdot e\), the first estimate of (4), and
the identity for \(Z\) to compute
\[
\begin{aligned}
 c\int_{\partial^* F}\zeta\,\nu\cdot(b+Qx)\,dS
  &=\int_{\partial^* F}\big[(\nu\cdot e)g(x)
                   -x_e g(x)\,Z(x)\cdot\nu\big]\,dS+O(\sqrt D)\\
  &=\int_F \big[\partial_e g-\operatorname{div}(x_e g Z)\big]\,dx
                                                     +O(\sqrt D).
\end{aligned}
\]
All substitutions have bounded Lipschitz constants on the relevant
ball because \(c<1\). The last volume integral differs from its
counterpart on \(K\) by \(O(\sqrt D)\) by (10) and transport.
On \(K\) it is zero: the part from \(Qx\) is odd under central
inversion, and the part from constant \(b\perp e\) is odd under
reflection in \(e^\perp\). This proves (4) and hence (5).

## 2. Application to the manifold profile

We recall exactly which parts of [H] are used. Its §1 gives
\[
              I_v(a)\le tJ(a+v/2)+\sigma_t v^\alpha+C r^{n+1}.  \tag{11}
\]
On extraction from any sequence of minimizers with \(v\to0\),
the construction of [H, §§2–3] gives a fixed-radius chart
\(\Omega\) about a center \(x_j\) with \(S_E\subset B_{C r}(x_j)\)
strictly inside \(\Omega\). In original normal coordinates a unit
field \(N\), the normal of the local foliation, has bounded
\(C^2\) norm for that chart. Put
\[
 \tau=\int_{AB\cap\Omega}(1-N\cdot\nu_A)\,d\mathcal H^{n-1},\qquad
 W_\zeta=\int_{\partial^* E}(1-c\zeta N\cdot\nu_E)\,d\mathcal H^{n-1},
\]
where the sign is \(+1\) on \(EB\) and \(-1\) on \(EA\).
Then [H, (10)] holds in the form
\[
 I_v(a)\ge tJ(a+v/2+d)-p_A d-C d^2+\tfrac t2\tau+W_\zeta-C v^2. \tag{12}
\]
In fact the signed expression is exact in [H, (7)–(8)] before
bounding it below by the absolute-value integrand. The volume
correction and absorption use only the \(AB\) tilt and \(P(E)\),
not that replacement. The allowed range of \(d\) and the constant
multiplying \(d^2\) can be kept uniform as in [H, §4].

In these normal coordinates divide \(E\) by \(r\) and call the
result \(F_0\); it is bounded, with Euclidean volume
\(1+O(r^2)\) by the metric expansion and bounded Euclidean perimeter
by [N, (3)]. Write
\[
       F_0=z+\lambda F,\qquad z=\text{barycenter of } F_0,\qquad
              \lambda=(|F_0|/k)^{1/n}.
\]
Thus \(F\) satisfies the hypotheses of §1 with a fixed radius.
Normalize the components of \(N\) to Euclidean length one in the
chart, calling the result \(\widehat N\). On this bounded scaled
set the metric, surface Jacobian, and unit normal conversions incur
\(O(r^2)\) errors. Taylor expansion gives
\[
 \widehat N(r(z+\lambda x))=e+r Qx+O(r^2),\quad
           e=\widehat N(rz),\qquad Q=\lambda\,D\widehat N(rz).
\]
Because \(\widehat N\) is unit, the range of \(Q\) is in \(e^\perp\).
Use the transported signs \(\zeta\) on \(F\). Formula (5) gives
\[
 \begin{aligned}
 W_\zeta
    &\ge (r\lambda)^{n-1}(nk+\tfrac12 D-C r^2)\\
    &\ge \sigma_t v^\alpha+c_0 r^{n-1}D-Cr^{n+1}               \tag{13}
 \end{aligned}
\]
for some \(c_0>0\). Combined with (11)–(12), and \(2n\ge n+1\),
this proves (1) and (2). It gives in the selected charts, by
taking \(d=0\),
\[
                          D\le Cr^2,\qquad \tau\le Cr^{n+1}.    \tag{14}
\]
These estimates also explain the improvement: the linear
moving-normal error is bounded by a constant times \(r\sqrt D\)
in scaled units and can be absorbed by the deficit, even at the rim.

Since \(P_{K_e}(F)-nk\le D\), [FMP, Theorem 1.1] gives symmetric
difference \(O(r)\) from a translate of \(K_e\). The translation is
\(O(r)\) by boundedness and the zero barycenters (a good translate
must intersect the set, hence has bounded displacement). Therefore
\(|F\triangle K_e|=O(r)\). In these coordinates [N, (7)] gives
uniform lower volume density on the small support and on its
complementary support up to some fixed radius, since a point of
the latter lies in the support of at least one other label.
The same lower density on the lens support follows from convexity
and an interior ball. If a point of one closed support is at
distance \(d_*\) from the other, the ball there of radius
\(\min(d_*/2,\delta_*)\), with \(\delta_*>0\) fixed small,
charges the symmetric difference at least a constant times that
radius to the \(n\)-th power. Thus the Hausdorff error is
\(O(r^{1/n})\). Returning to \(F_0\) changes the reference dilation
from \(\lambda\) to the unit-volume value \(k^{-1/n}\) by only
\(O(r^2)\), as claimed.

The estimates are uniform by the sequential criterion. For (2)
first fix common constants for the allowed \(d\) and the \(d^2\)
term as above. Failure of a uniform bound for a remaining error
divided by its claimed power would give a sequence with that ratio
tending to infinity, contradicting the finite bound along its
extracted subsequence. For the shape conclusion the chart and
comparison lens may be chosen separately for each minimizer.

## 3. Sharpness at fixed bulk volume in every dimension

Take \(t=1\) on a flat \(n\)-torus, and fix a sufficiently small
positive \(a\). On a neighborhood of \(a\) the single isoperimetric
regions are embedded Euclidean balls. Indeed [NP, Theorem A] with
one finite label places any minimizer of sufficiently small volume
\(w\) in a single component of diameter at most \(C w^{1/n}\).
It thus lies in an embedded flat ball. Ordinary Euclidean
isoperimetry and its equality case, and feasibility of an embedded
round ball, give the assertion. This uses the small-total-volume
theorem only for the single profile; \(a\) is then fixed as
\(v\downarrow0\).

Take the ball of volume \(a+v/2\) and radius
\(R_v=((a+v/2)/\omega_n)^{1/n}\to R_0>0\). Center Euclidean
coordinates \((y,z)\) at its north pole. In a patch of fixed
positive size its boundary is
\(z=f(y)=\sqrt{R_v^2-|y|^2}-R_v\).
Put \(\ell=(v/k)^{1/n}\) and shear the vertical lens
\(\ell K_{e_n}\) by \((y,z)\mapsto(y,z+f(y))\).
Use the resulting body for \(E\), keeping the bulk ball and
its exterior off this body. For small \(v\) the entire operation
is within the patch; outside the lens footprint the original
boundary is untouched, so there is no cutoff or transition cost.
The shear has determinant one and its midplane is the original
interface. Thus the lens has volume **exactly** \(v\) and removes
**exactly** \(v/2\) from the ball. In particular there is no volume
term of the order computed next.

Write \(D_0=\{x\in\mathbb R^{n-1}:|x|<\sqrt3/2\}\),
\(u=(1-|x|^2)^{1/2}\). The two unscaled caps over \(x\in D_0\)
have normals \((x,\pm u)\) and area elements \(dx/u\).
The shear gradient there is
\(g=\nabla f(\ell x)=-\ell x/R_v+O(\ell^3)\).
The cap area factors are
\[
  |(x\mp u g,\pm u)|=
          1\mp u\, x\cdot g+
          \tfrac12 u^2\bigl(|g|^2-(x\cdot g)^2\bigr)+O(\ell^3).
\]
On the removed disk the factor is
\(\sqrt{1+|g|^2}=1+\tfrac12 |g|^2+O(\ell^4)\).
Adding the cap contributions and subtracting the disk, the trial
energy is
\[
 J(a+v/2)+\sigma_1 v^\alpha+
       \frac{\ell^{n+1}}{R_v^2}
        \int_{D_0}|x|^2\bigl[(1-|x|^2)^{3/2}-\tfrac12\bigr]\,dx
                              + O(\ell^{n+2}).                  \tag{15}
\]
Here the flat excess is \(nk\ell^{n-1}=\sigma_1 v^\alpha\) by
divergence on the lens, as in [N, §2].

The integral is strictly negative. On \(0\le s\le3/4\),
convexity bounds \((1-s)^{3/2}\) above by its secant
\(1-(7/6)s\). Under the weight \(|x|^2 dx\) on \(D_0\) the
mean of \(s=|x|^2\) is
\((3/4)(n+1)/(n+3)\). Hence the mean of the bracket in (15)
is at most
\[
              \tfrac12-\tfrac78\,\frac{n+1}{n+3}
                   \le \tfrac12-\tfrac78\cdot\tfrac35<0.
\]
The trial alone therefore puts the minimum **below** its two-term
prediction by at least a positive constant times \(v^{1+1/n}\)
for all sufficiently small \(v\). This precludes a little-oh
error at that exponent; (1) supplies the matching order from below.
No claim is made that (15) gives the minimizing coefficient.

## References and scope

* [H] [The universal half-volume shift for a vanishing chamber](https://github.com/blakestone-x/math/blob/2a6b8480979f70ed831537154eaf640acb90945c/Square-Partitions/universal-half-volume-shift-3401/theorem.md),
  especially §§1–3 and the uniformity argument of §4.
* [N] [Lens or ball? Nucleation on a closed manifold with one vanishing chamber](https://github.com/blakestone-x/math/blob/38d6bd62a3fb9706a273f70297ef7bab468c463e/Square-Partitions/vanishing-chamber-lens-or-ball-3399/theorem.md),
  especially (3) and (7).
* [FMP] A. Figalli, F. Maggi and A. Pratelli,
  [A mass transportation approach to quantitative isoperimetric inequalities](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf),
  Theorems 1.1 and 2.3, §§2.1–2.2 and the trace method of §3.
* [NP] S. Nardulli and A. Pratelli,
  [Connectedness properties of small minimal clusters in Riemannian or Finsler manifolds](https://arxiv.org/pdf/2504.20587v2),
  Theorem A and the introductory discussion of one label.

A December 17, 2026 screen included quantitative Wulff inequalities,
anisotropic small-volume profiles and double-bubble expansions.
The signed density in (3) and the absolute-value version of (5)
are not being treated as smooth uniformly elliptic anisotropies.
The classical transport and quantitative Wulff results are inputs.
No historical priority, external peer review or formal verification
is claimed. This theorem concerns constant volume density, and
does not give an exact finite-volume classification.
