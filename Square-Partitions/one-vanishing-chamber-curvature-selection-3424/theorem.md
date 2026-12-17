# Where does a tiny chamber attach? Scalar and extrinsic curvature in the two-volume profile

## Statement

Let \(M^n\) be connected, closed and smooth, \(n\ge2\), with
Riemannian metric \(g\) and ordinary volume. Fix \(0<t<2\).
For a finite-perimeter partition \(A,B,E\) charge
\[
          t\,\mathcal H^{n-1}(AB)+P(E),\qquad |A|=a,\quad |E|=v,
\]
where \(AB\) denotes the shared reduced boundary. Call the minimum
\(I_v(a)\). Write \(J\) for the ordinary single-volume profile,
\(\mathcal I(m)\) for its minimizing sets at volume \(m\). Fix
\(0<m<|M|\). Assume if \(n\ge8\) that **every** \(U\in\mathcal I(m)\)
has smooth boundary. For \(2\le n\le7\) there is no extra hypothesis.

Set \(d=n-1,\ c=t/2,\ e=e_n,\ K=\overline B_1(ce)\cap
\overline B_1(-ce),\ k=|K|,\ \ell=(v/k)^{1/n}\). For
\(x\in\partial U\), let \(S_x\) be the tangential derivative of
the exterior unit normal, \(H(U)=\operatorname{tr}S_x\) its constant
trace (positive on Euclidean balls), and
\(S_x^\circ=S_x-(H(U)/d)I\). Use the Frobenius norm and scalar
curvature positive on round spheres.

**Theorem.** Define
\[
 {\cal L}(U,x)=
  A_{n,c}\operatorname{Scal}_g(x)+
  B_{n,c}\,H(U)^2+C_{n,c}\,|S_x^\circ|^2                         \tag{1}
\]
with the positive constants below. Uniformly for bounded real \(s\),
\[
 \boxed{\begin{aligned}
 I_v(m-v/2+s\ell^{n+1})={}&tJ(m)+nk\ell^{n-1}\\
 &+\ell^{n+1}
 \min_{\substack{U\in\mathcal I(m)\\x\in\partial U}}
       \{s\,tH(U)-{\cal L}(U,x)\}+o(\ell^{n+1}).
 \end{aligned}}                                                  \tag{2}
\]
For each such sequence with \(s\to s_0\), every limiting bulk
minimizer and attachment point of \(E\) attain the minimum for
\(s_0\). In particular at \(s=0\) the limit **maximizes** (1).
On a fixed bulk minimizer, only scalar curvature and the squared
traceless second fundamental form vary. There is no additional
term in the normal Ricci curvature.

The minimum in (2) is over actual minimizing regions at one fixed
volume, not nearby stationary competitors. No differentiability of
\(J\), strict stability, nondegeneracy, uniqueness, connectedness of
the bulk boundary or prescribed number of components is assumed.
Equal values of this selection criterion alone need not imply
coexistence at positive \(v\).

### Constants

Use \(D=\{y\in\mathbb R^d:|y|<R\}\), \(R=\sqrt{1-c^2}\),
\(u=\sqrt{1-|y|^2}\) and \(\omega_d=|B_1^d|\). Then
\[
 A_{n,c}=\frac12\int_K y_1^2\,dy\,dz
         =\frac1d\int_D |y|^2(u-c)\,dy,\qquad
 B_{n,c}=\frac{c}{d^2}\int_D |y|^2(c/u^3-1)\,dy .
\]
For \(d\ge2\), set
\[
 \begin{gathered}
 h(r)=\sum_{j\ge0}a_j r^{2j+2},\quad
 a_0=1,\quad a_j=a_{j-1}\frac{2j+d+1}{2j+d+2}\quad(j\ge1),\\
 \lambda=c^2 R h'(R)/h(R),\qquad
 C_{n,c}=\frac{c\omega_d R^{d+2}(2-\lambda)}{2(d+\lambda)} .
 \end{gathered}
\]
For \(d=1\) omit the identically zero traceless term. In dimension
three the constants simplify to
\[
 (A_{3,c},B_{3,c},C_{3,c})
  =\pi(1-c)^3\left(\frac{3c^2+9c+8}{60},\
                     \frac{c(c+3)}8,\ \frac{c(c+1)}6\right).
                                                                    \tag{3}
\]
In particular at equal tensions the quantity maximized is
\[
 \frac{53\pi}{1920}\operatorname{Scal}_g(x)
      +\frac{7\pi}{256}H(U)^2+\frac{\pi}{64}|S_x^\circ|^2 .
\]

We give the argument in all dimensions. The flat local problem,
including the deformation of the exterior interface, is a quadratic
transmission problem. To handle a curved ambient space, we normalize
one transverse derivative of a local foliation and control the
divergence error of a perturbed calibration by a tangential primitive.
The remaining second-order metric flux is divergence-free and cancels
the disk term exactly.

## 1. Tangent-plane problem

