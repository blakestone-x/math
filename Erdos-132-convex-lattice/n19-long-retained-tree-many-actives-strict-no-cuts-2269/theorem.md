# A long retained diameter path with at least ten active sites

**Theorem.** Let $S$ be nineteen distinct planar sites. Suppose that
apart from isolates their diameter graph is one tree, with at least
ten vertices and graph diameter at least six (in edges). Normalize
the second-largest distinct distance to one. Assume

* no unit pair joins two diameter isolates (no cut);
* the minimum $m$ satisfies
  $m<w:=\sqrt{D^2-1/4}-\sqrt3/2$, where $D>1$ is the diameter.

Then at least one of the second-largest and minimum lengths occurs
on at most nineteen unordered pairs. In particular the diameter
and one other length are rare.

We do not prescribe a hull size or a number of distinct distances.
For example, if all strict hull vertices are active then there
is no cut, since either end of a cut is strictly exposed by the
unit disk at its other end. The proof concerns a tree of **at
least seven retained vertices** only. It does not test a shorter
retained path or a diameter forest with several nontrivial components.

## 1. Accounts before the minimum test

Assume both lengths are rich, i.e. have multiplicity at least twenty.
Let $A$ be the diameter endpoints, $B$ the inactive sites with a
unit neighbor (necessarily active), and $I$ the remaining sites.
Use lower-case letters for their sizes, so $b=19-a-i$.
Write $p=D^2-1$ and $\sigma=D-1$, so
$p=w^2+\sqrt3w$ and $\sigma<w<2\sigma/\sqrt3$.
The $a-1$ diameters are rare.

We use several **local proofs**, not nonagon conclusions, of
[N](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
and [M](../n19-h9-connected-nine-active-strict-2230/mixed.md).
We specify below the bounds required in each use. In particular
the supported population is smaller here, but it is not legitimate
to suppose seven centers, seven marks or a strict vertex in $I$.

By the active order in
[1964](../diameter-matching-support-budget-1964/theorem.md)
and [2101, §1](../high-deficit-forest-induced-budget-2101/theorem.md),
omitting strictly intermediate mates of each pivot in its ordered
fan omits $u$ leaves and leaves an induced path $P_1,\ldots,P_r$
in path order, $r=a-u$. The nonleaves induce its interior spine,
so the original graph diameter is $r-1$ and $r\ge7$.
In cyclic order up to reflection the retained polygon is the
increasing odd row followed by the increasing even row. Its
same-row gaps are the $r-2$ seams $P_{l-1}P_{l+1}$, with
pivot $P_l$; its two other gaps are ordinary. In the **original**
active set, the number $e$ of unit edges is at most $r-1$:
one candidate per turn between successive fans, and two ordinary
legs. None of these order tests assumes a large third-rank gap.

Here are the geometric prerequisites of N §§1–2.

1. $D<1.2$. Take the three path diameters $12,34,67$ in index
   notation. Exchanging heads for each projective gap between
   successive directions bounds the norm $2D\cos(\omega/2)$ of
   the sum at gap $\omega$ by two for either pair involving $67$,
   and by $D+1$ for the first two. Thus
   $4\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi$, giving the bound
   as in N §2.
2. Each seam has span $z_l<1$: an edge disjoint from that
   consecutive triple exists and does not cross this side of
   the retained polygon. A unit seam would force both crossing
   diagonals to be diameters, creating a cycle; the seam itself
   cannot be a diameter either.
3. Every diameter $UV$ has a witness diameter whose two ends
   are within one of both $U,V$. Remove from the retained path
   the ends in it and their path neighbors: at most four
   consecutive vertices, or three for an omitted leaf's edge.
   At least three vertices remain in at most two intervals,
   providing the witness. Thus the **cap inequality** of N §2 is
   available at every diameter: if $JU=JV=1$, then
   $JZ\ge\sigma$ for all $Z\in\operatorname{conv}(B\cup I)$.
   Indeed contract the witness about $J$ by $1/(1+JZ)$ as in
   N; its ends stay within one of $U,V$ and enter the unit disk
   about $J$, so the contracted length is at most one by
   [2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md).

The intersection of the active unit disks contains every inactive
site. As in N §1, omitted disks hold strictly on the retained
intersection by clipping the radius-$D$ fan at its two extremes.
Every retained center has a positive arc: for center $Z$ and
retained diameter mate $P$, take $P$ if it violates only that disk.
If $P$ has another retained mate $R$, take
$F=(1-l)P+lR$ with $l=1-1/D$. Then $FR=1$, $FP=\sigma$,
$FZ^2=1+lRZ^2>1$, and every remaining retained $V$ satisfies
$FV^2\le1-l+l^2D^2<1$. Move toward the bounding-box center,
strictly feasible since $D<\sqrt2$, to get a point on the circle
strict at all other disks. The arcs are connected by short-arc
intersection, with no triple contact (an intermediate tight normal
could have no local arc), in center order by the reversed outward
normals exposing the centers.

Hence each $B$ site has one or two active unit partners (supports);
doubles occupy distinct gaps, at the junctions of neighboring arcs.
Let $j$ be the number of doubles, $s$ the number occupying seams.
Then
$$
 \begin{aligned}
       20&\le e+b+j,\qquad j\le\min(r,b),\\
       j&\ge a+2+i-r,\qquad
       2i\le17-2a+r\le17-a,\qquad s\ge j-2 .                  \tag{1}
 \end{aligned}
$$
In particular $10\le a\le17$, including exclusion of $a=19$;
$i\le3,\ b\le9$, and $b\ge j\ge2$. If $i=3$, then
$r\ge2a-11\ge9$.

## 2. Small-distance tests

Let $\varepsilon$ count minimum pairs within $A$, and let $v$ count
the interior split pivots: those $P_l$ for $3\le l\le r-2$
with at least one omitted leaf. By the local comparison of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md),
before its sibling-separation hypothesis, $D<5/4$ implies that
active pairs at distance at most $w$ can only be leaves with a
common mate. Minimum pairs join consecutive leaves on that fan's
short arc. A terminal pivot with $t$ omissions has $t+1$ leaves,
an interior split pivot with $t$ omissions only $t$ leaves. Hence
$$
                         \varepsilon+v\le u .                 \tag{2}
