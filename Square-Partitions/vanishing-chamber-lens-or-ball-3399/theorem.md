# Lens or ball? Nucleation on a closed manifold with one vanishing chamber

## 1. Statement

Let \(M^n\) be a connected closed smooth Riemannian manifold,
\(n\ge2\). Write
\[
        m(D)=\int_D h\,dV_g,\qquad h\in C^\infty(M),\quad h>0,
        \qquad V=m(M).
\]
Perimeters and interface areas use the unweighted Riemannian metric.
For \(0<a<V\) let \(J(a)\) minimize perimeter at \(m\)-volume \(a\),
and write \(\mathcal I(a)\) for its minimizers. Fix \(0<t<2\).
Let \(I_v(a)\) be the minimum energy of a labeled finite-perimeter
partition \(A,B,E\) with \(m(A)=a,\ m(E)=v,\ m(B)=V-a-v\):
\[
 \mu(M)= t\,\mathcal H^{n-1}(AB)+P(E), \qquad
 \mu=\tfrac t2\bigl(|D\chi_A|+|D\chi_B|\bigr)
                 +(1-\tfrac t2)|D\chi_E|.
\]
Here \(AB\) denotes the common reduced boundary, and similarly for
other pairs. Thus the tensions at \(E\) are both one. All labels are
understood modulo null sets; use density-one representatives and
write \(S_D=\operatorname{spt}(\mathbf 1_D dV_g)\),
\(\partial D=\operatorname{spt}|D\chi_D|\) for support and boundary.
The latter agrees with the topological boundary of this representative
and the closure of the reduced boundary by local constancy on balls
of zero perimeter.

Set
\[
 \alpha=\frac{n-1}{n},\quad r=v^{1/n},\quad q=h^{-\alpha},
 \quad L_t=B_1(\tfrac t2 e_n)\cap B_1(-\tfrac t2 e_n),\quad
 \sigma_t=n|L_t|^{1/n},\quad b_n=n\omega_n^{1/n}.
\]
The last volumes are Euclidean; \(\omega_k\) is unit \(k\)-ball
volume. In particular \(0<\sigma_t<b_n\). Put
\[
 c(D)=\min\left\{\sigma_t\min_{\partial D}q,\quad
                             b_n\min_M q\right\}.
\]
A smooth positive scalar surface density can also be included by
conformal change of metric and adjustment of \(h\).

**Dimension convention.** For \(2\le n\le7\) there is no additional
assumption. For \(n\ge8\) assume every minimizer of \(J\) at each
limiting bulk volume in question has smooth embedded boundary. No
uniqueness, connectedness of the regions or of their boundaries,
positive second variation or differentiability of \(J\) is assumed.

**Theorem A (concentration and shape).** For \(a\) in a compact
subset \(K\Subset(0,V)\) and \(v\downarrow0\), every minimizing
partition has
\[
                    \operatorname{diam} S_E\le C_K r.
\]
Given any such sequence, extract \(a_j\to a_0\), \(A_j\to U\) in
\(L^1\) with \(U\in\mathcal I(a_0)\), and \(x_j\in S_{E_j}\)
converging to \(x\). In orthonormal normal coordinates at \(x_j\)
dilated by \(1/r_j\), after further extraction the partition converges
locally in \(L^1\) and in perimeter measures to one of:

* **Lens.** \(x\in\partial U\); two half-spaces with a translated,
  rotated and scaled copy of \(L_t\) inserted across their common
  plane. Here \(\sigma_t q(x)=c(U)\). Both small-to-bulk contacts
  have positive area eventually.
* **Ball.** \(x\notin\partial U\); a round ball in a single host
  phase, with the other bulk phase absent. Here \(b_n q(x)=c(U)\).
  In fact a fixed neighborhood of \(x\) is free of that other label
  eventually.

The Euclidean volume of the small label in either limit is \(1/h(x)\).
Its closed supports converge in Hausdorff distance in the dilated
coordinates. If \(H(U)\) denotes the signed multiplier for ordinary
perimeter under \(m\)-volume change (positive on expanding small
round balls at constant density), and \(p_A,p_E\) are the two
energy multipliers relative to \(B\), then
\[
              p_A\longrightarrow tH(U),\qquad
              r_j p_E\longrightarrow\alpha c(U).
\]
The conclusions describe all subsequential alternatives; equal costs
alone do not prove that both occur.