For \(S\) a symmetric \(d\times d\) matrix let
\(q(y)=Sy,\ W=u(I-yy^T)\) on \(D\). Set
\[
\begin{aligned}
 {\cal P}(\psi)&=\int_D\big[(\nabla\psi-q)\cdot W(\nabla\psi-q)
               +2c\,q\cdot\nabla\psi-c|q|^2\big]\,dy
                      +c\int_{D^c}|\nabla\psi|^2\,dy,\\
 {\cal D}(\beta)&=\int_D\big[c|q+\beta|^2
           -c^2(q+\beta)\cdot W^{-1}(q+\beta)\big]\,dy
                    -c\int_{\mathbb R^d}|\beta|^2\,dy .
\end{aligned}
\]
Over smooth compactly supported scalar functions \(\psi\) and smooth
compactly supported divergence-free vector fields \(\beta\) on
\(\mathbb R^d\),
\[
 \inf {\cal P}=\sup {\cal D}
       =-B_{n,c}(\operatorname{tr}S)^2-C_{n,c}|S^\circ|^2 .       \tag{4}
\]
Minimize first in the closed \(L^2\) space of limits of gradients,
using uniform positivity of \(W\). The orthogonal complement is
the closure of the indicated solenoidal fields: orthogonality to
both classes would force zero divergence and all distributional
curls zero by testing rotated two-coordinate gradients. Each
component is then harmonic in \(L^2\), hence zero; this holds
also in \(d=1\) with just the divergence test. Adding
\(2c\int\beta\cdot\nabla\psi=0\) before pointwise minimization gives
the dual integrand. Equality follows by taking \(-1/(2c)\) times
the derivative of the primal quadratic at the minimizing gradient
as the dual vector, then using density. The value is quadratic
because the minimizing gradient is linear in \(S\), and orthogonal
conjugation invariance kills the cross term between scalar and
traceless parts (average the latter over axis permutations after
diagonalization).

For \(S=I\) take \(\beta=0\); the pointwise minimizing gradient
\(y-cy/u^3\) on the disk, zero outside, is obtained from a radial
function set to zero on the rim and outside, then approximated by
smoothing. This gives \(-d^2 B_{n,c}\). Positivity of \(B_{n,c}\)
amounts to the weighted average of \((1-R^2 r^2)^{-3/2}\) with
weight \((d+2)r^{d+1}\) on \([0,1]\) exceeding
\((1-R^2)^{-1/2}\). In the power series in \(R^2\) the ratio
of the coefficients is
\((2j+1)(d+2)/(2j+d+2)>1\) for every \(j\ge1\), with equal
constant terms.

