# Fully armed cut saturation and a fully marked vacancy are incompatible

Let $S$ be a finite set of distinct planar sites, with $K\ge12$
actual positive distances
$$
  \lambda_1=m<\cdots<\lambda_{K-2}=d<\lambda_{K-1}=1<\lambda_K=D .
$$
Write $p=D^2-1$ and $\delta=1-d^2$. Call an endpoint of an
actual diameter active, and an actual unit pair of diameter
isolates a cut. Let $A$ be the active set and $C$ the set of
cut endpoints. The cyclic rolling word of [1960][cuts] uses
all original active sites: a simultaneous step (ordinary
component jump) has two opposing active sides and two
potential crossed legs. A jump is occupied if a cut joins
its two ordinary gaps, and vacant otherwise.

**Theorem.** Suppose the original diameter graph has a
nonstar component and $|A|+|C|=2K-2$ with some cut present.
Assume $p\le1/2$ and $\delta\le p$. The following two literal
roles cannot both occur.

1. An occupied jump has just one actual cut in its two gaps
   and all four arms at unit length: each cut endpoint is
   unit from the two active ends of the opposite gap.
2. A vacant jump has both original crossed legs at unit
   length and has two distinct actual noncut isolates, one at the unit
   junction of each of its two ordinary active sides.

Require also that the two ordinary active sides of **each**
of these two jumps are strictly below one. The statement
does not presume these distinct actual roles from a count.
Other cuts are allowed unless they violate the hypotheses;
the cut matching follows from the previous cut-polygon bound.
There is no minimum-gap or order assumption in this
geometric obstruction.

**Corollary.** Let $|S|=26$, and suppose $m\ge
\sqrt{D^2-1/4}-\sqrt3/2$, the original diameter graph has
two edge-bearing components with one retained path of at
least eight vertices, and some cut is present with
$|A|+|C|=22$. Then two different realized lengths each occur
on at most 26 unordered pairs. In the retained-path description
only original strictly intermediate diameter leaves are
omitted; multiplicities are always original. This eliminates
the saturated cut sector, not smaller cut polygons or the
whole weak band.

## 1. At least one shore is a regular arc

Apply [2444][cutarc] at the cut-polygon equality. In particular
its original strict convex polygon has matching cuts, and [1960][cuts] makes the original diameter
graph a forest. Write the polygon's
order around the selected cut $UV$ as
$
               U,P_1,\ldots,P_r,V,Q_r,\ldots,Q_1,\qquad r=K-2 .
$
The singleton assumption makes $P_1,P_r,Q_1,Q_r$ active and
these are the four neighboring active ends of the occupied
pair of gaps. The actual terminal diameters are $P_1Q_r$ and
$P_rQ_1$, with the coordinate exchange at wrap as in [1960][cuts].
The four arms in the hypothesis are precisely
$VP_1=VQ_1=UP_r=UQ_r=1$. The occupied crossed legs $P_1P_r$
and $Q_1Q_r$ are low by the cut comparison in 1960.

We record the quadrilateral calculation of [2579 §3][barecuts]
in its local form. Suppose the two quadrilateral diagonals are
$D$ and its two equal cross-leg sides have length $v$, leaving
two opposite low bases $x,y$. Set
$$
 F(t)=\sqrt{1-t^2/4},\qquad H_0=\sqrt{v^2-(x-y)^2/4}.
$$
The base coordinates are $(\pm x/2,0)$ and $(\pm y/2,H_0)$
with $xy=D^2-v^2$. Indeed subtract the squared distances from
each of the upper vertices to the two lower ones, obtaining
their opposite abscissas; convex order puts them at the same
positive height. We apply this only to $v=1$ or $v=d$. Then
$1/2<H_0\le1$: for $d$, use $d^2\ge1-p\ge1/2$
and $(x-y)^2/4<1/4$.
Both unit junctions at the bases must face inward to be within
one of the opposite actives, since $H_0+F(x),H_0+F(y)>1$.
Their separation is $z=F(x)+F(y)-H_0>0$, and expansion gives
$$
 (1-v^2)+(1-z^2)=xy/2-2\bigl(H_0-F(y)\bigr)\bigl(H_0-F(x)\bigr).       \tag{1}
$$

At the vacant jump take $v=1$ and $z$ the actual separation
of its two noncut doubles. It is low, so $z\le d$.
Here $xy=p$, and
$$
 H_0-F(y)=\frac{x(2y-x)}{4(H_0+F(y))},\qquad
 H_0-F(x)=\frac{y(2x-y)}{4(H_0+F(x))}.
