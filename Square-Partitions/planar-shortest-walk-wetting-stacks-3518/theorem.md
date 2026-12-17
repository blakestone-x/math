# Planar wetting without a strict triangle assumption: shortest walks in every column

## Abstract

A planar perimeter almost-minimizer with arbitrary positive
metric tensions need not exclude labels on shortest wetting
routes. We show that near a typical reduced contact between two
labels, its vertical walks are **shortest for the metric frozen
at that contact**. The order of shared events is forced, but
different columns may follow different shortest routes. All
distance thresholds are Lipschitz graphs with arbitrarily small
Lipschitz bound after shrinking, and the conclusion is uniform
under strict convergence with common comparison constants.
A horizontal time redistribution pays for replacing an unusually
expensive strip, even when the two end walks are incompatible.
No lattice or nonbranching hypothesis is imposed. We also
deduce the existence of pure two-label patches across every
active cut.

## 1. Local problem and statements

On an open planar domain \(U\), let a finite label set carry
positive off-diagonal symmetric metric prices \(c_{ij}(p)\),
locally Lipschitz in position \(p\), with \(c_{ii}=0\).
For a locally finite-perimeter partition \(\mathcal E\) use
the interior weighted perimeter
\[
          P_c(\mathcal E;V)=\sum_{i<j}\int_{\Sigma_{ij}\cap V}
                                            c_{ij}\,d\mathcal H^1
\]
for relatively compact open \(V\), counting interfaces once.
Use a local comparison with volume error:
\[
  P_c(\mathcal E;V)\le P_c(\mathcal F;V)
                   +\Lambda\,|\{\mathcal E\ne\mathcal F\}\cap V| \tag{1}
\]
whenever the change is compactly contained in \(V\) of
sufficiently small diameter. The constants may be local.
Here and below labels are identified up to null sets. This
also applies in interior isothermal coordinates on a smooth
surface, including a positive smooth density: the line element
contributes a common scalar multiplier and local area errors
are comparable. For compact positive-volume minimizers (1)
follows by a fixed system of interior correcting fields. The
volume derivatives span the zero-sum space, since any
annihilator makes a piecewise constant function of labels
distributionally constant. Thus small errors cost \(O(|\{\mathcal E\ne\mathcal F\}|)\) by the inverse function theorem and the
Lipschitz positive prices, testing only cheaper replacements.
No volume preservation of the initial replacement is needed.

**Theorem 1.** For almost every point of \(\Sigma_{ab}\) rotate
and translate coordinates \((y,z)\) to place that point at the
origin with limiting labels \(a\) below and \(b\) above.
Set \(\delta_{ij}=c_{ij}(0)\), \(D=\delta_{ab}\), and
\(T=\{j:\delta_{aj}+\delta_{jb}=D\}\). For every \(\eta>0\)
there is an open rectangle about the origin with pure \(a,b\)
collars at bottom and top and the following properties.

* Only labels of \(T\) occur. The column labeling has a
  representative continuous in \(y\) for the distance given
  by length of disagreement in \(z\). Each column in this
  representative is a shortest walk for \(\delta\) from \(a\)
  to \(b\), omitting zero-width labels.
* List the distinct levels \(\delta_{aj}\), \(j\in T\), as
  \(0=t_0<t_1<\cdots<t_m=D\). For each \(1\le k\le m\)
  the region \(\{\delta_{a,\mathcal E}\ge t_k\}\) is the
  part above a graph \(u_k\), with
  \(u_1\le\cdots\le u_m\) and \(\operatorname{Lip}(u_k)\le\eta\).
  The graphs cover the interface support in the rectangle
  and all pass through the origin.

The same fixed rectangle, endpoint labels, **frozen** metric
and Lipschitz bound work for all sufficiently late members of
a sequence satisfying (1) with common constants and converging
locally in measure and in weighted perimeter measures to
\(\mathcal E\), for the same prices. Their graphs need not
pass through the origin. The conclusions concern shortest
walks for \(\delta\), not necessarily for the prices at the
individual displaced interfaces. Different labels may have
equal frozen levels. The graphs are not asserted to be
differentiable at crossings.

