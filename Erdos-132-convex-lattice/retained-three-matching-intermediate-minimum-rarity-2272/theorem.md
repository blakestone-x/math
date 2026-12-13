# Three retained diameters and minimum-distance rarity

Let n distinct planar sites have largest three distinct distances
D>1>d. Write m for the minimum distance, δ=1−d², and μ for
multiplicity on unordered pairs. Call the endpoints of diameters
active. In each fan of diameter mates, omit the mates strictly
intermediate between the extremes in angular order. They are leaves;
the remaining active sites and their diameter edges are called
**retained**. All counts of distances concern the original set.

**Theorem.** Suppose there are three pairwise vertex-disjoint
retained diameter edges (additional edges among their endpoints
are allowed), and
$$
       D\le 6/5,\qquad m<D-1,\qquad \delta/m+m>\sqrt3.            \tag{1}
$$
If μ(1)>n, then μ(m)≤n. Thus at least two distinct lengths are
rare (occur at most n times), using the diameter and either one
or m. Neither strict test in (1) is asserted with equality.

**Corollary.** The D bound and the retained matching condition
are automatic in any of the following diameter graphs, ignoring
isolates:

1. at least three nontrivial components;
2. two tree components, at least one not a star;
3. one tree with graph diameter at least six;
4. an odd cycle of length at least nine, with any additional
   pendant leaves for which the indicated diameter graph occurs.

Indeed, intermediate mates have degree one, so the nonleaves of a
tree form the interior of its retained path; its length equals the
original graph diameter. A component consisting of one edge retains
both ends. All cycle vertices survive. See the fan order of
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md)
and the path description in
[2101 §1](../high-deficit-forest-induced-budget-2101/theorem.md)
before any deficit assumption. Take one diameter in each of three
components; two disjoint edges 12,34 along the nonstar's path and
one edge in the other tree; edges 12,34,67 along the long path;
or edges 12,45,78 of the cycle, respectively. At most one pair
of chosen edges admits any cross-diameter link, and that pair
has just one. Orient two diameter vectors according to each
successive gap ω of their directions modulo π. Their sum has norm
$2D\cos(\omega/2)$; interchanging heads bounds this by two except
for the possible linked pair, where the bound is D+1. Thus
$4\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi$.
At D=6/5 the angles exceed .584 and .409 respectively (cosine
series through degree six), already impossible.

We extend the proof of
[T, 2260](../three-component-intermediate-minimum-rarity-2260/theorem.md).
The changes concern avoiding a prescribed support pair, a possible
unit contact across the end of a six-vertex path, and larger
angular allowances for mixed contacts. A matching alone does
**not** guarantee a diameter having both endpoints within one of
two prescribed active supports. We do not use such a guarantee.

## 1. Ledger and supported minimum pairs

Let A be the active set, B the other sites with a unit neighbor
(active or not), I the remaining sites, of sizes a,b,i. Count
minimum pairs within or across classes by e, once per pair.
A support of E in B is **any** of its unit neighbors. Unit
pairs within B are cuts. Let v count the sites in B with at
least two active supports and no inactive support. Write L for
the sum over all active sites of the number of their leaf mates
in excess of one (zero when none). Assume λ=μ(1)−n≥1. We have
$$
\begin{split}
 0<m<.2,\qquad &\delta>m(\sqrt3-m)>4m^2,\qquad\delta/m>D,\\
 \#\{\text{minimum pairs touching A}\}&\le L,\qquad
                2i+2\lambda\le v+a-2L.                        \tag{2}
\end{split}
$$
The last line is exactly the original-site ledger of
[2257 §§1–2](../strict-separation-shortest-distance-rarity-2257/theorem.md)
as used in T §1: the first inequality requires m<D−1 and the
second D≤√2, not m<1−d. In particular the minimum pairs touching
A are all sibling leaves. The diameter count is at most n by
the diameter order in 1964.

Every support disk contains B∪I and strictly exposes its supported
site there. A minimum neighbor U in I of E in B must satisfy
$\angle XEU<\pi/6$ for every support X, since XU≤d. Thus E has
at most one such neighbor. For a minimum pair E,F within B, their
support sets are comparable by inclusion, as in T §2: projections
of two exclusive witnesses on the line EF would differ by at least
δ/m>D. Two B sites cannot share two supports since the unit
circle intersections at center distance ≤D are separated by
at least $\sqrt{4-D^2}>1$.