**Theorem B (profile at and across coexistence).** For fixed
\(a_0\in(0,V)\), uniformly for \(s\) in bounded intervals,
\[
 I_v(a_0+s v^\alpha)
 = tJ(a_0)+v^\alpha
    \min_{U\in\mathcal I(a_0)}
          \{tH(U)s+c(U)\}+o(v^\alpha).                         \tag{1}
\]
Every limit \(U\) in Theorem A for \(s_j\to s\) attains that
minimum. In particular the location cost and signed slope belong to
the *same* minimizer. Negative \(s\) favors larger multipliers at
equal location cost.

For arbitrary moving \(a\in K\), fix any \(\kappa>0\), and define
\(\mathcal R_\kappa(a)\) by \(m(D)=a\) and
\[
        P(D)\le P(F)+\kappa m(D\triangle F)
                         \quad\text{for every }F,\ m(F)=a .
\]
Then uniformly on \(K\),
\[
 I_v(a)=\inf_{D\in\mathcal R_\kappa(a)}
                \{tP(D)+v^\alpha c(D)\}+o_K(v^\alpha).          \tag{2}
\]
This fixed comparison class involves no small chamber. For \(h=1\),
(2) reduces to \(tJ(a)+\sigma_t v^\alpha+o_K(v^\alpha)\)
and the ball alternative is excluded.

Section 7 gives an exact nonconstant-density example of genuine
detachment, as well as a case where equal leading costs do not
produce coexistence.

## 2. Single regions and insertion

The direct method gives minimizers, using the positive perimeter
coefficients above, BV compactness and lower semicontinuity.
Prescribed intermediate volumes are attainable, for example by
sublevels of a smooth Morse function. On compact subintervals
\(J\) is Lipschitz. In detail, for a nontrivial region \(D\),
some smooth field \(X\) has
\[
        V_D(X)=\int_D\operatorname{div}_g(hX)\,dV_g\ne0
\]
by connectedness and distributional differentiation. Its flow
changes volume at nonzero speed and perimeter at bounded speed.
Applied to a minimizer this gives upper semicontinuity; BV compactness
gives the reverse. For any sequence of minimizers with volumes
converging in the interior, pass to a minimizing limit. The field
for that limit works uniformly by \(L^1\) convergence. This proves
the uniform local Lipschitz bound by contradiction. It also gives
strict BV convergence along extracted sequences.

Here are details of the regularity facts we need. A single minimizer
has first variation
\(\delta P_U(X)=H(U)V_U(X)\) by volume correction with one field,
with \(H(U)\) locally bounded by the profile Lipschitz bound.
For \(n\le7\) its boundary is smooth. To recall the argument in the
present density convention, comparison in a small ball is unrestricted
at a cost \(C\) times changed ordinary volume by that Lipschitz bound.
Filling or emptying a ball \(B_s\) gives \(P(U;B_s)\le C s^{n-1}\)
and, for \(W(s)=|U\cap B_s|_g\),
\[
                     cW^\alpha\le 2W'+CW
\]
at almost every small radius by isoperimetry on the cut set. The
same holds for the complement. Here and below ordinary local
isoperimetric bounds follow by smooth chart comparison with Euclidean
ones. Absorb \(CW\) at small radii and integrate at a boundary point
to get two-sided density. On dilation at that point by factors
tending to infinity, compactness and comparison give a nonconstant
entire Euclidean perimeter minimizer, with local convergence of the
perimeter measures. Explicitly, for any compact change of a limit,
insert the competitor on a ball enclosing the change with a collar
where it agrees with the limit. After subsequencing, coarea of the
\(L^1\) discrepancy gives almost every collar sphere with vanishing
trace mismatch and zero charged perimeter on the sphere. The gluing
cost is bounded by that mismatch; the rescaled volume penalty tends
to zero. Lower semicontinuity proves minimality, and inserting the
limit itself proves convergence of the measures on good balls.
The rescaled metrics converge smoothly on compact sets. Entire
nontrivial perimeter minimizers are half-spaces in these dimensions
(the classical Bernstein theorem for minimizing boundaries; see
also [BN, Remark 2.10]).

Apply Allard regularity [DGS, Theorem 2.1] at such a flat scale:
in a smooth isometric Euclidean embedding of \(M\) by Nash, the
multiplicity-one rectifiable boundary varifold has bounded generalized
mean curvature by first variation (the ambient embedding adds a
bounded second fundamental form term). On small dilated balls this
bound tends to zero and the mass ratio tends to one along the flat
blow-up. Thus we get a \(C^{1,\beta}\) graph, then smoothness by
the prescribed mean curvature equation with smooth right-hand side
\(H(U)h\) and elliptic regularity.

