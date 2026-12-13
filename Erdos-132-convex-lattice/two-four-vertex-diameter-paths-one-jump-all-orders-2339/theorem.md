# Two four-vertex diameter paths and one occupied jump, at arbitrary order

Let $n$ distinct planar sites have as their entire diameter graph two
disjoint four-vertex paths and arbitrary isolates. Normalize the three
largest lengths to $D>1>d$, write $\mu$ for unordered multiplicity, and set
$$
             p=D^2-1,\qquad \delta=1-d^2,\qquad \sigma=D-1.
$$
A **cut** is a unit pair of diameter isolates. Suppose at least one
cut exists and all cuts join the same pair of opposite open gaps
between the paths (one occupied jump, defined precisely in §1).

**Theorem.** If $\delta\le p$ and $\mu(1)>n$, then
$$
                 \mu(1)+\mu(d)\le 2n+1,\qquad \mu(d)\le n.
$$
There is no condition on the minimum, hull size, or which seam
junctions are sites.

**Corollary.** Under these graph and cut hypotheses, at every deficit
two distinct lengths occur at most $n$ times each. Indeed the diameter
has six pairs. For $\delta>p$ use the general forest theorem [2160](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/all-high-deficit-diameter-forests-2160/theorem.md),
not a claim of a joint bound at that deficit. Here $n\ge10$ and a low
length exists by §1.

This is a computer-assisted proof. We use local arguments of
[2206](../two-components-hinge-star-both-jumps-2206/theorem.md), [2210](../two-diameter-stars-one-occupied-jump-2210/theorem.md) and [2225](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/two-components-hinge-star-one-jump-2225/theorem.md), not their conclusions for different graphs.
The accounting allows a fourth defect, controls the unsupported
contacts without an order floor, and uses opposing shifted contacts
and a signed hinge comparison to finish the two-path case.

## 1. Order, scale and budget