$$
Both denominator sums $H_0+F(y),H_0+F(x)$ are greater than
$\sqrt3$ and the two numerators' linear factors have
absolute value less than two. The product has absolute
value less than $xy/12$. Therefore (1) gives
$$
                             \delta<2p/3.                         \tag{2}
$$
If $P_1P_r=Q_1Q_r=d$, apply the calculation to the
occupied jump, with low bases $P_1Q_1,P_rQ_r$ and
$v=d$. The actual junctions are $U,V$, so $z=1$.
Then $H_0-F(y)=F(x)-1$ and $H_0-F(x)=F(y)-1$.
For $0<t<1$, $1-F(t)<t^2/6$, hence the product is less
than $xy/36$ (as $xy<1$). This time (1) gives
$\delta>4xy/9=4(p+\delta)/9$, or $\delta>4p/5$,
contrary to (2).

By 2444 each of $P_1P_r,Q_1Q_r$ is at rank $r-1$ or $r$
(the latter is $d$). Choose the shore at rank $r-1$, calling
it $P$ after reflection if necessary and keeping all original
cut vertices on it. Every chord on $P_1,\ldots,P_r$ has strictly
greater length under proper interval inclusion by [2444 §1][cutarc].
Starting with any such chord of span $j$, extend and shrink its
interval one step at a time to a chain with spans $1,\ldots,r-1$.
The largest rank is $r-1$, so the chord at span $j$ has exactly
rank $j$. Equal sides and equal span-two chords on this strict
convex chain make all its nonzero turns equal. Thus the shore
lies on a circle of radius $R_0$ with consecutive angular step
$2\alpha\in(0,\pi)$, and
$
           \lambda_j=2R_0\sin(j\alpha)\qquad (1\le j\le r-1).
$
The progression follows the circle order of the strictly convex
chain and cannot pass its first vertex, so $(r-1)\alpha<\pi$.
The strict inequality $\lambda_{r-1}>\lambda_{r-2}$ gives
$\cos((2r-3)\alpha/2)>0$; its argument is in $(0,\pi)$,
so $\alpha<\pi/(2r-3)$.

## 2. The cut endpoints extend the regular shore

The distances $UP_1,\ldots,UP_r$ strictly increase. For $i<j$
use a mate of $P_j$ on the opposite shore and the strict
diagonal-sum inequality in the cyclic order $U,P_i,P_j,\text{mate}$.
This is a diameter mate if $P_j$ is active; otherwise it is its
cut mate, on the opposite shore because its cut crosses $UV$,
and distinct from $U,V$ by the matching equality. In both roles its distance to $P_j$ is a
farthest distance from it to the full original set, so the
comparison from $P_i$ is no larger. The inequality is strict
by convexity. The reverse reading from $V$ is analogous.
The last entries are the actual unit arms, so each reading
has $r-1$ strictly increasing low entries before one and omits
exactly one of the $r$ actual low lengths.

If the omitted low length were $\lambda_2$, then
$UP_1=m=P_1P_2$ but $UP_2=\lambda_3$ for the $U$ reading,
or the reversed analog for $V$. This violates the triangle
inequality, since $\lambda_3/m=1+2\cos(2\alpha)>2$ by
$\alpha<\pi/(2r-3)\le\pi/17$. If rank one is omitted, the first two
ranks are $(2,3)$; otherwise the first two ranks are
$(1,2)$. Denote them by $(s,s+1)$ and $(t,t+1)$ at $U,V$,
with $s,t\in\{1,2\}$.

Index the circle with $P_i$ at index $i$. The continued
circle vertex at index $1-s$ realizes the two prescribed
distances to $P_1,P_2$ for $U$. It is on the same side
of their line as the other shore vertices $P_3,\ldots,P_r$:
it lies outside their short step arc, on the large part of
the circle cut by their line. This continued vertex is
therefore the unique intersection on the correct side
of the two distance circles for the actual $U$.
The same argument puts $V$ at index $r+t$.
Since $r-1+s+t\le r+3<2r-3$, the following angles
are strictly between zero and $\pi$:
$
   1=2R_0\sin((r-1+s)\alpha)
    =2R_0\sin((r-1+t)\alpha)
    =2R_0\sin((r-1+s+t)\alpha).