We also use the following consequence at **near** minimizers.
If \(D_j\in\mathcal R_\kappa(a_j)\), \(a_j\to a_0\in K\),
and \(P(D_j)-J(a_j)\to0\), then after extraction they converge
strictly in BV to \(U\in\mathcal I(a_0)\), and their boundaries
converge in single \(C^1\) graphs to \(\partial U\). Indeed fix
\(Z\) with \(V_U(Z)\ne0\). Correct the flow of any test field \(X\)
by the flow of \(Z\) to keep volume fixed. Its correction speed is
\(-V_{D_j}(X)/V_{D_j}(Z)\). The penalty in the definition of
\(\mathcal R_\kappa\) yields
\[
                 |\delta P_{D_j}(X)|\le C\int |X|\,d|D\chi_{D_j}|.
\]
For clarity, the symmetric difference per unit flow time has limsup
at most \(\int h|X|\,d|D\chi_D|\), by integrating the distributional
transport identity against bounded smooth tests and taking the
supremum (the transported weight and Jacobian converge uniformly).
Compose the two flows using the triangle inequality; the correction
speed is bounded by \(C\int |X|\,d|D\chi_{D_j}|\), and the area
derivative for \(Z\) is bounded. Both signs of time give the display.
Thus the same embedded varifolds have uniformly bounded mean curvature.
Perimeter measures converge weakly by strict BV convergence. Near
any limiting boundary point choose a small fixed ball of nearly
unit mass ratio, then apply [DGS] on balls centered at converging
support points, using radii charging no limiting mass on their
spheres. Compactness of the resulting \(C^{1,\beta}\) graphs gives
\(C^1\) convergence there. No remote support points can occur by
the uniform lower mass bound from bounded-mean-curvature monotonicity
(or [DGS] on an almost empty fixed ball centered at such a point).
This proves the assertion. Likewise the smooth minimizing limits at
a fixed volume form a compact family in this topology. The functions
\(c\) and \(H\) are continuous on that family, the latter by the
first variation ratio with a fixed nondegenerate field locally.

The excess cost of inserting \(L_t\) into a Euclidean plane is
\(n|L_t|\): on its caps \(y\cdot\nu=1-(t/2)|\nu_n|\), and the
integral of \(|\nu_n|\) over both caps is twice the footprint area.
Apply the divergence theorem. Thus the excess at Euclidean volume
\(w\) is \(\sigma_t w^\alpha\); a free ball costs \(b_n w^\alpha\).

On a sequence of single graphs as above, insert the lens at points
tending to \(x\in\partial U\), straightening the interface by a
vertical shear in coordinates tangent to the limit. On scale \(O(r)\)
the shear derivative and metric tend to the identity. Dilate the
lens to give exactly volume \(v\), possible by continuous nested
growth, so its scale factor is
\(r(h(x)|L_t|)^{-1/n}(1+o(1))\).
The excess is \(\sigma_t q(x)v^\alpha+o(v^\alpha)\). A ball can
likewise be placed at any fixed interior point of either label,
at cost \(b_n q(x)v^\alpha+o(v^\alpha)\). If a global maximum of
\(h\) is on the limiting boundary, the lens there is strictly cheaper
than this best ball. Restore the lost bulk volume \(O(v)\) using a
smooth field near a different boundary point at cost \(O(v)\).
This works even for disconnected labels. In particular, using
single minimizers, we have uniformly
\[
 tJ(a)-Cv\le I_v(a)\le tJ(a)+C v^\alpha,\qquad
                     P(E)\le C v^\alpha .                       \tag{3}
\]
The lower bound and the last inequality follow from
\(P(A)\ge J(a),\ P(B)\ge J(a+v)\) and the perimeter coefficients.
Consequently along any minimizing sequence the bulk labels converge
strictly in BV after extraction to complementary single minimizers
\(U,M\setminus U\) at the limiting volumes, and
\(\mu_j\rightharpoonup t|D\chi_U|\).

For (2) the upper bound follows by taking approximate infimizers
with error \(o(v^\alpha)\); they are near single minimizers since
\(c\) is bounded and \(\mathcal I(a)\subset\mathcal R_\kappa(a)\).
For (1) start with any \(U\in\mathcal I(a_0)\), adjust to
\(a_0+s v^\alpha\) by a flow costing
\(tH(U)s v^\alpha+O(v^{2\alpha})\) in energy, then insert at
a best location. This proves both upper bounds, also along varying
bounded \(s\) by subsequence extraction and continuity of the minimum
of the bounded-slope affine functions in (1).

## 3. A volume adjustment before knowing the small shape

