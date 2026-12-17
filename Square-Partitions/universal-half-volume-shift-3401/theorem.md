# The universal half-volume shift for a vanishing chamber

## Statement

Use the unweighted volumes on a connected closed smooth Riemannian
manifold \(M^n\), \(n\ge2\). For \(0<t<2\) minimize the energy
\[
       \mu(M)=t\,\mathcal H^{n-1}(AB)+P(E),\qquad
                 |A|=a,\quad |E|=v
\]
over finite-perimeter partitions \(A,B,E\); \(AB\) is the shared
reduced boundary. Write \(I_v(a)\) for this profile, \(J(a)\) for
the ordinary single-region perimeter profile, \(\mathcal I(a)\)
for its minimizing regions, and
\[
 r=v^{1/n},\quad \alpha=(n-1)/n,\quad
 L_t=B_1(\tfrac t2 e_n)\cap B_1(-\tfrac t2 e_n),\quad
 \sigma_t=n|L_t|^{1/n}.
\]
Let \(K\Subset(0,|M|)\) be compact. For \(2\le n\le7\) there is
no additional hypothesis. For \(n\ge8\) assume all single-region
minimizers at the limiting volumes in \(K\) have smooth boundary.

**Theorem.** Uniformly for \(a\in K\),
\[
       \boxed{I_v(a)=tJ(a+v/2)+\sigma_t v^\alpha+o_K(v).}        \tag{1}
\]
In fact if \(p_A\) is the multiplier for variation of \(|A|\)
with \(v\) fixed, for **any** minimizing partition, then for some
\(C,d_0>0\) and \(\epsilon(v)\to0\), uniformly for \(|d|\le d_0\),
\[
 I_v(a)\ge tJ(a+v/2+d)+\sigma_t v^\alpha
                         -p_A d-Cd^2-\epsilon(v)v.              \tag{2}
\]
The assertions also hold along sequences approaching \(K\).
In particular at a fixed limiting volume \(a_0\), uniformly for
bounded \(s\),
\[
 I_v(a_0+s v)
   =tJ(a_0)+\sigma_t v^\alpha+
       t v\min_{U\in\mathcal I(a_0)}(s+\tfrac12)H(U)+o(v),        \tag{3}
\]
where \(H(U)\) is the signed perimeter multiplier for volume.
For \(s_j\to s\), every limiting bulk minimizer attains this last
minimum. If \(s>-1/2\) only the smallest multiplier survives;
if \(s<-1/2\) only the largest survives. There is no claim that
all minimizing branches coexist at \(s=-1/2\).
On a compact subinterval where \(J\) is \(C^{1,1}\) on a
neighborhood, (2) gives
\[
               p_A-tJ'(a+v/2)=o_K(\sqrt v).                     \tag{4}
\]

This strengthens the constant-density specialization of [N]:
the \(v\)-term is smaller than the scale of its leading correction.
The proof uses neither a classification of the bulk shapes nor any
stability or nondegeneracy of global minimizers. It uses local
constant-mean-curvature foliations to complete a punctured interface,
a tangential volume estimate, and cancellation of the first variation
of the lens cost under a varying normal field.

## 1. Inputs, scales, and the upper comparison

Use [N, Theorem A and §§2–3] for \(h=1\). Its proofs apply to any
sequence with bulk masses tending to an allowed limiting volume.
Take such a sequence with \(v\downarrow0\), passing to subsequences
and usually suppressing indices. Then:

* \(A\) converges strictly in BV to a smooth single minimizer \(U\);
  \(P(E)=O(r^{n-1})\), \(\mu\rightharpoonup t|D\chi_U|\),
  and \(p_A\to tH(U)\).
* There are centers \(x_j\to x_0\in\partial U\) with \(E\) supported
  in \(B_{Cr}(x_j)\). In orthonormal normal coordinates at \(x_j\)
  dilated by \(1/r\), the small sets converge strictly in BV to a
  volume-one lens, which we take centered at zero. Indeed [N]
  first gives this up to a bounded translation; move the centers by
  the corresponding \(O(r)\) vector. The rescaled coordinate change
  then converges smoothly on compact sets to that translation.