If the support sets differ, name the common support Y, and let X
be any additional support of E. As XF≤d, putting γ=2 asin(m/2),
$$
 \angle XEF<\pi/6,\qquad \angle YEF=\pi/2-\gamma/2,\qquad
 XY>2\sin(\pi/6-\gamma/4)\ge 1-\gamma/2>d .
$$
Here γ/2<.51m by the derivative on [0,.1] and
$d^2<1-\sqrt3m+m^2<(1-.6m)^2$.

If at most one of X,Y is active, there is a retained matching
edge with both ends within one of both. Indeed an active support
is retained: the intermediate mates lie strictly inside any
unit disk containing the fan extremes, by clipping their diameter
circle to a short arc. A retained site has at most two retained
mates, so those mates meet at most two chosen edges. The surviving
edge is also within one of E. By the three-disk cap of
[2143 §1](../three-unit-disks-unsupported-minimum-contacts-2143/theorem.md)
it cannot have length D if XY≥1, a contradiction. Thus both X,Y
are active and this applies to every extra X.

Active supports of E must be consecutive retained letters.
For detail, the active unit disks have a strict feasible bounding-box
center since D<√2. Each retained center Z has a positive boundary
arc: choose a retained mate P violating only this disk or, if P
has a second retained mate R, use $F_0=(1-l)P+lR$ with $l=1-1/D$.
Then $F_0 R=1$, $F_0 Z^2=1+lRZ^2$, and $F_0 V^2\le1-l+l^2D^2<1$ at
every remaining retained center V other than P,R,Z. Interpolate
to the strict center as in
[2265 §2](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md).
The connected positive arcs are in center order since at an arc
interior the reversed outward normal strictly exposes the center;
three tight normals in a strict semicircle would prevent the
middle one from having a local arc. So E has exactly these two
supports and lies on their unique junction.

Some retained diameter avoids X,Y as **endpoints**. It cannot
cross the side XY of the retained polygon. This excludes XY=D,
and XY=1 forces both crossing diagonals to be diameters by strict
diagonal sums. In particular every retained edge avoiding X,Y
would give a three-edge diameter path from X to Y. There is at
most one: two such edges and their links give a four- or six-cycle.
An even cycle cannot occur, since along the alternate path between
the endpoints of one cycle edge the internal vertices must
alternate sides of that edge by crossing; the two end vertices of
that internal list must lie on the same side by crossing of the
first and last path edges. This requires odd cycle length.

Hence the retained graph is connected (a further component would
give an impossible three-edge path), and has at most five edges:
at most four incident with X,Y. With maximum degree two, no even cycle, and a
three-edge matching it can only be the six-vertex path. In this
path the only consecutive retained letters at graph distance three
are its second and fifth vertices, by the order 1,3,5,2,4,6.
There is at most one such exceptional E. It has no cut incident,
and no cut elsewhere can exist: a cut crosses each disjoint unit
or diameter by the strict same-side lens test of
[2265, cut ledger](../connected-diameter-trees-weak-minimum-gap-2265/cuts.md).
Thus X,Y would lie on opposite sides by their odd path but both
would have to be opposite E. At each common support Y the unit
arc is clipped by the other disk to an arc with endpoint E,
permitting only one minimum neighbor there. Consequently
$$
 e(B,B)\le b-v+2
$$
in the exceptional case, counting at most one edge per site in
the lists having a unique support, then the two possible edges
to E. Without an exceptional E, all B-internal minimum pairs
join unique-support sites of the same support, and
$$
                   e(B,B)\le b-v-C,                           \tag{3}
$$
where C counts path components, including singleton paths, in
these unique-support lists as in T §2. Indeed the sites on each
unit circle span at most π/3 by the B diameter, so the minimum
edges are just consecutive γ-steps.

## 2. No triple of B contacts at U in I

For two B sites E,F at m from U sharing a support X, set
$l=EF\in[m,2m]$, $\alpha=\arcsin(l/(2m))$. X and U are on
the same side of EF since $\sqrt{1-l^2/4}>d\ge XU$. As in T §3,
$$
 \beta=\angle XEU=\alpha-\arcsin(l/2)
      \in[\pi/6-\gamma/2,\pi/6),\qquad
 \pi/6\le\alpha<\pi/6+\arcsin m<\pi/4 .                       \tag{4}
