# Finite circular-arc regularity for planar immiscible fluids with all metric tensions

## Abstract

We consider planar finite clusters minimizing, at prescribed
areas, a sum of interface lengths with positive constant pair costs satisfying
the triangle inequalities. We prove that its entire interface
support consists of finitely many circular arcs and segments,
with only finitely many meeting points. No triangle inequality
must be strict, nor do we require uniqueness of a shortest
wetting route. Distinct branches can be tangent.

The main issue is not the usual curvature equation on an
isolated sheet. It is to exclude infinitely many changes of
route in a stack of sheets issuing along one tangent ray.
A logarithmic second blowup has a dissipative moment identity
and a finite set of possible limits. In the degenerate limit
where all its heights agree, a family of moving quantiles tests
stationarity without splitting a jump into fictitious phases.
The resulting monotone prefix momenta rule out further
oscillation on smaller scales.

## 1. Statement and comparison estimates

Let \(0,1,\ldots,q\) be the labels, with \(0\) the exterior,
and let \(c_{ij}\) be **any metric** on them. Use measurable
partitions of \(\mathbb R^2\) up to null sets with
finite-perimeter chambers, prescribed finite areas of the
nonexterior chambers, and energy
\[
 P(\mathcal E)=\mu(\mathbb R^2),\qquad
 \mu=\sum_{i<j}c_{ij}\mathcal H^1\!\llcorner\Sigma_{ij}.
\]
Here \(\Sigma_{ij}\) is the reduced interface; it is counted
once. Delete prescribed zero-area labels and restrict the
metric to the others. If none remain besides the exterior the
claim is immediate.

**Theorem.** A minimizer exists. For every minimizer the support
of \(\mu\) is compact and is a finite union of arcs of circles
and straight segments, allowing entire circles, with interiors
disjoint after subdivision and at most finitely many vertices.
At every support point it is locally a union of finitely many
one-sided regular arcs from that point, mutually disjoint away
from the point. Several of them may have the same outgoing
tangent. Where label \(i\) is below label \(j\) in graph
coordinates, the graph satisfies
\[
 \left(\frac{u'}{\sqrt{1+u'^2}}\right)'
                       =\frac{\Pi_j-\Pi_i}{c_{ij}}.              \tag{1}
\]
The pressures \(\Pi_i\) are independent of the chosen arc.
The outgoing unit tangents at a vertex sum to zero when
weighted by their respective costs.

This extends the prescribed-area conclusion of Morgan [M,
Theorem 4.3] beyond strict triangularity and the unique
decomposition variant discussed before that theorem. We use
the flat-rectangle estimate of [S, §§2–5], not a regularity
theorem requiring strict triangularity. Our conclusion is for
partitions, not arbitrary integer-coefficient chains.

### 1.1. Compactness for existence

We include a bounded-box reduction. A minimizing sequence has
uniformly bounded energy by disk trials. Its nonexterior union
\(E\) has uniformly bounded area and perimeter. In the first
coordinate direction let \(X\) be the set of positions where
the vertical section of \(E\) has positive length. By slicing,
\(|X|\le P_{\rm Eucl}(E)/2\), since almost every nonempty
section has finite length and at least two boundary points.
At almost every level outside \(X\), the vertical traces from
both sides are pure exterior, with zero interface measure on
the line. Call these levels clean.

For any \(\epsilon>0\) choose a compact subset of \(X\) carrying
all but \(\epsilon\) of the area, by inner regularity for the
integral of the section lengths. Cover it by finitely many
bounded open intervals of total length at most \(|X|+1\)
(using an open cover of that total length and retaining
finitely many components). Their endpoints can be extended
outwards to clean levels at an additional **union** length at
most \(|X|+1\): on each side go to a clean level within an
arbitrarily small error of the infimum distance in that
direction. The swept intervals before the errors have no clean
levels in their interiors and are contained in \(X\) up to a
null set. There are clean levels arbitrarily far in either
direction. Merge overlapping or abutting intervals.