* Away from \(x_0\) the \(AB\) interfaces converge as single smooth
  graphs to \(\partial U\) on compact subpatches, with no extra
  sheets. In fact on these patches \(E\) is absent, the ambient
  mean curvature is \(p_A/t\) with the outward convention for \(A\),
  and perimeter measures converge. Apply the bounded-mean-curvature
  Allard argument of [N, §2] to obtain \(C^1\) convergence, then
  interior elliptic estimates for the constant mean curvature
  equation to obtain smooth convergence. The same argument applies
  to single-volume minimizers approaching any volume in \(K\).

In particular an upper bound in (1) holds with error \(O_K(r^{n+1})\).
Take a smooth single minimizer at \(a+v/2\); along any sequence
the preceding compactness gives the needed uniform smooth patches.
In geodesic coordinates at a boundary point with horizontal tangent,
straighten the boundary by a shear and insert a symmetric lens of
volume \(v\) as in [N, §7]. The scale is
\(r|L_t|^{-1/n}(1+O(r^2))\), the removed bulk volume is
\(v/2+O(rv)\), and the excess is \(\sigma_t v^\alpha+O(r^{n+1})\):
the shear terms linear in the boundary gradient cancel on the two
reflected caps, and the metric differs from flat by \(O(r^2)\).
Restore the remaining volume error away from this chart by a fixed
field with nonzero limiting volume derivative. All constants can
be taken uniformly by the subsequence argument. In particular for
\(n\ge8\) the needed smoothness at nearby volumes follows from
convergence to a smooth limit, not a separate global assertion.

## 2. Filling the hole by a local foliation

Fix a point of \(\partial U\) distinct from \(x_0\), and a smooth
volume-changing field \(Z\) near it. Its support stays disjoint
from all the following small charts. Choose normal coordinates at
\(x_j\) in frames converging to a frame at \(x_0\) whose last vector
is the exterior normal of \(U\). Use a small **fixed** length \(\rho\)
and scale these coordinates by \(1/\rho\), writing them as \((y,z)\)
with \(y\in B=B^{n-1}_1\), \(|z|<1\). In these coordinates the metric
is \(\rho^2 g_j\), where \(g_j\) is uniformly close to flat in
smooth norms for small \(\rho\). Below, first take \(\rho\) small,
then \(j\) large.

On the lateral wall \(\partial B\times(-1,1)\) the actual interface
is one graph \(z=\psi_j(y)\). It is small in \(C^{4,\beta}\),
say \(\beta=1/2\): for fixed \(\rho\) use smooth convergence
away from \(x_0\), then the limiting tangent graph has norm
\(O(\rho)\) in scaled coordinates. The same observation holds
on fixed subpatches away from the chart center. There is a fixed
small \(\eta_0>0\) and a family \(w_\eta\) solving
\[
  \mathscr H_{g_j}(w_\eta)=\rho p_A/t,\qquad
                w_\eta|_{\partial B}=\psi_j+\eta,
                   \qquad |\eta|\le\eta_0,                       \tag{5}
\]
where \(\mathscr H\) is the divergence of the upward graph normal.
The functions are small in \(C^{3,\beta}\), depend smoothly on
\(\eta\), have \(\partial_\eta w_\eta\) between \(1/2\) and 2,
and have bounded derivatives through order three in \((y,\eta)\)
uniformly in the scaled chart.