Call diameter endpoints active, lengths at least one high and lengths
below one low. Use [1960](../unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 on the original sites. A cut crosses
each diameter and each disjoint unit pair. The actives and all cut
sites form a strict polygon $H$ by their diameter or cut-partner
disks. A cut splits both paths into two and two on its forward chains.
The disjoint matching diameters cross, hence match equal positions
on the two chains. Each middle diameter joins consecutive matching
positions: otherwise it would skip a disjoint matching diameter
instead of crossing it. Thus each path has two opposite two-letter
blocks. The two pairs of opposite gaps between successive paths
are the jumps; each cut joins the two gaps of a jump.

Choose the component before the occupied jump, exchanging chains
so that its first block begins with the terminal $P$. Then $H$ has
cyclic order
$$
                P,\ Q,\ [X],\ A,\ B,\ U,\ V,\ [Y],\ C,\ F .
$$
Both bracketed lists are nonempty; subscripts $f,e$ mean first
and last, possibly equal. Pair names also denote lengths. The
diameters are $PU,UQ,QV,AC,BF$, and $BC$ in tag 0 or $AF$ in
tag 1. The occupied jump has closed lists $Q[X]A$ and $V[Y]C$;
the vacant sides are $FP,BU$. The four seams are $PQ,UV,AB,CF$.

The cut cells on $X$ by $Y$ form a monotone staircase from
first-first to last-last. Consecutive steps advance either index by
one or both by one, by crossing and coverage. With $c$ cut sites
and $\ell$ simultaneous steps there are $c-1-\ell$ cuts. By the
original mark rule the only active-to-cut unit opportunities (arms) are
$$
                    QY_f,\quad VX_f,\quad AY_e,\quad CX_e.
$$
Write $f$ as a count for the missing arms. The only possible active
units are the vacant legs $BP,FU$ and the two unused path corners
$PV$ and $AF$ (tag 0) or $BC$ (tag 1). Write $e,v$ for the counts
of marked (unit) legs and corners respectively. In particular all
$H$ sides are low, and $QA,AV,VC,CQ$ are low.

The quadrilateral $Q,A,V,C$ has both diagonals $D$, so the
midpoint identity gives $2D^2\le4d^2$. Also $D<1.09$ by the
five-direction argument of [2287](../n19-two-four-vertex-diameter-paths-high-hull-with-cuts-2287/theorem.md) §1, independent of population.
Indeed, for the four matching diameters and a cut, exchanging
heads preserves a vector sum. Between two diameters at smaller
line angle $\theta$ the sum has norm $2D\cos(\theta/2)$ bounded
by $D+1$ in the same path and two across paths. For a diameter and
a cut, $D^2+1+2D\cos\theta\le4$. The five projective gaps include
two at the cut and at least one between paths. At $D\ge1.09$ they
would sum to more than $4(.288)+2(.409)+2(.589)>\pi$, by the
cosine bounds there. Consequently, assuming $\delta\le p$,
$$
 0<\delta\le p<.19,\qquad D^2\le 2d^2<1+d^2,\qquad p+2\delta\le1.       \tag{1}
$$

Let $\mathcal K$ be the intersection of the active unit disks.
Its interior contains the midpoint of a cut. By [2255](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2, every
active circle has a positive arc on its boundary, since there is
no interior mate in any diameter fan. There are no triple tight
points. The arcs occur in active order: the negatives of their
outward normals strictly expose the centers in their polygon.
Thus each consecutive active pair has one junction, the common
endpoint of its two arcs.

Among sites not in the vertex set of $H$, let $I$ consist of the
$i$ sites with no high partner.
The rest $E$ have only active unit partners (supports); they are
$s$ singles in open arcs and $j$ doubles at junctions. Say a
junction is selected if it is such a double. Both supports must
lie on the same side of every cut by crossing. Thus only the
four seams and two vacant sides can be selected. Assume now
$\mu(1)>n$. Then
$$
\begin{aligned}
 n&=8+c+s+j+i,\\
 \mu(1)&=e+v+c+3-\ell-f+s+2j,\\
 r&:=e+v-(6-j)-f,\qquad i+\ell\le r\le4,\\
 \mu(1)-n-1&=r-i-\ell.                                             \tag{2}
\end{aligned}
$$

## 2. Visible and supported targets

A tie means distance $d$. We detail the local tests to identify
exactly what is transferred from 2225 §2.

**Junctions.** At a seam of span $x$ with common mate $O$, place
its ends at $(\mp x/2,0)$ and write
$$
 O=(0,H_1),\qquad J=(0,H_0),\qquad
 H_1=\sqrt{D^2-x^2/4},\quad H_0=\sqrt{1-x^2/4}.
$$
The junction is $J$ since the other intersection misses the disk
at $O$. Every point within one of both ends is strictly closer to
$J$ than to $O$ by its height $\le H_0$. Thus $J$ sees all of
$\mathcal K$ within one and also all actives by $J\in\mathcal K$.
Every active vertex has such a unit-scale witness; each cut
vertex has a cut partner. This visibility will also hold for the
actives when one virtual junction is adjoined.

If $e\ge1$, the junction on either vacant side is controlled by
both opposite vertices. Namely, for a site $Z$ distinct from and
within one of both side ends, its distance to the junction is
strictly less than the larger distance to the opposite vertices.
Use 2210 (3): for side $a b$, opposite $g h$ with $ag=bh=D$ and
$ah=1$, the unit step from $a$ toward $g$ is strictly within one
of $b$ by convexity, whereas $h$ is outside. The rays toward
$b,g,h$ occur in order; the junction is strictly between the
step and $h$ on the short arc. All these rays and $aZ$ are acute
to $ag$ by the diameter and unit bounds, so the distance to $Z$
is strictly below the larger endpoint distance there. Extending
the step to $g$ does not decrease its distance to $Z$. Reflect if
$b g=1$ instead. For seams the single controller is $O$ above.
We give a vacant junction no controller when $e=0$.

**Exterior and flank tests.** An $E$ or $I$ point in the closed
exterior half-plane of an $H$ side sees both endpoints strictly
closer than the side length. On a seam or between consecutive cut
sites sharing a partner use an inner equidistant witness at
radius at least one: in the midpoint frame the exterior point
lies in the disk with the side as diameter and differs from both
ends. Otherwise use [1963](../matching-junction-locality-1963/theorem.md) comparison (1), with two inner witnesses
at least one from their own ends, within one of each other, of
the opposite ends and of the tested point. On vacant sides take
the opposite matching mates, at active-to-cut sides the facing
mate and opposite cut partner, and across a simultaneous step
the cut partners at its two cells. For the active polygon and
any point of $\mathcal K$ use opposite mates also across the
occupied gaps. All actual unit rays to $E$ at an active therefore
lie inside the open $H$ angle.

At an $H$ pin the high neighbors in $H$ are consecutive: its mate
block with possible extensions, or its cut interval and possible
arms. At an $E$ pin the high block consists of the supports.
By the [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) acute scan and (1), each $H$ target at $d$ must
immediately flank this block. Indeed start at a diameter ray for
an active and a unit ray otherwise. The target ray is acute to it
and no intervening visible low vertex can precede a target at
least as far. For an exterior pin the facing sides (including
tangencies) lose their ends as targets at least $d$ by the exterior
comparison; the far chain is in angular order. Use cyclic order
inside and the inward semicircle on a side. Test $H$ pairs at
both ends.

**Ordered unit lists.** At each active $W$ read its unit rays
from the direction of its $H$ successor toward its predecessor,
inside the polygon angle. The order, skipping absent entries, is
the high extension before the mate block, the selected predecessor
junction, the $W$-singles, the selected successor junction, then
the extension after the block. Indeed distance on this circle to
the predecessor decreases strictly and to the successor increases
strictly. A preceding active extension sees the predecessor at
$D$, a cut extension sees its predecessor cut site at one, whereas
$E$ sees a cut site below one. Reverse for the other extension.
Use the same comparison in the active polygon angle to bound
singles by virtual junctions when a side has no intervening cut.
At a present arm the actual arm endpoint bounds that end of the
singles list, since its opposite cut partner is the neighboring
$H$ vertex on that side.

For a proposed tie erase in every unit list containing either end
the entries high to the other. The tested end must be first or
last among survivors: the $d$-disk clips the short unit arc with
strict interior between any two surviving positions. If the other
end is the predecessor it must be first; for successor, last.
In particular only the first and last singles at each center can
matter: all singles there survive for any target distinct from
the center. Retain these extremes, counting a singleton once, for
a total $s'\le s$.

**Controller and cut tests.** A selected controlled junction can
tie a target only if some support is at diameter from the target
or some controller is high to it. A single tying an $E$ target
needs at least one bounding position farther than $d$ from the
target by strict clipping. A selected junction and a present
arm cannot supply that. An unselected seam or a controlled vacant
junction requires the target to have a controller as support.
Leave uncontrolled vacant junctions unrestricted.

At a missing arm, when the other target is also a single, its
support must be in $\{Q,A,V,C\}$ for this bound to supply the
necessary excess. Here we use the disjoint-support argument of
2206 §2 on the virtual junction at $QA$ or $VC$. For completeness
write $a,b$ for these consecutive centers, $g,h$ for the opposite
ends with $ag=bh=D$ and $J_*$ for the junction. A single supported
outside these four sees all four within $d$, hence sees $J_*$
strictly within $d$ if the latter is in their convex hull. Otherwise
$J_*$ inserts across $gh$: the spokes to $a,b$ must cross $bh,ag$
respectively by strict diagonal sums, and all original actives
remain exposed. Thus it inserts there in the active polygon too.
Its new sides have lengths below $gh$ by the exterior test, which
also applies to the single on those sides, using $a,b$ as inner
witnesses in the corresponding order. If its distance to $J_*$
were at least $d$, that ray is acute to its support ray since $J_*$
is within one of the support. One of $g,h$ intervenes on the far
chain and is visible within $d$ of the single, contradicting the
acute scan. This gives the required bound by the active arc
endpoint even with no arm present. We impose no such restriction
at a missing arm against a double.

A tie between $E$ sites crosses every cut line: both are within $d$
of both endpoints of the cut of length one. In the same closed
half-plane the half-lens estimate of 1960 §1 gives separation
strictly below $d$. Their support signs must therefore be opposite,
the two classes being $\{A,B,U,V\}$ and $\{C,F,P,Q\}$.

## 3. Unsupported pins and the occupied strip

Define $b_0\in\{0,1\}$ to be one in either of the following two
disjoint mask classes and zero otherwise.

* $r=1$, $e=f=0$, $j=5$ and a vacant junction is unselected.
* $r=2$ and the missing arms are exactly those at $Q,V$ or exactly
  those at $A,C$.

We claim that **all** ties touching $I$, together with the ties
on missing arms, cost at most
$$
                           2i+f+\ell+b_0 .                    \tag{3}
$$

At any pin the $d$-rays admit a common angular lift of width at
most $\pi/2$ by (1): unwrap about any one and then compare the
extreme pair. At an $I$ pin charge the two angular extremes,
counting a singleton once. A middle cut site is impossible by
[1908](../golden-ratio-middle-contact-1908/theorem.md), as its cut partner has no diameter. Nor can a middle target
be active. Use the local argument of [2169](../no-active-third-distance-mark-2169/theorem.md) through its cap, valid
with both weak inequalities in (1). With $U_0$ a diameter mate
of the middle and $X_0,Z_0$ the extremes in some order, it gives
$U_0X_0=D,\ U_0Z_0=1,\ X_0Z_0\ge1$, with the intersection of
the three unit disks at $U_0,X_0,Z_0$ of diameter at most one.
If $Z_0$ is inactive or in the component of $U_0$, a diameter
from the other component lies inside this cap, impossible. If
$Z_0$ is in the other component, its two high contacts across
components are impossible: the only such opportunities $BP,FU$
are disjoint. This replaces the three-component hypothesis in
the final step of 2169.

A target shared by two distinct $I$ pins is extreme at each.
Indeed on the $d$-circle at one all targets lie in the disk of
radius $d$ at the other, which cuts a short arc; shared targets
are its ends. As the arc has width below $\pi$, the short
angular order of the list agrees with this order. Thus a middle
$E$ target can be charged at most once across all pins.

Suppose $YT=d$ with $Y\in I$ and $T\in E\cup I$. The disk at
$Y$ exposes $T$ strictly, so $T$ inserts outside a unique side
$A_0A_1$ of $H$, whose vertices remain strict. An inner witness
$O$ equidistant at radius $b\ge1$ from the ends, with $OT\le1$,
would forbid this. With $O$ at zero, write
$T=\lambda A_0+\nu A_1$, $\lambda,\nu>0$, $\lambda+\nu>1$.
Indeed $OT$ crosses the side in its relative interior; for a
virtual equidistant witness use that $T$ projects strictly between
the ends by the exterior test, and $O$ projects to the midpoint.
Then
$$
 2Y\cdot A_j\ge |Y|^2+b^2-d^2,\qquad
 YT^2<OT^2-b^2+d^2\le d^2,
$$
a contradiction. This protects seams by their pivots, consecutive
cut sites sharing a partner by that partner, present arm sides by
the opposite cut endpoint, and vacant sides by a selected junction
or, if $e\ge1$, the controlled virtual junction (§2). At an
insertion on a missing-arm side, that arm itself is strictly
below $d$: e.g. for $QX_f$ use $Y_f$ as origin. If $QY_f\ge d$
then both ends have norms at least $d$. The same positive
coefficients hold by diagonal crossing since this origin is
another $H$ vertex. Now $2Y\cdot T>|Y|^2$ because $Y$ is not
the origin, and $YT<Y_f T\le d$ since $T$ is not a cut site.
All other missing-arm sides follow by the same argument.

For a supported target inserting at an unprotected side, the
active gap containing the insertion must be opposite its
support by the inactive hull mark rule of 1960 §2. Specifically
in gap $V[Y]C$ the only possible supports are $Q,A$. A spoke
to $Q$ must cross the first cut and hence the insertion is
between $V$ and $Y_f$; one to $A$ puts it between $Y_e$ and $C$.
Reflect for $Q[X]A$. In particular this cannot happen inside a
simultaneous step. In either vacant gap only the two opposite
vacant endpoints can support the target.

For $e\ge1$ every junction is strictly within $d$ of an $I$ pin
by control. A single with either a present arm or a junction
at each end of its list is also strictly within $d$. With an
arm missing at a support the opposite list bound is its seam
junction; by strict clipping from there only the last single
toward the missing arm can tie any $I$ pin. For example a
$Q$-single would need $QY_f$ missing and must insert on $VY_f$,
forcing the paired missing arm $VX_f$ strictly below $d$.
Thus all middle $E$ ties inject into missing arms unused as ties:
at most one such single per support, and no middle single is
shared across pins.

If $e=0$ and $i>0$, at most one junction omission, missing arm
or simultaneous step remains by (2). If both vacant junctions
are selected, both vacant sides are protected. An ordinary
(vacant-side) double could only insert at its opposite vacancy,
and the preceding single argument still holds because any
selected bound sees a pin within $d$. If one vacant junction is
absent, $i=r=1$, $j=5$, $v=2$, $f=\ell=0$. A single supported
at the selected side cannot tie by clipping; a single supported
at the unselected side cannot insert on the selected side.
The only possible additional $E$ target is the selected ordinary
double itself, covered by the first $b_0$ allowance. This
argument makes no assumption that a middle unsupported target
at a different pin would have a unit witness.

The ends of an $I$–$I$ tie insert on different sides by §2:
on one side the half-lens bound would make their separation
strictly below its length $\le d$. With $i\ge3,\ell=0$,
(2) gives $e\ge1,f\le1$, at most one unprotected side.
For $i\ge3,\ell>0$ necessarily $i=3,\ell=1,e=v=2,j=6,f=0$.
The step leaves two sides, but no middle $E$ tie is possible.
Zero internal ties cost nothing; one costs $\ell$. Two form
a path with shared center, already charged at each end pin;
a triangle has all targets shared (also impossible on two
sides). For ties extreme at one or both ends use just one
such incidence per tie within the original $2i$ slots;
distinct ties never reuse an incidence.

For $i=2$ either $e\ge1$ or $j=6$, protecting both vacancies.
One internal tie costs $\ell$ if positive; otherwise it forces
$f=r=2$, displacing both arm ties. Unpaired omissions fund no
middle single; if paired use $b_0$ for the internal tie.
For $i<2$ there is no internal tie. This proves (3).

**Strip.** Call a pair internal to the strip if it joins the
closed lists $Q[X]A$ and $V[Y]C$. Set $\tau=[c=2,\ f=0]$.
Beyond missing arms and, only for $\tau=1$, the two separately
priced legs $QC,AV$, internal ties cost at most
$$
                               c-1-\tau .                      \tag{4}
$$
This is the turn count of 2210 §5 and 2225 §3. To recall it,
a nonunit cut cell passing both flank tests must be adjacent to
a unit in the same row and in the same column. The two units
must be comparable, so it is the vacant corner of a turn or
one of two corners of a simultaneous step. Beyond a present
arm, $QY_2$ requires $X_fY_2$ unit and $VX_2$ requires $X_2Y_f$
unit, incompatible first steps. Reflect at the last end. In
each run of $h$ unit cells between simultaneous steps there
are at most $\max(0,h-2)$ turns. Extra end charges require a
nonsingleton run. If there is one run with $h\ge2$, allow $h$
for turns and ends. For $g\ge2$ runs allow $h-1$ per run and
two per bridge, totaling $c-2$ since there are $c-g$ unit cells.
A tying leg needs two singleton lists and both passing arms by
reciprocal flanks, so when $c=2$ at most one can tie unless
$\tau=1$. This gives (4).

## 4. Common conflicts and the two hinge readings

The remaining candidates are external $H$ pairs, $H$–$E$ and
$E$–$E$ pairs passing §2, and both strip legs when $\tau=1$.
A conflict forbids taking **all** members of a group of ties.

1. In any triple at an $H$ or $E$ pin, an $H$ target cannot be
   middle: by §2 its ray is acute to a high ray, and some other
   target would be farther along that same side, contradicting
   1899 by visibility. A middle $E$ target requires each support
   at diameter from an extreme by 1908. Thus the triple must
   include both types, and some $E$ target must have every support
   among the mates of its $H$ targets.
2. Two disjoint $E$ ties must cross in boundary order on the
   strictly convex $\mathcal K$, since all $E$ pairs are within
   $d$. At an $E$ pin tying two $E$ sites sharing support $W$,
   if the pin is not supported by $W$ its supports must all be
   mates of $W$ (2210 §3). Its ray at $W$ bisects the short arc
   between the two targets, the other bisector choice being
   outside the polygon angle. The intermediate unit point is in
   $\mathcal K$ and the pin lies strictly between it and $W$.
   A nonmate support would have both ends of this segment in
   its unit disk, impossible by strict convexity.

Use the following table of **local** letters; locally $X,Y$
are sites, not lists. Write $J,J',K,L$ for the junctions at
$TS,OR,MT,NO$, respectively.
$$
\begin{array}{c|cccccccc|cccc}
 &T&S&O&R&M&N&X&Y&J&J'&K&L\\ \hline
 \text{both tags}&P&Q&U&V&F&B&X_f&Y_f&PQ&UV&FP&BU\\
 \text{tag 0}&F&C&B&A&P&U&Y_e&X_e&CF&AB&FP&BU\\
 \text{tag 1}&B&A&F&C&U&P&X_e&Y_e&AB&CF&BU&FP
\end{array}
$$
Use the first row and the applicable second row. In each the
order up to reversal is $M,T,S,X,\ldots,N,O,R,Y,\ldots$,
with $NO$ and $MT$ vacant sides, $XY=1$ an actual end cut,
$TO=OS=SR=MN=D$, and $TR,OM,TN,SY,RX$ possible units.
Here $SM,RM,NS,NR,TX,OX$ are low by the table. In particular
the $H$ neighbors of $S,O$ are $T,X$ and $N,R$ respectively.

**Dominated seam.** If $OM=1$, no $E$ tie uses $J$. By control
its other end must be supported at $O$. At $O$ the rays to
$S,T,M$ occur in this order inside the polygon angle. Every
$E$ unit ray lies strictly before $OM$ by the unit list, and
strictly past $OS$ toward $OT$ by the disk of $R$. Indeed in
the local frame of 2206 (3),
$$
 S=(0,0),\quad O=(D,0),\quad
 T=D(1-\cos\alpha,\sin\alpha),\quad R=D(\cos\beta,\sin\beta),
$$
the initial $O$-arc angle from $OS$ toward $OT$ is
$\arcsin(OR/2)-\beta/2>0$, less than $\alpha/2$; the analogous
$S$-arc angle is $\arcsin(TS/2)-\alpha/2\in(0,\beta/2)$.
Those inequalities use only $D<6/5$, the low seams and
$TR\le1$. Hence the angle to the bisector $OJ$ is strictly
smaller than for $OM$, giving distance to $J$ below $MJ\le d$
when selected. Reflect for $SY=1$ forbidding $E$ ties at $J'$;
the bounding ray is then to the cut site $Y$ beyond $SR$.

**Imported hinge conflicts.** Here and below a junction appearing
as a tie endpoint must be selected.

* If $TR<1$ and $J,J'$ are selected, an $S$-single cannot tie
  both $T,X$; an $O$-single cannot tie both $R,N$. Use 2225
  §4, test 4 and its proof in the displayed frame. In the first
  reading $X$ sees $T,S,O$ within $d$ and $R$ at most at one.
  In the reflected reading $N$ sees $R,O,S$ within $d$ and
  $T$ at most at one. These are the exact opposite-end data.
  The cyclic suborder and the unit-ray side of the seam agree
  under the reflection as well; no star assumption enters this step. In particular the
  estimate $D+1>2(TS)^2+\delta$ follows from $TS\le d$,
  and $JJ'\le d$ holds because both are noncut isolates.
* When $\tau=1$ and $QC=AV=d$ in global letters, forbid
  $YJ'=d$ in either local reading. Use the saturated terminal
  calculation of 2206 §5 with its terminal, pivot, sibling,
  adjacent and opposite cut sites equal to $R,S,O,Y,X$.
  Here $XY=SY=RX=1$, $OX\le d$, and the two facing bases of
  the active trapezoid are subunit. Its calculation gives
  $\delta>\sqrt3\,p/2$ and excludes the stated tie even for
  a nonterminal sibling. This saturation is also impossible
  when $BP=FU=1$ and both vacant junctions are selected:
  2210 §4 (5)–(6) for that separate trapezoid gives
  $\delta/p\le1/\sqrt3$.
* Suppose $OM=1$, both $K,L$ selected, and $TN=1$ or $d$.
  Then $MJ=SK=d$ is impossible. For $TN=1$ this is the paired
  flank test of 2210 §4 on consecutive $M,T,S$ with common
  mate $O$ of $T,S$, $MS\le d$ and the ratio just cited.
  For $TN=d$ use [2225 linked](https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/two-components-hinge-star-one-jump-2225/linked.md) §2: the two bases $MT,NO$ have
  diametral diagonals $MN,TO$, inward junctions within $d$
  of one another, and mixed legs $1,d$. This gives
  $\delta/p<.58$ and the same paired-flank contradiction.
* For $TR=OM=SY=RX=1$ and an $S$-single $Z$, exclude
  $$
             OX=YJ'=MJ=TZ=XZ=d
  $$
  together with either $SK=d$ or $TN=1$ and an $O$-single
  tying $R,N$. Use 2225 linked §1. Its $P,Q,U,V,B,L,X,Y$ are
  exactly our $T,S,O,R,M,N,X,Y$. Its proof needs the actual
  end cut, the displayed diameters and units, the indicated
  sides and the inward unit angles. In particular it uses
  $MN=D$ and $NO,MT<1$ in the second alternative, not a
  degree restriction on $M,N$. After deleting the other
  letters the cyclic order is the same in all three rows.
  The two local seam inequalities above and (1) apply; no
  population bound or terminal property in the other path
  enters this calculation.

## 5. Opposing shifted contacts

In global letters let $x=FP$, $y=UB$, both in $(0,1)$. A shifted
contact on $FP$ is a single $W$ supported by one end and tying
the other. Define the analogous contact on $UB$. All these points and
actual junctions lie on the inward sides by §2.

**Both legs marked.** If $FU=PB=1$, two shifted contacts whose
supports are the ends of the same leg cannot tie one another.
Place $F,P=(\mp x/2,0)$ with $U,B$ above. Subtracting squares
at the latter two vertices gives
$$
 U,B=(\mp y/2,h),\qquad xy=p,\qquad h^2=1-(x-y)^2/4.
$$
For shifts $W,Z$ supported at $F,U$ respectively, we get
$$
 W=(\delta/(2x),H_x),\quad Z=(\delta/(2y),h-H_y),\quad
 H_s=\sqrt{1-(s+\delta/s)^2/4}.
$$
The horizontal signs both reverse for supports $P,B$.
Grouping $H_s^2+\delta^2/(4s^2)=1-s^2/4-\delta/2$ gives
$$
\begin{aligned}
 WZ^2-d^2
 &=1+h^2-(x^2+y^2)/4-\delta^2/(2xy)+2H_xH_y-2h(H_x+H_y)\\
 &=2(h-H_x)(h-H_y)-p/2-\delta^2/(2p).
\end{aligned}
$$
Here $h>\sqrt3/2$, and $\delta/x\le y,\delta/y\le x$ give
$H_x,H_y\ge\sqrt{1-(1+p)^2/4}>.8$ since $x+y<1+xy<1.19$.
For either $s$,
$$
 -1/4<h^2-H_s^2\le[(x+y)^2-(x-y)^2]/4=p.
$$
At least one difference is positive: the larger span alone
exceeds $|x-y|$. Thus the product is nonpositive or
$2(h-H_x)(h-H_y)<2p^2/(1.66)^2<p/2$. This proves $WZ<d$
in both orientations.

**Neither leg marked.** Suppose $FU,PB\le d$. We will exclude a
tie from a shifted contact to the opposite actual junction when
a pivot is tight and one of two leg tests is met.

First suppose $FU=PB=d$ and let $W$ be shifted on $FP$ and $Z$
the selected junction at $UB$. In the same coordinates now
$xy=p+\delta$, $h^2=d^2-(x-y)^2/4$, and writing
$G_y=\sqrt{1-y^2/4}$ we have
$$
 W=(\pm\delta/(2x),H_x),\qquad Z=(0,h-G_y).
$$
Then
$$
\begin{aligned}
 WZ^2-d^2
 &=2+h^2-(x^2+y^2)/4-\delta/2-d^2+2H_xG_y-2h(H_x+G_y)\\
 &=2(h-H_x)(h-G_y)+\delta-p/2 .
\end{aligned}
$$
Since $h^2>.81-.25$ and $x+\delta/x\le x+y<1+xy<1.38$,
both $h+H_x$ and $h+G_y$ exceed one. The differences
$$
 h^2-H_x^2=p/2-y^2/4+\delta^2/(4x^2),\qquad
 h^2-G_y^2=(p-\delta)/2-x^2/4
$$
lie in $(-1/4,p/2]$ by $\delta<xy$ and $\delta\le p$.
A negative product of height differences thus has magnitude
below $p/8$. Consequently
$$
                          WZ=d\implies \delta<3p/4.            \tag{5}
$$

The same conclusion holds if only **one** leg is known to tie
but both opposite shifts on $FP$ tie $Z$. The two shifts are
mirror images with horizontal coordinates $\pm\delta/(2x)$ and
equal positive heights. Hence $Z=(0,k)$. Write
$U=(-a,u)$ and $B=(b,v)$ with $u,v>0$. Subtraction gives
$2xa=D^2-FU^2\ge p$ and $2xb=D^2-PB^2\ge p$, and $a+b\le y<1$.
We show $a=b$. If not, reflect so $a<b$. Then $u>v$ and
$u^2-v^2=(b-a)(x+a+b)$ by the diagonals. Subtracting the two
unit equations at $Z$ gives
$$
                  2k/x=(u+v)/(x+a+b)>0 .
$$
Thus $k<u$ and $u-k=\sqrt{1-a^2}>\sqrt3/2$ since $a<1/2$.
Subtracting $UZ^2$ from $UP^2$,
$$
 p=xa+x^2/4+k(2u-k)\le2xa .
$$
We obtain
$$
 \frac{\sqrt3/2}{1+x}<\frac{2k}{x}
 \le\frac{2a-x/2}{2u-k}<\frac{1-x/2}{\sqrt3},
$$
impossible since $(2-x)(1+x)\le9/4<3$. Thus the two legs are
equal and both tie, recovering (5). Both proofs permit exchanging
the two bases.

**The tight pivot test.** In either local hinge reading of §4,
call the pivot tight here if an $O$-single ties both $R,N$.
Assume $TN\le d$, not requiring the two vacant legs to agree.
Then **$\delta>3p/4$**. To see this put $a=OR,\ y=ON$ and
$$
 b_s=\arcsin((s^2+\delta)/(2s)),\quad
 c_a=\arcsin((a^2+D^2-TR^2)/(2Da)),\quad
 c_y=\arcsin((y^2+D^2-TN^2)/(2Dy)).
$$
All are defined by the triangles. The rays of the single and of
$OT$ both lie inside the angle $RON$. Adding the two parts of
this angle at the respective rays gives $b_a-c_a=c_y-b_y$.
Since $TN\le d$ and $y\le d$,
$$
 c_y-b_y\ge\sin c_y-\sin b_y
 \ge(p-\sigma(y^2+\delta))/(2Dy)\ge\sigma/(2d).
$$
Suppose $\delta\le.75p$. Positivity of $b_a-c_a$ and $TR\le1$
require $\sigma a^2>p-D\delta\ge(1-.75D)p$, so
$a^2>(1-.75D)(D+1)>.36>\delta$ by $D<1.09$. Thus
$\sin b_a\le1/(2d)$ by monotonicity up to $d$ and
$\cos b_a>.8$. Also $(\sigma a^2+D\delta-p)/a$ increases
up to $d$, giving
$$
 b_a-c_a\le(\sin b_a-\sin c_a)/.8
 \le\frac{\delta-D\sigma}{1.6D d}
 \le\frac{(.75-.25D)\sigma}{1.6D d}<\frac{\sigma}{2d},
$$
a contradiction. Thus a tight pivot forbids the shifted-to-junction
tie in (5), using either leg test above, in either hinge.

## 6. A signed hinge conflict

Use the local readings of §4. Suppose $TN=TR=RX=SY=1$.
Then the following three ties cannot coexist:
$$
                        OX=YJ'=RL=d.                           \tag{6}
$$
Recall $J'$ is the selected junction at $OR$ and $L$ the
selected junction at $ON$. Here $XY=1$ is the **actual** end
cut, even when a cut list continues.

Put $y=OR$. First $RY=y$, as in 2225 linked §1. At $R$ the
two unit rays $RX,RJ'$ are in the angle $ORY$ in that order:
$OX=d<OJ'=1$ and $YJ'=d<YX=1$. Their separation $\psi$
is in $(0,\pi/3)$ since $X,J'$ are distinct isolates and $J'$
lies on no cut. Each $s=y,RY$ therefore satisfies
$$
             \delta=4s\sin(\psi/2)\sin(\arccos(s/2)-\psi/2),
$$
by subtracting squared lengths as the angle against the
length-$s$ side falls by $\psi$. But
$s\sin(\arccos(s/2)-\psi/2)=
\sin(2\arcsin(s/2)+\psi/2)-\sin(\psi/2)$ increases strictly for
$0<s<1$, the argument being below $\pi/2$.

Set $\alpha=\angle SOT$, $\beta=\angle OSR$,
$b=\beta/2=\arcsin(y/(2D))$, $a=\arcsin(y/2)$ and
$b_*=\arcsin((y^2+\delta)/(2y))$; the last angle is defined
by $RX=1,OX=d$. The ray $RS$ is between $RO$ and $RY$, with
$\angle ORS=\pi/2-b$. The cosine law gives
$$
                \cos\angle SRY=(p+y^2)/(2Dy)=\sin(\alpha+b).
$$
Indeed $OT$ is between $OR$ and $OS$, so $\angle ROT=
\pi/2-b-\alpha$ and $TR=1$. In particular $0<\alpha+b<\pi/2$.
Thus $\angle ORY=\pi-\alpha-2b$. Splitting instead at $RX$
gives $\angle ORY=\pi-b_*-a$ by $OX=d$ and $XY=1$. Hence
$$
            0<b_*-b=\alpha-(a-b)<\alpha
$$
since $b_*>a>b$.

At $O$ the rays to $R,T,S,N$ occur in this order. The ray to
$L$ lies inside that polygon angle, and $RL=d$ gives
$\angle ROL=\pi/2-b_*$. The strict inequality just obtained
places $OL$ **between $OT$ and $OS$**, fixing the reflection
sign. The radial unit step toward $T$ is strictly within one
of $N$ because $ON<1$ and $TN=1$. Moving on the unit circle
from that step toward $N$ strictly decreases distance to $N$,
so $NL<1$, contrary to selection. This proves (6).

## 7. Finite reduction and check

Return to global letters and let $M$ count the candidates of §4
before conflicts. From
(2)–(4),
$$
\begin{aligned}
 \mu(d)&\le 2i+f+\ell+b_0+c-1-\tau+M,\\
 \mu(1)+\mu(d)-2n-1
   &\le M+r+f+b_0-1-\tau-8-j-s'.
\end{aligned}
$$
The last expression is the **score**. Every distinct absent
candidate subtracts one. No population estimate is used.

Compress each cut list to first and last. An omitted interior
cut site has both flanks within the strip, no arm, and cannot
immediately flank any active support at an $E$ pin. Every
remaining high block retains a member, and deleting other entries
cannot destroy a surviving immediate flank. When both lists have
distinct ends the retained cells, besides first-first and
last-last, have neither, first-last or last-first, never both
extra corners by monotonicity. For a singleton list the retained
cells are forced. These are exactly the six words of the checker:
the empty word, X, Y, B, XY and YX (B advances both indices).
They encode endpoint incidences only. The original $c,\ell$
have already canceled, and $\tau$ is recognized by two singleton
lists and all arms present.

The [checker](verify.py) varies both tags, the six words, all
subsets of the four active marks, four arms and six junctions
with $r\ge0$, and all $3^8$ retained single codes. The labels
$W-$ and $W+$ are first and last, using only $W-$ for a singleton.
The cyclic boundary order on $\mathcal K$ is the order of
centers, with those singles then the successor junction at each
center. The high-pair lists are exact on retained sites.
Suppressing intermediate singles only weakens the erasure tests.
The tests in §2 impose necessary conditions, not sufficient ones.
In particular a missing leg or arm is not assigned length $d$
without a specific charge.

Each bit is one retained-single code in lexicographic order.
The function **candidate** starts with the intersection of its
two endpoint masks. For every list at either end, exclude the
codes with surviving blockers on both sides; use an always-present
blocker on one side to demand the first or last position.
For $\tau=1$ admit both legs directly. The masks in **bars**
form a disjoint histogram of the score, starting at the fixed
terms minus the number of retained singles and adding each
candidate on its mask.

For each positive score $q$ we require at least $q$ absent
candidate edges. A forbidden group is active only on the
intersection of all its edge masks. The function **impossible**
branches on one active group. Every realization misses one of
its edges; in that branch pay one and remove **all** groups
containing it. Require the remaining $q-1$ payments in every
branch. This is a lower bound on distinct deletions and cannot
double count an edge.

Run **python3 -IB verify.py** with Python 3.10 or later and
compare [replay.txt](replay.txt). Only integers are used.
Each tag has 57,907,386 codes. In tags 0 and 1 respectively,
138,301 and 142,167 scores are positive, at most four. After
the basic tests 1,219 and 1,302 still require a saving; adding
the mixed-leg and linked-end conflicts of §4 leaves 141 and
145. The additional conflicts of §§5–6 leave none. This proves
the joint bound and hence $\mu(d)\le n$ by $\mu(1)\ge n+1$.
$\square$

Local references use [de38f7ce](https://github.com/blakestone-x/math/tree/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice).
No conclusion for zero or two occupied jumps follows **from
this proof**, and no claim of a general planar solution or
external verification is intended.