$$
Use monotonicity in l and the support cone. In particular l<√2 m.
UE,UF deviate by ±α from the direction opposite UX.

Suppose G in B is a third neighbor of U, with support Y. It
cannot share X since the circles at X,U already meet at E,F.
If YE,YF≤d, the angle of UX,UY is at most $2\arcsin(3/4)$
using XU,YU≥1−m and XY≤D. Thus one of UE,UF makes an angle
with the direction opposite UY of cosine greater than 1/3:
choose the deviation α on that side and use
$$
 \cos(2\arcsin(3/4)-\pi/6)=(3\sqrt7-\sqrt3)/16>1/3
$$
and $\cos\alpha>1/\sqrt2$. Its squared distance to Y is at least
$(1-m)^2+m^2+2m(1-m)/3>d^2$, impossible.

It remains to consider a common contact, say YE=1. The pairs
E,F and E,G at U have gaps in $[\pi/3,\pi/2)$ by (4), on
opposite sides of UE by minimum separation. EX,EY flank EU:
for each pair the ray to its support lies opposite the ray
to the other B site across EU, since $\angle XEF=\pi/2-\arcsin(l/2)$
is larger than either $\angle XEU$ or $\angle UEF=\pi/2-\alpha$.
Thus for $\beta'=\angle YEU$ and $\theta=\beta+\beta'$ we have
$\pi/3-\gamma\le\theta<\pi/3$, giving $XY<1$, so $XY\le d$.
Also $YF\le d$ by the two-circle intersection test.

Swap the two pairs if necessary to have $\beta\le\beta'$.
Put
$$
 s=1-\sqrt3m+m^2,\quad \beta_*=\arcsin(\sqrt s/2),\quad
 c=\cos\beta_*,\quad L_*=1-2mc+m^2.
$$
Here $1/2<s<1$, $\beta\le\theta/2<\beta_*<\pi/6$. From (4),
$\sin(\alpha-\beta)=m\sin\alpha$, whence
$$
 l=\frac{2m\sin\beta}{\sqrt{1-2m\cos\beta+m^2}}
      \le l_*=\frac{m\sqrt{s}}{\sqrt{L_*}}\le 1.25m.
$$
The derivative has the sign of $(\cos\beta-m)(1-m\cos\beta)>0$.
Now
$$
 YF^2=1+l^2-2l\sin(\theta+\arcsin(l/2)).
$$
This decreases in both l and θ all the way to $l_*,2\beta_*$:
the sine argument stays between π/4 and π/2 since γ<.21 and
$l_*\le.25$, with sine larger than l. Substitution gives
$$
 YF^2\ge 1-\frac{2ms(c-m)}{L_*}
      =s+\frac{m(\sqrt3+ms-2c)}{L_*}>s>d^2.
$$
Indeed $2c-\sqrt3=(\sqrt3m-m^2)/(2c+\sqrt3)<m/2$. This rules
out the common contact without requiring a diameter witness
avoiding both X,Y.

For two B neighbors E,F with incomparable supports choose
exclusive witnesses X,Y respectively, and call the pair **wide**.
Their chosen outward normals E−X,F−Y have smaller angle θ satisfying
$$
           \pi/3<\theta<2\arcsin(4/5)<2\pi/3 .                 \tag{5}
$$
The upper bound follows from $D+l<1.6$. For the lower, XF,YE≤d
give opposite projections of magnitude at least
$(\delta+l^2)/(2l)$ on the chord direction. If θ≤π/3, the two
support cones force $l\le\sqrt3m$, so the normal difference has
norm at least $\delta/l+l\ge\delta/(\sqrt3m)+\sqrt3m>1$
by (1),(2). This proves (5). A triple with pairwise disjoint
support sets would give three normals with all angular gaps as
in (5), impossible: unwrap at one and the extremes must also be
within 2π/3, not separated by a long arc ≥4π/3. This completes
the proof that each I site has at most two B contacts.

We can now finish the exceptional path case of §1. Write
$u=a-6$, so $L\le u$ (one retained leaf per terminal fan, none
at internal splits). No cuts gives
$i+\lambda\le5-a+v=v-1-u$ by the active mark bound of 2265 §1.
Since v≤6, we have i≤4. Therefore
$$
 \mu(m)-n\le u+b-v+2+2i+\binom i2-n
           =-4-v+i+\binom i2\le\binom i2-6\le0 .