For precision, at the flat zero graph the linearization of
\((\mathscr H_g(w),w|_{\partial B})\) in \(w\) is
\((-\Delta,\mathrm{trace})\), an isomorphism from \(C^{3,\beta}\)
to \(C^{1,\beta}\times C^{3,\beta}(\partial B)\) by the Dirichlet
Schauder theory. In the smooth graph expression the metric and its
first derivatives are evaluated at \((y,w(y))\); taking the metrics
in a sufficiently high smooth norm, for example \(C^{10,\beta}\),
gives at least three continuous derivatives in the inverse-function
argument (or use the formula with the smooth finite-dimensional
metric parameters center, frame and \(\rho\)). At zero data the
response to constant boundary shifts is the constant 1.
Thus the implicit function theorem gives the stated uniform bounds
and uniqueness in a fixed small ball. For \(n=2\) the base is an
interval and the same Dirichlet statement holds. For fixed small
\(\rho\) the limiting graph for \(\eta=0\) is precisely \(\partial U\)
in the limiting chart, by its equation, the limiting trace, and
this local uniqueness.

Let \(\Omega\) be the image of
\(\Psi(y,\eta)=(y,w_\eta(y))\), \(y\in B,\ |\eta|<\eta_0\),
in physical coordinates. Denote by \(N\) the upward unit normals
of its leaves. In physical units
\[
                        \operatorname{div}_g N=p_A/t.           \tag{6}
\]
Indeed \(N\) is unit and its tangential divergence on each leaf
is the prescribed mean curvature. It has uniform \(C^2\) bounds
in the original normal coordinates for **fixed** \(\rho\).

The small support is strictly inside \(\Omega\) eventually. The top
and bottom graphs stay a fixed scaled distance away from the limiting
central sheet and are in the pure \(B\) and \(A\) regions respectively.
This follows from the derivative lower bound in (5), taking \(\rho\)
small so the central limiting graph has height \(<\eta_0/8\), and
regular convergence away from \(x_0\). On the lateral wall the
central graph matches the actual interface. Consequently filling
\(\Omega\) by \(A\) below the central graph and \(B\) above, and
keeping the original labels outside, produces a two-region partition
with no seam charge. Denote the new \(A\)-region by \(D\). Then
\(D\to U\) in \(L^1\), by the identified limit of (5).

## 3. Calibration and the volume error

Write \(\nu\) for the outward normal of a label indicated by its
subscript, and set
\[
 \Delta=a+v/2-|D|,\quad
 \tau=\int_{AB\cap\Omega}(1-N\cdot\nu_A)\,d\mathcal H^{n-1},
 \quad
 \mathcal W=\int_{\partial^*E}(1-\tfrac t2|N\cdot\nu_E|)
                                                \,d\mathcal H^{n-1}.
\]
The BV function \(f=\chi_A+\chi_E/2-\chi_D\) vanishes outside
\(\Omega\) and has matching zero trace along its boundary up to
surface-null sets. For any smooth vector field \(Y\) on the closed
chart, Gauss–Green gives
\[
 \int_\Omega f\operatorname{div}_gY
    =\int_{AB\cap\Omega}Y\cdot\nu_A+
       \tfrac12\int_{\partial^*E}\zeta Y\cdot\nu_E
        -\int_{\partial^*D\cap\Omega}Y\cdot N,                    \tag{7}
\]
where \(\zeta=1\) on \(EB\), \(-1\) on \(EA\); the left integral
uses volume and the right integrals surface measure. Taking \(Y=N\)
gives
\[
                I_v(a)\ge tP(D)+p_A\Delta+t\tau+\mathcal W.      \tag{8}
\]
The nonnegative term \(t\tau\) pays for the error in correcting
the volume of \(D\). Mere convergence \(\Delta\to0\) would not give
sufficient precision.

