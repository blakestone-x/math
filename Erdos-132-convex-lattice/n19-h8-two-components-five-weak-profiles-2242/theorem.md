# Five two-component diameter forests on an octagon: the weak minimum gap

**Theorem.** Suppose nineteen distinct planar points have exactly eight
strict convex-hull vertices and exactly nine distinct distances. Suppose
after discarding isolates the diameter graph is one of

* a six-vertex tree with degrees $3,2,2,1,1,1$ and a disjoint edge
  (either tree with that degree list);
* a five-vertex path and a three-vertex path;
* a six-vertex path and an edge;
* two four-vertex paths.

Normalize the largest lengths to $D>1>d$. If the minimum $m$ satisfies
$$
                  m\ge w=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then at least two distinct lengths occur on at most nineteen unordered
pairs each.

This is the complementary gap to
[2236](../n19-h8-two-components-five-strict-profiles-2236/theorem.md)
on these five profiles. The proof uses a local six-letter obstruction,
then a third-rank count on all the surviving profiles. It includes
$m=w$ and does not treat connected diameter trees.

## 1. Scales and supports

Assume a counterexample. The diameter has multiplicity six, so every
other distance has multiplicity at least twenty. Put
$p=D^2-1,\ \delta=1-d^2$. By
[2160](../all-high-deficit-diameter-forests-2160/theorem.md)
we can assume $\delta<p$. The seven low distances (those below one)
ascend to one with consecutive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

All eight diameter endpoints are strictly exposed by their mates'
diameter disks. Thus they are precisely the vertices of the hull,
denoted by $H$; the eleven remaining sites are called inactive.
An inactive site is within one of every site. All inactive-inactive
lengths are low: a unit pair would give an inactive site farthest
from another inactive site, impossible by strict convexity of
squared distance. In particular there are no unit cuts.

For two disjoint diameters the endpoints alternate, by the strict
diagonal-sum inequality. Choose two disjoint diameters in the larger
component and one in the other. On the projective direction circle
of length $\pi$, the cross-component gaps are at least
$2\arccos(1/D)$ and the remaining gap at least
$2\arccos((1+1/D)/2)$. Indeed orient a pair of vectors with angle the
gap and exchange their heads to bound the length of their sum by two
for different components and by $D+1$ for one component (two extra
diameters would form a cycle). Consequently $D<6/5$ as in
[2206 §1](../two-components-hinge-star-both-jumps-2206/theorem.md).
Hence
$$
        p<.44,\qquad d^2>1-p>.56,\qquad
        D^2<1+d^2,\qquad D/d<\sqrt{18/7}<(1+\sqrt5)/2.        \tag{1}
$$

Let $K$ be the intersection of the unit disks at the vertices.
For each vertex discard from the cyclic list its strictly intermediate
diameter mates, keeping the extreme ones; call the remaining list $W$.
As in [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md)
the discarded vertices are leaves, so the induced graph on $W$
consists of two paths. In fact all these list facts can also be
read off the five diameter masks below. The intersection is unchanged:
at a pivot the two extreme mates lie on its radius-$D$ circle and in
the unit disk of each point of the reduced intersection, so their
intermediate mates are strictly within that disk by short-arc clipping.

Every retained circle gives a positive arc on $\partial K$, in cyclic
order with exactly two tight supports at each junction. We recall the
argument of [2229 §2](../n19-h9-two-components-eight-active-strict-2229/theorem.md),
which does not need a strict minimum gap. The midpoint of two inactive
sites is strict in every active disk. For $Z$ retained choose a retained
diameter mate $P$. If $Z$ is its only retained mate then $P$ violates
just the disk at $Z$. Otherwise let $R$ be its other retained mate,
$l=1-1/D$ and $F=(1-l)P+lR$. Then $FR=1,\ FP=D-1$,
$FZ^2=1+lRZ^2>1$; for another retained vertex $V$ we have
$FV^2\le 1-l+l^2D^2<1$ by $PV\le1$ and $D(D-1)<1$. Move the
violating point toward the strict midpoint until the chosen disk
is tight. This gives strict room in all other retained disks.
Connectedness of the arcs follows by short-arc intersection.
For a position $X$ in the interior of the arc at $Z$, the vector
$Z-X$ strictly exposes $Z$ on the retained polygon. Thus the order
of outward normals gives the cyclic order. A triple contact would
leave the circle with middle normal no local arc (the tight
normals lie in an open semicircle by interior feasibility),
contradicting connectedness and positivity.