Set everything outside the retained slabs to label zero, and translate the retained slabs side by side in one
strip of uniformly bounded width. The clean traces add no
perimeter. Next do the same in the second coordinate, using
the new partition whose energy and thus union perimeter are
still bounded. This leaves all nonexterior chambers in a
uniformly bounded box, loses at most \(2\epsilon\) total area
and does not increase energy. With \(\epsilon\downarrow0\)
compactness gives a limiting partition of the prescribed
areas. For lower semicontinuity, the variation of
\(\sum_j c_{ij}D\mathbf1_{E_j}\) is bounded by \(\mu\) by
the triangle inequality, with equality on interfaces involving
\(i\). A weak limit of energy measures dominates each limiting
variation and thus \(\mu\) by restriction to the pairwise
interfaces. This proves existence. We use the usual BV
structure, slicing and gluing formulas [BV] throughout.

### 1.2. Pressures, remote repair and support

For a fixed minimizer choose two systems of smooth compactly
supported area-correcting fields with all the selected supports
pairwise disjoint. Indeed the positive-length adjacency graph
is connected: a union with no perimeter is constant on the
connected plane. At distinct typical reduced points of a
spanning tree of interfaces, smooth small bump fields along
the limiting normals give area columns, after normalization,
as close as desired to the tree incidence columns by blowup.
Use each edge twice at different points. Either system gives
an invertible area derivative in the nonexterior coordinates.

The area and length changes under these flows are smooth in
the parameters by integration of the volume and tangential
Jacobians. There are pressures, normalized by \(\Pi_0=0\),
such that on every smooth compactly supported ambient variation
\(\delta P=\Pi\cdot\delta v\), with \(v\) the area table. In
fact a variation with zero area derivative can be corrected
exactly at cost \(O(t^2)\) by the inverse function theorem,
so stationarity follows by using both signs and then linear
algebra. In a sufficiently small ball any competitor agrees
with the original near one full system of supports if it
changes the partition only in the ball. Its area change \(b\)
can be repaired there at cost
\(-\Pi\cdot b+O(|b|^2)\), because the increments of the
remote flows are those on the original partition. Thus
\[
       \Delta P-\Pi\cdot b\ge-C|b|^2,\qquad
       \Delta P\ge-\Lambda|\{\mathcal E\ne\mathcal F\}|.         \tag{2}
\]
Use sufficiently small balls, uniformly on the plane. Only
finite differences in volume are used for the exterior.

At small radii and any center, writing \(m(r)=\mu(B_r)\),
replacement by a constant label gives \(m(r)\le Cr\) at
almost every radius and hence at all small radii. There is
also \(m(r)\ge c r\) at support points. Indeed for any label,
write \(w(t)\) for the area not in that label inside \(B_t\).
Isoperimetry on the truncated minority and filling with the
label give
\[
           \sqrt{w(t)}\le C(m(t)+w'(t))
                        \le C'(w'(t)+\Lambda w(t))
\]
at good radii. Absorb the area term for small \(t\). If the
minority occurs in \(B_{r/2}\), integration gives
\(w(r)\ge c r^2\); this holds for every label at support
points. Relative isoperimetry on a most frequent phase gives
the lower mass bound. Finite total energy thus makes the
closed support compact by disjoint-ball packing. The same
argument converts convergence in measure to a pure limiting
label on an open set into actual purity on its compact
subsets, including after rescaling to small scales.

## 2. First tangent and outgoing stacks

Fix a support point as origin. Write \(D(r)\) for the sum of
the metric jump costs around the trace circle at radius \(r\),
defined at almost every radius. By slicing and coning the
trace radially into the disk, respectively,
\[
 \begin{split}
  dm(r)&\ \ge D(r)\,dr,\qquad
  \int_0^r D(s)\,ds=\int_{B_r}|T\cdot e_r|\,d\mu,\\
  m(r)&\ \le rD(r)+Cr^2\quad\text{for a.e. }r .                 \tag{3}
 \end{split}
\]
Here \(T\) is the unoriented interface tangent, \(e_r\) the
radial unit vector, and the first inequality is for measures.
The second line uses (2), with no seam at good trace radii.
Consequently \(m(r)/r+Cr\) has a nondecreasing representative
and \(\Theta=\lim_{r\downarrow0}m(r)/r\) exists, positive and
finite. Monotone estimates for ball masses pass to open balls
by limits from below.