For \(d\ge2\) and \(\operatorname{tr}S=0\) put
\(Y(\omega)=\omega\cdot S\omega\) on the unit sphere in
\(\mathbb R^d\), a spherical harmonic of degree two. The interior
Euler operator for the homogeneous part is
\(\operatorname{div}(W\nabla)\). Its degree-two regular solution
has radial equation
\[
     (r^{d-1}u^3 h')'=2d\,r^{d-3}u h.
\]
Substitution gives exactly the convergent series above, since the
equation expands to
\((1-r^2)h''+[(d-1)/r-(d+2)r]h'-2dh/r^2=0\).
One has \(0<\lambda<2\): in \(r(1-r^2)h'-2h\) the coefficients
at \(r^{2j+2}\) are \(2j(a_j-a_{j-1})<0\) for \(j\ge1\),
with vanishing initial term.

Set \(L=R^2(\lambda-2)/(2(d+\lambda))\) and take
\[
 \psi(r\omega)=Y(\omega)
 \begin{cases}
   r^2/2+(L-R^2/2) h(r)/h(R),& r\le R,\\
   L(R/r)^d,& r>R .
 \end{cases}
\]
This is continuous with approximable gradient, by cutoff at large
radii using \(r^{-d}\) decay, then mollification. Inside,
\(W(\nabla\psi-q)+cq\) is solenoidal by the ODE and zero trace;
outside \(c\nabla\psi\) is solenoidal by harmonicity. Normal fluxes
agree by \(\lambda(L-R^2/2)+R^2=-dL\). This proves minimality.
For the energy use integration by parts on the homogeneous interior
mode, on the \(q\)-cross term and on the exterior harmonic. With
\(Z=\int_{\mathbb S^{d-1}}Y^2=2\omega_d|S|^2/(d+2)\), by the
ordinary fourth moments of a unit direction, one has
\(\int_D|q|^2=Z R^{d+2}/2\). The result is
\[
 c R^{d-2} Z
 \left[\lambda(L-R^2/2)^2+2R^2 L-R^4/2+dL^2\right]
                 =-C_{n,c}|S|^2 .
\]
For \(d=2\), \(h\) is proportional to \(2/[u(1+u)]-1\) by
the ODE and normalization, so
\(\lambda=2(2c+1)/(c+2)\); integration of the radial formulas gives
(3). This completes (4).

## 2. Metric terms

Use orthonormal geodesic coordinates at a point, with exterior normal
\(e=e_n\) when the center lies on the bulk surface. For bounded
\(X=(y,z)\) in these coordinates the expansions are
\[
 g(\ell X)=I+\ell^2 G(X)+O(\ell^3),\quad
 J_g(\ell X)=\sqrt{\det g(\ell X)}
               =1+\ell^2 j(X)+O(\ell^3),
\]
\[
 G(X)(v_1,v_2)=-\tfrac13\operatorname{Rm}(v_1,X,v_2,X),
 \qquad j(X)=-\tfrac16\operatorname{Ric}(X,X).
\]
Here the sectional numerator is
\(\operatorname{Rm}(v_1,X,v_1,X)\). These are the usual normal
coordinate formulas: the exponential differential in a parallel
frame has quadratic term \(-\operatorname{Rm}(\cdot,X,\cdot,X)/6\)
by the Jacobi equation, giving the two formulas by taking Gram
matrix and volume. For Euclidean unit normal \(\nu\) the area
factor is \(J_g\sqrt{\nu\cdot g^{-1}\nu}\), with quadratic coefficient
\[
                         j_s(X,\nu)=j(X)-G(X)(\nu,\nu)/2 .
\]

At a given point the net metric correction is
\[
 {\cal R}=\int_{\partial K}j_s(X,\nu_K)\,dS
          -2c\int_D j_s((y,0),e)\,dy-d\int_K j(X)\,dX
                =-A_{n,c}\operatorname{Scal}_g .                  \tag{5}
\]
Here is a direct check of the cancellation of the normal Ricci
component. On the caps \(X=(y,\pm z_0)\), \(z_0=u-c\),
\(\nu_K=(y,\pm u)=X\pm ce\) and \(dS=dy/u\). Write
\(r=|y|,\ S_0=\operatorname{Scal}_g,\ N_0=\operatorname{Ric}(e,e)\),
\[
 T=(S_0-N_0)r^2/d,\qquad L=N_0r^2/d .
\]
These last two expressions are the angular averages of
\(\operatorname{Ric}(y,y)\) and
\(\operatorname{Rm}(e,y,e,y)\), viewing \(y\) as horizontal.
Then \(3{\cal R}\) integrates over \(D\) the expression
\[
 -(T+N_0 z_0^2-c^2L)/u+c(T-L)+d(Tz_0+N_0 z_0^3/3).
\]
Use the identities
\[
 \int_D r^4/u=(d+2)\int_D r^2z_0,\qquad
 \int_D r^2z_0^{p-1}/u=(d/p)\int_D z_0^p\quad(p=1,2,3)
\]
from divergence of \(yr^2 z_0\) and \(yz_0^p\); the rim terms
vanish. The \(S_0\) coefficient times \(d\) integrates
\(r^2(-1/u+c+dz_0)=-r^4/u+(d-1)r^2z_0\), giving
\(-3\int_D r^2 z_0\). The \(N_0\) coefficient times \(d\)
integrates
\[
 r^2(r^2+z_0^2)/u-d z_0^2/u-d r^2 z_0+d^2 z_0^3/3.
\]
Its integral is zero: replace \(\int d^2 z_0^3/3\) by
\(\int d r^2 z_0^2/u\), combine with \(-d z_0^2/u\) to obtain
\(-du z_0^2\), and use
\(\int r^2 z_0=\int r^2(z_0^2+c z_0)/u\) and the identities
above. This proves (5), including \(d=1\).

## 3. Upper comparison

Take any \(U\in\mathcal I(m)\), \(x\in\partial U\), and work in
the preceding normal coordinates \((Y,Z)\) there with
\(U=\{Z<f(Y)\}\) locally. Write \(S=S_x,\ q(y)=Sy\), so
\(\nabla f(\lambda y)=-\lambda q(y)+O(\lambda^2)\) on bounded disks.
For fixed \(\psi\in C_c^\infty(\mathbb R^d)\) replace \(f(Y)\)
by \(f(Y)+\lambda^2\psi(Y/\lambda)\) and insert the lens
between this graph plus and minus \(\lambda(u-c)\) over
\(Y=\lambda y\), \(y\in D\). This is an ordinary vertical shear
of \(\lambda K\) with coordinate Jacobian one. Choose \(\lambda\)
to make the Riemannian volume of \(E\) exactly \(v\); indeed
\[
 v=\lambda^n\left[k+\lambda^2\int_K j+O(\lambda^3)\right],
 \qquad \lambda=\ell\left[1-\frac{\ell^2}{nk}\int_K j
                                      +O(\ell^3)\right].
\]
Existence follows by continuity between \(\ell/2\) and \(2\ell\).
The shear shifts scaled positions by \(O(\lambda)\), harmless
in the indicated metric terms.

The two caps in the new cluster have Euclidean area factors relative
to the original caps
\[
 |(y\mp u b,\pm u)|=1\mp u\,y\cdot b+
      \tfrac12u^2(|b|^2-(y\cdot b)^2)+O(|b|^3),\qquad
 b=\lambda(\nabla\psi-q)+O(\lambda^2).
\]
Thus the Euclidean excess after subtracting the replaced bulk
patch is \(nk\lambda^d\) plus \(\lambda^{d+2}\) times
\[
 \int_D\!\big[(\nabla\psi-q)\cdot W(\nabla\psi-q)-c|q|^2\big]
             +c\int_{D^c}(|\nabla\psi|^2-2q\cdot\nabla\psi)
\]
up to \(o(\ell^{d+2})\). Use \(dS=dy/u\), cancellation of the
linear terms, and the divergence theorem on the flat lens for the
leading term. In the metric corrections the normals and positions
tend to those of the unmodified caps or plane, so over the exterior
disk complement the two graph corrections cancel. The first two
terms of (5) remain, and replacing \(nk\lambda^d\) by \(nk\ell^d\)
adds the last term of (5), all at order \(\ell^{d+2}\).

The modified graph increases the lower volume by
\(\lambda^{d+2}\int\psi+o(\ell^{d+2})\), then insertion removes
\(v/2+O(\ell^{n+2})\) from that side by the coordinate symmetry
and metric error. A smooth volume-changing flow supported away
from the patch restores the target at cost
\[
 tH(U)\ell^{d+2}(s-\textstyle\int\psi)+o(\ell^{d+2}).
\]
Indeed there is another smooth patch with nonzero volume response
and the first area derivative per volume is \(tH(U)\) there.
Use \(-H(U)\int\psi=\int q\cdot\nabla\psi\). Thus if \(s\to s_0\),
\[
 \limsup\frac{I_v(a)-tJ(m)-nk\ell^d}{\ell^{d+2}}
                 \le tH(U)s_0+{\cal R}+{\cal P}(\psi).
\]
Taking the infimum by (4) and then comparing all \(U,x\)
proves the upper bound. The test functions are fixed until after
passing to the limit.

## 4. A Euclidean lower bound for varying lens axes

Here \(K_b\) is the model lens with unit axis \(b\), \(h_L\)
denotes the support function of a convex body \(L\), and a star
on a set or a body indicates vertical Steiner symmetrization.
For a bounded finite-perimeter \(F\), if \(L(y)\) and \(L(y)^*\)
depend continuously in Hausdorff distance on horizontal position,
with fixed positive inradius about zero and bounded size on a
neighborhood of the relevant disks, then
\[
 \int_{\partial^*F}h_{L(y)}(\nu_F)\,dS\ge
         \int_{\partial^*(F^*)} h_{L(y)^*}(\nu_{F^*})\,dS.       \tag{6}
\]
Compare [Dai] for a constant body. For a polyhedral set without
vertical faces, nonempty vertical sections are a union of intervals
with locally affine endpoints away from projected edges. Their
total length \(w(y)\) is continuous and piecewise affine, by
dominated convergence since every vertical line meets the boundary
in finitely many points. The centered set has no vertical sides.
For any horizontal point \(p\) of the projection of \(L(y)\), let
\(b_+\) and \(b_-\) be that body's top and bottom over \(p\).
Testing top and bottom graph supports against \((p,b_\pm)\)
gives a summed area density at least
\(-p\cdot\nabla w+(b_+-b_-)\), since the last term actually
appears for each interval. Its supremum in \(p\) is
\(h_{L(y)^*}(-\nabla w,2)\), the centered area density on \(w>0\).

For general \(F\) take a strict polyhedral approximation in BV.
For example interpolate mollifications of the indicator on fine
regular simplicial meshes with vanishing \(W^{1,1}\) interpolation
error. The resulting functions in \([0,1]\) converge in \(L^1\)
to the indicator, with gradient integrals tending to the perimeter.
Choose superlevels in \((\delta_j,1-\delta_j)\) avoiding vertex
values and of perimeter at most the gradient integral divided by
\(1-2\delta_j\) plus \(o(1)\), by coarea. Take \(\delta_j\downarrow0\)
so slowly that the \(L^1\) errors divided by \(\delta_j\) vanish.
Arbitrarily small generic rotations remove vertical faces; all
sets can be kept in a fixed larger ball. Centering is contractive
in measure. The support integral is continuous under strict BV
convergence and lower semicontinuous under \(L^1\) convergence:
for bounded perimeters a weak limit of the joint position-normal
measures has vector moment \(-D\chi\) at the limiting indicator.
Jensen and homogeneity give the lower bound; equality holds in
the strict case because the mass equals the total variation of
the moment, forcing conditional normals to coincide. On the
centered side the inball condition gives bounded perimeters.
This proves (6), including \(P(F^*)\le P(F)\) for ball bodies.

Let \(F_j\) tend strictly in BV to \(K\) in a fixed ball. Suppose
\(p_j(y)/\ell_j\to b(y)\) uniformly on bounded disks, where
\(\ell_j\downarrow0\) and \(p_j,b\) are continuous. Write
\(e_p=(p,\sqrt{1-|p|^2})\). Then
\[
 \liminf_j
 \frac{\int_{\partial^*F_j}h_{K_{e_{p_j(y)}}}(\nu)\,dS
                 -n k^{1/n}|F_j|^{d/n}}{\ell_j^2}
 \ \ge\ \int_D[c|b|^2-c^2 b\cdot W^{-1}b]\,dy .                 \tag{7}
\]
Indeed use (6) and apply the frozen Wulff inequality [FMP] on the
centered side. It suffices to compute the support difference for the
centered tilted bodies. At horizontal body coordinate \(\xi\), put
\(u_\xi=\sqrt{1-|\xi|^2}\). The centered half-height is
\[
 \begin{aligned}
 \frac{\sqrt{1-|\xi+cp|^2}+\sqrt{1-|\xi-cp|^2}}2
                        -c\sqrt{1-|p|^2}
 =u_\xi-c+
 \frac c2\big[(1-c/u_\xi)|p|^2-c(\xi\cdot p)^2/u_\xi^3\big]
                         +O(|p|^4).
 \end{aligned}
\]
The projection lies in the radius-\(R\) disk by adding the two
ball inequalities. On that whole disk for small \(p\) the square
roots stay positive, and upper and lower endpoints come from the
lower and upper ball centers respectively. Nonnegative height
determines the projection. Its boundary moves by \(O(|p|^2)\)
because the radial height derivative at the rim stays strictly
negative. The centered bodies are continuous in \(p\) and their
support changes by \(O(|p|^2)\) uniformly on the unit sphere.

For an interior cap normal \((\xi,\pm u_\xi)\), the horizontal
maximizer for the original body is unique and equals \(\xi\).
The leading support difference is the quadratic height difference
above times \(u_\xi\): test the two maximizers against each other,
since both tend to \(\xi\) and are eventually interior for both
projections. This works equally for converging positions and
normals, uniformly on compact subsets of the open cap-normal range.
The \(F_j^*\) converge strictly in BV to \(K\) by contraction and
the ordinary perimeter bound. Therefore the normalized differences
can be integrated in the joint position-normal limit: they are
bounded, and the exceptional normals \(|\nu_n|\le c\) have zero
limiting measure. On the two caps \(\xi=y,\ dS=dy/u\), and
\(W^{-1}=u^{-1}I+u^{-3}yy^T\). This proves (7).

## 5. The moving chart with a normalized transverse derivative

Work with any sequence of minimizers in (2), \(s\to s_0\).
By [N, Theorem A] at constant volume density and [H, §1],
on extraction \(A\to U\in\mathcal I(m)\), \(p_A\to tH(U)\)
for the multiplier at fixed \(v\), and the small label lies in a
ball of radius \(O(\ell)\) whose centers tend to \(x\in\partial U\).
In normal coordinates about appropriate centers \(x_j\to x\),
dividing by \(\ell\), the small sets \(F_j\) converge strictly in
BV to a centered rotated copy of \(K\), with bounded supports.
One can shift the original centers by the bounded translation in
the scaled limit as in [H]. The rotation is allowed at this stage.
Away from \(x\) there is smooth single-graph convergence of the
\(AB\) interfaces. These facts use the smoothness convention in
the statement, and no rate of convergence.

We use the completion from [H, §§2–3] with one refinement.
Use orthonormal normal coordinates \((Y,Z)\) at \(x_j\), and a
sufficiently small **fixed** chart radius \(\rho\). There is a
foliation by small upward-oriented graphs over \(|Y|<\rho\),
each of prescribed mean curvature \(p_A/t\), with the central
graph matching the actual interface on the lateral boundary.
Its unit normal field \(N\) satisfies in the foliated strip
\(\Omega\)
\[
 \operatorname{div}_g N=p_A/t,\qquad
 N(0)=e,\qquad \partial_Z N(0)=0,\qquad
                     D_Y N_h(0)=S_j\to S_x .                    \tag{8}
\]
Here the subscript \(h\) indicates horizontal components. The
\(C^1\) norms of \(N\) in physical coordinates are bounded
independently of shrinking \(\rho\) once \(j\) is sufficiently
large for that \(\rho\). Higher derivatives used in Taylor
expansions need bounds only at fixed \(\rho\).

To prove (8), scale the chart by \(1/\rho\) and denote horizontal
coordinates by \(y\). Vary its vertical axis over a small closed
spherical cap around the limiting exterior normal at \(x\), with
frames chosen continuously. The actual lateral trace is a single
small graph \(\varphi(y)\) on \(|y|=1\), by smooth convergence on
the fixed annulus and transversality, uniformly for these choices.
For \(|\eta|\le\eta_0\) and small \(b\in\mathbb R^d\) prescribe
boundary data
\[
                \varphi(y)+\eta(1+b\cdot y)
\]
and curvature \(\rho p_A/t\) in the scaled metric. Denote the
solutions by \(w_{\eta,b}\). As in [H, (5)], the scaled metric
is close to Euclidean and the flat zero-graph linearization
\((-\Delta,\mathrm{trace})\) is an isomorphism in the Dirichlet
Hölder spaces. Thus the small solutions are unique in a fixed
neighborhood and depend smoothly on the data and parameters.
One may work, for instance, with \(C^{5,1/2}\) graphs and metrics
in a sufficiently high smooth norm, since the metrics are smooth
with smooth finite-dimensional center, frame and scale parameters
and the actual traces converge smoothly. The derivative in \(\eta\)
is bounded between \(1/2\) and 2 by reducing the neighborhoods.
At \(\eta=0\) the solution is independent of \(b\).

Solve also for \(\eta_*,b\) by
\[
         w_{\eta_*,b}(0)=0,\qquad
               \partial_\eta\nabla_y w_{\eta_*,b}(0)=0 .
\]
The second expression means differentiate the family before
evaluating at \(\eta_*\). At flat zero data
\(w_{\eta,b}=\eta(1+b\cdot y)\), so the new map is
\((\eta_*,b)\mapsto(\eta_*,b)\) there. The implicit function theorem
applies again. This forces the vertical derivative of the leaf
gradient at the origin to vanish. The metric also has zero first
derivatives at the origin, so \(\partial_ZN(0)=0\).

Now map the chosen axis to the actual normal at the origin of the
resulting foliation, expressed in ambient frames identified at a
limit. This is continuous by the constructions. Uniformly over the
cap it tends to the fixed limiting exterior normal: for any
converging frame choices the limiting central graph is precisely
the local graph of \(\partial U\) by its curvature, trace and
uniqueness in the same small Dirichlet neighborhood. That graph
passes through the origin, so the limiting \(\eta_*\) is zero.
For large indices the map takes the cap into itself. A Brouwer
fixed point gives \(N(0)=e\) and axes tending to the limiting
normal. Since the leaf through the origin is then horizontal
there, \(D_YN_h(0)\to S_x\) by graph convergence and vanishing
Christoffel symbols; choose limiting tangent coordinates consistently.

For these final frames the scaled trace norm is \(O(\rho)\) for
large indices at each fixed \(\rho\), since its limit is a smooth
tangent graph. The scaled metric differs from flat by \(O(\rho^2)\)
in fixed smooth norms, and curvature data are \(O(\rho)\).
The two inverse-function estimates give \(b=O(\rho)\) and
\(w_{\eta,b}-\eta=O(\rho)\) uniformly with derivatives through
order two in \((y,\eta)\) by comparison with the zero-data family.
This proves the stated uniform \(C^1\) bound on \(N\) after
unscaling. Higher-order bounds at fixed \(\rho\) follow the same
way. Unit length implies the vertical row of \(DN(0)\) is zero.

The central graph separates a lower and upper side in \(\Omega\).
Its outer leaves stay off the limiting boundary and are in the
pure bulk regions, and \(E\) is strictly inside the strip. Indeed
these leaves are a fixed positive scaled distance from the central
one by the \(\eta\)-derivative bound; use smooth convergence away
from \(x\) as in [H]. Replace the partition inside by the central
graph and write \(U_j\) for the resulting lower region, with
original \(A\) outside. There is no seam area. This is the same
completion as in [H] in the chosen frames.

## 6. Perturbing the calibration on the curved chart

Use physical coordinates and put
\[
 f=\chi_A+\chi_E/2-\chi_{U_j},\quad
 \Delta=\int f\,dV_g=m+s\ell^{d+2}-|U_j|,\qquad
 \tau=\int_{AB\cap\Omega}(1-N\cdot\nu_A)\,dS_g .
\]
All geometric inner products here are Riemannian. This \(f\) has
zero outside trace. Recall from [H, (7)–(9)] that
\[
 \Delta^2\le C\rho^{n+1}\tau+Cv^2,\qquad
 tJ(m)\le tP(U_j)+p_A(\Delta-s\ell^{d+2})
                           +C\Delta^2+C\ell^{2d+4}.               \tag{9}
\]
In detail, a tangential field of unit divergence is found by
integrating the leaf-coordinate volume density in one horizontal
coordinate from zero, then dividing by the density. Its size is
\(O(\rho)\) on the chart and \(O(\ell)\) on \(E\). Gauss–Green
against \(f\) leaves a tilt error
\(C\rho^{1+d/2}\sqrt\tau\), using the \(O(\rho^d)\) chart area
bound by weak energy convergence, and \(O(\ell P(E))=O(v)\)
from the small boundary. The second bound uses a fixed volume flow
off the chart to reach \(m\): the multiplier there is exactly
\(p_A\) since the surface is unchanged. Costs of second derivatives
are uniformly bounded. These constants are independent of small
\(\rho\) after taking \(j\) sufficiently large at each radius.

Write the coordinate flux of \(N\) as \(P=J_g N\) (in this section
a vector, distinguished from perimeter by the absence of a set
argument). For a fixed smooth compactly supported solenoidal field
\(\beta\) on \(\mathbb R^d\), change the flux to
\[
 P_\beta=P+(\ell\beta(Y/\ell),b_\beta(Y,Z)),\qquad
 N_\beta=P_\beta/J_g,\qquad g(N_\beta,N_\beta)=1.
\]
Take the positive vertical branch near \(N\); it exists by uniform
transversality and is unchanged where the added horizontal component
is zero. Then
\[
  \operatorname{div}_g N_\beta=p_A/t+\delta_\beta,\qquad
                 \delta_\beta=J_g^{-1}\partial_Z b_\beta .
\]
For some \(L\) depending on \(\beta\), this error vanishes outside
\(|Y|\le L\ell\), and
\[
 |\delta_\beta|\le C_\beta\ell,\qquad
      |\delta_\beta|=O_{\rho,\beta}(\ell^2)
                 \ \text{on balls of fixed multiples of }\ell
                   \text{ about the center}.                     \tag{10}
\]
Indeed the vertical correction is smooth in \(g,N\) and the
horizontal increment and vanishes identically at zero increment.
Differentiation in \(Z\) therefore costs at most a constant times
\(\ell(|\partial_Zg|+|\partial_ZN|)\), since the increment depends
only on \(Y\). Use the uniform \(C^1\) bound, and near the origin
(8) and the normal coordinate property.

**Error bound.** For every \(\gamma>0\),
\[
 \left|\int f\delta_\beta\,dV_g\right|
 \le \gamma\tau+C_\beta\gamma^{-1}\rho^2\ell^{d+2}
                                +O_{\rho,\beta}(\ell^{d+3}).       \tag{11}
\]
Use a tangent field \(T\) with divergence \(\delta_\beta\).
In physical horizontal and leaf coordinates \((Y,\eta)\) write the
volume density as \(B(Y,\eta)\), comparable to \(\rho\) by the
\(\eta\)-derivative estimates. Take only the first contravariant
component nonzero:
\[
 T^1(Y,\eta)=B(Y,\eta)^{-1}\int_0^{Y_1}
   (B\delta_\beta)(\xi,Y_2,\ldots,Y_d,\eta)\,d\xi .
\]
This has the required divergence. The length contributing to
the integral is \(O_\beta(\ell)\). Thus \(|T|\le C_\beta\ell^2\)
and \(T=0\) unless \(|(Y_2,\ldots,Y_d)|\le L\ell\)
(with no restriction if \(d=1\)). On \(E\) the entire path is
within \(O(\ell)\) of the origin by uniform graph slopes, so there
\(|T|=O_{\rho,\beta}(\ell^3)\).

We need the \(AB\) area in this last narrow band of horizontal
support, allowing the full \(Y_1,Z\) ranges. Each ball of radius
a fixed multiple of \(\ell\) there has \(AB\) area \(O(\ell^d)\)
uniformly. To see this erase inside a slightly larger good ball
to label \(B\), paying \(O(\ell^d)\) at the sphere. Add the removed
\(E\)-volume by a small ball inside a fixed pure \(B\) patch away
from the chart, at cost \(O(\ell^d)\), and restore the removed
\(A\)-volume by a fixed field on a different distant regular
\(AB\) patch at cost \(O(\ell^n)\). These patches exist by the
bulk convergence and can be fixed for all small chart radii.
Minimality gives the local bound since \(t>0\). The band is covered
by \(O_\beta((\rho/\ell)^2)\) such balls, using the two long
coordinates \(Y_1,Z\), so
\[
            \int_{AB\cap\Omega}|T|^2\,dS_g
                         \le C_\beta \rho^2\ell^{d+2}.
\]
In the Gauss–Green identity for \(f\), the completed-graph term
vanishes by tangency, the \(E\)-term is \(O_{\rho,\beta}(\ell^{d+3})\),
and the \(AB\) term is bounded by \(\sqrt{2\tau}\) times the
\(L^2\) norm just estimated. Young's inequality proves (11).

Put
\[
 \begin{aligned}
 T_\beta&=t\int_{\partial^*U_j\cap\Omega}(1-N_\beta\cdot N)\,dS_g,\\
 V_\beta&=\int_{\partial^*E}(1-c|N_\beta\cdot\nu_E|)\,dS_g,\qquad
 \tau_\beta=\int_{AB\cap\Omega}(1-N_\beta\cdot\nu_A)\,dS_g .
 \end{aligned}
\]
For \(\beta=0\), \(T_0=0,\ \tau_0=\tau,\ \delta_0=0\).
Gauss–Green as in [H, (7)] gives
\[
 I_v(a)\ge tP(U_j)+p_A\Delta+t\int f\delta_\beta\,dV_g
                    +t\tau_\beta-T_\beta+V_\beta.                \tag{12}
\]
Before passing to the absolute value in \(V_\beta\) the flux
is signed according to whether \(E\) meets \(A\) or \(B\).

Fix \(0<\eta<1\). Combine (12) for \(0,\beta\) with weights
\(\eta,1-\eta\), using (9), (11) with \(\gamma=\eta/4\), and
\(\tau_\beta\ge0\). Choose \(\rho\) sufficiently small to pay
\(C\rho^{n+1}\tau\) by \(t\eta\tau/2\). Since \(v^2=o(\ell^{d+2})\),
\[
 \begin{aligned}
 I_v(a)\ \ge{}&tJ(m)+p_A s\ell^{d+2}
             +\eta V_0+(1-\eta)(V_\beta-T_\beta)\\
              &-C_\beta\eta^{-1}\rho^2\ell^{d+2}
                                          -o_\rho(\ell^{d+2}) .
 \end{aligned}                                                    \tag{13}
\]
Constants in the little-oh may depend on the fixed tests. The
coefficient \(C_\beta\) outside it does not depend on \(\rho\).

## 7. The residual metric flux and sharp lower bound

First take only the original field in (12), absorbing the volume
error by (9). The upper bound in §3 then gives
\(V_0\le nk\ell^d+O(\ell^{d+2})\). In the scaled coordinates,
\(N\to e\) on the small support. The limiting small set therefore
has \(K\)-perimeter at most \(nk\) by strict BV convergence and
\(1-c|e\cdot\nu|\ge h_K(\nu)\). Its volume is \(k\); Wulff
and its equality case [FMP] show that it is exactly \(K\),
since the center was fixed. This proves alignment without requiring
a rate. Also the completed graph in \(|Y|\le L\ell\) has slopes
tending to zero and heights \(o(1)\) at fixed \(\rho\). There the
metric tends to Euclidean, and the change in unit normal divided
by \(\ell\) converges to \((\beta(y),0)\) at \(Y=\ell y\),
by the flux definition and normalization. Consequently
\[
        T_\beta/\ell^{d+2}\ \longrightarrow\
                         c\int_{\mathbb R^d}|\beta|^2 .           \tag{14}
\]
Indeed \(1-N_\beta\cdot N=|N_\beta-N|_g^2/2\). Only \(o(1)\)
physical height is needed here.

Use now the metric polynomials \(G_j,j_j\) of §2 at the moving
origins (converging to \(G,j\) at \(x\)). In scaled coordinates
\(X=(y,z)\) write \(q_j=S_j y\). For the original flux (8) gives
\[
 P(\ell X)=e+\ell(q_j,0)+\ell^2
          [Z_j(X)-\tfrac12|q_j|^2 e]+O_\rho(\ell^3),
\]
where \(Z_j\) is a homogeneous quadratic vector field with
\[
  (Z_j)_n=j_j-G_j(e,e)/2,\qquad \operatorname{div}_X Z_j=0 .
\]
Indeed the vertical component follows from \(g(P,P)=J_g^2\).
For divergence compare the linear terms of
\(\operatorname{div}P=(p_A/t)J_g\), using \(DJ_g(0)=0\)
and \(\partial_z|q_j|^2=0\). The horizontal components are just
the quadratic Taylor terms of the original horizontal flux. They
may depend on the foliation; no formula for them is needed.
After extraction \(Z_j\to Z\) at fixed \(\rho\). For the perturbed
flux the horizontal component changes only by \(\ell\beta(y)\);
the same length identity determines the vertical change. Thus
\[
   P_\beta(\ell X)=e_{\ell(q_j+\beta)}+\ell^2 Z_j(X)
                                          +O_{\rho,\beta}(\ell^3).
                                                                    \tag{15}
\]

With Euclidean outer normals \(\nu\) on the scaled \(F_j\),
the integrand for \(V_\beta/\ell^d\) is
\(J_g\sqrt{\nu\cdot g^{-1}\nu}-c|P_\beta\cdot\nu|\).
Compared with \(1-c|e_{\ell(q_j+\beta)}\cdot\nu|\), its difference
divided by \(\ell^2\) is bounded and converges off \(\nu_n=0\) to
\[
              j_s(X,\nu)-c\operatorname{sgn}(\nu_n)Z(X)\cdot\nu .
\]
Convergence is uniform away from the exceptional set in bounded
position ranges. That set is null for the limiting joint normal
measure, so this difference passes to the integral on \(K\).
The signed flux has a simple exact value:
\[
 \int_{\partial K}\operatorname{sgn}(\nu_n)Z\cdot\nu\,dS
                     =2\int_D j_s((y,0),e)\,dy .                \tag{16}
\]
Apply divergence zero on the two halves of the lens with opposite
signs; only the central disk remains. In particular all unknown
quadratic terms from the foliation have disappeared.

For the remaining integrand use
\(1-c|e_p\cdot\nu|\ge h_{K_{e_p}}(\nu)\) and (7) with
\(b=q+\beta\). The volume term in (7) satisfies
\[
 |F_j|=k-\ell^2\int_K j+o(\ell^2),\qquad
 n k^{1/n}|F_j|^{d/n}=nk-d\ell^2\int_K j+o(\ell^2),
\]
by the exact Riemannian volume, support bound and convergence.
Combining with (14)–(16) and (5) gives
\[
 \liminf\frac{V_\beta-T_\beta-nk\ell^d}{\ell^{d+2}}
                                  \ge {\cal R}+{\cal D}(\beta).
\]
The right side has no dependence on the chosen foliation, so
subsequence extraction for \(Z_j\) has no effect. The same lower
bound holds at \(\beta=0\). From (13),
\[
 \liminf\frac{I_v(a)-tJ(m)-nk\ell^d}{\ell^{d+2}}
 \ge tH(U)s_0+{\cal R}+\eta{\cal D}(0)
     +(1-\eta){\cal D}(\beta)-C_\beta\eta^{-1}\rho^2 .
\]
First send \(\rho\downarrow0\), then \(\eta\downarrow0\), then take
the supremum in (4). This proves the lower bound for the **same**
limiting \(U,x\) that occur in the sequence. It and the upper bound
give both (2) and the selection assertion. Compactness of the smooth
bulk minimizers in smooth graph convergence follows as in [H, §1]
at this fixed volume, so the minimum is attained and varies
continuously in \(s\). Uniformity for bounded \(s\) follows by
extracting convergent subsequences.

## 8. Round spheres: the profile coefficient at all tensions

For a unit round \(S^n\) and \(m\) in a compact interior range,
write \(R_m\) for the radius of a geodesic cap of volume \(m\),
\(Z_2=\int_K z^2\) and \(M_1=\int_K |z|\). Then at \(s=0\),
uniformly in this range,
\[
 \begin{aligned}
 I_v(m-v/2)=tJ(m)+nk\ell^d
   -\tfrac{nd}{2}\,[Z_2+c\csc^2(R_m)M_1]\ell^{d+2}
      +o(\ell^{d+2}).
 \end{aligned}                                                    \tag{17}
\]
This gives the actual minimizing coefficient for the entire
tension interval, not just the upper comparison. At \(t=1\) the
stronger analytic conclusion in [Sphere] is already available.

Indeed all single minimizers are caps by spherical isoperimetry
as in [Sphere], with \(S=\cot(R_m)I\) and scalar curvature \(nd\).
The identities
\[
 A_{n,c}=(Z_2+cM_1)/2,\qquad d^2 B_{n,c}=cnd M_1/2
\]
give (17). For the first use \(Z_2=\frac23\int_D z_0^3\),
\(M_1=\int_D z_0^2\) and the identities in §2. For the second,
integrate the divergences of \(y/u\) and \(y(u^2-c^2)\) to obtain
\[
 c\int_D r^2/u^3=d|D|-cd\int_D 1/u,\qquad
 \int_D r^2=(d/2)\int_D(u^2-c^2).
\]
Subtract and use \(z_0/u=u z_0+r^2 z_0/u\) and §2 with \(p=2\).
Uniformity follows by taking sequences \(m_j\to m\) and using
the actual \(m_j\) for the volume correction in (9), leaving
\(tJ(m_j)\) in the lower bound. For the upper bound use smooth
caps of volumes \(m_j\) converging to a cap at \(m\). Every
limiting cap and point give the same coefficient, so these match.
No assertion that a particular trial cluster at \(t\ne1\) minimizes
for positive \(v\) follows from matching the coefficient.

## References and limits

* [N] [Lens or ball? Nucleation on a closed manifold with one vanishing chamber](https://github.com/blakestone-x/math/blob/38d6bd62a3fb9706a273f70297ef7bab468c463e/Square-Partitions/vanishing-chamber-lens-or-ball-3399/theorem.md),
  Theorem A and the local convergence arguments in §§2–5.
* [H] [The universal half-volume shift for a vanishing chamber](https://github.com/blakestone-x/math/blob/2a6b8480979f70ed831537154eaf640acb90945c/Square-Partitions/universal-half-volume-shift-3401/theorem.md),
  §§1–3. Its local completion, exact flux identity, remote volume
  correction and tangential estimate are used above. Compare the
  previous [sharp order bound](https://github.com/blakestone-x/math/blob/7ce2f54510aa5f4187b94cedc03d80a17977395d/Square-Partitions/sharp-moving-wulff-half-volume-law-3404/theorem.md).
* [Sphere] [A curvature coefficient for a vanishing chamber on the round sphere](https://github.com/blakestone-x/math/blob/01b0bcb6fa04698f605482701eeb959fa9e182d7/Square-Partitions/round-sphere-vanishing-chamber-coefficient-3406/theorem.md),
  §1, (1)–(3). The upper comparison there uses conformal coordinates.
* [Flat] [The fourth-order lens coefficient and the two centered switches in the cubic three-torus](https://github.com/blakestone-x/math/blob/b990d80600998a1db6a80c705ab3596f65fe2d45/Square-Partitions/cubic-fourth-order-switch-coefficients-3416/theorem.md),
  for the flat three-dimensional unit-tension precursor of the
  transmission problem and the simultaneous Steiner argument.
  The required versions in all dimensions are proved above.
* [FMP] A. Figalli, F. Maggi and A. Pratelli,
  [A mass transportation approach to quantitative isoperimetric inequalities](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf),
  Theorems 2.3 and A.1.
* [Dai] J. Dai, [A Steiner Inequality for the Anisotropic Perimeter](https://onlinelibrary.wiley.com/doi/10.1155/2022/2989121),
  Theorem 2. We give the horizontally dependent argument explicitly.
* S. Nardulli, [The isoperimetric profile of a compact Riemannian manifold for small volumes](https://arxiv.org/abs/0710.1396),
  for the scalar curvature context in the single-volume problem.
* G. Di Matteo and A. Malchiodi,
  [Double bubbles with high constant mean curvatures in Riemannian manifolds](https://cvgmt.sns.it/media/doc/paper/5392/D-M.pdf),
  Theorem 1.1 and (1.1), for a different problem of stationary
  configurations with prescribed curvatures.

A December 17, 2026 literature screen covered scalar-curvature
selection, small Riemannian clusters, high-curvature double bubbles
and anisotropic symmetrization. The conclusion here is a profile
law and selection rule with **one** chamber vanishing, all other
volumes macroscopic and the two tensions at the small chamber equal.
It neither addresses two comparable vanishing chambers nor asserts
the existence of minimizers at every point passing the selection
test. No historical priority, external peer review or formal
verification is claimed.
