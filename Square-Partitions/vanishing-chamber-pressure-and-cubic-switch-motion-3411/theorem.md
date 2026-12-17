# Vanishing-chamber pressures and the motion of the two cubic switches

## Statement

Use the hypotheses and notation of [Q]: finite-perimeter partitions
\(A,B,E\), volumes \(a,|M|-a-v,v\) on a connected closed smooth
Riemannian \(n\)-manifold, \(n\ge2\), ordinary volume measure,
energy \(t\mathcal H^{n-1}(AB)+P(E)\) with \(0<t<2\), and
\(a\) staying in a compact subinterval of \((0,|M|)\).
In dimensions \(n\ge8\) assume smoothness of all limiting
single-volume minimizers. Set
\[
 r=v^{1/n},\quad\alpha=(n-1)/n,\quad c=t/2,\quad
 K_e=B_1(ce)\cap B_1(-ce),\quad k=|K_e|,\quad\sigma_t=nk^{1/n}
\]
for a unit vector \(e\). Write \(p_A,p_E\) for the first-variation
multipliers relative to \(B\), and \(I_v(a),J(a)\) for the
partition and single-region minima.

**Theorem.** For **every** minimizer, uniformly as \(v\downarrow0\),
\[
             \boxed{p_E-\tfrac12 p_A
                   =\alpha\sigma_t v^{-1/n}+O(v^{1/n}).}         \tag{1}
\]
If \(J\) is \(C^{1,1}\) on a neighborhood of the bulk range, then
\[
                    p_A=tJ'(a+v/2)+O(r^{(n+1)/2}).              \tag{2}
\]
There is also a two-point estimate at fixed centered mass:
with
\(R(m,v)=I_v(m-v/2)-tJ(m)-\sigma_t v^\alpha\), uniformly for
\(m\) in such a compact interior range but **without** the
\(C^{1,1}\) hypothesis,
\[
             |R(m,v)-R(m,w)|\le C|v^{1+1/n}-w^{1+1/n}|.         \tag{3}
\]
For \(n\ge8\), as usual it suffices to assume smoothness at each
limiting centered mass. Here \(R(m,0)=0\). The order \(O(r)\) of the pressure error in
(1) cannot be improved in general to \(o(r)\), even on flat tori.

**Cubic corollary.** For unit tensions on the unit cubic three-torus,
write \(a_s(v),a_c(v)\) for the standard-to-middle and middle-to-slab
thresholds of [P]. Each threshold satisfies, for all sufficiently
small \(v,w\ge0\),
\[
     |a_i(v)+v/2-a_i(w)-w/2|\le C|v^{4/3}-w^{4/3}|,\qquad i=s,c, \tag{4}
\]
using the limiting values \(a_s(0)=4\pi/81,\ a_c(0)=1/\pi\).
Thus both thresholds are **strictly decreasing**, locally Lipschitz
including at zero, with derivative \(-1/2+O(v^{1/3})\) almost
everywhere and right derivative \(-1/2\) at zero. A one-point
remainder \(O(v^{4/3})\) alone would not imply this.

The main issue is (1). We do not differentiate a big-oh estimate.
We differentiate the exact signed calibration against a localized
dilation whose cutoff costs only the square of the small scale in
normalized units.

## 1. Normalizations and the clean annulus

Take any sequence of minimizers with \(v\to0\). Extract as in
[Q, §2], [H, §§1–3] and [N, Theorem A]. Work in the orthonormal
normal-coordinate chart of those proofs. Suppress sequence indices.
After translating and scaling coordinates exactly as in [Q, §2],
the small region is \(F\) with Euclidean volume \(k\), centroid
zero and bounded support. Thus the original normal coordinates
are \(r z_0+\ell x\) with bounded \(z_0\) and
\[
                   \ell=r k^{-1/n}(1+O(r^2)).
\]
Rotate the \(x\)-frame to make the Euclidean unit direction of
the [H] foliation normal at the centroid the fixed vector \(e=e_n\).
Use \(x=(y,z)\), \(y\in\mathbb R^{n-1}\), \(z=x\cdot e\).
On each fixed bounded \(x\)-set the pulled-back physical metric
is \(\ell^2 g\) with \(g=\mathrm{Id}+O_{C^1}(r^2)\). The foliation
normal in the \(g\)-unit convention has expansion
\[
                     N=e+rQx+O_{C^1}(r^2),
                          \qquad Q^T e=0,                       \tag{5}
\]
with \(Q\) bounded. This uses the fixed-chart \(C^2\) bound in [H]
and the normal metric expansion; normalizing to Euclidean length
first changes only the indicated error.

