# Complete wetting in thin products: ordered metric intervals, nested layers and exact volume repair

## Abstract

For weighted clusters on compact bases with a thin factor we allow
a direct interface to have the same cost as inserting an arbitrary
number of intermediate labels. The criterion is that the labels
on shortest routes between the two endpoints form one ordered
metric interval. In fact we only require such interfaces to
connect the labels of each base minimizer. This gives the full
product and quantitative surplus conclusions of [W] for every
constant three-label metric, every spatial tree metric with
positive smooth edge lengths, and all shortest-path metrics of
finite geodetic graphs. Strict contacts alone need not connect
the labels, even for a unique minimizer. We also prove a local
nested-graph theorem for the base problem. The main tools are a
random retraction onto the entire wetting interval and a different
random rounding that permits moving one binary threshold without
assuming that a crossing of thresholds would be admissible.

## 1. Scope and results

Use the setting of [W, §1]. To recall it, \(B\) is a connected
compact smooth Riemannian manifold of dimension \(n\ge1\), possibly
with smooth boundary, \(dm=\rho\,dV_B\) with \(\rho>0\) smooth,
and \(r\ge2\) labels carry symmetric \(C^2\) tensions
\(\sigma_{ab}\) forming a metric at each base point. Positivity
and regularity are up to the boundary. Write
\(\sigma_0,\sigma_1\) for the minimum and maximum off-diagonal
tensions over this compact base. Use relative interfaces of finite
Caccioppoli partitions, counted once, with cost
\[
 P(\mathcal E)=\sum_{a<b}\int_{\Sigma_{ab}}\rho\sigma_{ab}\,dA_B,
 \qquad v(\mathcal E)=(m(E_a))_a .
\]
Identify partitions up to null sets. Let \(I(x)\) be the base
minimum at \(v=x\) and \(K\) a compact subset of the positive
volume simplex \(\{x_a>0,\ \sum x_a=m(B)\}\).

Call an interior point \(o\) **ordered for \(a,b\)** if the
metric interval
\[
 T=\{j:\sigma_{aj}(o)+\sigma_{jb}(o)=\sigma_{ab}(o)\}
\]
can be listed \(i_0=a,i_1,\ldots,i_M=b\) so that, on a
neighborhood of \(o\),
\[
 \sigma_{i_k i_l}(x)=\sum_{j=k+1}^l h_j(x),\qquad
 h_j(x)=\sigma_{i_{j-1}i_j}(x),\qquad 0\le k<l\le M.              \tag{1}
\]
All other labels stay outside the interval on a smaller
neighborhood by continuity. We do require local persistence of
(1), not just equality at the point.

**Ordered-interval condition.** For each base minimizer with
volumes in \(K\), join \(a,b\) when a positive-area portion of
\(\Sigma_{ab}\) is ordered for \(a,b\). Require this graph to be
connected.

**Theorem 1.** Under the ordered-interval condition, all product
and warped conclusions of [W, §1], including its quantitative
inequality, hold unchanged. Also, for the disagreement
\(d(\mathcal E,\mathcal F)=m\{\mathcal E\ne\mathcal F\}\),
uniformly for \(x\in K\) and arbitrary reference partitions
\(\mathcal W\), there is a bounded zero-sum vector \(p\) such that
\[
 P(\mathcal F)\ \ge\ I(x)+p\cdot(v(\mathcal F)-x)
                         -C d(\mathcal F,\mathcal W)^2
 \quad\text{for every }\mathcal F.                              \tag{2}
\]
The bound and \(C\) depend only on the fixed base data and \(K\).