$$
Also by 2106 §§1–2 each active site has at most one inactive
minimum neighbor and the minimum graph on $B$ has maximum degree
two. These bounds use just the cone at a diameter and the
supported-layer test there, not a sibling separation.

For $m\le\sigma$, each $Y\in I$ has at most three minimum neighbors
in $B$. Indeed take at each such neighbor $X$ the unit normal
$X-U$ with $U$ a support. This vector strictly exposes $X$ against
every other inactive site. Pairwise differences of the chosen
normals have length at most $D+2m<1.6<\sqrt3$, so they fit in
one arc shorter than $120^\circ$ (lift about one member; the
spread is below $240^\circ$ and cannot use the long way around).
Each normal lies strictly in its own ray's nearest-direction
cell on the circle about $Y$. Four rays would require traversing
two whole cells each of width at least $60^\circ$ by minimum
separation.

If $m<\sigma$, no active-inactive minimum edge is possible by
the triangle inequality with a diameter mate. Thus
$$
        \mu(m)\le u+b+3i+\binom i2=19-r+2i+\binom i2\le19,
$$
since $r\ge7$ and $r\ge9$ for $i=3$.

If $m=\sigma$ and $PX=m$ with $P$ active and $X$ inactive, each
diameter mate $U$ of $P$ has $UX=1$ with $X$ between $P,U$.
Thus $P$ is a leaf, $X\in B$, and $U$ is the sole support:
a second one $R$ would have $PR\le1$, making $\angle PXR$ acute
and $UR>\sqrt2>D$. Also $X$ determines $P$ by extension of
$UX$. So there are at most $b-j$ mixed active-inactive minimum
pairs and
$$
 \mu(m)\le u+2b-j+3i+\binom i2
             \le 36-2a+\binom i2\le19