The values possible for \(D(r)\) form a locally finite subset
of the nonnegative reals, by finiteness of the metric and its
positive minimum cost. Since \(D(r)\ge m(r)/r-Cr\), at all
sufficiently small good radii \(D(r)\ge\Theta\). In fact
\(\Theta\) is one of these values: a strict gap above would
contradict the limit by integration. Every sufficiently small
interval \((r,2r)\) has a positive measure of radii with
\(D=\Theta\), else the fixed gap above \(\Theta\) contradicts
\(m(2r)-m(r)=(\Theta+o(1))r\). Using such a radius in (3)
and the monotonicity gives
\[
  0\le m(r)-\Theta r\le Cr^2,\qquad
  \int_{B_r}|N\cdot e_r|^2\,d\mu\le Cr^2,                         \tag{4}
\]
where \(N\) is the interface normal. For the second bound use
\(1-|T\cdot e_r|^2\le2(1-|T\cdot e_r|)\).

Between almost every two radii in \([r/2,r]\) the angular
length on which their labelings disagree is at most
\[
             C\int_{B_r\setminus B_{r/2}}
                         |N\cdot e_r|\,|x|^{-1}\,d\mu
                            \le C\sqrt r .
\]
Indeed count changes along radial segments by coarea for the
angle, then use (4). Dyadic summation gives a unique limiting
angular profile in measure, with error \(O(\sqrt r)\) at good
radii (up to the usual null exceptional set). It has finitely
many jumps, by taking a sequence with \(D=\Theta\) and using
one-dimensional compactness. The cost of its jumps is at
most \(\Theta\) by the triangle inequality, and at least
\(\Theta\) by filling \(B_r\) with its cone: the trace mismatch
costs \(O(r^{3/2})\) and the error of (2) is \(O(r^2)\).
Thus the rescaled partitions converge locally in measure to
this labeled cone, **with convergence of energy measures**.
Indeed the limiting masses on centered balls are exactly the
cone masses by (4), and every weak limit dominates the cone
energy by §1.1. Equivalently one may test centered balls at
continuity radii of that weak limit. No uniqueness theorem for
tangent cones has been assumed.

Fix one jump ray, use distance \(y>0\) along it and coordinate
\(z\) perpendicular to it, and call its limiting lower and
upper labels \(a,b\). There is a tapering neighborhood of
the ray in which the whole interface is described by the
following graphs for \(0<y<y_0\). Set
\[
 \begin{gathered}
 D=c_{ab},\qquad I_{ab}=\{j:c_{aj}+c_{jb}=D\},\\
 0=t_0<t_1<\cdots<t_m=D
 \quad\text{the distinct values of } c_{aj}\ (j\in I_{ab}),
 \qquad \alpha_k=t_k-t_{k-1}.
 \end{gathered}
\]
Every column follows a shortest walk from \(a\) to \(b\),
with positive-width internal labels ordered by increasing
\(c_{aj}\). The cuts of the upper intervals
\(\{c_{a,\mathcal E}\ge t_k\}\) are graphs
\(u_1\le\cdots\le u_m\) with
\[
               u_k(y)=o(y),\qquad
               \operatorname*{ess\,sup}_{0<s<y}|u_k'(s)|
                         \longrightarrow0.                        \tag{5}
\]
The label profiles are locally Lipschitz for length of
disagreement in \(z\), on fixed local transverse strips. In particular in a positive gap
\(u_k<u_{k+1}\) the intermediate label is locally constant
in \(y\), including when several labels have level \(t_k\).

Here are details of the passage to these stacks. Around a
fixed compact segment of a ray away from the vertex in scaled
coordinates the limiting cone is exactly a two-phase straight
interface in a small tube. Use finitely many overlapping
rectangles centered along that segment with parallel axes
and the same transverse strip, whose middle halves in \(y\)
cover the segment. For all sufficiently small rescalings their
collars are pure by §1.2, their frozen energy per horizontal
length tends to \(D\), and the scaled comparison constant
in (2) tends to zero. Thus [S, §§2–5], the rectangle criterion
and its stack conclusion, apply with the **same** frozen metric
\(c\) and arbitrarily small slope bound. The graphs tend
uniformly to zero there by the limit in measure and the
Lipschitz bound. Apply this on segments covering the radial
range from \(1\) to \(2\) with some overlap beyond each end,
and repeat at dyadic scales. After scaling back, the neighboring
descriptions agree on overlaps: all graphs lie in the common
central strip by the uniform smallness, and are defined by the
same thresholds, with the intervening labels fixed by the
profiles. One can therefore restrict to a sector
\(0<y<y_0,\ |z|<\epsilon y\), using fixed small \(\epsilon\)
and pure margins on either side. All other portions of a
sufficiently small punctured ball outside these disjoint ray
sectors are pure locally by the same annular convergence.
This proves (5) and the asserted representation.