**Theorem 2.** For any nonempty proper subset of labels, if
there is a positive-length interface across that cut in an
open region, then in that region there is an open two-label
graph patch crossing the cut. Its graph is \(C^{1,1}\).
In particular pure two-label patches are dense in the interior
interface support. This is an existence and density statement,
not a uniform lower bound on their radii in a converging
sequence.

## 2. A flat rectangle criterion

Fix a metric \(\delta\), endpoints \(a,b\) and a height ratio
bound \(H/L\le C_0\). In a rectangle \(R=(0,L)\times(-H,H)\)
with pure bottom and top collars of \(a,b\), let \(\mu_0\)
be the frozen weighted perimeter measure and set
\[
             m=(p_y)_\#(\mu_0\!\llcorner R),\qquad
             E=m-D\,dy,\qquad p_y(y,z)=y .
\]
We use \(m,E\) here for horizontal measures. By vertical slicing
and the triangle inequality \(E\ge0\). More explicitly, for
a.e. \(y\) the column has finitely many jumps of weights
\(\delta_{ij}\) summing to at least \(D\). The pushforward
of \(|N_z|\mu_0\) has exactly this sum as density, where \(N\)
is the Euclidean unit normal on the interfaces. In particular
\[
     \int_{p_y^{-1}(J)\cap R}(1-|N_z|)\,d\mu_0\le E(J)
                            \qquad\text{for every Borel }J .     \tag{2}
\]
These are the usual BV slicing and rectifiable coarea
identities, also at changes of actual label pair. Write
\(K\) for a Lipschitz bound for all \(c_{ij}/\delta_{ij}\)
on \(R\), for \(i\ne j\).

**Criterion.** Assume (1) for changes compactly inside \(R\).
For any fixed \(\beta>0\), if
\[
   E((0,L))\le\epsilon L,\qquad
   \max_{i\ne j}\|c_{ij}/\delta_{ij}-1\|_{\infty,R}\le\epsilon,
   \qquad (K+\Lambda)L\le\epsilon,                              \tag{3}
\]
with \(\epsilon>0\) sufficiently small depending only on
\(\delta,\beta,C_0\), then on the middle half of the horizontal
interval one has
\[
                                m\le(D+\beta)\,dy.                \tag{4}
\]

A walk from \(a\) to \(b\) with length greater than \(D\) has
length at least \(D+\gamma\) for some fixed \(\gamma>0\):
there are finitely many walks of length at most \(D+1\) by
the positive minimum edge length. We may decrease \(\beta\)
to be less than \(\gamma\). Call a column good if it has a
shortest walk, the two one-sided vertical-line traces coincide
in length measure with that profile, and \(m\) has no atom
there. Almost every column with density \(dm/dy\le D+\beta\)
is good, by slicing. Traces here mean the labeling seen from
left and right on the vertical segment.

For two good positions \(p<q\) write \(d_z(p,q)\) for the
length on which their profiles differ. Horizontal BV slicing
gives
\[
      d_z(p,q)\le C
           \int_{(p,q)\times(-H,H)} |N_y|\,d\mu_0
                   \le C m((p,q)).                               \tag{5}
\]
Indeed sum the changes of the binary indicators on horizontal
segments between their endpoint traces and divide by two.
The inequality holds at the indicated trace levels by BV
traces on the rectangle, or by taking limits of ordinary
slicing levels. Constants denoted \(C\) below may depend on the
fixed data of the criterion.

## 3. Connecting two good columns at low speed

