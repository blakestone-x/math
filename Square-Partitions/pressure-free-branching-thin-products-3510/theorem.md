# Exact thin products through branching wetting in every dimension

## Abstract

For isoperimetric partitions with metric tensions we remove the
higher-dimensional pressure test from the **product conclusions**
of [B]. We use the same ideal contacts: in particular the result
covers arbitrary majority-closed binary labels with positive
spatially varying coordinate prices. No sign condition is imposed
on any volume multiplier. Averaging the heights of crossing
wetting layers would in general lose the prescribed mean label
volumes. We use instead a columnwise quadratic disagreement in
a local supporting inequality. A separate regularization of the
actual slices and calibrations of its binary sheets control the
horizontal perimeter projected into those columns, including its
singular part. The excess not covered by a fixed cap is paid from
the gap to a Lipschitz envelope of the perimeter.

## 1. Theorem and scope

Use the notation and data of [B, §1]. Let \(B\) be a connected
compact smooth Riemannian manifold of dimension \(n\ge1\),
possibly with smooth boundary, with \(dm=\rho\,dV_B\),
\(\rho>0\) smooth. On \(r\ge2\) labels let symmetric \(C^2\)
tensions \(\sigma_{ab}\) form a metric at each point, with
\(0<\sigma_0\le\sigma_{ab}\le\sigma_1\) off the diagonal. These
assumptions hold up to the wall. Use finite-perimeter partitions
up to null sets, relative interfaces counted once, and write
\[
 \mu_{\mathcal F}=\sum_{a<b}\rho\sigma_{ab}
                         \,\mathcal H^{n-1}\!\llcorner\Sigma_{ab},
 \quad P(\mathcal F)=\mu_{\mathcal F}(B),\quad
 v(\mathcal F)=(m(F_a))_a,\quad I(x)=\min_{v=x}P .
\]
Fix a compact \(K\subset\{x_a>0,\ \sum_a x_a=m(B)\}\).
Write \(d(\mathcal F,\mathcal W)=m\{\mathcal F\ne\mathcal W\}\).

At an **ideal contact** for \(a,b\), the labels \(c\) satisfying
\(\sigma_{ac}+\sigma_{cb}=\sigma_{ab}\) at that point form the
interval \(T\) of [B, §1]:

* They are identified with all ideals (downsets) of a finite
  poset \(J\), with endpoints \(\varnothing,J\), and locally
  \(\sigma_{S,S'}=\sum_{j\in S\triangle S'} h_j\) for positive
  \(C^2\) prices \(h_j\).
* A spatially constant law of retractions \(\pi\) onto \(T\),
  fixing \(T\) pointwise, is nonexpanding in expected distance
  throughout that neighborhood, with uniform strict saving
  between labels inside and outside \(T\).

For every minimizing base partition at volumes in \(K\), join
labels \(a,b\) when a positive-area part of their interface
consists of ideal contacts. Assume this graph is connected
for every such minimizer. **There is no pressure hypothesis.**
By [B, §2] this condition is automatic for every finite family
of binary vectors closed under coordinatewise majority, with
distances given by adding positive \(C^2\) prices of differing
coordinates, including full Hamming cubes of arbitrary dimension.

