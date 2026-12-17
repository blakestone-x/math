# Thin products for every finite metric on a surface

## Abstract

We prove a quadratic supporting inequality and exact thin-product
isoperimetry for any finite metric of constant tensions on a
compact surface, also allowing a common positive spatial factor
in all tensions. There is no requirement on the combinatorics
of shortest wetting routes, and no pressure sign hypothesis. We
also prove Lipschitz dependence of the pressure vector of a
minimizing partition on the partition in measure. The proof does
not assert regularity of a multiphase sheet at a wetting contact.
Instead we modify the volume-transfer fields to be infinitesimally
conformal **on the entire interface support** of a reference
partition. A two-sided local replacement estimate then controls
the first variation of every nearby member of a penalized family.
A linear continuation of the quadratic penalty supplies uniform
comparison estimates for changes of finite size, regardless of
how small a member's weight is.

## 1. Setting and statements

Let \(B\) be a connected compact smooth Riemannian surface,
possibly nonorientable and possibly with smooth boundary. Use
\(dm=\rho\,dV_B\) with \(\rho>0\) smooth. Fix \(r\ge2\) labels,
**any** constant metric \(\delta_{ab}\) on them, and tensions
\[
                      \sigma_{ab}(z)=\kappa(z)\delta_{ab},
\]
where \(\kappa>0\) is \(C^2\).
All smoothness and positivity assumptions hold up to the wall.
Write \(\sigma_0,\sigma_1\) for the minimum and maximum
off-diagonal tensions over the surface. Use finite-perimeter
partitions up to null sets with interior reduced interfaces
counted once and no wall charge. Put
\[
 \begin{gathered}
 \mu_{\mathcal E}=\sum_{a<b}\rho\sigma_{ab}
                         \mathcal H^1\!\llcorner\Sigma_{ab},
 \qquad P(\mathcal E)=\mu_{\mathcal E}(B),\qquad
 v(\mathcal E)=(m(E_a))_a,\qquad I(x)=\min_{v=x}P,\\
 d(\mathcal E,\mathcal F)=m\{\mathcal E\ne\mathcal F\}.
 \end{gathered}
\]
Fix a compact subset \(K\) of the positive simplex
\(\{x_a>0,\ \sum_a x_a=m(B)\}\).

**Theorem 1.** For each \(x\in K\) and reference partition
\(\mathcal W\), there is a bounded zero-sum vector \(p\)
such that
\[
    P(\mathcal F)\ge I(x)+p\cdot(v(\mathcal F)-x)
                                   -C d(\mathcal F,\mathcal W)^2
                      \qquad\text{for every }\mathcal F .         \tag{1}
\]
The constants, including the slope bound, depend only on
the fixed base data and \(K\).