We claim uniform constants \(C,\eta>0\) for small \(v>0\) such that
\[
 I_{v(1+k)}(a+d)\le I_v(a)+C(|d|+v^\alpha |k|),
                         \qquad |d|+|k|<\eta .                  \tag{4}
\]
As usual prove uniformity by extracting from every sequence as in
(3) and obtaining constants and a common neighborhood along that
subsequence. To handle adjacent bulk volumes the argument also works
if \(a_j\) merely tends to a point in \(K\). Thus the bounds hold
in a sufficiently small neighborhood of \(K\) for all sufficiently
small \(v\), by the same sequential contradiction. In higher
dimensions this only uses smoothness at the limiting volumes.

First the local energy in any ball of radius \(Lr\), \(L\) fixed,
is at most \(C_L r^{n-1}\): fill a slightly larger ball with \(B\)
at a good radius, costing \(O_L(r^{n-1})\) on the cut. The resulting
bulk volume changes by \(O_L(v)\), and the small volume can drop
even to zero. Apply (3), including \(I_0=tJ\). Next there is a ball
of radius \(r\) carrying \(m\)-volume at least \(c v\) of \(E\).
Use a bounded-overlap cover by such balls from a maximal separated
set. Unless some ball already has at least half its ordinary volume
in \(E\), relative isoperimetry gives for \(w_i=m(E\cap B_i)\)
\[
        \frac{v}{(\max w_i)^{1/n}}\le\sum w_i^\alpha
                   \le C P(E)\le C r^{n-1}.
\]
Blow up a ball so obtained by \(1/r\). Along a subsequence its
centers converge to \(z\), and local BV compactness gives a limiting
small label \(F\) with finite positive Euclidean volume in all of
\(\mathbb R^n\).

Choose a compactly supported smooth field \(Y\) in the dilated
coordinates with \(\int_F\operatorname{div}Y\ne0\). Use its flow in
those coordinates, so the original scale of the velocity is \(r\).
For the second field use a fixed smooth \(X\) away from \(z\)
with \(V_U(X)\ne0\). The map from their flow parameters
\((u,w)\), macro first, to changes in \(m(A)\) and \(m(E)/v\)
has uniformly bounded first and second derivatives. Its differential
at zero has form
\[
 \begin{pmatrix}
  V_U(X)+o(1)&O(v)\\
  O(1)& h(z)\int_F\operatorname{div}Y+o(1)
 \end{pmatrix}.
\]
Indeed the two supports are disjoint, the densities and Jacobians in
scaled charts have uniform smooth bounds, and the small label has
volume \(v\) even on the support of the macro field. The first-row
response to \(w\) stays \(O(v)\) throughout a fixed parameter
neighborhood. The uniform inverse function estimate therefore gives
\[
         |w|\le C(|d|+|k|),\qquad |u|\le C(|d|+v|k|)
\]
for the requested changes, the second bound using the first row.
The two area costs are \(O(|u|)\) and \(O(r^{n-1}|w|)\) by the
local energy bound. This proves (4).

Applying the estimates in both directions, subdividing within a
factor of two of the starting small volume if necessary, gives
\[
 |I_{v'}(a')-I_v(a)|
          \le C\bigl(|a'-a|+|v'-v|/r\bigr),
         \qquad v/2\le v'\le2v,\quad |a'-a|\text{ small}.        \tag{5}
\]
By the two independent fields, the first variation of every minimizer
is
\[
         \delta\mu(X)=p_A V_A(X)+p_E V_E(X),\qquad
                   |p_A|+r|p_E|\le C .                         \tag{6}
\]
Indeed the variation vanishes on the kernel of the two volume
derivatives by correcting a flow to preserve both volumes; bounds
follow from (5) and both signs of the flow. Neither (4) nor (6)
requires connectedness or advance knowledge of the number of
concentration sites.