Let \(Y\) be any connected compact smooth Riemannian manifold
of positive dimension, possibly with smooth boundary, with
probability \(d\lambda=\tau\,dV_Y\) of positive \(C^2\) density
and relative weighted Cheeger constant \(h\). Use
\(dm\otimes d\lambda\) with smooth metric
\(G=g_B\oplus H_{b,s}\), \(0<H_{b,s}\le L^2 g_Y\) vertically.
Use the unit conormal \(N=(N_B,N_Y)\) in the reference product
metric \(g_B\oplus g_Y\), and \(d\mu=\rho\tau\sigma_{ab}
\,dA_{\rm ref}\) on each relative interface of a competitor
\(\mathcal E\). Write \(\mathcal E_s\) for its base slices and set
\[
 \begin{gathered}
 H_*=\sigma_0 h/L,\qquad f(s)=P(\mathcal E_s),\qquad
 P_G=\int \sqrt{|N_B|^2+|N_Y|_{H^{-1}}^2}\,d\mu,\qquad
 \Theta=P_G-\mathbb E_s f(s)\ge0,\\
 \nu=\pi_{Y\#}(|N_Y|_{H^{-1}}\mu)=g\lambda+\nu^\perp,\quad
 \nu^\perp\perp\lambda,\qquad
 \Phi(t)=\sqrt{1+t^2}-1,\quad
 \mathcal R=\int_Y\Phi(g)\,d\lambda+\nu^\perp(Y).
 \end{gathered}                                                     \tag{1}
\]
All fiber expectations use \(\lambda\); two random slices are
independent. The formula for \(P_G\) uses the stated product
volume, and \(\mathbb E f=\int |N_B|\,d\mu\) by slicing.

**Theorem.** There exist \(C,c,H_0>0\) depending only on the fixed
base data and \(K\) such that for every \(H_*\ge H_0\) and
every finite-cost competitor at volumes \(x\in K\),
\[
 \boxed{\quad I(x)-\mathbb E f\le (C/H_*)\Theta,\qquad
                     P_G-I(x)\ge c(\Theta+\mathcal R).\quad}     \tag{2}
\]
In particular the minimizing partitions are exactly the products
of base minimizers with \(Y\). The ordinary volume and
tension-weighted area problem for \(g_B+\epsilon^2 a^2g_Y\),
\(a>0\) smooth on \(B\), reduces for small \(\epsilon\) to the
base with \(\rho=a^{\dim Y}\) after dividing both volumes and
costs by \(\epsilon^{\dim Y}|Y|\).

This proves the pressure-free product result, **not** the
higher-dimensional raw-disagreement supporting inequality
[B, (5)] without its sign assumption. Our replacement below
has an extra term. The local arguments are written for
\(n\ge2\); when \(n=1\) one may use [B, (5)] directly, omitting
all column boxes and their estimates, as specified in §6.

## 2. A supporting inequality with fixed columns

Fix a minimizing partition \(\mathcal E_*\) at \(x_*\in K\).
Choose a spanning tree of ideal contacts. For each edge
\(e=(a,b)\) choose a distinct interior reduced interface point
where [B, Theorem 2] applies, with the density-one common
orientation property for every union containing \(b\) and
not \(a\) as in [B, §3]. Work in disjoint neighborhoods.
Use volume coordinates \(dm=dy\,dz\) given by the local graph
theorem followed by integration of the positive volume density
in the vertical coordinate. Fix a box
\(\mathcal B_e=Q_e\times I_e\), \(I_e=(z_-,z_+)\), about the
point, compactly inside a larger such box, itself with room to
enlarge. The limiting partition in the enlarged chart takes
only labels of \(T\); the indicator that event \(j\) is present
is \(\mathbf1_{\{z>u_j(y)\}}\). The \(C^1\) graphs have fixed
margins at the horizontal ends of each box. Choose the boxes
small enough for the interval representation and retraction to
apply up to their enlarged closures.

For these **fixed** columns put
\[
 \begin{split}
 d_{e,y}(\mathcal F,\mathcal W)
        &=\int_{I_e}\mathbf1_{\{\mathcal F(y,z)\ne\mathcal W(y,z)\}}\,dz,\\
 \mathcal D(\mathcal F,\mathcal W)
        &=\sum_e\int_{Q_e} d_{e,y}(\mathcal F,\mathcal W)^2\,dy,\qquad
 \Delta=d^2+\mathcal D .
 \end{split}                                                       \tag{3}
\]
All these integrated penalties are uniformly bounded and
Lipschitz in each partition in the raw distance \(d\), since
each column length is bounded. The boxes will not follow
individual partitions or depend on the thin factor.

**Local support lemma.** For all \(x\in K\) sufficiently near
\(x_*\) and all reference partitions \(\mathcal W\) sufficiently
near \(\mathcal E_*\) in \(d\), there is a uniformly bounded
zero-sum vector \(p\) with
\[
 P(\mathcal F)\ge S(\mathcal F):=
 I(x)+p\cdot(v(\mathcal F)-x)-C\Delta(\mathcal F,\mathcal W)
                         \quad\text{for every }\mathcal F.        \tag{4}
\]
Here \(C\) is uniform in these neighborhoods, though at this
stage it can depend on \(\mathcal E_*\) and its boxes.

### 2.1. Penalized families localized at the reference

For positive weights \(\lambda_i\) summing to one on \(k\le r\)
base partitions with \(\lambda_1\) largest, set
\[
 \begin{gathered}
 d_i=d_\sigma(\mathcal E_i,\mathcal E_1)
     =\int_B\sigma_{\mathcal E_i(b),\mathcal E_1(b)}(b)\,dm(b),
 \qquad D=\sum_i\lambda_i d_i^2,\qquad x=\sum_i\lambda_i v_i,\\
 U=\sum_i\lambda_i\mathcal D(\mathcal E_i,\mathcal E_1),\quad
 Z=\sum_i\lambda_i d(\mathcal E_i,\mathcal W)^2,\qquad
 \mathcal J=\sum_i\lambda_i P_i+A D+U+Z ,
 \end{gathered}                                                     \tag{5}
\]
where \((P_i,v_i)=(P,v)(\mathcal E_i)\). The coefficients of
\(U,Z\) are **one**, independently of \(A\).
We prove \(\mathcal J\ge I(x)\) for some fixed \(A\) in the
stated neighborhoods. Otherwise take \(A\to\infty,\ x\to x_*,
\mathcal W\to\mathcal E_*\) with violations, and minimize
\(\mathcal J\) for each fixed choice of weights, reference and
mean volumes. The metric lower semicontinuity and compactness
of [W, §2.1] apply, since all penalties are continuous in
measure.

We give the details needed to use the compactness reduction of
[T, §2] and [B, §§3–4]. Write \(\bar d=\sum_i\lambda_i d_i\).
By [W, (5)] \(P_i\ge I(x)-C(d_i+\bar d)\), using the volume
distance bound and \(d\le d_\sigma/\sigma_0\). Consequently
\[
         A D+U+Z\le C\bar d,\qquad
         \sqrt D\le C/A,\qquad P_1\le I(x)+C/A .
\]
In particular the anchor tends to \(\mathcal E_*\), by \(Z\)
and \(\lambda_1\ge1/r\); the mean indicators do too. For
arbitrary replacements of raw displacements \(\delta_i\)
with small weighted sum we have
\[
                   \mathcal J'\ge\mathcal J-C\sum_i\lambda_i\delta_i .
                                                                    \tag{6}
\]
Indeed when the new objective is smaller it is bounded, and
the common volume correction of [W, §2.1] has times at most
\(C\sum_i\lambda_i\delta_i\). The perimeter and \(A D\) grow
by at most one plus a constant times the times, multiplicatively,
by [T, §2]. For \(U,Z\) use raw Lipschitz continuity and the
anchor weight. The raw change under small smooth flows of times
\(t\) is bounded by \(C|t|P\) for each partition, by the BV
flow estimate of [W, (6)] integrated along the flows with
bounded Jacobians. The weighted sum of the new perimeters is
bounded. This proves (6). In applying (6) we may also discard
\(U,Z\) on both sides by enlarging \(C\), by the same raw
Lipschitz bound.

Replacing one nonanchor by the anchor gives
\(P_i+A d_i^2\le P_1+C d_i\). The lower bound on \(P_i\)
then yields the full estimates
\[
 \max_i d_i\le C/A,\qquad \max_i|P_i-I(x)|\le C/A,\qquad
                         \mathcal E_i\to\mathcal E_* .             \tag{7}
\]
Local weak convergence of their weighted perimeter measures
follows by lower semicontinuity with tests and convergence
of totals. Constants are independent of tiny weights.

Thus the clearance, comparator and binary regularity proof
[B, §§3–4] applies at our selected points. Its inputs are
precisely (6) without \(U,Z\), (7), local measure convergence
and the ideal-contact property, not the pressure condition.
In particular each member uses only \(T\) on a smaller fixed
neighborhood and its individual threshold sets have uniformly
bounded generalized mean curvature in the sense of [B, (11)].
On smaller fixed boxes inside the chosen \(\mathcal B_e\),
after extraction, each threshold has a graph \(u_{ij}\) with
uniform \(C^1\) bounds, membership above the graph and fixed
margins. We may shrink for this step: the original column
penalty still controls the lengths on the smaller vertical
subintervals.

### 2.2. Integrated derivatives without an ordering assumption

For each such graph \(u\) of event \(j\), with \(G_B\) the
metric matrix in volume coordinates, set
\[
 \varphi_j(y,z,N)=h_j(y,z)\sqrt{N^TG_B^{-1}(y,z)N},
 \qquad F_j(y,z,p)=\varphi_j(y,z,(-p,1)).
\]
The binary anisotropic perimeter in Euclidean coordinates
has integrand \(\varphi_j\) since \(dm=dy\,dz\).
Testing [B, (11)] with vertical fields compactly supported
at the box and vertically cut off beyond the graph gives
\[
      \|\operatorname{div}_y (F_j)_p(y,u,\nabla u)\|_\infty\le C  \tag{8}
\]
in distributions: the weighted first variation integrates
\((F_j)_z\psi+(F_j)_p\cdot\nabla\psi\), its absolute value is
bounded by \(C\int|\psi|\) by the bounded slopes, and the
height term is bounded accordingly.

There is a uniform interior \(W^{2,2}\) bound. For detail,
write \(A_u=(F_j)_p(y,u,\nabla u)\), let \(\delta_t\) denote
the divided difference in a coordinate direction and \(\eta\)
a smooth interior cutoff. Use
\(\delta_{-t}(\eta^2\delta_t u)\) as a test in (8), by
approximation. Its \(L^2\) norm is bounded by
\(C(1+\|\eta\nabla\delta_tu\|_2)\) by the first-derivative
bound on difference quotients of a Sobolev function. On the
other side, after discrete integration by parts,
\(\delta_t A_u=M_t\nabla\delta_t u+O(1)\) with uniformly
bounded \(M_t\ge cI\), by the slope Hessian on the bounded
range and the Lipschitz height bound. Pairing with
\(\nabla(\eta^2\delta_t u)\) and absorbing the cutoff terms
gives a uniform bound on \(\|\eta\nabla\delta_t u\|_2\).
Weak compactness as \(t\to0\) gives the assertion.

In a smaller box take a smooth horizontal bump \(\psi_e\)
of integral one supported in the interior. Simultaneously
adding \(t\psi_e\) to all heights of member \(i\) transfers
exactly \(t\) units from upper \(b\) to lower \(a\), since
all intermediate lengths, in whatever order, are simply
translated. All order constraints persist. As in [B, §5]
the perimeter derivative is
\[
                 L_{ie}=\sum_j\int
          \big((F_j)_z\psi_e+(F_j)_p\cdot\nabla\psi_e\big)\,dy ,
\]
with coefficients at \(y,u_{ij},\nabla u_{ij}\) and uniform
quadratic Taylor remainder. Subtract the same expression
at the anchor and interpolate the two graph data linearly.
For \(w=u_{ij}-u_{1j}\), the contribution is of the form
\[
                           \int(a w+b\cdot\nabla w)\,dy .
\]
Here \(a\) is bounded and \(b\) is the interpolated average of
\((F_j)_{zp}\psi_e+(F_j)_{pp}\nabla\psi_e\), uniformly
\(W^{1,2}\) with compact support by the preceding estimate.
Only \(C^2\) prices are needed because all slope derivatives
act on the smooth square root. Integrating by parts bounds
the contribution by \(C\|w\|_2\). For each \(y\) the segment
of disagreement in this bit lies in the label disagreement
in the original column, so
\[
     |w(y)|\le d_{e,y}(\mathcal E_i,\mathcal E_1),\qquad
                  \sum_i\lambda_i |L_i-L_1|^2\le C U .           \tag{9}
\]

Route \(x-v_i\) through the oriented spanning tree as in
[B, §5], obtaining simultaneous shift vectors \(t_i\) with
\(\sum_i\lambda_i t_i=0,\ \max_i|t_i|\le C/A,
\sum_i\lambda_i |t_i|^2\le CD\). These follow from the fixed
tree inverse, (7) and \(|x-v_i|\le C(d_i+\bar d)\). Every
member is thereby repaired to volumes \(x\), and
\[
 I(x)\le \sum_i\lambda_i P_i+C\sqrt{D U}+CD
           \le\sum_i\lambda_i P_i+\tfrac12 U+C'D .
\]
This contradicts violation of (5)'s target inequality for large
\(A\). No interpolation changing intermediate label volumes
was made. Even constants from shrinking the boxes after
extraction are harmless in the last absorption.

Finally \(D,U\) are bounded by fixed multiples of the weighted
sums of \(d(\mathcal E_i,\mathcal W)^2\) and
\(\mathcal D(\mathcal E_i,\mathcal W)\), respectively, by the
triangle inequalities and \(\lambda_1\ge1/r\). Thus every
mixture at the tested mean with at most \(r\) members satisfies
\(\sum_i\lambda_i(P_i+C\Delta(\mathcal E_i,\mathcal W))\ge I(x)\).
For fixed reference the left side is linear in weights; a
minimizing extreme choice at that mean uses at most \(r\)
members. This extends the inequality to arbitrary finite
mixtures. As in [W, §4.2], their infimum as a function of
the mean on the closed simplex is convex, nonnegative and
uniformly bounded above by the trial bound and boundedness of
\(\Delta\). At the tested interior mean it is at least \(I(x)\),
and a supporting slope there is uniformly bounded by the
distance to the simplex boundary. Testing a single partition
gives (4).

## 3. Regularization and a projection cap with an error term

Choose **one fixed** \(\Lambda\ge1\) larger than all the raw
Lipschitz constants of the functions \(S\) of (4), using the
uniform slope bound, volume Lipschitz estimate and (3). Enlarge
it also so
\[
          P(\mathcal F)\ge I(x_*)-\Lambda d(\mathcal F,\mathcal E_*)
\]
for all \(\mathcal F\), by the base profile estimate [W, (5)].
For any base partition \(\mathcal F\) define
\[
 J_\Lambda(\mathcal F)=\min_{\mathcal V}
            \{P(\mathcal V)+\Lambda d(\mathcal F,\mathcal V)\},
 \qquad e(\mathcal F)=P(\mathcal F)-J_\Lambda(\mathcal F).
\]
This is an unconstrained minimum, allowing empty labels, by BV
compactness and lower semicontinuity. The envelope is
\(\Lambda\)-Lipschitz and lies between zero and \(\Lambda m(B)\)
by a one-label trial. In particular \(e\) is measurable,
\(0\le e\le P\), and (4) gives the strengthened inequality
\[
                          P(\mathcal F)\ge S(\mathcal F)+e(\mathcal F)
                                                                    \tag{10}
\]
since \(J_\Lambda\ge S\).

Let \(p_y(y,z)=y\) in a selected box. The needed estimate
for the actual base measures, not regularized measures, is
\[
 \left\|\left((p_y)_\#(\mu_{\mathcal F}\!\llcorner\mathcal B_e)
                           -M\,dy\right)_+\right\|
 \le C\left(e(\mathcal F)+
             \mathbf1_{\{d(\mathcal F,\mathcal E_*)>\delta\}}\right)
                                                                    \tag{11}
\]
with fixed \(M\ge1,\ \delta>0\); the norm means total mass of the
positive part, including all singular excess. Label the box
index by its edge \(e\); \(e(\mathcal F)\) always denotes the
envelope gap. Constants can now depend on \(\Lambda\) and
the fixed limiting partition, not on the slice.

### 3.1. Uniform sheets for the regularization

For an individual finite-cost \(\mathcal F\), let \(\widehat{\mathcal F}\)
be any minimizer for \(J_{2\Lambda}(\mathcal F)\).
Putting \(d_0=d(\mathcal F,\widehat{\mathcal F})\) gives
\[
  \Lambda d_0\le J_{2\Lambda}(\mathcal F)-J_\Lambda(\mathcal F)
                   \le e(\mathcal F),\qquad
  P(\mathcal V)\ge P(\widehat{\mathcal F})
                         -2\Lambda d(\mathcal V,\widehat{\mathcal F}).
                                                                    \tag{12}
\]
No measurable selection of minimizers will be needed.

As \(\mathcal F\to\mathcal E_*\), these regularizations converge
to \(\mathcal E_*\) in measure with convergence of perimeter.
Indeed the comparison with \(\mathcal E_*\), the lower profile
estimate above and the triangle inequality give
\(d(\widehat{\mathcal F},\mathcal E_*)\le4d(\mathcal F,\mathcal E_*)\);
now apply lower semicontinuity and the same comparison. On a
fixed enlarged box compactly inside the original chart, all
sufficiently close regularizations use only \(T\), by (12) and
the single-partition clearing proof [B, §3]. Explicitly, the
\(T\)-exterior volume on the chart tends to zero, and the
strict retraction gain, spherical seam and \(2\Lambda\) volume
error give the same clearing estimate on finitely many smaller
balls covering the enlarged box.

Each regularized threshold has bounded curvature as in (8)
and converges in measure with local convergence of its
ordinary perimeter measure by the comparator proof [B, §4].
On a fixed smaller enlargement of \(\mathcal B_e\) all are
graphs with the original orientation and uniformly bounded
\(C^1\) norms. We detail why the boxes for this assertion
need not be chosen afresh with \(\Lambda\).

Indeed (12) and [B, (8)–(10)] give for a single bit the binary
perimeter comparison with error \(C\) times its volume
displacement, for **any** compactly supported replacement
of that bit in the cleared chart. The comparator inequalities
there concern only the moved bits and their displacement,
not the existence of a generating flow. Filling a ball with
either bit therefore gives the usual small-phase clearance:
for the volume \(v(t)\) of the erased side in the ball,
\(v(t)^{1-1/n}\le C(v'(t)+v(t))\) at good small radii by
the bounded weighted seam, lower perimeter bound and local
isoperimetry. After absorption this rules out stray boundaries
a fixed distance from the limiting sheet by convergence in
measure. For each point of the limiting \(C^1\) graph, take
a sufficiently small continuity radius to meet the scaled
curvature and mass hypotheses of [A, Theorem 2.1], as in
[B, §4], for the ordinary binary boundaries with nearby
support centers. After a finite covering and shrinking within
the chart, these local graphs converge in \(C^1\) to the
limiting sheet. They project singly to the fixed horizontal
coordinates by transversality. More explicitly, any missing
or duplicated crossing over a sequence of horizontal positions
would have a limiting position on the compact horizontal base;
the local graph there covers those positions and is unique
near that limiting height, and no crossing can persist away
from the limiting sheet. The orientations follow by convergence
of the sets. The room around \(\mathcal B_e\) allows this
argument on compact enlargements. It proves the uniform
assertion by contradiction, for all
\(d(\mathcal F,\mathcal E_*)\le\delta\) with \(\delta>0\)
small enough. The small radii and \(\delta\) may depend on
the already fixed \(\Lambda\).

### 3.2. Calibration with bounded divergence

Work in the enlarged box just obtained, for a close
\(\mathcal F\). For each regularized graph \(z=u_j(y)\)
define the vector fields in Euclidean volume coordinates
\[
 \begin{split}
 X^0_j(y)&=\partial_N\varphi_j(y,u_j(y),(-\nabla u_j(y),1)),\\
 X_j(y,z)&=\exp(-K_0|z-u_j(y)|)\,X^0_j(y).
 \end{split}                                                       \tag{13}
\]
The polar norm of \(X^0_j\) is one at the graph. At another
height it is at most \(\exp(C|z-u_j|)\), since the polar norm
is \(\sqrt{X^TG_B X}/h_j\), with bounded logarithmic height
derivative uniformly in \(X\ne0\). Choose \(K_0>C\). Thus
\(X_j\cdot N\le\varphi_j(y,z,N)\) for every \(N\), with equality
for the upward conormal at the graph.

These fields are continuous with **uniformly bounded
distributional divergence**. The horizontal components of
\(X^0_j\) are \(-(F_j)_p(y,u_j,\nabla u_j)\), whose divergence
is bounded by (8), and its vertical component is independent
of \(z\). Multiplication by the Lipschitz exponential has the
ordinary weak product rule and bounded extra term. In particular
there is no measure concentrated at the corner of the absolute
value. This construction does not differentiate the full
normal along every tangent direction in an \(L^\infty\) norm.

For any local labeling \(\mathcal V\), define
\(b^\pi_j=\mathbf1_{\{j\in\pi(\mathcal V)\}}\).
Use the distributional derivative convention
\(D\mathbf1_{\{z>u(y)\}}\) pointing upward. Define signed
measures
\[
 \omega_{\mathcal V}=\mathbb E_\pi\sum_j X_j\cdot D b^\pi_j,
 \qquad
 \zeta_{\mathcal V}=\mathbb E_\pi\sum_j D_z b^\pi_j .
\]
The law of retractions is fixed in space. The polar inequality
and expected metric nonexpansion yield
\[
 \omega_{\mathcal V}\le\mu_{\mathcal V},
 \qquad \omega_{\widehat{\mathcal F}}=\mu_{\widehat{\mathcal F}},
 \qquad
 \mu_{\mathcal V}\le
       C_1\zeta_{\mathcal V}+C_2(\mu_{\mathcal V}-\omega_{\mathcal V})
                                                                    \tag{14}
\]
as measures on the enlarged box. We justify the last, signed
inequality. For every Euclidean unit \(N\),
\[
   \varphi_j(y,z,N)
       \le C_1 N_z+C_2\big(\varphi_j(y,z,N)-X_j\cdot N\big).
\]
Equality in the polar bound requires being at the graph and
having the unit direction of \((-\nabla u_j,1)\), by strict
convexity of the norm's unit ball and the strict damping off
the graph. That direction has vertical component at least
a fixed \(2a>0\). Hence for \(N_z\ge a\) choose \(C_1\)
by the uniform upper bound on \(\varphi_j\), and for
\(N_z<a\) the polar defect has a uniform positive lower bound
by compactness of the position and bounded-slope parameters.
Choose \(C_2\ge1\) large enough even for negative \(N_z\).
Sum against the variation measures of the retracted bits
and average. Their total charged cost \(\mu'\) is at most
\(\mu_{\mathcal V}\) by (1) of [B] and the retraction. Add
\(\mu_{\mathcal V}-\mu'\ge0\) to absorb this difference in the
last term, proving (14).

### 3.3. Paying for seams and singular columns

Choose an intermediate rectangular box \(D'\) between
\(\mathcal B_e\) and its enlargement, with neither perimeter
measure charging its boundary and with boundary integral of
label mismatch between \(\mathcal F,\widehat{\mathcal F}\)
at most \(C d_0\). This is possible by varying the face offsets
outward over a fixed interval and using coarea at common BV
trace levels. Insert \(\widehat{\mathcal F}\) inside \(D'\)
leaving \(\mathcal F\) elsewhere. The seam costs at most
\(C d_0\) by the chosen trace bound. Testing in \(J_\Lambda\)
at \(\mathcal F\), with displacement at most \(d_0\), gives
\[
 \mu_{\mathcal F}(D')-\mu_{\widehat{\mathcal F}}(D')
                    \le e(\mathcal F)+(C+\Lambda)d_0 .
\]
Also
\[
             |\omega_{\mathcal F}(D')-\omega_{\widehat{\mathcal F}}(D')|
                           \le C d_0 .
\]
Indeed for each retracted bit integrate its difference against
the divergence of \(X_j\) and the normal boundary trace of
\(X_j\); the bulk and trace differences are bounded by the
corresponding label mismatches. The divergence formula follows
also by mollifying \(X_j\) on the enlarged chart: on this
compact box the fields converge uniformly and their divergences
in \(L^1\), with uniform \(L^\infty\) bounds. By (12), (14)
and nonnegativity this yields
\[
              (\mu_{\mathcal F}-\omega_{\mathcal F})(\mathcal B_e)
                                                      \le C e(\mathcal F).
\]
The projection of each \(D_z b^\pi_j\) restricted to the
original open box is bounded above by \(dy\) as a **signed**
measure. By one-dimensional BV slicing the net change on each
column equals the difference of the two interior endpoint
traces, at most one, regardless of the number of jumps.
Projecting (14) now proves (11) for close slices, including
any positive singular part. For all other slices simply use
\(P(\mathcal F)\le \Lambda m(B)+e(\mathcal F)\). Take a common
\(M,\delta\) for the finitely many boxes, increasing \(M\) to
at least \(\Lambda m(B)\).

## 4. Fiber inequalities on the full base and on columns

We state the precise projection estimates used to combine
(10) and (11). For \(H_*\ge4\), [W, §5, (17)–(18)] gives
\[
      \mathbb E_{s,t}d(\mathcal E_s,\mathcal E_t)^2
                                \le (C/H_*)\mathcal R,            \tag{15}
\]
since \(d\le m(B)\) and \(w^2\le C\Phi(w)\) on a bounded
interval. We use its one-column version as well.

Restrict the three measures
\[
       \sqrt{|N_B|^2+|N_Y|_{H^{-1}}^2}\,\mu,\qquad
       |N_B|\mu,\qquad |N_Y|_{H^{-1}}\mu
\]
to \(\mathcal B_e\times Y\) and project to \(Q_e\times Y\),
forgetting only \(z\). Denote the results by \(A,F,V\)
respectively, and put \(m_0=dy\otimes\lambda\). No artificial
wall or seam is charged. We have
\(A\ge |(F,V)|\) as measures by the vector-norm inequality,
\(A-F\ge0\) of mass at most \(\Theta\), and
\[
 F(dy,ds)= (p_y)_\#(\mu_{\mathcal E_s}\!\llcorner\mathcal B_e)(dy)
                                                       \,d\lambda(s)
\]
by horizontal slicing. Consequently
\[
 \|(F-Mm_0)_+\|\le C\left(\bar e+\mathbb P\{d(\mathcal E_s,\mathcal E_*)>
                     \delta\}\right),\qquad
                     \bar e=\mathbb E_s e(\mathcal E_s),          \tag{16}
\]
by testing against functions between zero and one in (11).
This requires no choice of regularized partition as a function
of \(s\).

For the vertical measure write \(V=v\,m_0+V^\perp\),
\(V^\perp\perp m_0\), and put
\[
           \mathcal R_e=\int\Phi(v)\,dm_0+\|V^\perp\|.
\]
Then
\[
            \mathcal R_e\le M\left(\Theta+\|(F-Mm_0)_+\|\right).
                                                                    \tag{17}
\]
Indeed, with \(f_0\) the density of the absolutely continuous
part of \(F\), the density of \(A\) is at least
\(\sqrt{f_0^2+v^2}\ge\min(f_0,M)+\Phi(v)/M\) by rationalizing
at \(M\ge1\). On the singular part \(A^\perp\ge V^\perp\),
so \(\|V^\perp\|\le\|(A-F)^\perp\|+\|F^\perp\|\). This
explicitly includes horizontal charge singular to the column
reference measure. On the full base, forgetting every base
coordinate instead, \(F=f\lambda,\ V=\nu\) and
\(f\le M+e(\mathcal E_s)\). Thus the same argument gives
\[
                        \mathcal R\le M(\Theta+\bar e).           \tag{18}
\]

For almost every \(y\), write \(V(dy,ds)=dy\,V_y(ds)\).
Indeed the measure with reference vertical norm
\(|N_Y|_{g_Y^{-1}}\) disintegrates over base volume by BV
slicing along \(Y\). Multiplication on the interfaces by the
ratio of vertical norms, taken as zero when both vanish,
preserves absolute continuity of the base marginal for
each fixed smooth product; recall \(dm=dy\,dz\). Projecting
out \(z\) gives the stated disintegration, with no uniform
upper bound on that ratio required. It also gives
\(V_y=v(y,\cdot)\lambda+V_y^\perp\) a.e., where the singular
conditional part is supported on a \(\lambda\)-null section
of a product-null carrier of \(V^\perp\). Hence the integrated
conditional surplus is exactly \(\mathcal R_e\).

Apply the proof of [W, (17)–(18)] in each column: for
\(w_y(s)=\mathbb E_t d_{e,y}(\mathcal E_s,\mathcal E_t)\),
\[
       |D_\lambda w_y|\le(L/\sigma_0)V_y,\qquad
       \mathbb E_s w_y\le(2/H_*) V_y(Y)
\]
with weighted variation \(|D_\lambda w|=\tau |D_Yw|\).
These follow by integrating along \(z\) the fiber variations
of label indicators, subtracting \(1/2\) from the averaged
label coefficients, and applying Cheeger on each fiber. The
norm comparison is \(|N_Y|_{g_Y^{-1}}\le L|N_Y|_{H^{-1}}\).
There is no derivative in \(y\) or \(z\). The median, BV chain
rule and triangle argument there gives
\[
 \mathbb E_{s,t}\Phi(d_{e,y}(\mathcal E_s,\mathcal E_t))
       \le\frac{20}{H_*-1}
         \left(\int\Phi(v(y,\cdot))\,d\lambda+V_y^\perp(Y)\right).
\]
Each \(d_{e,y}\le |I_e|\). Integrating and summing, using
(16)–(18) and (15), gives
\[
 \mathbb E_{s,t}\Delta(\mathcal E_s,\mathcal E_t)
 \le \frac C{H_*}\left(\Theta+\bar e+
             \mathbb P\{d(\mathcal E_s,\mathcal E_*)>\delta\}\right).
                                                                    \tag{19}
\]
Notice that bounding only the total perimeter on each slice
would not have justified the column estimate (17) with a
controlled error; (11) is used exactly here.

## 5. Closing the estimates

We give the contradiction argument for uniformity in the base
minimizer, \(x\) and all fiber data. If the first bound of
(2) fails uniformly, take a sequence \(H_*\to\infty\) with
\[
                     \mathbb E f+(j/H_*)\Theta<I(x),
                             \qquad j\to\infty .
\]
If the second fails uniformly, take one with
\[
                     P_G-I(x)<j^{-1}(\Theta+\mathcal R),
                             \qquad j\to\infty .
\]
Either sequence has
\(\mathbb E f\le I(x)+o(1)\) and \(\mathcal R/H_*\to0\).
Indeed \(I\) is bounded, \(0\le\mathcal R,\Theta\le P_G\),
and in the first case \(\Theta/H_*\le I(x)/j\), while in
the second \(P_G\) is bounded.

After extraction \(x\to x_*\in K\). By (15) the mean squared
raw disagreement tends to zero. Choose one slice at each stage
whose mean squared disagreement with the others tends to zero
and with \(f\le I(x)+o(1)\): the first condition can be imposed
on a set of probability tending to one by Markov, then use
the bound on \(\mathbb E f\) and nonnegativity. Its volumes
tend to \(x_*\); by compactness, lower semicontinuity and
continuity of \(I\) at positive volumes [W, §2.1], a subsequence
converges to a minimizing \(\mathcal E_*\) there. Thus
\(d(\mathcal E_s,\mathcal E_*)\to0\) in probability.

Now apply §§2–4 with this **one** limit, its fixed boxes and
its fixed \(\Lambda\). In particular, for late stages the
event \(d(\mathcal E_t,\mathcal E_*)\le\delta/2\) has probability
at least \(1/2\). By independence, (15) and (18),
\[
 \mathbb P\{d(\mathcal E_s,\mathcal E_*)>\delta\}
       \le (8/\delta^2)\mathbb E_{s,t}d(\mathcal E_s,\mathcal E_t)^2
       \le (C/H_*)(\Theta+\bar e).                                \tag{20}
\]
Equations (19)–(20) thus give an upper bound
\(C(\Theta+\bar e)/H_*\) for mean pairwise \(\Delta\).

For every fixed reference \(\mathcal W\) in the neighborhood
of (4), integrate (10) over \(s\). The pressure term cancels
exactly because \(\mathbb E_s v(\mathcal E_s)=x\). Only then
average the resulting inequality over references
\(\mathcal W=\mathcal E_t\) conditional on being in that
neighborhood. This event has probability at least \(1/2\)
eventually. There is no need for a measurable selection of
pressures. It follows that
\[
 \mathbb E f
    \ge I(x)+\bar e-2C\mathbb E_{s,t}\Delta(\mathcal E_s,\mathcal E_t)
    \ge I(x)+(1-C'/H_*)\bar e-(C'/H_*)\Theta .                     \tag{21}
\]
In particular the positive envelope gap is used **once**,
against an error smaller by the factor \(1/H_*\). This excludes
the first sequence. Also \(P_G-I(x)\ge(\Theta+\bar e)/2\)
eventually, excluding the second sequence by (18). Constants
obtained after extraction suffice because either uniform
failure would admit this extraction.

Products attain \(I(x)\). Equality forces \(\Theta=0\), hence
zero vertical variation, so by connectedness almost every fiber
has one label. The resulting partition is a product of a base
minimizer with \(Y\). This proves the claims, including the
warped case by the specified normalization.

## 6. Curves, dependencies and limitations

For \(n=1\), [B, (5)] gives (4) directly with \(\Delta=d^2\).
Choose \(\Lambda\) as above and use (10), (15), (18). There
are no column projections or exceptional-slice term to handle:
(15) and (18) already give the bound used in (21). The same
argument proves (2).

* [B] [Branching wetting in thin products: ideal intervals
  and a pressure criterion](https://github.com/blakestone-x/math/blob/f3eaba66a5bddd3f16814e18717d263c8bb9deb4/Square-Partitions/branching-ideal-wetting-thin-products-3505/theorem.md).
  We use its local Theorem 2, the ideal comparators and
  binary curvature estimates of §§3–4, the exact endpoint
  shifts of §5, and its curve inequality. We do not use its
  higher-dimensional pressure criterion.
* [T] [Complete wetting in thin products: ordered metric
  intervals, nested layers and exact volume repair](https://github.com/blakestone-x/math/blob/4e6b65097bfa88ac38faa50e629cc7bc047b358e/Square-Partitions/ordered-wetting-thin-products-3497/theorem.md),
  §2 for the integrated tension distance.
* [W] [Thin factors for weighted clusters: variable tensions,
  warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md),
  especially §§2.1, 4.2 and 5, and its BV references.
* [A] G. De Philippis, C. Gasparetto and F. Schulze,
  [A short proof of Allard's and Brakke's regularity theorems](https://arxiv.org/pdf/2306.02490v3#page=3),
  Theorem 2.1, for the ordinary binary threshold measures.

A December 17, 2026 literature check included metric wetting,
thin products, weighted partitions and Allard regularity. This
is not a priority or external review claim. The result does
not cover arbitrary metric intervals or claim uniformity as
a prescribed volume tends to zero. Even a successful product
comparison here does not turn the column term in (3) into the
square of the total mismatch.