In particular all product conclusions of [W, §1] hold for
these tensions without its direct-contact test. Explicitly,
take a connected compact smooth Riemannian manifold \(Y\)
of positive dimension, possibly with smooth boundary, with
probability \(d\lambda=\tau\,dV_Y\) of positive \(C^2\)
density and relative weighted Cheeger constant \(h\).
Use \(dm\otimes d\lambda\) with smooth metric
\(G=g_B\oplus H_{b,s}\), \(0<H_{b,s}\le L^2 g_Y\)
vertically. Let \(N=(N_B,N_Y)\) be the unit conormal for the
reference product metric and \(d\mu=\rho\tau\sigma_{ab}
\,dA_{\rm ref}\) on each relative interface. For \(h/L\)
sufficiently large depending only on the fixed base data
and \(K\), at volumes \(x\in K\) one has
\[
 \begin{split}
 P_G&=\int\sqrt{|N_B|^2+|N_Y|_{H^{-1}}^2}\,d\mu\\
 &\ge I(x)+c\left[\int_Y(\sqrt{1+g^2}-1)\,d\lambda+\nu^\perp(Y)\right],
 \qquad c>0,\\
 &\hspace{12mm}\pi_{Y\#}(|N_Y|_{H^{-1}}\mu)=g\lambda+\nu^\perp,\qquad
                                             \nu^\perp\perp\lambda .
 \end{split}
\]
Exactly the products of base minimizers with \(Y\) minimize.
For \(g_B+\epsilon^2 f^2g_Y\), \(f>0\) smooth, with ordinary
volume and tension-weighted area, take \(\rho=f^{\dim Y}\)
after division of both costs and volumes by
\(\epsilon^{\dim Y}|Y|\), for all sufficiently small
\(\epsilon>0\).

**Theorem 2.** At a minimizing base partition \(\mathcal E\)
of positive volumes write \(\Pi_{\mathcal E}\) for its unique
zero-sum vector of pressures, with
\(\delta P=\Pi_{\mathcal E}\cdot\delta v\) on smooth interior
flows. For any two such minimizers with volume vectors in \(K\),
not necessarily the same, one has
\[
 \begin{split}
 |\Pi_{\mathcal F}-\Pi_{\mathcal E}|&\le C d(\mathcal E,\mathcal F),\\
 |P(\mathcal F)-P(\mathcal E)-
       \Pi_{\mathcal E}\cdot(v(\mathcal F)-v(\mathcal E))|
      &\le C d(\mathcal E,\mathcal F)|v(\mathcal F)-v(\mathcal E)|.
 \end{split}                                                       \tag{2}
\]
This is a bound on the minimizing partitions, not uniqueness of
pressure at a given volume when minimizers differ.

An example illustrating the extra metric scope is the
shortest-path metric on the complete bipartite graph \(K_{2,m}\)
with unit edges and \(m\ge3\). The interval between the two
vertices on the first side has \(m\) mutually alternative
midpoints and no other interior levels. Its shortest-route
order cannot be an ideal lattice: any three of the midpoints
with the two endpoints give the nondistributive diamond, whereas
ideals use intersection and union. The result does not require
testing which contacts actually occur.

## 2. Reference fields and uniform volume correction

We recall the elementary base facts used from [W, §2.1].
The metric triangle inequality gives local lower semicontinuity:
for each label \(a\), weight the vector measures
\(\sum_b\delta_{ab}D\mathbf1_{E_b}\) by \(\rho\kappa\).
Their variations are bounded by \(\mu_{\mathcal E}\), with
equality on interfaces incident to \(a\). A local weak limit
dominates the limiting variation for each choice of \(a\),
hence the weighted interface measure upon splitting into
pairwise pieces. BV compactness and the bounded-perimeter
coordinate-sweep trials give existence and a uniform upper
bound on \(I\) throughout the closed simplex.

At every partition with positive volumes the derivatives
\[
       B_{\mathcal E}(X)_a=\int_{E_a}\operatorname{div}(\rho X)\,dV_B
\]
for smooth compactly supported interior fields \(X\) span the
zero-sum space \(\mathcal T\). An annihilator gives a linear
combination of the indicators with zero distributional gradient,
hence constant, so its coefficients are all equal. One may
take spanning fields each supported inside a single interior
isothermal coordinate disk, by a partition of unity and the
local isothermal coordinate theorem [C]. Equivalently, choose a
spanning tree of the positive-area contact graph, connected
since otherwise a nontrivial union has zero interior perimeter.
At a two-phase reduced boundary point of each tree edge, smooth
bump fields in small interior disks oriented along the limiting
normal give, after normalization, columns approaching the oriented
incidence vectors by blowup. Either choice gives invertibility;
an exact pairwise transfer by each field is not required.

A common diffeomorphism of times \(O(|a|)\) corrects a small
mean-volume error \(a\in\mathcal T\) exactly when the mean
indicators are close in \(L^1\) to such a partition. This follows
by the inverse function theorem for the spanning fields:
the volume derivatives use the mean indicators, second
derivatives in the times are uniformly bounded by the smooth
Jacobians, and the derivative matrix stays invertible. Each
perimeter and each raw disagreement increase by at most a
factor \(1+C|a|\), using the two Jacobian bounds and smooth
positive densities. These estimates are uniform near compact
families by finitely many choices of fields. Applied to the
compact closure of the bounded-cost minimizers on a compact
positive neighborhood of \(K\), this gives continuity of \(I\)
there and, using boundedness elsewhere,
\[
            I(v)\ge I(x)-C|v-x|,\qquad x\in K .                  \tag{3}
\]
At a minimizer, correcting the \(O(t^2)\) volume error of any
zero-volume-derivative field gives zero first perimeter
derivative by both signs of time. Thus \(\Pi_{\mathcal E}\)
exists and is unique with the stated normalization; compactness
and the spanning fields give a uniform bound on \(K\).

## 3. A finite-change comparison independent of member weights

We will prove, for \(k\le r\) base partitions with positive
weights \(\lambda_i\) summing to one and largest weight
\(\lambda_1\), the inequality
\[
 \begin{gathered}
 I(x)\le\sum_i\lambda_i P_i+A_0D,\qquad
 x=\sum_i\lambda_i v_i\in K,\qquad (P_i,v_i)=(P,v)(\mathcal E_i),\\
 d_i=d(\mathcal E_i,\mathcal E_1),\quad
                D=\sum_i\lambda_i d_i^2,\quad \bar d=\sum_i\lambda_i d_i
 \end{gathered}                                                     \tag{4}
\]
for a uniform \(A_0\). The proof uses the following continuation
of the quadratic penalty:
\[
 B_{A,M}(s)=
 \begin{cases}
 A s^2 & 0\le s\le M/A,\\
 2M s-M^2/A & s\ge M/A .
 \end{cases}
\]
It is nondecreasing, \(2M\)-Lipschitz,
\(Ms-M^2/(4A)\le B_{A,M}(s)\le As^2\), and
\(B_{A,M}(ts)\le t^2B_{A,M}(s)\) for \(t\ge1\), since its
ratio to \(s^2\) is nonincreasing.

If (4) fails, take \(A\to\infty\) with violations and minimize
at the fixed weights and mean the modified objective
\[
                  \mathcal J=\sum_i\lambda_i(P_i+B_{A,M}(d_i))
                              < I(x).
\]
Here \(M\) will be a sufficiently large **fixed** number,
chosen below. Strict violation survives the modification.
Existence follows by compactness, continuity in measure of
the penalty and lower semicontinuity. Since
\(|v_i-x|\le C(d_i+\bar d)\), (3) gives
\[
 \sum_i\lambda_i B_{A,M}(d_i)\le C_0\bar d,\qquad
 \bar d\le\frac{M^2}{4A(M-C_0)}\quad(M>C_0),\qquad
 P_1\le I(x)+C_1\bar d .                                        \tag{5}
\]
The last bound uses \(\lambda_1\ge1/r\) and the lower bounds
for the other members. In particular the anchor tends after
extraction to a base minimizer at a limiting \(x_*\in K\);
the mean indicators have the same limit. This follows for
every fixed \(M>C_0\).

For any replacements with raw displacements \(e_i\) and small
weighted sum,
\[
                    \mathcal J'\ge
                       \mathcal J-C_2\sum_i\lambda_i e_i .       \tag{6}
\]
In fact when \(\mathcal J'<\mathcal J\), the new objective is
bounded, and the common correction in §2 of the new mean error
costs at most this asserted error term, using the multiplicative
growth bound for \(B_{A,M}\). Importantly, \(C_2\) and the
admissible smallness threshold can be fixed **independently
of \(M\)** for all sufficiently late stages at each fixed
\(M>C_0\): use the finite neighborhoods of the compact family
of minimizing partitions with volumes in \(K\), and the
uniform upper bound on the objective. The index from which
the estimates apply may depend on \(M\).

Replace a nonanchor by the anchor. The weighted displacement
is at most \(\bar d\), so (6) yields
\(P_i+B_{A,M}(d_i)\le P_1+C_2d_i\). With (3),(5),
\[
                    B_{A,M}(d_i)\le C_3(d_i+\bar d)
\]
where \(C_3\) is still independent of \(M\). Now fix
\(M>\max(C_0,C_3)+1\). The linear lower bound on \(B_{A,M}\)
gives
\[
 \max_i d_i\le C_M/A,\quad
 \max_i|P_i-I(x)|\le C_M/A,\quad
       \sum_i\lambda_i B_{A,M}(d_i)\ge c_M A D                  \tag{7}
\]
for some \(c_M>0\). Indeed on \(0\le As\le C_M\) the ratio
to \(As^2\) has a positive lower bound, by continuity at zero
with value one. We do not need all arguments to lie strictly
on the quadratic branch.

Every member now satisfies the unconstrained comparison
\[
          P(\mathcal F)\ge P_i-C_4 d(\mathcal F,\mathcal E_i)
                     \qquad\text{for every }\mathcal F          \tag{8}
\]
with \(C_4\) independent of \(A\) and of the weights. For
a small displacement of one member use (6) and the
\(2M\)-Lipschitz bound on the penalty. Changing the anchor
affects every distance but its weight is at least \(1/r\);
for any other member the penalty change carries just its
weight. For larger displacements use boundedness of \(P_i\)
in (7) and nonnegativity. Ordinary base minimizers with volumes
in \(K\) also satisfy (8) uniformly by (3).

## 4. Scalar perimeter discrepancy and support tubes

Write \(\mu_i=\mu_{\mathcal E_i}\). The following estimates
hold for any two partitions with bounded costs satisfying
(8) with a common constant.

First, for any Lipschitz function \(\phi\) compactly supported
in an interior coordinate disk,
\[
          \left|\int\phi\,d(\mu_i-\mu_1)\right|
                          \le C\|\phi\|_{\rm Lip} d_i ,           \tag{9}
\]
using a norm including the supremum. For smooth nonnegative
tests and almost every positive level \(t\), put
\(U=\{\phi>t\}\) and \(D_i=\{\mathcal E_i\ne\mathcal E_1\}\).
Replace one partition by the other inside \(U\), in each
direction separately. The seam is charged only where the
traces disagree: the old measures do not charge almost every
level, and the two traces of each old partition there coincide
with its approximate values almost everywhere by coarea. Thus
by (8),
\[
 |\mu_i(U)-\mu_1(U)|
 \le C m(D_i\cap U)+
                \sigma_1\int_{\partial U\cap D_i}\rho\,d\mathcal H^1 .
\]
Integration in \(t\) gives (9) by coarea. Signed smooth tests
follow by using positive levels of both signs, and compactly
supported Lipschitz tests by smooth approximation with bounded
Lipschitz norms. No label-pairwise estimate is asserted.

Second, write \(S=\operatorname{spt}\mu_1\) in the interior.
On any compact subdisk its Euclidean coordinate tube satisfies
\[
      |\{z:\operatorname{dist}(z,S\cap\overline{D'})<s\}|
                             \le C s\qquad(0<s<s_0),             \tag{10}
\]
where \(\overline{D'}\) is compactly inside the chart. We prove
the area estimate to include potentially singular supports.
For \(p\in S\cap\overline{D'}\), any label \(a\) and small
coordinate balls \(B_t(p)\), let \(w(t)\) be the Euclidean
area in the ball not in label \(a\). Replacing the entire
ball by \(a\) yields at good radii
\(\mu_1(B_t)\le C(w'(t)+w(t))\) by (8) and the seam estimate.
Applying planar isoperimetry to the non-\(a\) part cut out by
the ball gives
\[
     w(t)^{1/2}\le C(\mu_1(B_t)+w'(t))\le C'(w'(t)+w(t)).
\]
Here fixed chart bounds compare the metric and weights to
Euclidean ones. Since \(w(t)\le\pi t^2\), absorb its linear
term on small balls. At a support point \(w(t)>0\) for every
\(t>0\) in the chart, since a pure open ball has zero perimeter
inside it. Integration gives \(w(t)\ge c t^2\) for every
label. Choose a most frequent label in the ball; its area
is at least \(\pi t^2/r\). Relative isoperimetry in the ball
thus gives \(\mu_1(B_t)\ge c't\). A maximal \(s\)-separated
set in \(S\cap\overline{D'}\) has at most \(C/s\) points by
disjoint \(s/3\)-balls and the total cost bound. Its \(2s\)-balls
cover the tube, proving (10).

## 5. On-support conformal fields

We give an explicit analytic lemma. In a bounded planar disk
\(D'\) let \(F_0\) be a smooth compactly supported complex-valued
function. For a compact set \(S_0\subset\overline{D'}\)
satisfying the tube bound (10), and any \(\eta>0\), there is
\(F\in C^2_c(D')\) such that
\[
      \|F-F_0\|_\infty<\eta,\qquad
      \bar\partial F=0\text{ on }S_0,\qquad
      \|F\|_{C^2}\le C_\eta .                                    \tag{11}
\]
Extend by zero off \(D'\). The constant may depend on \(D',F_0\)
and the tube constants, but **not otherwise on \(S_0\)**.
Here \(\bar\partial=(\partial_x+i\partial_y)/2\).

Choose concentric disks \(D_j\) increasing to a disk compactly
inside \(D'\), with \(D_0\) containing the support of \(F_0\)
and successive radial gaps \(b_j=b_0 2^{-j}\) for \(j\ge0\).
Take smooth cutoffs \(\psi_j\) supported in \(D_{j+1}\),
equal to one on \(D_j\) and its inner third-gap enlargement,
with derivatives of order \(k\le3\) bounded by \(C b_j^{-k}\).
Put \(s_j=s_0'2^{-8j}\) with \(s_0'>0\) sufficiently small.
By convolution of a tube indicator take smooth \(0\le\chi_j\le1\)
equal to one near \(S_0\), supported in its \(s_j\)-tube, with
derivatives of order \(k\le2\) bounded by \(Cs_j^{-k}\).
For the empty set one can take \(\chi_j=0\).

Initialize \(g_0=\bar\partial F_0\). Recursively, with
\(g_j\) supported in \(D_j\), set
\[
 u_j(z)=\frac1\pi\int_{\mathbb C}
             \frac{\chi_j(\zeta)g_j(\zeta)}{z-\zeta}\,dA(\zeta),
 \qquad g_{j+1}=-(\bar\partial\psi_j)u_j,\qquad
 F_{j+1}=F_j-\psi_j u_j .
\]
Thus \(\bar\partial u_j=\chi_jg_j\) by the fundamental solution
\(\bar\partial(1/(\pi z))=\delta_0\), equivalently by integration
off a small disk and passage to the limit. All finite stages
are smooth, since the kernel is locally integrable and
derivatives can be taken on the smooth compact input. One has
\[
          \bar\partial F_{j+1}
             =\sum_{l=0}^j(1-\chi_l)g_l+g_{j+1}.                 \tag{12}
\]
Only the last term can be nonzero on \(S_0\).

By the tube bound the input support has area at most \(Cs_j\).
Splitting the integral at distance \(\sqrt{s_j}\) gives
\(\|u_j\|_\infty\le C\sqrt{s_j}\|g_j\|_\infty\). On the support
of derivatives of \(\psi_j\) the distance from the input
is at least \(b_j/3\); differentiating the kernel there gives
\[
         |D^k u_j|\le C s_j b_j^{-1-k}\|g_j\|_\infty
                                         \qquad(0\le k\le2).
\]
The product rule, including the third derivative of the cutoff,
therefore yields
\[
 \|g_{j+1}\|_{C^2}
       \le C s_j b_j^{-4}\|g_j\|_\infty
       \le C' s_0' 2^{-4j}\|g_j\|_{C^2}.
\]
Choose \(C's_0'\le1\). Then
\(\|g_j\|_{C^2}\le 2^{-2j(j-1)}\|g_0\|_{C^2}\).
For the corrections themselves commute up to two derivatives
onto \(\chi_j g_j\) inside the convolution. Local integrability
on bounded translated disks and the two cutoff bounds give
\[
           \|\psi_j u_j\|_{C^2}
                        \le C b_j^{-2}s_j^{-2}\|g_j\|_{C^2}.
\]
This series converges because the cutoff losses are only
exponential in \(j\). Hence \(F_j\) converges in \(C^2\) to
a compactly supported \(F\) with a uniform bound for this
choice of \(s_0'\). Its sup distance from \(F_0\) is at most
\(C\sqrt{s_0'}\|g_0\|_{C^2}\), made less than \(\eta\) by
choosing \(s_0'\) sufficiently small at the start. Equation
(12) and convergence prove the **exact** vanishing in (11).

In isothermal coordinates \(g_B=e^{2\omega}(dx^2+dy^2)\),
write \(F=X^1+iX^2\) for the components of a real field \(X\).
The Cauchy–Riemann equations at a point are exactly the
vanishing there of the trace-free symmetric strain
\[
        T_X=\tfrac12\mathcal L_X g_B
                         -\tfrac12(\operatorname{div}_B X)g_B .
\]
Indeed differentiating the conformal multiplier contributes
only a scalar multiple of the metric. Thus from any fixed smooth
field compactly supported in such a disk, (10)–(11) produce a
uniformly \(C^2\)-bounded field as close as desired in sup norm,
with \(T_X=0\) on **all** of \(S\), taking \(S_0\) to be
the portion in a closed subdisk containing the construction.
This is a pointwise equation on a closed set, not conformality
on an open neighborhood. Outside the construction the modified
field is zero.

## 6. Common first variations

For a compactly supported interior field \(X\), differentiating
the weighted area element along its flow gives
\[
 L_i(X)=\delta P_i(X)=
 \int\left(\tfrac12\operatorname{div}_B X
           +X\log(\rho\kappa)+T_X(\tau_i,\tau_i)\right)d\mu_i ,
                                                                    \tag{13}
\]
where \(\tau_i\) is any unit tangent along the rectifiable
interfaces. The common spatial multiplier \(\kappa\) makes
the scalar term independent of the label pair. For a field
constructed in §5 the first two terms and \(|T_X|\) have
uniform Lipschitz norms. The last term vanishes on the anchor
support; on any other member its integral in absolute value
is bounded by
\[
       \int |T_X|\,d\mu_i=\int |T_X|\,d(\mu_i-\mu_1)\le C d_i
\]
by (9). Applying (9) also to the scalar term gives
\[
                         |L_i(X)-L_1(X)|\le C d_i .              \tag{14}
\]
Only a small **fixed** error in the values of the fields is
needed, but a small fixed error in the conformality equation
would not have sufficed here.

Choose \(r-1\) original smooth fields as in §2 for the limiting
minimizer in §3. Their volume derivative matrices stay uniformly
invertible for the anchors by convergence in measure. Apply
§5 separately to each field with the actual anchor support at
that stage. For the new fields the derivative matrix \(B_1\)
is still uniformly invertible by taking the sup approximation
sufficiently close. Indeed on each cell the change of a volume
derivative is a boundary flux of the field difference bounded
by \(C\eta P_1\) by Gauss–Green and positive tensions.
This does not require closeness of first derivatives. In the
fixed finite family of disks (10) is uniform, so the resulting
\(C^2\) bounds are uniform as the anchor varies. Write \(B_i\)
for the volume derivative matrices and \(L_i\) for the row
vectors of (13) on the same fields. The integral formula for
\(B_i\), (14) and the uniform bounds give
\[
             |B_i-B_1|+|L_i-L_1|\le C d_i,\qquad |L_i|\le C .     \tag{15}
\]
In particular every \(B_i\) is uniformly invertible onto
\(\mathcal T\) for large \(A\). The corrected fields need not
have disjoint supports.

## 7. Exact repair, supporting inequality and products

For a small vector \(t\in\mathbb R^{r-1}\) use the time-one
flow of the linear combination of the corrected fields with
coefficients \(t\). The volume and cost expansions on member
\(i\) are
\[
       v_i+B_i t+O(|t|^2),\qquad P_i+L_i t+O(|t|^2).             \tag{16}
\]
The error bounds are uniform: the flow equals identity plus
the combined field to \(O(|t|^2)\) in \(C^1\) by the integral
flow equation and bounded \(C^2\) field norms. Use the smooth
volume and tangent Jacobians, \(C^2\) densities and bounded
original perimeters. For \(z_i=x-v_i\) one can realize the
target exactly with \(|t_i|\le C|z_i|\) for all late stages.
For example, writing the first remainder as \(R_i(t)\), use
the continuous map \(t\mapsto B_i^{-1}(z_i-R_i(t))\) on the
ball of radius \(2\|B_i^{-1}\||z_i|\), mapped into itself by
(16) for small \(z_i\); use zero if \(z_i=0\).

We have \(\sum_i\lambda_i z_i=0\) and
\(\sum_i\lambda_i |t_i|^2\le CD\) by \(|z_i|\le C(d_i+\bar d)\).
Although the nonlinear corrections need not have mean zero,
\[
 \left|B_1\sum_i\lambda_i t_i\right|
    \le\sum_i\lambda_i
          (|B_1-B_i|\,|t_i|+C|t_i|^2)\le C'D
\]
by (15) and Cauchy–Schwarz. Each repaired partition has volumes
\(x\), so (15)–(16) give
\[
 \begin{split}
 I(x)&\le\sum_i\lambda_i P_i
       +L_1\sum_i\lambda_i t_i
       +\sum_i\lambda_i (L_i-L_1)t_i+CD\\
     &\le\sum_i\lambda_i P_i+C'D .
 \end{split}
\]
This contradicts (7) and strict violation of the modified
objective for \(A\to\infty\). If \(D=0\) all members coincide
and there is no violation to start with. The constants of the
field construction after extraction need not be chosen in
advance: every violating sequence admits this argument.
This proves (4) with a uniform \(A_0\).

For fixed \(\mathcal W\) use
\(D\le2(1+r)\sum_i\lambda_i d(\mathcal E_i,\mathcal W)^2\).
The weighted averages of \(P+C d(\cdot,\mathcal W)^2\) are
therefore at least \(I(x)\) at mean volume \(x\in K\) for
**arbitrary finite mixtures**: minimizing this linear expression
over weights at the given mean reduces to at most \(r\)
positive weights by the volume equations, which also fix
their sum. The infimum over mixtures as a function of the mean
on the closed simplex is convex, nonnegative and uniformly
bounded by the trial bound and \(d\le m(B)\). A supporting
slope at the tested interior point is uniformly bounded by
testing on a fixed relative ball and may be normalized to
sum zero. Testing a single partition gives (1), as in
[W, §4.2].

The fiber argument of [W, §5] now applies unchanged. In brief,
with \(H_*=\sigma_0 h/L\ge4\), write \(\mathcal R\) for the
bracketed surplus in Theorem 1 and \(\Phi(t)=\sqrt{1+t^2}-1\).
For independent base slices indexed by \(s,t\) of law
\(\lambda\), [W, (18)] gives
\(\mathbb E\Phi(d(\mathcal E_s,\mathcal E_t))\le20\mathcal R/(H_*-1)\).
The projected vector-norm estimate [W, (16)] retains the
vertical cost. Inserting (1), whose right side is bounded
above by a fixed \(M_0\ge1\), gives at least its mean right
side plus \(\mathcal R/M_0\), since
\(\sqrt{M_0^2+g^2}-M_0\ge\Phi(g)/M_0\).
The linear volume term cancels for each reference. Average
then over an independent slice as reference and use
\(d^2\le C\Phi(d)\) on the bounded range. For large \(H_*\)
the positive surplus remains. Products achieve the minimum
and zero vertical variation forces label constancy on almost
every fiber by connectedness. This proves Theorem 1, including
the warped specialization by rescaling.

## 8. Pressure comparison

Take two minimizing partitions \(\mathcal E,\mathcal F\) as
in Theorem 2. Both satisfy (8). For small \(d=d(\mathcal E,\mathcal F)\),
use the construction of §§4–6 with \(\mathcal E\) the anchor,
choosing the original fields from finite neighborhoods of
the compact family of minimizers. Thus the field bounds and
(15) are uniform and both derivative matrices are invertible.
On these \(C^2\) fields the pressure identities hold by smooth
approximation in \(C^1\). With row-vector convention,
\(\Pi_i=L_i B_i^{-1}\) on \(\mathcal T\); (15) and bounded
inverses prove the first assertion of (2). Here the norm on
the dual of \(\mathcal T\) is identified with that of
zero-sum vectors.

For \(z=v(\mathcal F)-v(\mathcal E)\), transfer exactly \(z\)
on \(\mathcal E\) using (16); its cost change is
\(\Pi_{\mathcal E}\cdot z+O(|z|^2)\). The reverse transfer
on \(\mathcal F\) costs
\(-\Pi_{\mathcal F}\cdot z+O(|z|^2)\). Minimality at each
volume, the pressure bound already proved and \(|z|\le C d\)
give the second assertion. When \(d\) is bounded away from
zero use bounded pressures and the profile Lipschitz estimate
(3) in both directions. This completes Theorem 2.

## References and scope

* [W] [Thin factors for weighted clusters: variable tensions,
  warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md),
  §§2.1, 4.2, 5 for base facts, the convex-envelope step and
  fiber comparison, and the BV references there.
* [C] S.-S. Chern, [An elementary proof of the existence of
  isothermal parameters on a surface](https://doi.org/10.2307/2032933),
  Proc. Amer. Math. Soc. 6 (1955), 771–782. Only interior
  isothermal disks are used.
* Compare [Branching wetting in thin products: ideal intervals
  and a pressure criterion](https://github.com/blakestone-x/math/blob/f3eaba66a5bddd3f16814e18717d263c8bb9deb4/Square-Partitions/branching-ideal-wetting-thin-products-3505/theorem.md).
  Here the surface argument bypasses the whole interval and
  sheet structure; the variable tension ratios allowed under
  extra hypotheses there are not assumed to be covered here.

A December 17, 2026 literature check included weak triangle
inequalities in partitions, wetting regularity, thin products
and complex approximation. The analytic correction used here
is proved in §5. No priority or external review claim is
intended. The proof does not establish arbitrary metric
tensions in base dimensions above two, arbitrary independent
spatial variation of the tensions, or uniformity down to
zero volumes.