## 3. Stationary stack identities

We will also apply the argument recursively to a consecutive
substack with its own endpoint labels, separated from all
remaining sheets above or below by gaps of at least \(c_*y^2\)
for some \(c_*>0\). Outer pure margins in the initial sector
are larger. At each recursive call use the indicated endpoints
as \(a,b\), and their own \(D,I_{ab},t_k,\alpha_k\) as in §2.
This is consistent: a shortest route between two labels of a
given shortest walk can replace that portion, since the total
length remains the endpoint distance. All its labels and levels
belong to the original list between the two endpoint levels,
with the same increments after translation. Levels never used
by any such subroute can be dropped by combining the duplicate
graphs and adding their weights. No new possible intermediate
label of a subroute is thereby lost.

Write \(v_k=u_k'\), \(\zeta_k=v_k/\sqrt{1+v_k^2}\), and use
\(\sum_k\) over \(1,\ldots,m\). At almost every \(y\) coincident
heights have the same derivative. Each actual jump \(i\to j\)
occupies all slots between its two levels, with common height
and velocity, and the sum of the corresponding \(\alpha_k\)
is \(c_{ij}\). Define
\[
 \begin{split}
 H&=\sum_k\alpha_k\sqrt{1-\zeta_k^2},\qquad
 P_*=\sum_k\alpha_k\zeta_k,\qquad
 J=\sum_k\alpha_k u_k\zeta_k,\\
 \Psi(u)&=\sum_{\text{actual jumps }i\to j}
                            (\Pi_j-\Pi_i)u_{ij}.                  \tag{6}
 \end{split}
\]
Here \(u_{ij}\) is the jump height. The last expression
includes the profile's actual labels, not just the heights.
It is continuous and locally Lipschitz in \(y\): in a fixed
local strip it equals a constant minus the integral in \(z\)
of the pressure of the label. The profile map is Lipschitz
in length of disagreement by [S, §5]. Coincident zero-width
events always telescope for this expression.

Stationarity gives on \(0<y<y_0\), in the distributional sense,
\[
   P_*'=\Pi_b-\Pi_a,\qquad (H+\Psi(u))'=0,\qquad
             J'=\sum_k\alpha_k v_k\zeta_k+\Psi(u).               \tag{7}
\]
To verify these identities use vertical velocities \(\phi(y)\),
horizontal velocities \(\phi(y)\), and vertical velocities
\(z\phi(y)\), respectively. Locally cut them off away from the
graphs, where no interfaces from the tested stack remain,
avoiding every other sheet. Such local tests give (7) on the
whole open interval since the stack is separated on compact
subintervals. For the first and third tests the length
variations are \(\int P_*\phi'\) and
\(\int J\phi'+\sum_k\alpha_k v_k\zeta_k\phi\), respectively.
The pressure-weighted area variations are
\(-\int(\Pi_b-\Pi_a)\phi\) and \(-\int\Psi(u)\phi\).
For the horizontal test they are \(\int H\phi'\) for length
and \(-\int\Psi(u)\phi'\) for pressure-weighted area, the
latter by integrating the horizontal divergence over the
vertical profile. These formulas also follow by the interface
flux, with the oriented normal from lower to higher label
proportional to \((-v_k,1)\). There is no assertion of a
separate equation for each coincident slot.

By (5) and (7), with \(\kappa=(\Pi_b-\Pi_a)/D\),
\[
       P_*=D\kappa y,\qquad D-H=\Psi(u).                         \tag{8}
\]
In particular \(\sum_k v_k^2\le C\max_k|u_k|\) a.e. for
small \(y\), since the velocities are small and all slot
weights are positive. For \(M(y)=\sup_{0<s\le y,k}|u_k(s)|\)
this gives \(M(y)\le Cy\sqrt{M(y)}\) by integration from zero.
Consequently
\[
          |u_k(y)|\le Cy^2,\qquad |v_k(y)|\le Cy
                      \quad\text{a.e. for velocities}.           \tag{9}
\]

## 4. A unique second blowup with finitely many possibilities

Put \(t=\log y\), and use dots for derivatives in \(t\). Define
\[
 X_k=u_k/y^2,\qquad W_k=v_k/y,\qquad Z_k=\zeta_k/y,\qquad
                     \dot X_k=W_k-2X_k .
\]
These quantities are bounded by (9); \(Z_k=W_k+O(y^2)\).
Consider the scalar
\[
       L(t)=-2 J/y^3+3\sum_k\alpha_k X_k^2 .
\]
It has a bounded, locally absolutely continuous representative
by (7). Since
\[
   \Psi(u)/y^2=\sum_k\alpha_k W_k^2/2+O(y^2)
\]
by (8) and Taylor expansion, (7) gives
\[
 \begin{split}
 \dot L
 &= -2\sum_k\alpha_k W_k Z_k-2\Psi(u)/y^2
               +6\sum_k\alpha_k X_k Z_k
               +6\sum_k\alpha_k X_k(W_k-2X_k)\\
 &= -3\sum_k\alpha_k |\dot X_k|^2+O(e^{2t}).                     \tag{10}
 \end{split}
\]
No separate differentiability of the momenta is needed at
collisions. Integration yields finite squared derivative
integral on \((-\infty,t_0']\) for any sufficiently negative
\(t_0'\).

For any \(t_i\to-\infty\), pass to a subsequence with
\(X(t_i)\to X^\circ\). On every bounded translated time
interval \(X(t_i+\cdot)\) converges uniformly to this same
constant vector by Cauchy–Schwarz and the vanishing tail
integral; \(Z(t_i+\cdot)\to2X^\circ\) in \(L^2_{\rm loc}\).
Group consecutive slots into maximal blocks of equal values
of \(X^\circ\). On the translated interval \([-1,1]\)
all gaps between distinct blocks are strictly positive for
large \(i\), so the actual labels of these gaps are constant
on that interval and fixed after extraction. Use also \(a,b\)
at the two ends. For each block \(B\) with bounding labels
\(l,h\), vertical stationarity localized to this block gives
\[
   \frac d{dt}\sum_{k\in B}\alpha_k Z_k
           =\Pi_h-\Pi_l-\sum_{k\in B}\alpha_k Z_k .
\]
This only needs the actual positive gaps on the translated
interval, not any uniform physical width. Passing to the
limit in distributions shows
\[
                 X_k^\circ=\frac{\Pi_h-\Pi_l}
                         {2\sum_{\nu\in B}\alpha_\nu}
                 =\frac{\Pi_h-\Pi_l}{2c_{lh}}
                          \qquad (k\in B).                       \tag{11}
\]
The possible vectors form a **finite** set by the finitely
many blocks and labels. The cluster set as \(t\to-\infty\)
is connected: it is the decreasing intersection of the compact
connected closures of the bounded continuous tail images.
Hence there is a single limit \(X^\circ\).

If at least two block values differ, there is a persistent gap
of at least \(c_*y^2\) for all small \(y\), with fixed
intervening label. Each resulting substack is of the type in
§3 and has fewer slots. It remains to settle the case
\[
                     X_k^\circ=\kappa/2\quad\text{for all }k,   \tag{12}
\]
where (11) gives the displayed value. The rest of the proof
shows that in this case the stack is **exactly one arc** on
a sufficiently short outgoing interval.

## 5. Opening a film under (12)

For any label in \(I_{ab}\) set
\[
           \psi_j=\Pi_j-\Pi_a-\kappa c_{aj}.
\]
In particular \(\psi_a=\psi_b=0\). We claim
\[
                         \psi_j\le0\quad(j\in I_{ab}).            \tag{13}
\]
The point here is that the stack need not already be a direct
\(a,b\) contact on a set of positive length.

On \([r,2r]\), with \(u_0(y)=\kappa y^2/2\), (10)–(12) give
\[
   \max_k\|u_k-u_0\|_\infty=o(r^2),\qquad
       \sum_k\int_r^{2r}|v_k-\kappa y|^2\,dy=o(r^3).
\]
Indeed \(W=\dot X+2X\) tends to the constant vector of entries
\(\kappa\) in \(L^2\) on these logarithmically translated
intervals. On this portion the Lagrangian change
\(\Delta P-\Pi\cdot b\) is the change in the integral of
\[
                 \sum_k\alpha_k\sqrt{1+v_k^2}+\Psi(u) .          \tag{14}
\]
This follows by comparing pressure integrals in each column
with fixed outside labels. It holds equally for a substack,
keeping the adjacent stacks unchanged.

Replace the heights by
\((1-\chi(y/r))u_k+\chi(y/r)u_0\), where \(0\le\chi\le1\)
is smooth, compactly supported in \((1,2)\) and equal to
one on a central subinterval. Keep the route and collapse
zero widths. There is no extra seam: the heights remain
ordered and Lipschitz, and wherever a gap has positive width
its label is locally constant. In detail the intermediate
label sets are vertical strips between the ordered graphs
on components of positive gaps; at the ends where a gap
closes the strip width is zero. Their perimeter description
can also be obtained by summing over these countably many
intervals, with finite total graph length and no end segments.
Off the intermediate strips the endpoint labels are given by
the extreme graphs. Thus jumps are exactly the actual
shortened routes a.e., and the slot length expression in
(14) continues to hold. The endpoint margins from §3 remain
positive because the heights moved by \(o(r^2)\).

This preliminary change costs \(o(r^3)\) in (14): the pressure
integral has that error by the height bound, and the new
slopes differ from the old in \(L^2\) norm by \(o(r^{3/2})\),
including the cutoff derivative. The old and new slopes are
\(O(r)\), so the length change is \(o(r^3)\) by the mean
value theorem. On the central interval there is now just the
direct arc at \(u_0\).

If \(\psi_j>0\), take a nonzero nonnegative smooth \(f\)
supported strictly inside that central interval in the scaled
variable, put \(w=\epsilon r^2 f(y/r)\), and insert \(j\)
between the heights
\[
               u_0-\frac{c_{jb}}D w,\qquad
               u_0+\frac{c_{aj}}D w .
\]
Fix \(\epsilon>0\) small, so that any adjacent stacks remain
separated. This is possible by their \(c_*y^2\) clearances,
and the label belongs to the endpoint interval. The change
of \(\Psi\) is exactly \(-\psi_j w\). The length terms have
zero linear change since the weighted slope perturbations
sum to zero, and cost at most \(C\epsilon^2 r^3\) by the
bounded second derivative of \(\sqrt{1+s^2}\).
The full change in (14) is therefore at most
\[
       -\epsilon r^3\psi_j\int f
                       +C\epsilon^2r^3+o(r^3).
\]
All modified columns have changes of area \(O(r^2)\) per
unit horizontal length, so the area vector has change
\(O(r^3)\) and the allowed negative error in (2) is just
\(O(r^6)\). Taking first \(\epsilon\) small and then \(r\)
small gives a contradiction. This proves (13).

## 6. Moving quantiles and monotone prefix momenta

Assume (12), so (13) holds. If \(m=1\), (8) gives (1)
immediately. For \(1\le k<m\) put
\[
               R_k=\sum_{\ell\le k}\alpha_\ell
                                    (\zeta_\ell-\kappa y).
\]
Also \(R_0=R_m=0\). We show that each \(R_k\) has a
nonincreasing representative. In fact, if \(u_k<u_{k+1}\)
with label \(j\) in that gap, the absolutely continuous
derivative there is \(\psi_j\), while any singular part of
the derivative on the whole interval is nonpositive.

Choose a smooth strictly decreasing logistic function
\(\theta_\epsilon(s)=1/(1+\exp(s/\epsilon))\). Define
\(b_\epsilon(y)\) by
\[
             \sum_\ell\alpha_\ell
                    \theta_\epsilon(u_\ell-b_\epsilon)=t_k .
\]
The solution is unique by strict monotonicity and the two
limits. It changes by at most the largest change of any
height by comparison, hence is Lipschitz. Write
\(\theta_\ell=\theta_\epsilon(u_\ell-b_\epsilon)\), with
\(\theta'_\ell\) denoting the derivative of the logistic
function at that argument. Differentiation gives
\[
       \sum_\ell\alpha_\ell\theta'_\ell
                          (v_\ell-b_\epsilon')=0.                \tag{15}
\]
In the vertical stationarity identity use the field
\(\phi(y)\theta_\epsilon(z-b_\epsilon(y))\) for
\(0\le\phi\in C^\infty_c((0,y_0))\), cut off near the tested
stack as in §3. This test is legitimate by smooth
approximation of \(b_\epsilon\) locally with bounded derivatives
and a.e. convergence of its derivatives, for fixed
\(\epsilon\). Each actual graph has bounded slope, so one
can pass under the integrals in \(dy\). Localization can be
done by a partition of unity in \(y\).

For an actual jump \(i\to j\), let \(\theta_{ij}\) denote
its common logistic value on the occupied slots. The
identity is
\[
 \begin{split}
 0={}&\int\phi'\sum_\ell\alpha_\ell
                       (\zeta_\ell-\kappa y)\theta_\ell\\
 &+\int\phi\sum_\ell\alpha_\ell\zeta_\ell\theta'_\ell
                                         (v_\ell-b_\epsilon')\\
 &+\int\phi\sum_{i\to j}(\psi_j-\psi_i)\theta_{ij}.              \tag{16}
 \end{split}
\]
Indeed the tangential derivative of the vertical velocity
is taken along each graph, and the pressure term is the
actual jump difference. The \(\kappa\)-part cancels by
\(\sum\alpha_\ell\theta_\ell=t_k\) and integration by parts.

The second line is nonpositive: use (15) to subtract
\(b_\epsilon'/\sqrt{1+(b_\epsilon')^2}\) from
\(\zeta_\ell\), and use the monotonicity of
\(v/\sqrt{1+v^2}\) and \(\theta'_\ell<0\).
The last line is nonpositive as well. At each internal label
of the walk its coefficient after summation by parts is
the logistic value at the lower jump minus the one at the
upper jump, nonnegative, and the two endpoint \(\psi\)'s
vanish. Use (13).

As \(\epsilon\downarrow0\), the logistic weights fill the
first \(t_k\) units of slot mass. To see this at a given
column, take any limiting weights. If a lower height is not
fully filled then every strictly higher height has zero
limiting weight by the logistic formula. Equal heights have
equal weights, and the total fixes the fractional remainder.
At a.e. column equal heights have equal \(\zeta\), so the
first-line coefficient in (16) tends to \(R_k\), including
at collapsed slots. Dominated convergence of this line and
the two signs show \(\int R_k\phi'\ge0\), as claimed.
On the open set \(u_k<u_{k+1}\), (7) localized to the prefix
gives \(R_k'=\psi_j\) as stated. This argument allows
arbitrary changes among shortest walks and does not assume
a finite collision set.

## 7. Excluding oscillations with trivial second blowup

The nonincreasing \(R_k\) start at zero by (9). Put
\[
        B(y)=-\sum_{k=1}^{m-1}R_k(y),\qquad
        Q(y)=\sum_k\alpha_k(\zeta_k-\kappa y)^2 .
\]
The first is nonnegative and nondecreasing; choose its
monotone representative. There are constants \(0<c<C\)
with
\[
                         c B^2\le Q\le C B^2                    \tag{17}
\]
a.e.: the left inequality is Cauchy–Schwarz, and for the
right use \(\alpha_k(\zeta_k-\kappa y)=R_k-R_{k-1}\)
and the common weak sign of the prefixes.

Let \(\bar u=D^{-1}\sum_k\alpha_k u_k\), and let
\(u_*(0)=0,\ u_*'=\kappa y/\sqrt{1-\kappa^2y^2}\). By
(8) and Taylor's theorem for \(z/\sqrt{1-z^2}\) on a small
fixed neighborhood of zero,
\[
          |\bar u'-u_*'|\le C Q,\qquad
                 |\bar u-u_*|\le C y B(y)^2                     \tag{18}
\]
a.e., since the first-order errors cancel and \(B\) is
nondecreasing. Also
\(D-D\sqrt{1-\kappa^2y^2}=\kappa D u_*\), including
\(\kappa=0\). Concavity with a quadratic modulus for
\(\sqrt{1-z^2}\), and then (8), show
\[
 \begin{split}
 c Q&\le D\sqrt{1-\kappa^2 y^2}-H\\
    &=\kappa D(\bar u-u_*)-\sum_{j}\psi_j w_j .                   \tag{19}
 \end{split}
\]
Here \(w_j\) is the positive width of an actual intermediate
label in this column, zero if absent. Indeed
\(\Psi(u)=\kappa D\bar u-\sum_j\psi_j w_j\) by telescoping
over the walk.

By (17)–(19), at a.e. small \(y\) with \(B(y)>0\) there must
be an actual positive-width gap of some label with
\(\psi_j<0\). Otherwise \(c' B(y)^2\le C y B(y)^2\), impossible
for small \(y\). If there are no negative \(\psi_j\)'s this
already finishes the argument. Otherwise let \(\gamma>0\)
be the smallest strictly positive \(-\psi_j\). On each such
open gap its own prefix contributes at least \(\gamma\)
to \(B'\), and every other prefix contributes a nonnegative
measure. Thus \(B'\ge\gamma\) a.e. wherever \(B>0\) at
small \(y\), with no negative singular part.

If \(B\) were positive arbitrarily close to zero it would
therefore satisfy \(B(y)\ge\gamma y\) for all small positive
\(y\) up to harmless choices at discontinuities. This
contradicts (12) and (10): on translated unit logarithmic
intervals each \(\zeta_k/y=Z_k\) tends in \(L^2\) to
\(\kappa\), whereas (17) would bound
\(\sum_k\alpha_k|Z_k-\kappa|^2\) below by a positive
constant. Hence \(B=0\) on some initial interval. Equations
(17) and (8) force every \(\zeta_k=\kappa y\) there a.e.
All the heights equal \(u_*\), and the whole stack is one
circular arc or segment, as claimed.

## 8. Conclusion

For each outgoing stack either §7 applies or §4 divides it into
strictly smaller stacks along persistent gaps. Each split has
a fixed intervening label and leaves the quadratic margins
needed by §5. Since slot counts strictly decrease, after
finitely many splits and shrinkings each outgoing sector
consists of finitely many distinct circular arcs or segments
emanating from the original point, disjoint for positive
\(y\). Explicitly the final graph is
\((1-\sqrt{1-\kappa^2y^2})/\kappa\) for \(\kappa\ne0\),
zero for \(\kappa=0\), using the final endpoint labels
in \(\kappa\). This proves (1) in the chosen coordinates;
vertical stationarity gives the same formula in any local
graph coordinates with the indicated label order.

Every point of the compact support thus has a neighborhood
with no other possible vertex and only finitely many arcs.
After shrinking, each arc from the center meets each small
centered circle just once. A finite subcover gives finitely
many vertices and arcs globally: away from those centers the
local pieces are regular arcs with constant adjacent labels,
and every connected portion remaining after deleting the
centers meets at least one of the finitely many local
one-sided pieces, subdivided at all selected centers. Ordinary continuation by (1) keeps each
such portion on its circle or line. Integration by parts in
the stationary first variation on this finite network gives
the zero sum of weighted outward tangents, since the interior
curvature terms cancel the area variation and the vertices
carry no area flux. This completes the proof.

## Sources and scope

* [M] F. Morgan, [Immiscible Fluid Clusters in
  \(\mathbb R^2\) and \(\mathbb R^3\)](https://doi.org/10.1307/mmj/1030132292),
  Michigan Math. J. 45 (1998), 441–450, especially §§3–4,
  the remark preceding Theorem 4.3, and Theorem 4.3.
* [S] [Planar wetting without a strict triangle assumption:
  shortest walks in every column](https://github.com/blakestone-x/math/blob/7758342348d0a3f41e94fc7436f5f908a65b6529/Square-Partitions/planar-shortest-walk-wetting-stacks-3518/theorem.md),
  exact manuscript SHA-256
  `3e2a35131576e9398cc3b220486afe2e43a4e3778600125b5dd06f280d7b245c`,
  §§2–5. The comparison constant on a dilated rectangle is
  the original one times the physical length scale.
* [BV] L. Ambrosio, N. Fusco and D. Pallara, [Functions of
  Bounded Variation and Free Discontinuity Problems](https://academic.oup.com/book/53762),
  for the finite-perimeter structure, traces, gluing and slices.
* Compare M. Novack, [Regularity for Minimizers of a Planar
  Partitioning Problem with Cusps](https://arxiv.org/abs/2305.11865),
  with a distinguished wetting phase. The interval in our
  theorem may have multiple internal labels and mutually
  incompatible orders.

A December 17, 2026 literature screen included planar
immiscible clusters, metric triangle equality, nonunique norm
decompositions, wetting, cusps and minimizing networks. The
extension is relative to the cited results, not a historical
priority claim. No uniqueness of the cluster, explicit bound
on the number of vertices, arbitrary-chain theorem, or
variable-price circularity is asserted.