$$
by (1). Hence $\sigma<m<w$.

## 3. Minimum geometry needed for the interior range

Here is the transfer of the local tests of M. We include the
parameter checks because its nonagon application has different
numbers of active and unsupported sites.

**Scale.** As in M §1 the projective turns along the retained
path together with the ordinary jump total $\pi$; the latter is
at least $2\arccos(1/D)$ by swapping heads of the two terminal
diameters across the jump. Indeed the single steps move one
endpoint forward in convex order, rotating the chord strictly
through a total less than $\pi$ before the half-period reversal.
For the ordinary jump the two exchanged lengths are the ordinary
legs, each at most one. With $\tau=\arccos((1+1/D)/2)$, consecutive
turns along a three-edge path have product at least $\tau^2$ by
the hinge inequality in M §1. The same is true when a turn is
subdivided by restoring a leaf, using the appropriate subturn
on the side of each adjacent hinge.

For $r\ge8$ the first six turns sum to at least $6\tau$ by
pairing. For $r=7$ restore one omitted leaf (there are at least
three). The six resulting angles fall in two strings on the
two sides of the split, each including its own subturn. Within
each string consecutive products are at least $\tau^2$. For
lengths $(1,5),(2,4),(3,3)$ the respective lower bounds of
M §1 are
$$
 \sigma/D+2\sqrt6\,\tau,\qquad 6\tau,\qquad4\sqrt2\,\tau .
$$
Here a singleton has chord at least $m>\sigma$. At $D=1.174$
one has $\tau>.387$ and $\arccos(1/D)>.551$; each sum with the
ordinary jump would exceed $\pi$, and the bounds increase with
$D$. Thus
$$
               D<1.174,\qquad 0<\sigma<m<w<.1962 .              \tag{3}
$$

We use the following parts of M, with the hypotheses of their
**proofs** checked separately. In particular we do not transfer
its assumption that all seam sites have the same span.

* **Attachments (M §2).** Active-inactive minimum edges form a
  matching. Any unit partner of an inactive site matched to $P$
  must be a diameter mate of $P$. Also, two $B$ sites at minimum
  distance cannot have respective supports at diameter. These are
  pairwise tests: the cone and common-mate tests use $m<w$;
  for distinct mates the no-common-mate test of N §5 uses $D<1.2$
  and the cap inequality. For support transfer M uses
  $m-\sigma<.134m$ and the same near-unit cap test; its one-step
  exclusion of opposite supports uses the cap at a convex
  combination of the two sites. All these conditions hold by
  §§1–2 and (3).
* **Boundary paths (M §3).** The minimum graph on $B$ is a
  union of $k\ge1$ paths, isolated vertices included. We already
  have the degree bound. For the cycle exclusion, M §3 uses
  just strict exposure by a unit support against other inactive
  sites, no diameter between supports of minimum neighbors,
  (3) and $b\le11$. Here $2\le b\le9$. Thus the perimeter
  contradiction in that proof applies unchanged.
* **Unsupported sites (M §4 through the saturation tests).**
  Each site of $I$ has at most three minimum neighbors in
  $A\cup B$; those attaining three are independent at distance
  $m$. The angular-cell and mixed-normal comparisons there use
  only (3), the matching, and the disk inequalities
  $UW\le1$ for $W$ inactive and any other site $U$, with
  all mate and support distances $D$ and one respectively.
  In particular the proof of independence compares just two
  adjacent sites of $I$ and their contacts, with no exposed
  vertex of $I$ required. We **do not** use the last count
  (2) of M when $i=3$.

Let $M_0$ be three times $i$ minus the number of minimum edges
from $I$ to $A\cup B$. The vertices falling short of three form
a cover of the minimum graph of $I$ and number at most $M_0$.
It follows that the number of minimum edges within $I$ is at
most $M_0+\Delta$, where $\Delta=[i=3]$: there are at most
three vertices; a triangle needs two cover vertices and any
nonempty graph needs at least one.