Indeed there is a field \(Y\) tangent to every leaf, with unit
divergence, size \(O(\rho)\) in \(\Omega\) and size \(O(r)\)
on \(S_E\). Write the volume form in \((y,\eta)\) coordinates as
\(\rho^n b(y,\eta)\,dy\,d\eta\). By (5), \(b\) lies between positive
absolute chart bounds. Set all contravariant components zero except
\[
       Y^1(y,\eta)=\frac{1}{b(y,\eta)}
                  \int_0^{y_1} b(\xi,y_2,\ldots,y_{n-1},\eta)\,d\xi.
\]
The base ball contains this segment. This field is tangent and
has divergence one, and physical norm at most \(C\rho |y_1|\).
Our charts were centered at \(x_j\), so \(|y_1|=O(r/\rho)\)
on the small label. Formula (7), tangency, and Cauchy–Schwarz now
give
\[
       |\Delta|\le C\rho^{(n+1)/2}\sqrt\tau+C v,\qquad
               \Delta^2\le C\rho^{n+1}\tau+C v^2.               \tag{9}
\]
Here \(|\nu_A-N|^2=2(1-N\cdot\nu_A)\), and the \(AB\) area in
the chart is at most \(C\rho^{n-1}\) for fixed small \(\rho\)
and large \(j\), by weak energy convergence and smoothness of the
limiting sheet in a slightly larger ball. The constants in (9)
can be kept independent of decreasing \(\rho\).

Use the fixed field \(Z\) of §2 on \(D\) to reach volume
\(a+v/2+d\), thus changing volume by \(\Delta+d\). There is a
uniform neighborhood of zero where this is possible since the
limiting volume derivative is nonzero. On that patch \(D\) is
unchanged from the original \(A\), with \(E\) absent. Hence the
derivative of \(tP(D)\) per unit volume there is exactly \(p_A\)
by first variation of the original minimizer, **not** merely close
to it. Uniform smooth-flow bounds for second derivatives of area
and volume yield
\[
       tJ(a+v/2+d)\le tP(D)+p_A(\Delta+d)+C(\Delta+d)^2.
\]
These constants are independent of small \(\rho\) because the flow
is supported off the charts. Using
\((\Delta+d)^2\le2\Delta^2+2d^2\) and choosing \(\rho\) small
enough to absorb the \(\tau\) term of (9) in (8), we obtain
\[
 I_v(a)\ge tJ(a+v/2+d)-p_A d-Cd^2
                      +\tfrac t2\tau+\mathcal W-Cv^2.            \tag{10}
\]

## 4. First-order cancellation for the moving lens axis

For fixed \(\rho\), let \(F_j\) be the small sets in the \(1/r_j\)
coordinates from §1. They lie in a fixed ball and converge strictly
in BV to a centered lens \(F\). Write \(e_j=N(0)\) in the original
normal coordinates, a unit Euclidean vector. On the scaled ball
the metric is Euclidean up to \(O(r_j^2)\) in coefficients, and
\(N(r_j y)=e_j+r_j Q_j y+O(r_j^2)\) with bounded matrices \(Q_j\).
Here and in this section the error constants may depend on the
fixed \(\rho\). After extraction \(e_j\to e,\ Q_j\to Q\). With
Euclidean outer unit normals \(\nu_j\),
\[
 \frac{\mathcal W}{r_j^{n-1}}
 =\int_{\partial^* F_j}
      (1-\tfrac t2 |(e_j+r_j Q_j y)\cdot\nu_j|)\,d\mathcal H^{n-1}
       +O(r_j^2).                                                \tag{11}
\]
Subtracting the corresponding integral with constant \(e_j\), the
difference divided by \(r_j\) converges to
\[
       -\frac t2\int_{\partial^* F}
           \operatorname{sgn}(e\cdot\nu_F)\,
                            (Qy)\cdot\nu_F\,d\mathcal H^{n-1}=0 .
\]
In fact strict BV convergence gives weak convergence of the joint
position-normal measures, by the normal approximation argument in
[N, §5]. The difference quotients are uniformly bounded and converge
uniformly away from \(\{e\cdot\nu=0\}\). That exceptional set has
zero limiting measure because the two caps are spherical and the
rim has zero surface measure. The integral vanishes by central
inversion of the lens: the sign changes but the second factor does
not. No rate of convergence, nor alignment rate of the two axes,
is required.