More explicitly, take a connected compact smooth Riemannian
factor \(Y\) of positive dimension, possibly with smooth boundary,
probability \(d\lambda=\tau\,dV_Y\) with positive \(C^2\)
density, and weighted relative Cheeger constant \(h\). Use
\(dm\otimes d\lambda\) with smooth metric
\(G=g_B\oplus H_{x,y}\), where \(0<H_{x,y}\le L^2 g_Y\) in
the vertical directions. In the reference metric \(g_B\oplus g_Y\)
use unit conormal \(N=(N_B,N_Y)\) and interface charge
\(d\mu=\rho\tau\sigma_{ab}\,dA_{\rm ref}\).
For each finite-perimeter competitor at volumes \(x\in K\),
if \(h/L\) is sufficiently large in
terms of the same base data,
\[
 \begin{split}
 P_G&=\int\sqrt{|N_B|^2+|N_Y|_{H^{-1}}^2}\,d\mu\\
    &\ge I(x)+c\left[\int_Y(\sqrt{1+g^2}-1)\,d\lambda+\nu^s(Y)\right],
 \qquad
 \pi_{Y\#}(|N_Y|_{H^{-1}}\mu)=g\lambda+\nu^s,\quad \nu^s\perp\lambda,
 \end{split}
\]
with \(c>0\). The minimizers are exactly \(\mathcal F\times Y\)
for base minimizers at \(x\). In particular ordinary volume and
area with tensions for \(g_B+\epsilon^2 f^2g_Y\), \(f>0\)
smooth, reduce at small \(\epsilon\) to the base density
\(\rho=f^{\dim Y}\) after dividing volumes and costs by
\(\epsilon^{\dim Y}|Y|\), with the condition tested on this base.

**Theorem 2 (local statement).** For any minimizing partition on
the base at positive volumes, at almost every point of
\(\Sigma_{ab}\) ordered for \(a,b\), a neighborhood contains
only the labels of \(T\). In suitable local coordinates the
partition there consists of ordered layers separated by \(M\)
graphs of class \(C^{1,\alpha}\), for any fixed \(0<\alpha<1\)
on a sufficiently small neighborhood. The graphs may coincide;
all pass through the point with the common tangent plane.
Precisely, the region of labels \(i_j,\ldots,i_M\) is above the
\(j\)-th graph, \(1\le j\le M\). For \(n=1\) a graph means a
point. This result does not require the connected-graph condition.

If every pair is ordered everywhere, the condition of Theorem 1
is automatic: the full adjacency graph is connected, since
otherwise a nontrivial union has zero interior perimeter. Cases
include:

* All strict triangle systems (\(M=1\) for every pair), and
  **every constant metric on three labels**, including equality.
* The restriction to any distinct labeled vertices of a fixed
  finite tree with spatially varying positive \(C^2\) edge
  lengths. Use the labeled vertices along the unique path;
  unlabeled branch vertices are allowed.
* The analogous metrics of a connected finite graph in which
  every vertex pair has a unique shortest path at every base
  point. The shortest path persists locally by finiteness.
  Any subpath is itself shortest, and every interval vertex
  lies on the unique shortest path by concatenation. For any
  fixed graph these hypotheses hold for constant positive edge
  lengths outside a finite union of proper linear hyperplanes,
  by comparing distinct simple paths with the same endpoints.
  Unit odd cycles give non-tree examples.

Section 6 gives unique minimizers outside the strict-contact
test of [W]. The condition here does not encompass arbitrary
branching shortest intervals, such as the opposite vertices of
an unweighted four-cycle.

## 2. Changing the penalty metric

We give the proof by specifying all changes to the equalities and
estimates of [W]. The fiber argument of [W, §5] uses (2),
positivity of \(\sigma_0\) and the geometric data, not the
direct-contact condition. Hence (2) proves Theorem 1.

For the auxiliary finite-family argument use the distance
\[
 d_\sigma(\mathcal E,\mathcal F)
     =\int_B \sigma_{\mathcal E(y),\mathcal F(y)}(y)\,dm(y),
 \qquad \sigma_0 d\le d_\sigma\le\sigma_1 d.
\]
An indicator value of a partition in the subscripts means its
label. This is a metric by integration. A common small smooth
flow with time vector \(a\) increases its square by at most the
factor \(1+C|a|\), by the weighted Jacobian bound, Lipschitz
tensions and strict off-diagonal positivity. These observations
justify the following use of [W, §2].

For positive weights \(\lambda_i\) summing to one on \(k\le r\)
partitions, with the first weight largest, set
\[
 d_i=d_\sigma(\mathcal E_i,\mathcal E_1),\quad
 D=\sum_i\lambda_i d_i^2,\quad \bar d=\sum_i\lambda_i d_i,\quad
 J=\sum_i\lambda_i P_i+A D,\quad P_i=P(\mathcal E_i).
\]
It suffices to prove, for a uniform \(A\),
\[
                  J\ge I(x),\qquad x=\sum_i\lambda_i v_i\in K,
                       \qquad v_i=v(\mathcal E_i).               \tag{3}
\]
Indeed \(D\le 2(1+r)\sigma_1^2\sum_i\lambda_i
d(\mathcal E_i,\mathcal W)^2\), so the linear minimization in
weights, convex envelope and bounded supporting slope argument
at the end of [W, §4.2] gives (2) in the **original** distance.

Suppose (3) fails for \(A\to\infty\), and minimize \(J\) at
the fixed weights and fixed mean for each such failure. The
compactness, lower semicontinuity and volume-correction results
of [W, §2.1] use only weak metric inequalities. In the proof of
[W, §2.2] replace the volume-distance bound there by
\(|v_i-x|\le(\sqrt r/\sigma_0)(d_i+\bar d)\).
This still gives \(A D\le C\bar d\), hence \(\bar d\le C/A\)
and \(P_1\le I(x)+C/A\). The minimizing anchor and the mean
indicator vector converge after extraction to the same base
minimizer \(\mathcal E_*\) at a limiting \(x_*\in K\).

For arbitrary replacements with raw displacements
\(e_i=d(\mathcal E_i',\mathcal E_i)\) and small weighted sum,
the common volume correction gives
\[
                           J'\ge J-C\sum_i\lambda_i e_i .        \tag{4}
\]
Indeed when \(J'<J\) the new objective is bounded, the mean
indicators stay close to the limiting partition, and all costs
including the new penalty increase under repair by at most the
factor \(1+C\sum_i\lambda_i e_i\). Replacing one nonanchor by
the anchor thus gives \(P_i+A d_i^2\le P_1+C d_i\). As in
[W, (9)], using the base profile lower Lipschitz bound gives
\[
 \max_i d_i\le C/A,\qquad
 \max_i|P_i-I(x)|\le C/A,\qquad
 \mathcal E_i\longrightarrow\mathcal E_*\text{ in measure}.       \tag{5}
\]
Consequently all weighted interface measures converge locally
weakly to that of the limit, by the local lower bound [W, (4)]
and convergence of totals. The constants are independent of
arbitrarily small weights.

For Theorem 2 alone a single base minimizer at positive volumes
satisfies the analogue of (4) without penalty,
\(P'\ge P-Ce\) for small raw displacement \(e\), by the same
volume correction. We will note explicitly the single-partition
versions of the local arguments.

## 3. Removing all labels outside the interval

For (3), take a spanning tree of the ordered contacts of
\(\mathcal E_*\). For each edge \(a,b\), select a distinct
ordered interior point \(o\) of its two-phase reduced boundary.
Choose it so that for **every** union of labels containing \(b\)
but not \(a\), the point is on its reduced boundary with the
same tangent plane and orientation, and its ordinary boundary
measure has density one there. These conditions hold at almost
every point of this interface by the structure theorem for
Caccioppoli partitions and the finitely many unions. In particular
all labels other than \(a,b\) have combined coordinate volume
\(o(R^n)\) in the centered ball of radius \(R\). Take disjoint
small neighborhoods for the tree edges. For Theorem 2 take any
ordered contact point with these full-measure properties, using
the given partition instead of \(\mathcal E_*\).

Freeze \(\delta_{jk}=\sigma_{jk}(o)\) and
\(t_j=\delta_{aj}\) for \(j\in T\), so
\(\delta_{jl}=|t_j-t_l|\) there. For \(k\notin T\) and
\(j,l\in T\),
\[
                  |t_j-t_l| < \delta_{jk}+\delta_{kl}.
\]
Equality would put \(k\) on a shortest route from \(a\) to
\(b\) by (1) and the triangle inequalities. Choose a common
\(0<\gamma<1\) so close to one that these inequalities hold
after multiplying the right side by \(\gamma\). Put \(s_j=t_j\)
on \(T\), and elsewhere
\[
                  s_k=\min\big\{t_b,\ \min_{j\in T}
                                        (t_j+\gamma\delta_{jk})\big\}.
\]
Then \(|s_k-s_l|\le\gamma\delta_{kl}\) whenever at least one
index lies outside \(T\). For two such indices this follows
from the minimum of Lipschitz functions. Against \(l\in T\)
use the term \(j=l\) for the upper bound and the displayed
strict inequalities for the lower bound.

Round each \(s_k\) to one of its two neighboring path coordinates
with the linear probabilities giving mean \(s_k\), leaving
path coordinates fixed. Use the **same** uniform variable \(U\)
in \((0,1)\) for all labels, rounding up when \(U\) is less
than the relative position in the interval. This map is monotone
in the scalar input, so the expected new frozen distance of a
pair is exactly \(|s_k-s_l|\). The random map is spatially
constant. By the strict margin, continuity and finiteness,
on a fixed small ball every distinct pair with at least one
label off \(T\) saves a uniform positive amount in expected
tension. All other pairs are unchanged.

Use the clearing argument of [W, §§3.2–3.3], with \(Z_i\)
the union of labels **outside \(T\)** and \(F_i(t)\) its
coordinate volume in the radius-\(t\) ball; omit this step if
there are none. At almost every radius, the expected perimeter
change inside and across the cut is at most
\[
               -c\operatorname{Per}(Z_i;B_t)+C F_i'(t),          \tag{6}
\]
by the gain just proved and the trace bound. Apply the same
map in the same ball simultaneously. Unlike the raw distance
in [W], \(d_\sigma\) need not decrease for each realization;
the required estimate is instead
\[
 d_i'\le (\sigma_1/\sigma_0)d_i,\qquad
 A\big|(d_i')^2-d_i^2\big|\le C(e_i+e_1).
\]
The first bound uses the preservation of every point of
agreement, and the second uses it with (5) and the metric
triangle inequality. Thus the penalty increase is at most
\(C\sum_i\lambda_i e_i\) since \(\lambda_1\ge1/r\).
Here \(e_i\le C F_i(t)\). Combining (4),(6) and isoperimetry
gives the same differential inequality as [W, (11)],
\[
             \sum_i\lambda_i F_i^{(n-1)/n}
                    \le C(\bar F'+\bar F),\qquad
                 \bar F=\sum_i\lambda_i F_i .
\]
Take the zeroth power to mean the indicator of positivity for
\(n=1\). Absorb \(\bar F\) on small balls. By (5),
\(|F_i-\bar F|\le C_1/A\); hence
\((\bar F^{1/n})'\ge c>0\) wherever
\(\bar F>2C_1/A\), almost everywhere. Choose \(R\) small
by the limiting zero density, then \(A\) sufficiently large
that \(\bar F(R)^{1/n}<cR/2\). Integration gives
\(F_i(R/2)\le3C_1/A\).

Now recolor one member at a time inside this half ball.
A raw displacement \(e\) of that member costs at most
\(C\lambda_i(e+A e^2)\) in penalty increase by (5), also for
the anchor since \(\lambda_1\ge1/r\). Here \(e\le C/A\).
Divide by its weight in (4), and repeat (6) and isoperimetry:
\((F_i^{1/n})'\ge c'>0\) a.e. where \(F_i>0\) after
absorption. Thus \(F_i(R/4)=0\) for all members for large
\(A\). This also holds for the limit. For a single minimizer
(6) and its unconstrained comparison give this last differential
inequality directly on small balls; vanishing density and
integration imply clearance on a fixed smaller ball.

## 4. An admissible replacement for an individual threshold

On the cleared patch define the nested sets for any one member
\[
                       E_j=\{\text{level at least }j\},
                         \qquad 1\le j\le M,
\]
where label \(i_k\) has level \(k\). The perimeter measure
there is exactly
\[
                         \sum_{j=1}^M \rho h_j |D\mathbf1_{E_j}|. \tag{7}
\]
At an interface all thresholds between the levels jump, so
(1) gives (7) even when several boundaries coincide.

We need ordinary bounded mean curvature for **each** threshold.
Moving one set without moving the others need not preserve
nesting. Make such a tentative move of \(E_k\) by an interior
smooth flow supported compactly in the patch, writing \(E_j'\)
for the resulting sets, \(E_j'=E_j\) for \(j\ne k\). Put
\(e=m(E_k\triangle E_k')\), using base measure. Define
\[
 Q=\sum_{l=1}^M h_l\mathbf1_{E_l'},\qquad
 b_j=\left[\frac{Q-\sum_{l<j}h_l}{h_j}\right]_0^1 ,
\]
where brackets clamp to \([0,1]\). The functions \(b_j\)
are nonincreasing in \(j\). The sets \(\{b_j>U\}\) for one
common uniform \(U\in(0,1)\) are therefore nested and define
an admissible labeling for almost every \(U\). Off the tentative
change the old threshold pattern is returned exactly, including
on a collar of the patch boundary. The raw displacement of every
such labeling is at most \(e\).

The expected new perimeter on the patch satisfies
\[
 \sum_j\int\rho h_j |D b_j|
           \le \sum_j\int \rho h_j |D\mathbf1_{E_j'}|+Ce .       \tag{8}
\]
The expression on the left is the expectation by (7) and BV
coarea. To prove the inequality, refine the finitely many
membership sets into their common finite-perimeter partition.
On each pattern \(b_j\) is a Lipschitz function of the spatial
point with a fixed bound since \(h_j\ge\sigma_0\). Its
absolutely continuous derivative vanishes on nested patterns,
and all nonnested patterns are confined up to null sets to the
tentative change. These terms thus cost \(O(e)\). There is
no Cantor part, by the product rule on the finite refinement.
At a jump the functions of the scalar \(Q\) defining \(b_j\)
are nondecreasing for fixed spatial point and
\(\sum_j h_j b_j=Q\). Hence
\[
 \sum_j h_j |[b_j]|=|[Q]|
                 \le\sum_j h_j |[\mathbf1_{E_j'}]| .
\]
This proves (8). In particular the rounding is valid for
**nonproportional spatially varying** layer costs.

For the moved member of the penalized family, (4) and the
single-member penalty estimate of §3 give a lower bound
\(-C(e+A e^2)\) on the perimeter change of each admissible
rounding, after division by its weight. Using (7) and (8)
and canceling all other tentative thresholds proves
\[
 \int \rho h_k |D\mathbf1_{E_k'}|-
 \int \rho h_k |D\mathbf1_{E_k}|
                         \ge -C'(e+A e^2).                      \tag{9}
\]
For a single base minimizer the same bound holds without the
quadratic term. For flow field \(Z\), the limsup of \(e\)
divided by absolute flow time is bounded by
\(\int\rho |Z|\,d\mu_k\), with \(\mu_k=|D\mathbf1_{E_k}|\),
as in [W, (6)]. Taking both signs of time to zero at each
fixed \(A\) gives
\[
 \left|\int(f_k\operatorname{div}_S Z+\nabla f_k\cdot Z)
                                 \,d\mu_k\right|
       \le C\int |Z|\,d\mu_k,\qquad f_k=\rho h_k,                 \tag{10}
\]
with \(S\) the ordinary approximate tangent. The constant does
not grow with \(A\) or the inverse of a weight. Testing with
\(Z/f_k\) gives uniformly bounded ordinary generalized mean
curvature of each multiplicity-one threshold.

The individual threshold measures of each approximating member
converge locally weakly to the respective limiting ones. Indeed
the thresholds converge in measure by (5). For each term in
(7) lower semicontinuity against nonnegative compactly supported
continuous tests gives a lower bound by the limiting term.
Their sum converges to the sum of those lower bounds by (5)
and (7), forcing convergence term by term. Divide out the
positive continuous weights.

Now the ordinary Allard argument of [W, §4] applies to each
threshold separately. At \(o\) the limiting measures all have
density one, pass through the point and have the common tangent
plane and orientation by the selection in §3. For \(n\ge2\)
use a local isometric embedding and add its bounded curvature
term to (10). After shrinking to a continuity radius the small
mass-ratio excess and scaled curvature hypotheses hold, also
for the approximating measures with nearby support centers by
weak convergence. The uniform interior \(C^{1,\alpha}\) graphs
of [A, Theorem 2.1] converge on smaller neighborhoods in \(C^1\)
after extraction, identified by the measure limits. For \(n=1\)
ordinary integer jump counts on a small interval converge to
one. The two sides of each threshold have constant binary values
by zero variation there, oriented consistently by the limiting
halfspaces and convergence in measure. Finiteness allows common
coordinates and one smaller box for all the graphs. The graphs
within each partition are ordered by nesting. This proves
Theorem 2. Different limiting thresholds may separate off the
chosen point; we need convergence of each approximating layer
to **its own** limiting graph, not coincidence throughout a box.

## 5. Simultaneous interpolation and exact volume repair

In each tree patch use volume coordinates \(dm=dy\,dz\) as in
[W, §4]. Write \(u_{ij}(y)\) for the threshold heights of
member \(i\), increasing weakly in \(j\), in a common fixed
box over \(Q_{2R_0}=(-2R_0,2R_0)^{n-1}\), with bounded slopes
and fixed margins at top and bottom. Use the one-point base
with unit mass if \(n=1\). Write
\[
             \bar u_j=\sum_i\lambda_i u_{ij},\qquad
                     w_{ij}=u_{ij}-\bar u_j .
\]
The distance \(d_i\) restricted to the box is exactly
\[
            \sum_j\int_{Q_{2R_0}}\left|
                    \int_{u_{1j}(y)}^{u_{ij}(y)}
                                h_j(y,z)\,dz\right|dy .          \tag{11}
\]
Indeed (1) expresses pointwise label distance by the sum of
the charged bit differences. Consequently
\[
                  \sum_i\lambda_i\left(\sum_j\int|w_{ij}|\right)^2
                               \le 4D/\sigma_0^2 .               \tag{12}
\]

Take a squared cutoff \(0\le\chi\le1\) as in [W, §4.1],
supported in the box base. Interpolate *each threshold*,
replacing \(u_{ij}\) by
\((1-\chi)u_{ij}+\chi\bar u_j\).
This preserves order because convex combinations of ordered
lists are ordered. Every weighted mean label volume is preserved:
in each column the mean of each height is unchanged and each
layer length is a difference of consecutive heights, using also
the fixed box ends.

No \(d_i\) increases, for all large \(A\). Indeed the segment
of integration in (11) is transformed at each \(y,j\) by
\(z\mapsto(1-\chi)z+\chi\bar u_j\). Every point on the old
segment is within \(o(1)\) of \(\bar u_j\), uniformly by the
individual layer convergence. Hence relative changes in \(h_j\)
are bounded by \(o(1)\chi\), using smoothness and the positive
lower bound. With the contraction of the segment, the new
integral is at most
\((1-\chi)(1+o(1)\chi)\le1\) times the old one. This is why the
penalty was chosen in the metric \(d_\sigma\): raw label mismatch
does not in general decompose into the layer sum (11).

The weighted mean perimeter therefore cannot decrease, by
minimality of \(J\). By (7) the graph integrands are
\[
          F_j(y,z,p)= h_j(y,z)
                 \sqrt{(-p,1)^T G_B^{-1}(y,z)(-p,1)}
\]
with \(G_B\) the base metric matrix in these coordinates. They
are precisely of type [W, (14)]. On the bounded original range
their Hessians in \(z,p\) have lower bound
\(c|\dot p|^2-C|\dot z|^2\), and the pure slope Hessians have
a global upper bound on the box. All calculations of [W, §4.1]
thus apply summed over \(j\). In detail, interpolating both
height and slope toward the mean at each \(j\) saves at least
\[
   [\chi+\chi(1-\chi)]\sum_{i,j}\lambda_i
                        (c|\nabla w_{ij}|^2-Cw_{ij}^2)
\]
by convexity after quadratic adjustment. The extra slope
\(-w_{ij}\nabla\chi\) costs a quadratic remainder at most
\(Cw_{ij}^2|\nabla\chi|^2\) and the linear mean coefficient
cancels for each \(j\). The remaining linear terms cost at most
\[
 C|\nabla\chi|\sum_{i,j}\lambda_i |w_{ij}|
                          (|w_{ij}|+|\nabla w_{ij}|).
\]
For \(R_0\le l<R\le2R_0\), make \(\chi=1\) in \(Q_l\),
supported in \(Q_R\), with \(|\nabla\chi|^2\le C\chi/(R-l)^2\).
Absorption gives
\[
 T(l):=\sum_{i,j}\lambda_i\int_{Q_l}|\nabla w_{ij}|^2
       \le C(R-l)^{-2}\sum_{i,j}\lambda_i\int_{Q_R} w_{ij}^2 .
\]
Cube Poincaré and (12), with side lengths comparable to
\(\kappa(R-l)\), give
\[
                T(l)\le C\kappa^2 T(R)
                    + C\kappa^{1-n}(R-l)^{-n-1}D .
\]
Choosing \(C\kappa^2<2^{-n-2}\) and halving the successive
gaps to \(2R_0\), as in [W], gives \(T(R_0)\le CD\).
This is vacuous in dimension one.

For an individual repair on a tree edge \(e=(a,b)\), add the
**same** \(a_{ie}\psi_e\) to all heights of member \(i\)
on that patch, with \(\psi_e\) a smooth bump of integral one
supported inside \(Q_{R_0}\), or one in dimension one. This
preserves all order constraints and all intermediate label
volumes. It transfers exactly \(a_{ie}\) units from upper label
\(b\) to lower label \(a\). As in [W, §4.2] choose these numbers
by the oriented tree inverse from \(x-v_i\). Thus
\(\sum_i\lambda_i a_i=0\),
\(\sum_i\lambda_i |a_i|^2\le CD\),
\(\max_i |a_i|\le C/A\), so the box margins are respected.

The linear perimeter derivative \(L_{ie}\) is the sum over
\(j\) of integrals of
\((F_j)_z\psi_e+(F_j)_p\cdot\nabla\psi_e\).
Subtract the same expression \(\bar L_e\) evaluated on the
mean heights. Bounded second derivatives on the relevant range,
(12), and \(T(R_0)\le CD\) give
\(\sum_i\lambda_i |L_i-\bar L|^2\le CD\), using Cauchy–Schwarz
for the integrated slopes. Each repaired member has volumes
\(x\), so Taylor expansion, cancellation, and Cauchy–Schwarz give
\[
 I(x)\le\sum_i\lambda_i(P_i+L_i\cdot a_i+C|a_i|^2)
       \le\sum_i\lambda_i P_i+C'D .
\]
The constant stays fixed along the extracted sequence, a
contradiction to strict failure of (3). This completes Theorem 1.

## 6. Why the strict-contact hypothesis is not necessary

Here is a family in which the graph in [W, (D)] can be
disconnected for the unique minimizer. The construction of
the underlying one-dimensional minimizer works for any constant
metric on the labels, in any specified physical order
\(j_1,\ldots,j_r\).

On an interval of length \(2^r-1\) prescribe masses \(2^{k-1}\)
to the labels \(j_k\), respectively. Let \(s\) be interval
coordinate, use \(g_B=\rho(s)^{-2}ds^2\) so \(dm=ds\), and
put wells at the intended internal cuts \(s_k=2^k-1\),
\(1\le k<r\). For a circle of the same length also put a well
at the seam \(0\) and take the order cyclically. Let \(C_0\)
be the sum of the distances for all the intended jumps,
including the seam for the circle. Choose \(\rho\ge1\)
smooth with equality exactly at the wells, and
\(\rho>C_0/\sigma_0\) outside disjoint tiny neighborhoods of
them of total coordinate length less than one. This is possible
by ordinary smooth bump functions.

The specified partition costs \(C_0\). Any competitor costing
no more has finitely many jumps, all in those neighborhoods.
The \(r\) remaining core intervals are pure, and every label
has to occur on one since its mass is at least one. They are
therefore bijectively labeled. The mass assigned to the \(k\)-th
core differs from its intended mass \(2^{k-1}\) by less than
one: both masses lie between that core length and the core
length plus the total omitted length. Since the masses are
distinct integers, the labels are forced in order. The triangle
inequality across each well gives at least the intended cost,
and equality forces every actual jump to lie at the well itself.
This proves uniqueness.

For the line metric on \(\{0,1,2\}\), physical interval order
\(0,2,1\) leaves only the strict edge \(2,1\); for the line
metric on \(\{0,1,2,3\}\), cyclic order \(0,2,1,3\) also leaves
only \(2,1\). All pairs are ordered. Taking \(K\) to be the
specified volume vector alone and \(f=\rho^{1/q}\) for any
closed connected fiber of dimension \(q\ge1\), Theorem 1
therefore also gives these strict-contact failures for unique
minimizers on ordinary warped manifolds in every dimension
at least two, with no boundary in the cyclic case.

## References and limitations

* [W] [Thin factors for weighted clusters: variable tensions,
  warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md).
  This supplies the base compactness, common volume correction,
  convex-envelope argument and fiber comparison, and the binary
  version of the simultaneous graph estimate.
* [A] G. De Philippis, C. Gasparetto and F. Schulze,
  [A short proof of Allard's and Brakke's regularity theorems](https://arxiv.org/pdf/2306.02490v3#page=3),
  Theorem 2.1. We apply it to unweighted binary boundaries only.
* G. P. Leonardi, [Infiltrations in immiscible fluids systems](https://doi.org/10.1017/S0308210500000937),
  Proc. Roy. Soc. Edinburgh Sect. A 131 (2001), 425–436. Compare
  the strict triangularity hypothesis there. Here other phases
  on the shortest interval are **not** excluded.
* For finite-perimeter structure, gluing, coarea and BV calculus
  we use the references in [W], in particular L. Ambrosio,
  N. Fusco and D. Pallara, [Functions of Bounded Variation and
  Free Discontinuity Problems](https://academic.oup.com/book/53762).

A December 17, 2026 search covered wetting, thin products,
metric-weighted partition energies, coarea relaxation and
immiscible-fluid regularity. The claims are restricted to the
stated hypotheses and do not assert priority or external review.
Theorem 1 does not reach zero-volume labels uniformly, and no
smoothness is asserted at every contact point.