An inactive site on $\partial K$ is either a **single** with one
unit support or a **double**, selecting a junction of consecutive
letters of $W$. Write $j$ for the double count, $i$ for the inactive
count in the interior of $K$, and $e$ for the number of unit pairs
among all eight vertices (marks). Thus
$$
                20\le e+11-i+j,\qquad i\le e+j-9.             \tag{2}
$$

A gap of $W$ between two letters $T,S$ with a common diameter mate
$O$ is called a seam. Its span $x=TS$ is below one: any diameter of
the other component crosses both spokes, placing $T,S$ in the
same open half-lens of the unit disks at its ends, as in
[2156 §1](../short-sibling-pruning-credit-2156/theorem.md).
If its junction were selected, the distance from the double to $O$
would be
$$
                 \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w
$$
by strict increase in $x$; the other intersection misses the disk
at $O$. This contradicts the minimum even at equality. Hence only
the four nonseam gaps, called ordinary, can be selected. In
particular $j\le4$ and $e\ge5$.

## 2. The original six-letter test

The verifier enumerates all increasing six-chord lists on the cyclic
letters $0,\ldots,7$ such that the chords meet pairwise, cover all
letters and give two components. They are forests. It takes the
least list up to dihedral symmetry. To select the five profiles,
order components by decreasing size then decreasing number of
nonleaves. Require at least three nonleaves in the first or at least
two in the second. In size six with three nonleaves the nonleaves
form a path and the extra leaf is at an end or the middle; the
other selected cases are just paths. The diameter lists are

    03 04 05 15 16 27
    03 04 05 15 26 37
    03 04 14 15 26 27
    03 04 14 15 26 37
    03 04 15 16 26 37

For each list take all choices of at least five marks subject to
strict diagonal sums: a disjoint noncrossing mark and diameter
require both diagonals to be diameters; two disjoint noncrossing
marks require at least one. Try all subsets $J$ of the four ordinary
gaps with $j=|J|\ge9-e$. At this stage $J$ records exactly the
doubles, before allocating singles.