$
The first two agreements, if $s\ne t$, force
$(2r-2+s+t)\alpha=\pi$; the first and last then force
$(2r-2+2s+t)\alpha=\pi$, impossible. Thus $s=t\in\{1,2\}$
and $\alpha=\pi/(2r-2+3s)$.

## 3. Radial rank contradiction in both exact angular branches

The original nonstar diameter tree contains a path of three
edges, alternating across the actual cut. The interior vertex
on the opposite shore is an actual diameter pivot $T$ with at
least two original mates on $P$. Some two are consecutive
$P_i,P_{i+1}$, $1\le i\le r-1$. Indeed by convex crossing an
active site between two mates in the same column of the
diameter list can have only that same mate, and a cut endpoint
cannot intervene at all: its disjoint cut would have to cross
both spokes with its opposite end strictly before and strictly
after $T$ in the other shore order. This is the argument in
[2444 §1][cutarc]. Choose any successive pair; it need not
consist of the two extremes before the ranks are applied.

Place the circle center at zero and rotate so the pair is
$(R_0\cos\alpha,\pm R_0\sin\alpha)$. The pivot is on its
perpendicular bisector and on the interior side of the pair's
line, so it has coordinate
$$
                 R_0\cos\alpha-\sqrt{D^2-R_0^2\sin^2\alpha}.
$$
In both branches the coordinate is $-\rho$ with $\rho>R_0$.
For $s=1$, the diameter from the reference radial point $-R_0$
to a mate would have length $2R_0\cos(\alpha/2)
=2R_0\sin(r\alpha)=1<D$.

For $s=2$, the same reference squared length is above the
unit by
$$
 4R_0^2\bigl(\cos^2(\alpha/2)-\cos^2\alpha\bigr)
                             <4R_0^2\sin^2\alpha=m^2 .
$$
But $p>m^2$: put $U=(0,0), V=(1,0)$ and use the original
diameter $P_1Q_r$. With $a_0=UP_1$, $b_0=VQ_r$,
the four original arms give coordinates
$(a_0^2/2,a_0F(a_0))$, $(1-b_0^2/2,-b_0F(b_0))$ for its ends.
Both short distances are at least $m$ and below one
(as polygon sides by 2444). Expanding gives
$$
       p=a_0^2b_0^2/2+2a_0b_0F(a_0)F(b_0)>m^2 .
$$
Thus also in $s=2$ the actual pivot is farther outward than
the reference radial point. The strict radial comparison
has not used equality in any lower-rank bound.

Write $C_\ell=2R_0\sin(\ell\alpha)$ for a reference chord at
integer or half-integer circular index $\ell$. If a shore
vertex is at distance $C_\ell$ from the reference radial
point, its squared distance from the actual $T$ is
$$
                        L_\ell^2=(\rho-R_0)^2+(\rho/R_0)C_\ell^2.    \tag{3}
$$
This is the cosine law on the same radial line.
The relevant reference indices are strictly below the
maximal half-turn index, so their lengths strictly increase.
Both mate indices agree, and each lesser reference index
gives an actual distance strictly below $D$ by (3). No
extra earlier occurrence of $D$ is assumed or allowed.

Set $B=\lceil r/2\rceil$. For $r\ge10$ we have
$B+4\le r-1$ (for even $r=2t$ this says $t\ge5$, and for
odd $r=2t+1$ it says $t\ge5$).

* **$s=1$: $\alpha=\pi/(2r+1)$.** The regular cut indices are
  $0$ and $r+1$, the reference radial point has index $i+r+1$
  modulo $2r+1$, and the mates have reference index $r$.
  Reading the nonmates from each cut endpoint toward the
  chosen pair gives the actual reference chord indices
  $r-i,\ldots,r-1$ and $i,\ldots,r-1$. For example on the left
  an index $t\le i-1$ has the shorter of its two circular
  index differences equal to $r-i+t$; the right formula is
  $i+r+1-t$ for $t\ge i+2$. One of these lists starts
  at or before $B$ and contains $B,B+1,B+2$.
  For each $j$ between $B$ and $r-1$ in that list,
  $L_j>C_j=\lambda_j$ by (3). There are $r+1$ possible
  nondiameter ranks, and at least $r-1-j$ larger distances
  still in the list, so the rank of $L_j$ is $j+b_j$ with
  $1\le b_j\le2$. The offsets are nondecreasing because the
  ranks strictly increase. Among $B,B+1,B+2$ two adjacent
  indices $j,j+1$ have a common offset $b$. Both ranks are
  at most $B+4\le r-1$, so $L_j=C_{j+b}$ and
  $L_{j+1}=C_{j+b+1}$. The actual squared gap by (3) is
  $$(\rho/R_0)4R_0^2\sin\alpha\sin((2j+1)\alpha).$$
  It is strictly greater than the required
  $4R_0^2\sin\alpha\sin((2j+2b+1)\alpha)$:
  the first sine argument is strictly smaller and both are
  in $(\pi/2,\pi)$, since $j\ge B$, $b\ge1$, and
  $j+b+1\le r-1$. This is impossible.