The constant-axis integrand dominates the support function of the
unit lens with axis \(e_j\), by its two defining ball inequalities.
The Euclidean Wulff inequality [FMP, Theorem 2.3] lower bounds the
integral by \(\sigma_t |F_j|^\alpha\), and
\(|F_j|=1+O(r_j^2)\) by the metric expansion. Therefore
\[
                       \mathcal W\ge\sigma_t v^\alpha-o(v).      \tag{12}
\]
Combining (10) and (12) proves the required lower bound and (2)
along the extracted subsequence.

To detail uniformity, along every admissible sequence a subsequence
works with its own finite constants \(C,d_0^{-1}\) and vanishing
error relative to \(v\), simultaneously for all \(|d|\le d_0\).
Choose the uniform flow constants first: the set of pairs
\((U,x_0)\) with \(U\in\mathcal I(a_0)\), \(a_0\in K\),
\(x_0\in\partial U\), is compact in smooth graph convergence and
point convergence by §1. For each pair one fixed \(Z\) works on
a neighborhood, with support a positive distance from nearby centers
and volume derivative bounded away from zero. A finite subcover,
the uniform energy bound and the flow Taylor estimates give common
\(C,d_0\) for the \(d^2\) term and the allowed \(d\). These are
the only two nonvanishing constants in (2); chart radii and error
rates can still be chosen on each extracted subsequence. With those
common constants, failure of a uniform \(o(v)\) would give one
sequence violating the bound by at least a fixed positive multiple
of \(v\), contrary to (10)–(12). This proves (1)–(2).

## 5. Reading the shift

For (3) take \(d=-(s+\tfrac12)v\) in (2). On extraction the
multiplier tends to \(tH(U)\). Conversely, starting with any
\(U\in\mathcal I(a_0)\), deform it to \(a_0+(s+\tfrac12)v\)
by a fixed flow at perimeter cost
\(H(U)(s+\tfrac12)v+O(v^2)\). Apply (1). These bounds prove
the formula and the selection claim, with uniformity by extracting
bounded \(s\) to a limit. Finally, writing \(m=a+v/2\), (1)–(2)
and a \(C^{1,1}\) bound give
\((tJ'(m)-p_A)d\le C' d^2+o_K(v)\) for both signs of \(d\).
Taking \(d=\pm\lambda\sqrt v\) and then sending fixed \(\lambda>0\)
to zero proves (4).

## Inputs and scope

* [N] [Lens or ball? Nucleation on a closed manifold with one vanishing chamber](https://github.com/blakestone-x/math/blob/38d6bd62a3fb9706a273f70297ef7bab468c463e/Square-Partitions/vanishing-chamber-lens-or-ball-3399/theorem.md),
  Theorem A, §§2–3, 5 and 7. The leading lens limit and pressure
  convergence are inputs, not consequences of the present estimate.
* [FMP] A. Figalli, F. Maggi and A. Pratelli,
  [A mass transportation approach to quantitative isoperimetric inequalities](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf),
  Theorem 2.3.
* A motivating special case with sharper error in a particular
  transition window is the [cubic tube–slab calculation](https://github.com/blakestone-x/math/blob/18b8c91d7aa20c3927e8998bb305bd35645ddfa2/Square-Partitions/cubic-tube-slab-onset-3387/theorem.md).
  That proof uses special tube slices, not the argument here.

A December 17, 2026 literature screen covered double-bubble profile
expansions, small chambers, constant mean curvature and weighted
nucleation. The problem is distinct from constructing high-curvature
stationary double bubbles, e.g. [Di Matteo and Malchiodi](https://cvgmt.sns.it/media/doc/paper/5392/D-M.pdf).
No priority, formal verification or external peer review is claimed.
The shift is proved here for constant volume density. Inhomogeneous
density allows a ball instead, as in [N]; no analogous unrestricted
formula is asserted for it. Nor does (1) classify exact finite-volume
minimizers.