Here is the small-scale density estimate. For each label \(D\)
and \(y\in S_D\),
\[
              |D\cap B_s(y)|_g\ge c s^n,\qquad 0<s\le\delta r.  \tag{7}
\]
To see this, relabel \(D\) in the ball by one of the other two
labels so as to save at least \(c_t P(D;B_s)\) inside. For \(E\)
choose the neighbor with larger contact, saving at least
\((1-t/2)P(E;B_s)\). For \(A\) choose \(B\) if \(AB\) occupies
at least a quarter of its perimeter, saving at least
\(tP(A;B_s)/4\); otherwise choose \(E\), saving at least half.
The other label is symmetric. With \(W=|D\cap B_s(y)|_g\),
the cut costs at most \(C W'\) and the volume penalty is at most
\(CW/r\) by (5), applicable by choosing \(\delta\) small.
Isoperimetry on the cut set gives \(cW^\alpha\le C W'+CW/r\);
absorb the last term using \(W^{1/n}\le C\delta r\), and integrate
where \(W>0\). This proves (7).

## 4. Classifying the possible concentration sites

By (7) and the total small volume, \(S_{E_j}\) is covered by a
bounded number of balls of radius \(\delta r_j\) with centers on
that support: take a maximal separated set and count disjoint
half-balls. Extract a subsequence of fixed cardinality on which
every pairwise distance divided by \(r_j\) has a limit in
\([0,\infty]\). Group centers at bounded rescaled distance.
There are finitely many groups \(i\), each supported within
\(C r_j\) of its representative \(x_{ij}\to x_i\), with mutually
diverging distances on this scale. The macroscopic points \(x_i\)
need not be distinct. Blow up each by \(1/r_j\). By local compactness
the small label in its limit has bounded support and Euclidean
volume \(\theta_i/h(x_i)\), where
\[
                         \theta_i>0,\qquad \sum_i\theta_i=1.
\]
This follows by taking a fixed ball in scaled coordinates enclosing
the group with room to spare, using (7) and the convergence of the
volume densities.

Every limiting partition minimizes against compactly supported changes
preserving the Euclidean volume of its small label. Indeed, compare
inside a good sphere in the scaled coordinates as in §2. The mismatch
cost is \(o(1)\) there. In original units the change in bulk volume
is \(O(v)\) and the change in small volume is \(o(v)\) because
the scaled density tends to the constant \(h(x_i)\). Hence by (5)
the cost in scaled energy is \(o(1)\). Lower semicontinuity and
cancellation on the unchanged collar prove minimality. The same
argument inserting the limit itself gives local weak convergence of
energy measures, and separately of all three perimeter measures by
their positive coefficients and lower semicontinuity. In particular
pair-interface measures converge by taking linear combinations.

Suppose first that **both** bulk labels have infinite volume in a
given limit. We show \(x_i\in\partial U\) and that the limit is the
standard weighted lens. Write \(W(s)=|A_j\cap B_s(x_{ij})|_g\).
Relabel that piece by \(B_j\); only \(AB\) area is saved inside,
with coefficient \(t\), since the two tensions at \(E\) agree.
By (5) for unchanged small volume, (3), and isoperimetry on the
cut region,
\[
                  c W^\alpha\le C W'+C W+C r_j^{n-1}.           \tag{8}
\]
This holds up to a sufficiently small fixed radius. The same holds
for \(B_j\). Since the two limiting bulk volumes are infinite,
choose \(R\) fixed so large that \(W(Rr_j)\ge L r_j^n\) for both,
with \(L\) large enough to absorb the last term at all larger
radii by monotonicity of \(W\). Absorb \(CW\) by decreasing the
fixed radius. Integrating gives \(W(s)\ge c' s^n\) for
\(2Rr_j\le s\le s_0\) for both labels. Hence \(x_i\in\partial U\),
and both labels of the blown-up limit occupy a positive fraction
of every sufficiently large centered ball.

This limit satisfies [BN, Definition 2.5] with weights \(1,1,t\)
ordered with the small label first: compactly supported changes
preserving its volume automatically preserve both infinite volumes.
The strict triangle inequalities hold. For \(n\le7\) apply
[BN, Theorem 2.9] directly, scaling the finite volume.
Its standard lens is \(L_t\) up to similarity: the two caps have
equal radii, and on the unit-radius model the horizontal conormal
components at the rim have magnitude \(t/2\) each, balancing the
plane tension \(t\).

For \(n\ge8\) we supply the planar growth condition in that theorem.
In geodesic balls around \(x_{ij}\) put \(f_j(s)=\mu_j(B_s)\).
The radial first variation gives at almost every small radius
\[
      (n-1)f_j(s)\le s f_j'(s)+Cs f_j(s)+Cs r_j^{n-2}.          \tag{9}
\]
Indeed use \(X=\phi(d)d\nabla d\) with \(d\) the distance to the
center and \(\phi\) a decreasing cutoff to the ball. The tangential
divergence is
\(\phi(n-1+O(d^2))+\phi'd|\nabla_T d|^2\).
The derivative term is bounded in absolute integral by
\(s f_j'(s)\) in the cutoff limit at a.e. \(s\). By (6), the
boundary fluxes of \(hX\) are charged at most \(Cs f_j(s)\) for
\(A_j\) and \(Cs P(E_j)/r_j\) for \(E_j\), yielding (9). The
singular part of \(df_j\) is nonnegative. Integrating the resulting
inequality for \(e^{Cs}s^{1-n} f_j(s)\) from \(R r_j\) to fixed
\(\rho\) costs at most \(C R^{2-n}\) since \(n>2\). Pass to the
limit at good radii and then let \(\rho\downarrow0\).
By (3) and smoothness of \(\partial U\) at \(x_i\), the scaled
limit energy in \(B_R\) divided by \(R^{n-1}\) is at most
\(t\omega_{n-1}+C R^{2-n}\). For the reverse bound at infinity
use [BN, Corollary 4.6]: the finite label has bounded support
and (8) keeps both infinite labels nonempty on blow-down.
The resulting two-phase minimizing cone has energy in its unit ball
at least \(t\omega_{n-1}\), by ordinary monotonicity from a reduced
boundary point and letting the radius tend to infinity. Thus growth
is planar and [BN, Theorem 2.9] applies also here.

The other possibility at a site is **one** infinite bulk label.
The second bulk label has finite, possibly zero, Euclidean volume.
For the moment no regularity or classification of this case is
needed.

## 5. Erasure, selection, and exclusion of splitting

Erase all the small groups inside disjoint balls of radii \(R_i r_j\),
taking the \(R_i\) large and fixed during the limit in \(j\).
At a two-infinite site replace the limit lens by the complete
separating plane with its two labels. Its trace agrees with the
limit on any sufficiently large sphere, and the saved energy in
rescaled units is exactly
\[
                 d_i=\sigma_t q(x_i)\theta_i^\alpha.
\]
At a one-infinite site fill the ball by the infinite label. On a
sequence of arbitrarily large good radii the limiting trace cost
tends to zero by coarea of the union of the finite labels, which has
finite volume. The energy removed tends to the total Euclidean
energy \(d_i\) of this limit, possibly infinite at this stage,
satisfying
\[
                 d_i\ge b_n q(x_i)\theta_i^\alpha
\]
by ordinary isoperimetry on the small label. Equality forces that
label to be a ball and the other finite label to be empty: the
remaining \(AB\) measure must vanish, and the exterior of a ball
is connected for \(n\ge2\).

These replacements are made on the actual partitions by inserting
the indicated plane partition or constant label in normal coordinates.
Use good radii with convergence of traces by coarea after extraction
and no charged limiting sphere. Thus for every \(\epsilon>0\) the
savings divided by \(v^\alpha\) have liminf at least
\(\sum_i d_i-\epsilon\), with any arbitrarily large finite truncation
if needed. All of \(E_j\) is erased by the covering, and the new
\(A\)-volume differs from \(a_j\) by \(O_{\{R_i\}}(v)\). Correct
that difference by a fixed volume field supported away from all
the \(x_i\), at cost \(O_{\{R_i\}}(v)=o(v^\alpha)\). Such a field
exists because \(\partial U\) is a nonempty smooth hypersurface
of positive dimension. The corrected two-phase regions \(G_j\)
have \(m(G_j)=a_j\), \(G_j\to U\), and
\[
       \liminf_j\frac{I_{v_j}(a_j)-tP(G_j)}{v_j^\alpha}
                                      \ge\sum_i d_i-\epsilon .   \tag{10}
\]
Since \(P(G_j)\ge J(a_j)\), (3) precludes infinite \(d_i\).
In particular \(P(G_j)-J(a_j)\to0\). All radius choices here may
depend on \(\epsilon\); no uniform estimate in \(R_i\) for volume
correction is asserted.

A point from a two-infinite site belongs to \(\partial U\) by (8).
Consequently
\[
                     \sum_i d_i\ge c(U)\sum_i\theta_i^\alpha
                                      \ge c(U).                  \tag{11}
\]
To compare with the **same** bulk geometry despite possible switches
of single minimizer at \(a_j\), minimize
\[
               P(D)+\kappa m(D\triangle G_j),\qquad m(D)=a_j .
\]
A minimizer \(D_j\) exists by the direct method. It satisfies
\(P(D_j)\le P(G_j)\), belongs to \(\mathcal R_\kappa(a_j)\)
by the triangle inequality, and
\[
             \kappa m(D_j\triangle G_j)
                        \le P(G_j)-J(a_j)\longrightarrow0 .
\]
Thus §2 gives \(c(D_j)\to c(U)\). Substitution into (10)–(11)
proves the lower bound in (2), letting \(\epsilon\to0\). Moreover
the upper bound in (2) applied using these same \(D_j\) gives
\(\sum_i d_i\le c(U)+\epsilon\). Hence equality holds throughout
(11). Strict concavity of the power and \(c(U)>0\) force **one**
site, with \(\theta=1\). The diameter bound follows uniformly:
an unbounded sequence of scaled diameters would require at least
two groups after extraction. In the one-infinite case we have the
equality ball described above. If its macroscopic point were on
\(\partial U\), the lens there would be strictly cheaper. This
proves the alternatives and location costs.

For (1), take \(a_j=a_0+s_j v_j^\alpha\), \(s_j\to s\).
The erased \(G_j\) converge strictly in BV to \(U\). Move them
back to \(a_0\) by the flow of a fixed field with \(V_U(X)\ne0\).
Its ratio of perimeter to volume derivatives tends to \(H(U)\);
this follows from strict BV convergence for the tangential
divergence integral. Explicitly the vector derivative measures
converge weakly together with their total variations, so normal
directions converge in the sense of continuous integrands: approximate
the limiting unit normal in \(L^2\) of the limiting perimeter
measure by continuous fields, and expand the squared distance to
such a field using weak convergence. The same argument works
locally for compactly supported integrands. The flow has uniformly
bounded second derivatives of volume and perimeter by smoothness
and the perimeter bounds. Hence
\[
                J(a_0)\le P(G_j)-H(U)s_j v_j^\alpha+o(v_j^\alpha).
\]
With (10)–(11) and the upper bound in §2 this proves (1) and
attainment by every limiting \(U\). The subsequence arguments
establish the indicated uniformities.

## 6. Actual contact, separation, and pressures

The support of the small label has bounded rescaled diameter.
By (7), points of that support cannot persist away from the
limiting closed support; the converse follows from \(L^1\)
convergence. This gives the asserted Hausdorff convergence.
In the lens case local convergence of the pair-interface measures
on the two caps gives positive contact with both labels.

For a ball limit suppose the host is \(A\). The label \(B\) is
absent eventually on any fixed rescaled ball by (7). Also it
cannot approach \(x_j\) at any scale tending to zero if \(x\)
lies in the interior of the limiting \(A\)-region. Indeed there
is no \(BE\) contact anywhere for large \(j\) since \(E\) is
confined to a fixed rescaled ball. Thus (8) for \(B\) holds
**without** the last term. Starting from any point of \(S_B\)
and integrating gives positive uniform \(B\)-density up to a
fixed small radius, precluding approach to an interior point
of \(U\).

We justify that the host in this argument really is the bulk
label present at \(x\). Suppose instead \(x\) is interior to
the limiting \(B\)-region. On a sufficiently large fixed rescaled
ball the amount of \(A\) is arbitrarily large in rescaled units,
since the host fills the exterior of the limit ball. Apply (8)
to \(A\) starting there, absorbing the last term as before.
This forces positive \(A\)-volume at every small fixed radius,
a contradiction. As \(x\notin\partial U\), the claimed separation
follows. The other host is symmetric.

In (6) test first with a field near a boundary point of \(U\)
away from \(x\). The entire small support is absent there and
strict convergence gives \(p_A\to tH(U)\). For the small multiplier
use a field in dilated coordinates compactly supported near a regular
spherical patch of the limiting lens or ball, with nonzero flux
from the small label. Divide the first variation equation by
\(r_j^{n-1}\), using original velocities of order \(r_j\).
The \(A\)-term vanishes. Local strict perimeter convergence and
the normal argument of §5 give ordinary Euclidean first variation
on the left. On the right only the limit of \(r_jp_E\) times
\(h(x)\) times the small-label flux remains, after extraction.
For sphere radius \(\rho\) in the limit we obtain
\[
                 \lim r_j p_E=\frac{n-1}{\rho\, h(x)}
                                     =\alpha c(U),
\]
using \(\rho^n |L_t|=1/h(x)\) or
\(\rho^n\omega_n=1/h(x)\), respectively. This completes Theorem A.

## 7. A sharp detachment example, including its leading tie

We first record a refined **upper** bound for any fixed smooth
single minimizer \(U\) of volume \(a\) and \(x\in\partial U\):
\[
        I_v(a)\le tJ(a)+\sigma_t q(x)v^\alpha
                        +\tfrac12 tH(U)v+O(v^{1+1/n}).          \tag{12}
\]
Work in geodesic normal coordinates at \(x\), writing the surface
as \(z=f(y)\) with \(f(0)=0,\ Df(0)=0\). Insert the scaled
symmetric lens by the shear \((y,z)\mapsto(y,z+f(y))\).
The metric differs from Euclidean by \(O(r^2)\) on this scale.
The shear preserves coordinate volume; in the weighted volume of
the lens the linear density term integrates to zero before the
\(O(r^2)\) height shift by symmetry. Thus the scale factor in §2
has relative error \(O(r^2)\), and the removed \(A\)-volume is
\(v/2+O(vr)\). For the Euclidean area factor under this shear,
a cap with unit normal \((\nu',\nu_n)\) contributes
\[
        |(\nu'-\nu_n Df,\nu_n)|
                         =1-\nu_n\,\nu'\cdot Df+O(r^2).
\]
The linear terms cancel on reflected caps, while the disk area
factor differs from one by \(O(r^2)\). The excess error is therefore
\(O(r^{n+1})\). Correcting volume away from the insertion gives
(12), including its sign.

Take now the unit round sphere \(S^n\), with ordinary volume profile
\(S(w)\), strictly increasing before half volume. Fix a ball of
ordinary volume \(u\) below half, and let \(h=1+b\) for a smooth
nonnegative bump supported strictly inside it, with
\[
    a=u+\int b\,dV_g<|S^n|/2,\qquad
    H_*=\max h>1
\]
and \(h=H_*\) on some open ball. Any required finite height can
be achieved by shrinking the support. Ordinary spherical
isoperimetry including equality gives \(J(a)=S(u)\):
any region of weighted volume \(a\) has ordinary volume in
\([u,a]\), and the minimizing regions are exactly ordinary balls
of volume \(u\) capturing the entire bump integral. In particular
\(h=1\) on every such boundary and \(H(U)=S'(u)>0\).
Thus the smoothness requirement is met in all dimensions.

If
\[
                        b_n H_*^{-\alpha}<\sigma_t,             \tag{13}
\]
all minimizers for sufficiently small \(v\) have \(E\) separated
from \(B\). In fact the only limit is the ball type, at a maximum
of \(h\) which lies inside \(U\); apply Theorem A by contradiction.
Consequently
\[
                  \boxed{ I_v(a)=tS(u+v)+S(v/H_*) }.             \tag{14}
\]
Indeed the energy in this case is \(tP(A\cup E)+P(E)\).
The ordinary volume of \(A\cup E\) lies in \([u+v,a+v]\)
and that of \(E\) lies in \([v/H_*,v]\), giving the lower bound.
The upper bound is attained by expanding the chosen enclosing ball
to ordinary volume \(u+v\) and placing a ball of ordinary volume
\(v/H_*\) on the plateau. Equality characterizes all minimizers:
the outer ball must capture the whole bump, and the inner ball
must be on the plateau, with the indicated volumes. The interiors
of these two nested balls determine \(A\) by subtraction.

For \(b_n H_*^{-\alpha}>\sigma_t\) only the lens limit is possible.
Even at **equality** only the lens limit is possible here. Otherwise,
along a ball-limit sequence the separated lower bound in (14)
applies. Since
\(S(w)=b_n w^\alpha+O(w^{1+1/n})\) at zero by the round ball
formulas, this lower bound has coefficient \(tS'(u)\) at order
\(v\). Formula (12) gives the smaller coefficient \(tS'(u)/2\),
a contradiction. This last assertion is about selection, not an
exact finite-size description of the lens case.

## Inputs and scope

* [BN] L. Bronsard and M. Novack, [An Infinite Double Bubble
  Theorem](https://arxiv.org/pdf/2401.08063), Definitions 2.5–2.7,
  Theorem 2.9, Remark 2.10 and Corollary 4.6 (preprint numbering).
  The infinite weighted lens classification is an input.
* [DGS] G. De Philippis, C. Gasparetto and F. Schulze,
  [A short proof of Allard's and Brakke's regularity theorems](https://arxiv.org/pdf/2306.02490),
  Theorem 2.1, for bounded generalized mean curvature.
* For the classical spherical inequality with rigidity, see also
  V. Bögelein, F. Duzaar and N. Fusco,
  [A quantitative isoperimetric inequality on the sphere](https://www.iris.unina.it/handle/11588/633341).
* The regime in S. Nardulli and A. Pratelli,
  [arXiv:2504.20587v2](https://arxiv.org/pdf/2504.20587v2),
  Theorems A and B, concerns **small total volume**. Here both
  bulk volumes stay positive. A motivating special case is the
  [cubic-torus cylinder-lens topology argument](https://github.com/blakestone-x/math/blob/756da5afecf1c2f974fb1c87fbd3e5d8df6a2d4f/Square-Partitions/cubic-three-torus-middle-cylinder-lens-topology-3395/theorem.md);
  no torus classification is used here.

A literature screen on December 17, 2026 included one-small-volume
double bubbles, weighted and Riemannian isoperimetric clusters,
droplet nucleation, infinite lens clusters and small-total-volume
results. No historical priority is asserted. This is an asymptotic
profile and concentration theorem, not a general finite-volume
topology or uniqueness theorem, except for the explicitly proved
detached example. No external peer review or formal verification
is claimed.