In any shortest walk the distances of successive labels from
\(a\) strictly increase, since every prefix is shortest.
Thus the labels are distinct and the labels shared between two
walks occur in the same order. Let \(d\) be the length of
disagreement of two good profiles. We may connect these profiles
across any horizontal duration \(l'>0\) by a finite collection
of affine pieces of jump graphs with the following properties:
each interior column has frozen length \(D\), all jump slopes
on affine pieces have modulus at most \(C d/l'\), the traces
on the ends are the two specified profiles, and the same pure
top and bottom collars persist.

In the first third collapse all internal labels not shared
with the second profile, taking their widths linearly to
zero, keeping the bottom label's cut fixed and the widths of
the shared internal labels unchanged. The top label absorbs
the difference. The total removed width is at most \(d\).
At the end, shorten each resulting chain of coincident jumps
to its direct edge. Every such edge has the original subwalk
length because the walk is shortest. Do the reverse construction
in the last third for the other profile. The two remaining lists
on shared labels agree, and the corresponding cut positions
differ by at most \(C d\): the bottom widths and each shared
width originally differed by at most \(d\). In the middle
third interpolate corresponding cut positions linearly. This
preserves order and the two collars. At joins, column traces
agree up to zero-width labels, so no vertical seam is present.
This proves the assertions, including the case of no shared
internal labels. By \(\sqrt{1+s^2}\le 1+s^2/2\) the frozen
cost of the connection is at most
\[
                            D l'+C d^2/l'.                       \tag{6}
\]

## 4. Proof of the criterion

Select good endpoints \(l\in(0,L/4),\ r\in(3L/4,L)\),
possible by (3) for small \(\epsilon\). There may still be singular horizontal charge;
no absolute continuity is assumed. Write
\(m=g\,dy+m^s\) and in \((l,r)\) take the bad set \(B_0\)
to be the union of a Lebesgue-null carrier of \(m^s\) with
the set \(\{g>D+\beta\}\). If (4) fails, then
\(m(B_0)>0\) and
\(E(B_0)\ge[\beta/(D+\beta)]m(B_0)\). Outside \(B_0\)
almost every position for \(m\) is good. Choose a compact
set of good positions in \([l,r]\) including the two endpoints,
with complement \(O\subset(l,r)\) containing \(B_0\) and
\(m(O)\le2m(B_0)\), by inner regularity. Some component
\(J=(p,q)\) of \(O\) then satisfies
\[
        S=m(J)>0,\qquad E(J)=S-D l_0\ge\alpha S,\qquad
        l_0=q-p,\qquad \alpha=\frac{\beta}{4(D+\beta)} .         \tag{7}
\]
Here we used countable additivity of the two measures and
nonnegativity of \(E\). Both endpoints of \(J\) are good.
In particular \(S\le\epsilon L/\alpha\).

Choose a small fixed \(u>0\) with \(u<D\) and set
\(l'=S/u>l_0\). Take \(\epsilon\) small enough that
\(l'<(r-l)/4\). Expand \(J\) to duration \(l'\), borrowing
time by compressing the two remaining intervals inside
\((l,r)\) with the common affine factor
\[
               a_0=\frac{r-l-l'}{r-l-l_0}\in[1/2,1],
                  \qquad 1-a_0\le C l'/L .
\]
More precisely use an increasing piecewise affine map \(\theta\)
fixing \(l,r\), of slope \(l'/l_0\) on \(J\), \(a_0\)
on the tails and identity outside. Its displacement is at
most \(l'\). On the two compressed tails use the transported
labeling under \((y,z)\mapsto(\theta(y),z)\). On the new
interval \(\theta(J)\) use the connection of §3 at the end
profiles of \(J\). The traces match at all four joins, including
when one tail is empty, and the pure collars are unchanged.
Thus the comparison is compactly supported inside \(R\).
The used lines have zero old interface charge.

By (5)–(6), the new middle piece costs at most
\(D l'+C u S\) in the frozen prices. On the tails the
tangential line multiplier for the affine map is
\[
      R_{a_0}(t)=\sqrt{a_0^2 t^2+1-t^2},\qquad t=|N_z|.
\]
For \(1/2\le a_0\le1,\ 0\le t\le1\),
\[
             R_{a_0}(t)\le a_0+C(1-a_0)(1-t).
\]
This follows by integrating the uniformly bounded mixed
derivative, since \(R_1(t)=1\) and \(R_{a_0}(1)=a_0\).
Using (2) and writing \(O_1=(l,p)\cup(q,r)\), the frozen
change on the tails is at most
\[
 \begin{split}
       -(1-a_0)m(O_1)+C(1-a_0) E(O_1)
           &\le -D(l'-l_0)+C\epsilon l'.
 \end{split}
\]
The total frozen change is therefore at most
\(-\alpha S+C u S+C\epsilon l'\).

We check the error in returning to the actual prices, since a
bound by the error on the whole rectangle would not suffice.
For the removed and inserted middle pieces (3) gives a combined
error at most \(C\epsilon(S+l')\). On a tail write
\(w(y,z)=c_{ij}(y,z)/\delta_{ij}\) on an old \(i,j\) interface.
The difference from the frozen change per unit old frozen
measure is
\[
     (w(y,z)-1)(R_{a_0}(t)-1)
            +(w(\theta(y),z)-w(y,z))R_{a_0}(t).
\]
It is bounded in modulus by
\(\epsilon(1-a_0)+K l'\). Since \(m((0,L))\le(D+\epsilon)L\),
the integrated error is \(O(\epsilon l')\).

Finally the disagreement on the new middle interval costs
at most \(2H l'\) in area. On the transported tails, compare
old labels at \(y\) and \(\theta(y)\) using the original
horizontal BV slices. Each horizontal jump can be traversed
only for \(y\) within \(l'\) of that jump. Integration, with
new length multiplier \(a_0\le1\), bounds the disagreement
there by \(C l' m((0,L))\). Thus the volume-error term of (1)
is at most \(C\Lambda L l'\le C\epsilon l'\). Together these
estimates give
\[
                   0\le -\alpha S+C u S+C'\epsilon(S+l').
\]
Taking first \(u\) small depending only on fixed data, then
\(\epsilon\) small with \(l'=S/u\), is impossible. This proves
(4), including absence of all singular projection charge on
the middle half.

## 5. The stack and its stability

Take \(\beta<\gamma\). By (4), almost every column on the
middle half is a shortest walk. The excess estimate also
makes the profiles Lipschitz. Indeed by Cauchy–Schwarz,
\(|N_y|^2\le2(1-|N_z|)\) and (2),
\[
          \int_{p_y^{-1}(J)\cap R}|N_y|\,d\mu_0
                   \le\sqrt{2m(J)E(J)}\le
                          \sqrt{2(D+\beta)\beta}\,|J|
\]
for intervals in the middle half. Thus (5) gives a
\(C\sqrt\beta\)-Lipschitz map from the good positions into
the profiles with length-of-disagreement distance. Shortest
profiles with the prescribed collars form a compact space in
this distance: there are finitely many shortest label lists
and compact simplices of cut positions, with coincident cuts
shortened using the triangle equalities. So this map extends to
every position. Every level from Theorem 1 now gives an upper
interval in each column by shortestness, and its length is
Lipschitz with the same bound because a change in the bit
requires a change of label. This gives the claimed ordered
graphs after taking \(\beta\) sufficiently small. In particular
the profile formulation does not allow hidden lateral seams:
off the graphs the local label is constant. To see this,
on a small connected box missing the graphs there are no
vertical jumps; the labeling of its full vertical segment at
each horizontal position is a single label and varies
continuously in the profile metric, so is constant. Conversely
each graph belongs to the support since its own threshold
changes across it.

At almost every reduced \(a,b\) contact, the two labels have
the asserted half-plane blowup and the weighted perimeter
measure blows up to \(D\) times length on the separating line
for \(D=c_{ab}(0)\). These are the standard rectifiability and
differentiation properties of the finitely many pair interfaces.
In shrinking squares centered at this point the metric prices
are uniformly close to their frozen values, and
\(m((0,L))=(D+o(1))L\) after shifting the horizontal origin
as in §2. We record the small purity argument for obtaining
actual collars. In a ball of small radius \(t\) let \(v(t)\)
be the area outside some label \(i\). Replacing the ball by
\(i\) gives at good radii
\[
          v(t)^{1/2}\le C(P_c(\mathcal E;B_t)+v'(t))
                                  \le C'(v'(t)+\Lambda v(t)).
\]
This uses planar isoperimetry on the truncated non-\(i\) set
and the seam estimate from (1). Absorb the volume term for
small radii. If \(v(r/2)>0\) then integration gives
\(v(r)\ge c r^2\). In the lower and upper square collars,
balls of radii proportional to the side length lie strictly in
the corresponding limiting half-planes, using a slightly
enlarged square. Their minority volumes are \(o(L^2)\) by the
blowup. The estimate therefore gives pure collars, using a
finite covering at that scale.

Choose a sufficiently small square with strict room in (3)
and in the collar comparison, and whose boundary carries no
limiting perimeter measure. At late stages of the convergent
family the same collar comparisons hold by convergence in
measure. The upper cost bound in (3) for the frozen measure
also holds: in a small square every price ratio differs
from one by \(O(L)\), and the actual costs converge there.
The constants in the estimates are common. Thus the criterion
and its consequences work on a fixed rectangle for the limit
and the late family. Each limiting graph passes through the
origin because every threshold separates the two blowup
labels. This proves Theorem 1.

## 6. Pure patches across every cut

Fix a cut with positive interface length in an open region.
Choose a small subregion with a positive amount of that
interface on which all prices vary by less than one quarter
of a common positive lower bound for off-diagonal prices.
Among pairs crossing the cut with positive length in this
subregion choose one of least price at a fixed reference
point there. Apply Theorem 1 at a typical point of this pair
in the subregion, keeping the rectangle inside it.

If a positive measure of columns used a walk with at least
two jumps, some edge of such a walk crossing the cut would
occur on a positive measure of columns, by finiteness.
Slicing gives a positive-length actual interface of that pair.
Its price at the chosen contact is at least one minimum
off-diagonal price **less** than the direct price there, since
the walk is shortest and contains at least one other jump.
It is thus still cheaper at the reference point, contrary
to the selection. So almost every column uses just the direct
edge, giving an open binary graph patch. On its smaller
subpatches the graph \(u\) is \(C^{1,1}\): testing compact
vertical variations in (1) for the integrand
\(c_{ab}(y,u)\sqrt{1+u'^2}\), the height variation and the
area error are bounded by \(C\int|\phi|\) per unit time by
Lipschitz prices and bounded slopes. Taking both signs gives
\[
           \left|\int c_{ab}(y,u)
                       \frac{u'}{\sqrt{1+u'^2}}\,\phi'\,dy\right|
                                          \le C\int|\phi|\,dy.
\]
The coefficient is therefore Lipschitz; divide by the
positive Lipschitz price and invert the slope map on the
bounded range. Every open region meeting the interior
interface support contains a pair of positive length and
hence a usable cut. This proves Theorem 2.

## Context and limits

* For the finite-perimeter structure, traces, change of
  variables and slicing used here see L. Ambrosio, N. Fusco
  and D. Pallara, [Functions of Bounded Variation and Free
  Discontinuity Problems](https://academic.oup.com/book/53762).
* G. P. Leonardi, [Infiltrations in immiscible fluids systems](https://doi.org/10.1017/S0308210500000937),
  treats a strict triangularity setting. In the present problem
  the shortest intermediate labels need not disappear.
* Compare M. Novack, [Regularity for Minimizers of a Planar
  Partitioning Problem with Cusps](https://arxiv.org/abs/2305.11865),
  for a distinguished wetting phase and stronger regularity in
  that different problem. Compare also [Area Quasi-minimizing
  Partitions with a Graphical Constraint](https://doi.org/10.1007/s00332-022-09852-3),
  where a graphical constraint is imposed.
* The [ideal-interval approach](https://github.com/blakestone-x/math/blob/f3eaba66a5bddd3f16814e18717d263c8bb9deb4/Square-Partitions/branching-ideal-wetting-thin-products-3505/theorem.md)
  instead treats special metric intervals in arbitrary
  dimensions by individual threshold variations. No such
  variation or resulting separate curvature bound is assumed
  here.

A December 17, 2026 literature check included planar partitions,
wetting, weak triangle inequalities and infiltration. No
priority or external review claim is made. These are local
interior results, not a classification of singularities or a
thin-product theorem for general variable tensions.