* **$s=2$: $\alpha=\pi/(2r+4)$.** The actual shore
  vertex indices are $-1,1,2,\ldots,r,r+2$: the positions
  $0,r+1$ are not sites. The radial point has index
  $i+r+2.5$ modulo $2r+4$, and the mates have reference
  index $r+1.5$. On the left the cut endpoint $U$ gives
  index $r+0.5-i$, followed by the actual contiguous list
  $r+2.5-i,\ldots,r+0.5$ from $P_1,\ldots,P_{i-1}$.
  The skipped index $r+1.5-i$ would come from the absent
  site at zero. On the right $V$ gives index $i+0.5$,
  followed by $i+2.5,\ldots,r+0.5$ from
  $P_r,\ldots,P_{i+2}$; index $i+1.5$ from the absent
  position $r+1$ is not counted. A list can have no sites
  after its cut endpoint, but the list with smaller first
  index has first index $\min(i,r-i)+0.5\le B+0.5$ and
  contains the genuine uninterrupted tail $j+0.5$ for
  $j=B+2,\ldots,r$.

  Put $j_0=B+2$. For each $j_0\le j\le r-1$ in this
  genuine tail, $L_{j+0.5}>C_{j+0.5}>C_j=\lambda_j$.
  Also its $r-j$ greater distances from the remaining
  indices in that same tail are distinct and below $D$.
  Among $r+1$ nondiameter ranks this gives an upper rank
  of $(r+1)-(r-j)=j+1$, while the strict lower comparison
  gives a lower rank of $j+1$. Neither count uses the gap
  nor any index before $j_0+0.5$. At the first two genuine
  indices chosen for comparison this yields
  $L_{j_0+0.5}=C_{B+3}$ and $L_{j_0+1.5}=C_{B+4}$;
  these prescribed ranks are at most $r-1$. Their actual
  squared gap by (3) is
  $(\rho/R_0)4R_0^2\sin\alpha\sin((2B+6)\alpha)$,
  strictly greater than the required
  $4R_0^2\sin\alpha\sin((2B+7)\alpha)$, since
  $\pi/2<(2B+6)\alpha<(2B+7)\alpha<\pi$ and $\rho>R_0$.
  This is impossible.

Both branches contradict the original ranks. This proves the
claimed obstruction. $\square$

## 4. The concrete order-26 weak corollary

Assume failure of the corollary. By [2199][forest] the original diameter graph is
a forest, $D$ is rare, all other lengths are rich (at least 27
pairs), and if $d$ is the third-largest distance, then
$$
                       \delta=1-d^2<p=D^2-1 .
$$
The long retained path and the other component supply at least
eight diameter pairs. Thirteen lengths would cost
$8+12\cdot27=332>\binom{26}{2}=325$ pairs.

There is no actual selected seam, that is, a diameter isolate
unit from two original mates of a common pivot. Indeed any
diameter of the other component crosses both spokes properly.
Relative to this exterior diameter at $(\pm D/2,0)$, the
two mates are on the same side of its line, and are within one
of both endpoints. Their abscissas lie strictly between
$-D/2$ and $D/2$. Comparing the larger ordinate to the smaller
one shows that their separation is strictly less than the
distance of the higher mate to the farther endpoint of the
exterior diameter: the horizontal difference is strictly
smaller, and the vertical difference no larger. Thus their
span $x$ is below one. Their only unit junction within one of
the pivot is the inward one, at pivot displacement
$\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w$. The strict inequality
follows by differentiating the difference of square roots
for $0<x<1$; the outward intersection is more than one
from the pivot because the two positive heights sum to more
than $\sqrt3$. This would contradict $m\ge w$.

With two components and no selected seam, [3113][small2] treats
at most eleven distances including with cuts. There are
therefore exactly twelve actual lengths, which we write as
$$
              \lambda_1=m<\cdots<\lambda_9<\lambda_{10}=d
                         <\lambda_{11}=1<\lambda_{12}=D .