## 4. Count only matched junctions

Call a $B$ site attached if it has an active minimum neighbor.
Let $\theta$ count the unattached sites of $B$. A double that is
attached must have **both** its supports among the diameter
mates of the same active $P$. These two supports are retained
and must be the two retained mates of $P$: $P$ is not a leaf
and has retained degree two. Thus they constitute its seam.
Write $s$ for the number of **attached doubles** only. Then
$$
                           s\ge j-\theta .                     \tag{4}
$$
No equality between the spans of attached and unattached
junctions is being asserted. At each attached double the
distance to its pivot is exactly $m$ by definition.

Let $L$ count incidences from these $s$ sites to attached $B$
neighbors at distance $m$. By the local argument of M §5 such
a neighbor has to be matched to a **leaf** sharing a diameter
mate with the pivot, and is a **single**. To see precisely
which hypotheses enter that argument, for an attached double
$X$ at $P$ and an attached neighbor $Y$ at $Q$, we have
$PX=XY=YQ=m$, $P\ne Q$. Both supports of $X$ are diameter
mates of $P$, and every support of $Y$ is a diameter mate of
$Q$. The two normals at $X$ have opposite rotations by
$\arccos((p-m^2)/(2m))\in(0,\pi/6)$ from $(P-X)/m$.
This gives the signed-rotation test of M §5.1 using (3) and
the one-step support exclusion. It forces a common mate $U$.
Then $U$ is nonleaf and is one of the supports of $X$.
The projection comparison in M §5.2 uses the other retained
mate of $P$ and, if $Q$ is nonleaf, a further mate of $Q$.
These are available under that supposition; the test uses the
tree property, (3) and just the turn at this particular $P$.
It gives the contradiction to $Q$ being nonleaf. Support
transfer now leaves only $U$ as a support of $Y$.

For fixed $X,U$ there is at most one such neighbor, since the
unit circle at $U$ is clipped to a short arc ending at $X$ by
the other support disk. At $U=P_2$ there is only one possible
nonleaf pivot adjacent to $U$, namely $P_3$, and similarly
at $P_{r-1}$. Any other $U$ needs an interior split and gives
at most two such pivots. Consequently, as in M §6,
$$
                   L\le2+2v,\qquad
                   2s\le2k+2\theta+L .                        \tag{5}
$$
Indeed the total missing degree relative to two in the path
forest is $2k$; the unattached neighbors supply at most
$2\theta$ incidences. In particular the second inequality does
not presuppose that the unattached sites are singles.

## 5. Closing the count

By (2), §3 and the definition of $\theta$,
$$
 20\le\mu(m)\le (u-v)+(b-\theta)+(b-k)+3i+\Delta .
$$
Equivalently,
$$
           \theta+k+v\le W:=18-a-r+i+\Delta .                  \tag{6}
$$
Now (1),(4) and $k\ge1$ give
$$
 s\ge a+2+i-r-(W-1)=2a-15-\Delta,
$$
while (5) gives $s\le W+1=19-a-r+i+\Delta$.

If $i\le2$ then $s\ge5$ and $s\le4$, impossible. If $i=3$
then $r\ge2a-11$ and
$$
              2a-16\le s\le23-a-r\le34-3a .
$$
The only possibility is $a=10,\ r=9,\ i=3,\ s=4$, with
$W=3$. But $b=6$ and (1) forces $j\ge6$. Thus **all six**
supported sites are doubles. There is no single available
for an incidence counted by $L$. So $L=0$ and (5)–(6)
give $s\le k+\theta\le3$. This last contradiction proves the
theorem. $\square$

Run `python3 -IB verify.py | cmp - replay.txt` to reproduce
the [supplementary arithmetic checks](replay.txt) of
[verify.py](verify.py). These check the finite count and
scalar margins, not the geometric arguments of N or M.