$$

## 3. The wider normal arcs

Assume henceforth that no exception occurred, so (3) holds.
For each I site having two B neighbors, fix the two normals
as in (5) for a wide pair and at their shared support for
a **linked** pair (comparable support sets). These pairs
have disjoint endpoints by §1. Normals chosen at B follow
cyclic hull order by strict exposure against B∪I.

We need to recover the disjointness of the short normal arcs
of wide pairs in T §4. The previous blanket three-step bound
is not used. If two such arcs were nested, write the endpoints
of the outer one as E,F in positive arc order and the inner
ones as E′,F′ in that order. Use the positive tangent at the
midpoint normal of the outer arc as projection axis. The
chords EE′ and F′F each project by at least $m\cos(\theta/2)$:
their directions are between the two respective positive
tangents, by the strict signs against their endpoint normals.
For the inner chord of length $l'$ its direction is **inside**
both its endpoint tangents by an angular margin at least
$$
 \arcsin\!\left(\frac{\delta+(l')^2}{2l'}\right)
       \ge\arcsin\!\left(\frac{\delta}{4m}+m\right)
       >\arcsin(\sqrt3/4)=:\eta .
$$
Indeed its scalar products with the endpoint normals, after
normalizing the chord, have opposite signs and magnitude at
least the first sine argument by exclusivity. Also $l'\le2m<\sqrt\delta$.
In particular its angle to the projection axis is at most
$\theta/2-\eta$; no midpoint alignment is assumed. The total
projection is greater than
$$
 m\left(\frac65+\cos(\arcsin(4/5)-\eta)\right)
   =m\left(\frac65+\frac{3\sqrt{13}+4\sqrt3}{20}\right)>2m,
$$
contradicting EF≤2m.

Partial overlap alternates the four B endpoints and forces
crossing of their disjoint paths through their respective I
neighbors, which is impossible at minimum distance. As in T §4
the paths may be continued at B to an enclosing circle in the
same order; when there are four such strict extreme points the
hull has interior. Thus the wide arcs are disjoint, so there
are at most five by (5).

## 4. Transfer of the remaining face count

We detail the interface to T §§4–6, at commit
b11c292d7e896a6fcf0cfe96b1cc0e54642e68cb. A linked pair still
has a common support with a singleton endpoint by §1. Linked
pairs and within-list minimum steps are consecutive in B order
along the short arc of their common normals: chord length <√2 m
and normal spread ≤2 asin m imply that even two intervening
steps would project at least $2m\sqrt{1-m^2}>\sqrt2m$.
Each support list lies within π/3 and only its extreme positions
can have additional supports by strict open arc clipping.

Thus the linked-pair charging of T §5 applies. It uses only
these list facts, disjointness of contacts at B, (4), and the
strict π/6 support cones. Its skipped-step inequality remains
strict on the enlarged range $0<\gamma<.21$: the derivative of
$2\cos(\gamma/2)-2\sin(\pi/6-3\gamma/4)$ is positive there and
the value at zero is one. The relevant sine arguments
$\pi/6+\tau/2,\pi/6-3\gamma/2-\tau/2$ stay in the increasing
range for skipped angle $\tau\le\pi/3$, and their average is
positive. Therefore the number of linked pairs is at most C
plus the number of distinct marked cyclic steps of touched B
sites, each such step joining two singleton sites on a common
support list with anchors in I strictly more than m apart.

In T §6 the added surrounding cycle and Euler count use no
angular constants except these: in the two-step face with
zero I traversals, two marks on one support contradict linked
consecutiveness, and two marks on different supports would
total less than $2(2\pi/3)+2(\pi/3)=2\pi$ by disjointness
and (5). All other face charges depend just on the spoke
degrees proved above and planarity. Hence the same inequality
(10) of T holds, also when at most two B sites are touched:
$$
                    e(I,I)+e(B,I)\le3i+C+2.
$$
Combining with (2),(3) gives
$\mu(m)\le L+b-v+3i+2\le n-L-2\lambda+2\le n$, as claimed.
$\square$

The [supplementary checks](verify.py) use exact rational
inequalities and small abstract graphs. Run python3 -IB verify.py
and compare [replay.txt](replay.txt). The proof does not depend
on a finite search over configurations.