$$
The long component is not a star. [2444][cutarc] applies
at equality $|A|+|C|=2(12)-2$. The actual cuts form a matching,
and the polygon on $A\cup C$ is strictly convex.

We give the short incidence count needed for the original roles.
Write $\beta$ for the number of components having at least
two edges and $u$ for the number of suppressed original leaves.
There are two ordinary component jumps in the rolling diameter
word, each with two active sides by [1960][cuts]. Let $q$ of
these jumps be occupied by cuts, $g$ be the number of actual
edge-bearing cut components, $i$ the number of isolates without
any unit partner, $k$ the number of missing active and arm slots
of 1960, and $j$ the number of noncut isolates with two unit
supports.

The original unit lens of the actives has strict interior.
In fact choose induced diameter edges $01,34,67$ from a
retained eight-vertex subpath and one from the other component.
Consecutive projective angles $\theta$ between the four edge
directions obey $2D\cos(\theta/2)\le2$ by exchanging heads:
the exchanged vectors have the same sum and both lengths
are at most one since the matching is induced. These four
angles sum to $\pi$, so $D\le\sec(\pi/8)<6/5$. A bounding-box
center is within $D/\sqrt2<1$ of all active sites. Thus
[2255 §2][arcs] applies to the lens at scale one, with exactly
the retained centers having positive arcs and at most two
tight centers at a corner. The arc order is the center order:
on a smooth arc with unique center $P$ at a point $X$, comparison
to the other disks shows that $P-X$ strictly exposes $P$ among
the centers, and this inward normal rotates in boundary order.
Consecutive visible centers are either two original mates of a
common pivot or the ends of one original ordinary side, since
repetitions suppress only strictly intermediate single advances
within one fan, not an endpoint of a simultaneous jump.
No noncut double can choose an occupied ordinary side: the
ends of that side are on opposite sides of a cut, and both
disjoint unit contacts from the double would have to cross it.
There is at most one junction per side and fan doubles are
forbidden, so $j\le2(2-q)$.

The exact original unit identity of [1960][cuts] is
$$
                       \mu(1)-26=j+2q-g-i-\beta-u-k .
$$
Here $g\ge q\ge1$. The combination $(\beta,u)=(1,0)$ would be
an original bare path on at least eight vertices plus an edge.
The no-selected-seam corollary of [2579][barecuts] already
treats it with either one or two occupied jumps. Consequently
$\beta+u\ge2$, and the right side of the identity is at most
$2-g$. Richness forces $g=q=1$, $\beta+u=2$, $i=k=0$, $j=2$,
and exactly 27 units. As the cuts are a matching, $|C|=2$ and
$|A|=20$.

Name the singleton cut $UV$ and the original strict polygon
order
$$
                        U,P_1,\ldots,P_{10},V,Q_{10},\ldots,Q_1 .
$$
Here all $P$'s and $Q$'s are active. In the opening at $UV$ the
first diameter is $P_1Q_{10}$ and the last is $P_{10}Q_1$
by [1960 §1][cuts]. These are the terminal cells across the
occupied jump, with the coordinates exchanged at wrap. All
four arms are actual:
$$
                  VP_1=VQ_1=UP_{10}=UQ_{10}=1 .
$$
The occupied across legs $P_1P_{10}$ and $Q_1Q_{10}$ are low,
since each stays on one side of the cut. The sole vacant jump
has both active cross-leg marks and both actual noncut doubles.
At either jump its two ordinary sides are low. Indeed an
ordinary side between the two blocks cannot be a diameter or
an internal switch mark, nor one of its own crossed legs.
It cannot be a crossed leg of the other jump: the long
component has disjoint first and last diameter cells (they are
its retained terminal spokes, and its retained path has at
least eight vertices). This verifies the distinct literal roles
even when the other block is a single edge.

With $p<11/25<1/2$, $\delta<p$, and these literal low bases,
full singleton arms, full vacant crossed legs and full vacant
double roles, the theorem applies at $K=12$. Its conclusion is
incompatible with the assumed order-26 failure. $\square$

**Reproduction.** Run `sha256sum -c 3201.sha256` and
`python3 -IB verify.py | diff -u replay.txt -`. The exact
integer checks verify index ranges and rank/phase implications,
not the continuous geometry.

[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[cutarc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[barecuts]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[small2]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/two-components-no-selected-seam-3113/theorem.md