Use superscript \(g\) for scaled-metric unit normals, and no
superscript for Euclidean ones. Put \(\zeta=1\) on \(EB\) and
\(-1\) on \(EA\). The estimates [Q, (3), (4), (14)] give
\[
 \begin{aligned}
 \int_{\partial^* F} (1-c\zeta e\cdot\nu_E)\,dS&=nk+O(r^2),\\
 \left|\int_{\partial^* F}\zeta\,\nu_E\cdot(b+Q'x)\,dS\right|
                     &\le C(|b|+|Q'|)r                         \tag{6}
 \end{aligned}
\]
for every affine field with values in \(e^\perp\), using Euclidean
surface area \(dS\). Moreover on every fixed bounded rescaled region
\[
          \int_{AB}|\nu_A^g-N|_g^2\,dS_g=O(r^2),\qquad
          \int_{AB}|\nu_A-e|^2\,dS=O(r^2).                     \tag{7}
\]
Indeed the physical tilt is \(O(r^{n+1})\), the area factor is
\(\ell^{n-1}\), and the areas in rescaled compact sets are bounded
by [N, §§3–4]. The second estimate follows from (5) and the first.

After extraction the limit is the lens \(K_e\) centered at zero,
with \(A\) below, \(B\) above the plane \(z=0\) outside the lens.
This follows from [N, Theorem A], the zero centroid, and orientation
by (7) on the exterior plane. Choose a fixed \(R\) large enough
that \(F\subset B_{R/2}\) throughout.
On the ring
\[
       R\le |y|\le2R,\quad |z|\le2R
\]
the actual \(AB\) interface is a single graph \(z=f(y)\) with
\(\|f\|_{C^1}=o(1)\). Indeed a slightly larger ring is free of
the small label. There is strict local perimeter convergence to
the plane by [N, §4]; the mean curvature in metric \(g\) is
\(\ell p_A/t=O(r)\). The bounded-mean-curvature Allard argument
of [N, §2] applies, using the rescaled ambient isometric embedding
whose second fundamental form is \(O(\ell)\), yielding single-graph
convergence on the compact ring. The graphs agree on overlaps.
There are no interfaces for \(|y|\le2R,\ R\le|z|\le2R\)
eventually by local convergence and the uniform label densities
[N, (7)]. In particular these observations do not assume a smooth
triple locus or a graphical description in the core.

Let \(D_R=\{R<|y|<2R\}\). Then there is a bounded number \(a_*\)
such that
\[
          \int_{D_R} (|\nabla f|^2+|f-a_*|^2)\,dy\le Cr^2 .          \tag{8}
\]
The gradient estimate follows from (7) and the graph formula.
When \(n\ge3\) use Poincaré on the connected ring and let \(a_*\)
be its mean height.

When \(n=2\) the two intervals have means \(a_-,a_+\), respectively.
Let \(\psi(y),\chi(z)\) be smooth cutoffs equal to one up to radius
\(R\), zero outside radius \(2R\). Apply Euclidean Gauss–Green
in the scaled coordinates to \(\chi_A+\chi_E/2\) against the
horizontal field \(\psi(y)\chi(z)e_y\), with \(e_y\) the horizontal
unit vector. Then
\[
 \int(\chi_A+\chi_E/2)\psi'(y)\chi(z)\,dy\,dz
   =\int_{AB}\psi\chi\, e_y\cdot\nu_A\,dS
          +\tfrac12\int_{\partial^* F}\zeta e_y\cdot\nu_E\,dS.
\]
The right side is \(O(r)\) by (7), bounded area and (6) with a
constant field. On the left the columns where \(\psi'\ne0\) have
\(A\) exactly below \(f\) in the cutoff range. The constant of
vertical integration cancels and the integral is \(\int\psi' f\).
Poincaré on each interval makes this
\(a_- -a_+ +O(r)\) since the respective integrals of \(\psi'\)
are 1 and \(-1\). Hence the two means differ by \(O(r)\), giving
(8) also in dimension two.

## 2. Differentiating the signed calibration

Take cutoffs as above in all dimensions, with \(\psi\) now radial
in \(y\), and use the smooth compactly supported field
\[
              Y(x)=\theta(x)(x-a_*e),\qquad \theta=\psi(y)\chi(z).
\]
It is an exact dilation field near the entire small support, and
its derivatives are bounded independently of the sequence.
For flows in this patch keep the completion \(D\) and foliation
of [H, §2] **fixed**, as well as the unperturbed multiplier \(p_A\).
In physical units the exact identity behind [H, (7)–(8)] reads
\[
    \mu(M)=tP(D)+p_A(|A|+|E|/2-|D|)
       +t\int_{AB\cap\Omega}(1-\nu_A\cdot N)
       +\int_{\partial^*E}(1-c\zeta\,\nu_E\cdot N),              \tag{9}
\]
using physical metric and area there, with \(\Omega\) the original
chart. It holds for every such perturbation since the traces on
the outside of \(\Omega\) are unchanged and
\(\operatorname{div}N=p_A/t\) there. Signs travel with their
interfaces. Let \(T_g,W_g\) denote the last two integrals without
the factor \(t\), in the normalized metric \(g\) above. Only their
changes inside the support of the flow matter.
Taking derivatives at the original minimizer and using [N, (6)]
gives
\[
   \ell(p_E-p_A/2)\,\delta_Y |F|_g
                            =t\,\delta_Y T_g+\delta_Y W_g.       \tag{10}
\]
Indeed volume and area scale by \(\ell^n,\ell^{n-1}\).
This is a first variation of finite-perimeter sets under a smooth
flow, not a differentiability assertion about a branch of minimizers.

On \(F\), \(DY=\mathrm{Id}\), so \(\delta_Y|F|_g=nk+O(r^2)\).
On \(\partial^* F\) the area logarithmic derivative is
\(n-1+O(r^2)\) and the component derivative of the \(g\)-normal is
\(O(r^2)\). These follow from the Euclidean dilation formulas and
the \(C^1\) metric error. The field \(N\) changes along the flow
by \(rQ(x-a_*e)+O(r^2)\) by (5). Therefore
\[
 \begin{aligned}
 W_g&=nk+O(r^2),\\
 \delta_Y W_g
    &=(n-1)W_g-c r\int_{\partial^* F}
                    \zeta\,\nu_E\cdot Q(x-a_*e)\,dS+O(r^2)\\
    &=(n-1)nk+O(r^2).                                           \tag{11}
 \end{aligned}
\]
Here the first line uses (5)–(6) with \(Qx\), and the last uses
(6) with the affine field \(Q(x-a_*e)\).

For the \(AB\) term use the identity
\(1-\nu_A^g\cdot_g N=\tfrac12|\nu_A^g-N|_g^2\).
The area derivative contributes \(O(r^2)\) by (7) and bounded
\(DY\), as does differentiating the metric. The transported \(N\)
has derivative \(O(r)\). The derivative of \(\nu_A^g\) has
\(L^2\) norm \(O(r)\) on the support of the flow. To verify this,
in Euclidean coordinates a unit normal varies by
\[
       -(\mathrm{Id}-\nu_A\otimes\nu_A)(DY)^T\nu_A .
\]
The \(g\)-normal differs by a smooth algebraic metric conversion
with derivative correction \(O(r^2)\) along this bounded flow.
The scalar part \(\theta\,\mathrm{Id}\) of \(DY\) drops out; the
remaining expression has norm bounded by
\(|\nabla\theta|\,|(x-a_*e)\cdot\nu_A|\).
On the interface the cutoff derivative is supported on the
graph ring of §1, since the upper and lower cutoff strips have
no interfaces. There
\[
        |(x-a_*e)\cdot\nu_A|\le |f-a_*|+C|\nu_A-e|.
\]
Its squared integral is \(O(r^2)\) by (7)–(8) and bounded graph
area factors. Cauchy–Schwarz with (7) now gives
\(\delta_Y T_g=O(r^2)\). In particular small tilt alone was not
used as a bound on an arbitrary cutoff derivative.

Substitute in (10)–(11) to obtain
\[
        \ell(p_E-p_A/2)=n-1+O(r^2).
\]
Since \((n-1)k^{1/n}=\alpha\sigma_t\), this proves (1).
All estimates were on extraction with finite constants along the
subsequence; failure of a uniform \(O(r)\) bound in (1) would
produce a sequence of unbounded error ratios contradicting this
argument. Equation (2) follows directly from [Q, (1)–(2)] by
Taylor bounding \(J\) from below and testing both signs of
\(d=r^{(n+1)/2}\).

## 3. Support inequalities and the centered profile

We specify the two-variable regularity used below. Write
\(\Phi(m,v)=I_v(m-v/2)\). On every compact subset of the open
positive-volume triangle, all minimizers admit the simultaneous
upper estimate
\[
 \Phi(m+\xi,v+\eta)\le \Phi(m,v)
             +p_A\xi+(p_E-p_A/2)\eta+C(\xi^2+\eta^2)             \tag{12}
\]
for all sufficiently small changes. Here \(C\) and the admissible
radius can depend on the compact set, in particular on its distance
from zero small volume.

For completeness, at any partition with three positive volumes
two smooth fields independently vary the first and third volumes:
a dependence would make a linear combination of their indicators
distributionally constant, impossible on a connected manifold.
Correcting volumes with their flows gives (12) by Taylor expansion
and the inverse function theorem. More explicitly the first
derivative of energy as a function of the two volumes is the
multiplier pair, since variations in the kernel can be corrected
at second order; the linear change \(a=m-v/2\) gives the stated
gradient. The bound is uniform on the compact set. The same flows
at one minimizer first give upper semicontinuity of the profile,
and BV compactness gives lower semicontinuity. Along sequences of
minimizers at converging interior pairs all three labels thus
converge strictly in BV after extraction, by the positive perimeter
coefficients. Two fields chosen at the limit still have uniformly
invertible volume derivative matrices, and their volume and energy
second derivatives are uniformly bounded on a fixed flow neighborhood
by smooth Jacobian and area distortion formulas. The multipliers
also converge to those of the limiting partition by the first
variation ratios and strict convergence of the normals as in
[N, §5]. This proves the uniform assertion by contradiction and
also bounds the slopes. In particular \(\Phi\) is locally Lipschitz
and locally semiconcave, and (12) is valid for **every** minimizer
at ties.

For fixed \(m\) and almost every positive small \(v\), both signs
of \(\eta\) in (12) show that the derivative of \(\Phi(m,v)\)
is \(p_E-p_A/2\) for any minimizer there. By (1) the derivative
of \(R\) in \(v\) has modulus at most \(Cv^{1/n}\). Integrate on
positive compact subintervals, then extend to zero by [Q, (1)].
This proves (3).

If the pressure remainder in (1) were uniformly little-oh of \(r\)
even along each fixed centered mass, the same integration from zero
would give \(R(m,v)=o(v^{1+1/n})\) there. On a flat torus with
\(t=1\) and fixed sufficiently small positive \(m\), the competitor
in [Q, §3] applies unchanged with \(a=m-v/2\): the enclosing
radius is now fixed and the same negative coefficient in [Q, (15)]
bounds \(R(m,v)\) above by a strictly negative constant times
\(v^{1+1/n}\). This proves the asserted order obstruction.

## 4. Coexistence curves in the cubic three-torus

We use only the two switching statements of [P] and their limiting
shapes. At the first threshold there coexist standard and middle
minimizers; at the second, middle and slab-lens minimizers.
For sufficiently small positive \(v\), the former pair have
\(p_A=6+o(1),\,9/2+o(1)\), respectively, and the latter pair have
\(p_A=\pi+o(1),\,0\). Indeed the middle limits are tubes by [P],
and [N, Theorem A] applies with \(t=1\). For a tube of volume \(a_0\)
the multiplier is \(\sqrt{\pi/a_0}\), with \(a_0=4\pi/81\)
or \(1/\pi\) as appropriate. The standard multiplier near the
first switch tends to the spherical value \(6\) by [P, §1].
The slab-lens bulk pressure is zero by its flat separating sheet.
These asymptotics hold for any choices of the indicated minimizers.
Thus there are two separated pressure intervals at each switch,
with a uniform positive gap between the high and low intervals.

For clarity both switch locations are continuous for sufficiently
small **positive** \(v\). If \(v_j\to v>0\) there, take a converging
subsequence of the thresholds and both kinds of minimizing partitions
at them. The limit pair is still interior by [P], and both limits
minimize with their pressures remaining in disjoint closed intervals
as in §3. The standard limit at the first switch is still standard:
the Euclidean family depends continuously on the parameters in this
range and fits with strict clearance by [P, §§1–2], with placements
in a compact set. At the second switch the slab lenses likewise
converge after extraction to a slab lens by their explicit form and
positive limiting clearances. In either case, off the respective
threshold, [P] either excludes that outer type or requires every
minimizer to be of that outer type. In the latter case all such
minimizers have the same bulk pressure, impossible with the two
intervals. This proves continuity. At zero use the limits in [P].

Set \(m_i(v)=a_i(v)+v/2\). Subtract \(\sigma_t v^\alpha\) from
\(\Phi\) in (12); on compact positive-volume subintervals this
preserves the quadratic upper support property with adjusted
constant. The resulting two components of each support slope are
\[
             p_A,\qquad q=p_E-p_A/2-\alpha\sigma_t v^{-1/3},
                      \qquad |q|\le C v^{1/3}.
\]
Take two nearby positive \(v,w\), put \(m=m_i(v),m'=m_i(w)\),
and apply the upper supports at the two endpoints toward one
another. At the endpoint with **larger** centered mass choose a
high-pressure minimizer, at the other a low-pressure one.
The assertions of coexistence above allow these choices regardless
of which endpoint has larger \(v\). Adding the inequalities gives,
for some uniform \(\gamma>0\),
\[
 \gamma |m-m'|\le C(v^{1/3}+w^{1/3})|v-w|
                    +C_{\rm loc}\big[(m-m')^2+(v-w)^2\big].     \tag{13}
\]
If the masses agree this is automatic. The local constant is
bounded for \(v,w\) in any compact positive interval in the
small-volume regime. No uniform second derivative bound down to
\(v=0\) is needed.

By continuity, on such an interval and for \(|v-w|\) sufficiently
small, the mass-square term is absorbed into the left side.
This first proves local Lipschitz continuity. Then (13), dividing by
\(|v-w|\) and letting \(w\to v\), gives
\(|m_i'(v)|\le C'v^{1/3}\) wherever the derivative exists, with
\(C'\) independent of the positive interval. Integrate on compact
positive intervals by absolute continuity and pass to the endpoint
zero by continuity. This proves (4). Finally for \(v>w\ge0\)
in a sufficiently short initial interval,
\[
 a_i(v)-a_i(w)\le
      \big[-\tfrac12+\tfrac43 C v^{1/3}\big](v-w)<0.
\]
Thus monotonicity is a finite-difference conclusion, not an inference
from almost-everywhere differentiability alone. We do not assert
smoothness of the switching curves or uniqueness of the middle shape.

## References and scope

* [Q] [A moving-axis Wulff inequality and the optimal error in the half-volume law](https://github.com/blakestone-x/math/blob/7ce2f54510aa5f4187b94cedc03d80a17977395d/Square-Partitions/sharp-moving-wulff-half-volume-law-3404/theorem.md), (1)–(4), (12)–(14).
* [H] [The universal half-volume shift for a vanishing chamber](https://github.com/blakestone-x/math/blob/2a6b8480979f70ed831537154eaf640acb90945c/Square-Partitions/universal-half-volume-shift-3401/theorem.md),
  especially the exact calibration before (8).
* [N] [Lens or ball? Nucleation on a closed manifold with one vanishing chamber](https://github.com/blakestone-x/math/blob/38d6bd62a3fb9706a273f70297ef7bab468c463e/Square-Partitions/vanishing-chamber-lens-or-ball-3399/theorem.md),
  Theorem A and §§2–5.
* [P] [Two switches along the small-volume edge of the cubic three-torus](https://github.com/blakestone-x/math/blob/47ce69c60d1189ea7c580b58bce25ffcd34c0f0b/Square-Partitions/cubic-small-volume-edge-two-switches-3391/theorem.md),
  particularly the theorem and §§1–4.

A December 17, 2026 literature screen included small-chamber pressure
asymptotics, cubic bubble transitions and lens profiles.
The fixed-mass derivative bound and the switching-curve argument
concern an edge with one vanishing chamber. They do not classify
the two-parameter diagram or address simultaneous vanishing at
comparable rates. No historical priority, formal verification or
external peer review is asserted.