Apply [1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
to each six-subset of the **original** eight letters, using every
cyclic reading $B,P,K',F,Q,O$ in both directions. Require for this
test that

* the induced diameter set is exactly $BF,PQ,K'O$;
* $BP,FQ,PK'$ are low and all three belong to $J$.

These three actual doubles are distinct and have just the indicated
supports among the six. Take them and any seven other inactive sites:
they are ten mutually low sites, each within one of all six vertices.
The required palette was established in §1. Thus neither $BQ$ nor
$PF$ can be marked. We have used no rank argument on a deleted set.

Of 111 initial diameter/mark/double masks only 19 remain, respectively
$0,0,2,6,11$ in the displayed diameter order. These are necessary
masks, not inferred realizations. The checker verifies that now
$W=H$, all polygon sides are low, and $i\le1$. When $i=1$, all
eight vertices have double witnesses. Each ordinary side $WN$ has
an opposite side $RS$, in cyclic order $W,N,\ldots,R,S,\ldots$ up
to reversal, with $WR=NS=D$. The legs are $WS,NR$; on each such
jump at least one leg is marked (again checked).

## 3. Which pairs can realize the third length?

We give the local list tests, as used in
[2232 §§1–2](../two-components-hinge-star-no-cuts-2232/theorem.md).
Only their geometry is needed, not that note's graph or conclusion.
Write $E$ for the inactive sites on $\partial K$, and $I$ for those
in its interior. Say a pair is high if its length is $D$ or one.

**Flanks.** A vertex of $H$ at distance $d$ from a pin in $H\cup E$
must immediately flank its block of high targets in $H$. For an
active pin the block consists of the diameter mates and active
units (contiguous in the masks); for a pin in $E$ it consists of
its one or two supports. Test both ways on vertex pairs.

Indeed all vertices are visible at scale one: in the positive-arc
proof the witness on the circle at $Z$ is within one also of all
inactive sites, by convexity since $P,R$ and the strict midpoint
are. We now have $W=H$. Apply the acute scan of
[1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)
starting at a diameter for a vertex or at a unit for an $E$ pin;
(1) gives the needed acute sector. On a given side, an intervening
visible vertex of lower-than-reference length would force the later
distance to drop strictly below that vertex's length. Here a vertex
outside the high block has length at most $d$ from the pin.
The cyclic order agrees with the angular scan: pins are in the
convex polygon; at a pin on an open side its two ends are strictly
closer than that side length and cannot be targets at $d$ or above.

**Unit rows.** At each vertex $W_0$ list its actual unit neighbors
in order from the successor ray toward the predecessor ray in the
polygon angle. The order is

1. the active unit at diameter distance from the predecessor;
2. the selected junction with the predecessor;
3. the singles at $W_0$;
4. the selected junction with the successor;
5. the active unit at diameter distance from the successor.

Omit absent entries. The two active positions exhaust the active
units, with at most one at each, as verified in the masks.
Distance to the predecessor decreases strictly on the unit
circle within this angle, and distance to the successor increases
strictly. This proves the order and agrees with traversal of
$\partial K$. For a candidate $XY=d$ and any row containing $X$,
erase all entries high to $Y$. Now $X$ must be first or last:
the remaining points are within $d$ of $Y$, and a strict interior
point on a short unit-circle arc with both ends within $d<1$ of
$Y$ is strictly within $d$ by the cosine law. If $Y$ is the
predecessor require first; if the successor require last. Repeat
at the other end. This tests even rows containing an active end
of an active-active pair.

**Control of each junction.** Write $J_{WN}$ for the junction at
a side $WN$, selected or not. Its controllers are the common pivot
for a seam, and the opposite side ends $R,S$ otherwise. For every
inactive $Y$,
$$
                 YJ_{WN}<\max_{T\ \mathrm{controller}} YT .     \tag{3}
$$
At a seam take $W,N=(\mp x/2,0)$ and the pivot above the axis.
The height of every point within one of both ends is at most the
junction height, which is strictly below the pivot's. On an
ordinary side take $WS=1$ after reversing if necessary. Around
$W$ the rays toward $N,R,S$ occur in that order. The radial unit
step toward $R$ is strictly within one of $N$ by convexity;
$S$ is outside that disk. Thus $J_{WN}$ lies on the intervening
open arc. Indeed the other intersection across $WN$ cannot be
in $K$: in coordinates $W=(0,0),N=(x,0)$ and $R$ above, its
squared distance to $R$ exceeds $1+D^2-xD>1$. Distances from $Y$
on the open arc are strictly below the larger endpoint distance
by the cosine law (the rays toward $Y,S$ are acute to $WR$ since
$YR,SR\le1$). Radial extension to $R$ does not decrease distance
to $Y$ as $WY\le1$. This proves (3), also the ordinary comparison
in [2210 §3](../two-diameter-stars-one-occupied-jump-2210/theorem.md).

For a pair of $E$ sites at $d$, if one is a double, the other
must therefore have a unit support among its controllers. If one
is a single, at least one of its two bounding junctions must be
farther than $d$ from the other site, by short-arc clipping. This
bound must be unselected (no unit cuts), and the partner must
have a unit support among **its** controllers. Impose the tests
in both directions.

When $i=1$, the same reasoning puts all of $E$ strictly within
$d$ of the unsupported site: all controllers are within $d$ of
it. This pin has at most two $H$ targets at $d$, since otherwise
a unit witness for the middle target in the short lift would have
a diameter to another target by
[1908](../golden-ratio-middle-contact-1908/theorem.md) and (1).
Every vertex has an inactive unit witness in this row, impossible
for such a diameter. Thus pairs touching $I$ cost at most $2i$.

## 4. A radial conflict in the two-path case

Consider the last diameter mask, two four-vertex paths. Here
$D<1.12$: the matching $04,37,15,26$ has at least two
cross-component projective gaps, so
$$
     4\arccos(1/D)+4\arccos((1+1/D)/2)\le\pi.
$$
At $D=1.12$ the sum of the two angles exceeds $\pi/4$, since its
cosine is $(1325-\sqrt{159\cdot327})/1568<1/\sqrt2$.

Suppose a jump with bases $WN,RS$ has **both** legs marked and
both junctions selected. Take either of these two readings of
$(W,N,R,S;V)$:
$$
                   (0,1,4,5;3),\qquad (3,2,7,6;0).
$$
The second reading reverses the cyclic order. For any singles
$X$ at $W$ and $Y$ at $V$, we claim
$$
                  NX=d\quad\Longrightarrow\quad XY<d .         \tag{4}
$$

Let $x=WN,\ y=RS,\ F(t)=\sqrt{1-t^2/4}$. Place $W,N$ at
$(\mp x/2,0)$ with $R,S$ above. By the interchanged distances
to $W,N$ we have $R,S=(\pm y/2,h)$, respectively, with
$$
                   xy=p,\qquad h=F(x-y).
$$
The junction at $R,S$ is $(0,h-F(y))$, not the upper
intersection, which misses the disks at $W,N$. If $h-F(y)<0$,
this double is strictly exposed: every other vertex is at
nonnegative height, and the double is the unique lowest point of
the two unit disks' intersection at $R,S$, containing all inactive
sites. Since it is not a vertex, $h\ge F(y)$, so $x\le2y$ and
$x^2\le2p$. This step uses the actual hull hypothesis.

The opposite double is $(0,F(x))$ and their separation is at most $d$.
Thus
$$
  d\ge F(x)+F(y)-F(x-y)\ge 1-\frac{xy}{2\sqrt3},
  \qquad \delta\le p/\sqrt3 .
$$
For the second inequality integrate $-F'(t)\le t/(2\sqrt3)$
on $[0,\min(x,y)]$ and $[|x-y|,\max(x,y)]$; both bases are below
one. Now the radial unit step $Z$ from $W$ toward $R$ has
$$
 NZ^2=1-\frac{p-(D-1)x^2}{D}
 \le 1-\frac{3-2D}{D}p < 1-p/\sqrt3\le d^2 .
$$
The strict inequality follows from $D<1.12$.

Both $YW$ and $YR$ are at most $d$, since the single $Y$ has
sole support $V$, different from $W,R$. Hence $YZ<d$ strictly
on the open segment $WR$. Also $YJ_{WN}<d$ by (3), since $V$
differs from **both** $R,S$. In the polygon angle at $W$ the
distance to $N$ on its unit circle increases strictly from the
$WN$ ray. The positions $Z,X,J_{WN}$ have distances below $d$,
equal to $d$ and equal to one respectively. Thus $X$ lies
strictly between the other two on that short arc, proving (4).

## 5. Exact census and conclusion

In this directory run Python 3 with assertions enabled:

~~~sh
python3 -IB verify.py | cmp - replay.txt
~~~

The [verifier](verify.py) and [output](replay.txt) require no
additional packages. For each of the 19 surviving masks use every
$i$ allowed by (2) and every weak composition of $11-i-j$ singles
on the eight vertices. Number $E$ sites from 8 in order: the singles
at a vertex, then the selected double at its departing gap, if any.
Generate vertex and mixed candidate pairs by the flank test; for
pairs in $E$ require the controller tests. Apply the row tests to
all candidates, obtaining a set $C$. All possible $d$-pairs not
touching $I$ are included, so the cost is $|C|+2i$.

There are 132,990 single allocations over the masks and $i$.
In 132,944 the cost is below twenty. The rest have cost exactly
twenty; every candidate would be required. In sixteen allocations
for the six-vertex path with an edge, $C$ contains disjoint
noncrossing pairs in $E$. This is impossible: all $E$ distances
are at most $d$, each $E$ site is strictly exposed by a supporting
unit disk, and their order on the strictly convex body $K$ is
the list order. So disjoint $d$-pairs there must cross by strict
diagonal sums. The last thirty allocations, all for the two
four-vertex paths, require both pairs forbidden together by (4)
in at least one of its two readings. This exhausts the
necessary data and proves the theorem. $\square$
