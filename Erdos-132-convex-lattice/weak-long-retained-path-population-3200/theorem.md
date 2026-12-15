# Twelve-rank and cut-population restrictions for weak long-path diameter forests

Let $S$ consist of $n=25$ or $26$ distinct planar points.
Normalize its two greatest realized distances to $D>1$ and one,
and assume
$$
                    m\ge w=\sqrt{D^2-1/4}-\sqrt3/2
$$
for the original minimum $m$. A length is rare if its unordered
multiplicity is at most $n$. Let $h\ge2$ be the number of
edge-bearing diameter components. Suppress only original
true leaves strictly intermediate among the diameter mates
of their pivot to describe the retained paths, never to change
pair counts. Write $R\ge8$ for the maximum retained vertex order,
$a$ for the original active count (diameter endpoints),
$\beta$ for the number of components with at least two edges,
and $u$ for the total number of omitted original leaves.
A cut is an actual unit pair between diameter isolates. Write
$c$ for the number of cut endpoints, and $q$ for the number of
occupied ordinary jumps in the original cyclic diameter word.

**Theorem.** If there are not two distinct rare distances, then:

1. There are exactly twelve actual lengths, and the number of
   strict hull vertices is at most 23. At order 25, $a-h\le14$.
   At either order, $h+q\le8$.
2. If $q>0$ and $h+q=8$, the original graph is a bare $P_8$
   and $h-1$ single edges. Then $a+c=22$, every occupied jump
   has exactly one actual cut, and $(h,q)$ is one of
   $(4,4),(5,3),(6,2),(7,1)$. If $n=25,h=8,q=0$, the same
   original graph occurs, there are exactly three isolates,
   all supported, and either two or three are ordinary doubles.
3. If $n=25,h=2$ and a cut is present, then $a+c\le21$ and
   $R\le13$. At $n=26,h=2$, equality $a+c=22$ with a cut
   forces exactly one actual cut, $a=20$, and one of:
   two original bare paths of orders summing to twenty
   (each at least three, so $10\le R\le17$); or a retained seventeen-vertex
   path with one original intermediate leaf, and a single
   edge. There are no pins, all available unit slots
   are spent and both ordinary doubles at the sole vacant
   jump are actual, with exactly $n+1$ original unit pairs.

Thus, for example, the sector $h+q\ge9$, and the sector
$n=25,h=2,q>0,R\ge14$, have two rare lengths in the stated
weak band. These are population and incidence exclusions,
not a closure of the remaining weak band.

## 1. The actual palette and an original hull obstruction

Assume failure. [2199][forest] makes the original diameter
graph a forest, so $\mu(D)=a-h$ and every smaller realized
length has multiplicity at least $n+1$. There are at least
$R+h-2\ge8$ true diameter edges (the longest retained path
and one edge of each other component), so thirteen ranks
would require at least $8+12(n+1)>\binom n2$ pairs
at either order.

The weak band forbids an actual selector, meaning an
isolate unit from two different diameter mates of one
original pivot. Indeed take an exterior diameter relative
to that pivot's component. It crosses both spokes properly,
so the two mates are on the same side of its line and lie
in both endpoint unit disks. In a frame with the exterior
diameter at $(\pm D/2,0)$, each of their abscissas lies
strictly between $-D/2$ and $D/2$ (in fact its absolute
value is at most $1-D/2$). The higher mate's distance to
the other is strictly less than its distance to the
farther endpoint of the exterior diameter: compare the
horizontal differences strictly and the same-side vertical
differences weakly. Hence their span $s$ is strictly below
one. The feasible unit intersection is the inward one,
at pivot distance $\sqrt{D^2-s^2/4}-\sqrt{1-s^2/4}<w$;
the other intersection is more than one from the pivot.
The strict inequality follows from monotonic increase of
the radical difference in $s<1$. Thus equality $m=w$
also forbids an actual selector.

At most eleven labels are already closed at these orders
in precisely the following cases.

* For $h=2$ use [3113][small2], whose no-selector hypothesis
  has just been proved and which includes both cut cases.
* For $h\ge3$ with a cut use [2434][cut11].
* For $h\ge3$ without cuts and at most ten labels use
  [2363][three10] for three components and
  [2771][many10] for four or more.
* For no cuts and exactly eleven labels, [2391][many11]
  covers four or more components. At three use
  [2378][separate11] if no two single-edge blocks are
  consecutive in the original order. Otherwise there
  are exactly two single edges and a multiedge component
  (the long path excludes three single edges), so
  [2393][bare3] applies.

Consequently exactly twelve **actual** lengths occur.
At $n=25$ this gives
$$
                       a-h=\mu(D)\le300-11\cdot26=14 .
$$

For the hull bound, a more general observation is useful.
If a planar set has at most $K$ positive lengths for
$K\ge4$, and its diameter graph has two edge-bearing
components, at least one with two adjacent diameter edges,
then its number of strict hull vertices is at most $2K-1$.
Indeed all diameter endpoints are strict hull vertices:
the supporting line of the enclosing diameter disk
through an endpoint touches that disk only there.
If there are at least $2K$ strict hull vertices, choose
$2K$ of them containing the three endpoints of two
adjacent diameter edges and the endpoints of an edge
from another original component. They are still in
strictly convex position, with original $D$ attained.
Altman's bound (recalled in [Fishburn, Theorem 1, p. 66][fish])
gives at least $K$ distances on this
subset and the original palette gives at most $K$.
By [Fishburn, Theorem 2, p. 66][fish], the $2K$ vertices are
a regular $2K$-gon or a regular $(2K+1)$-gon minus one
vertex; see also the primary restatement
[Erdős–Fishburn, Lemma 2(ii), p. 118][ef].
The first diameter graph is a matching, contrary to
the chosen adjacent edges. The second is connected:
the diameter step $K$ is coprime to $2K+1$, so the
full odd polygon's diameter graph is its single cycle
in that step order, and removing one vertex leaves
one path. The surviving longest length is still the
full polygon's diameter. As the chosen subset contains
an original diameter, its diameter edges are all original
diameter edges. A path containing actual edges in two
different original components is impossible. Apply the
observation at $K=12$ to get the strict hull cap 23.
This hull test makes no claim about the number of distances
of a subset transferring richness to the original set.

A cut endpoint is also strictly exposed in the original
hull: its cut partner is within one of every site, since
it is a diameter isolate. The tangent to that unit disk
at the endpoint meets the disk only there. This is the
projection comparison of [1960, §1][cuts]. Consequently
$a+c$ does not exceed the strict hull count.
With a cut we use the **stronger prior incidence bound**
[2444][cutarc], $a+c\le2K-2=22$, since the long path
gives a nonstar. At its equality the actual cuts form a
matching. The two hull statements are not interchangeable.

## 2. Population, vacancy and equality roles

The diameter word has $h$ ordinary component jumps,
with coordinate exchange at wrap, by [1964][word].
Suppressing the intermediate true leaves only compresses
runs of repeated single advances at a fixed pivot. It
does not remove ordinary jump endpoints, since each is
on the boundary of a simultaneous step, not between
two like single advances. Thus consecutive retained
centers either share their fixed pivot at a fan seam or
give one unchanged ordinary side of an original jump.
Each other original component retains at least two
vertices, with one additional retained vertex if
multiedge. Therefore
$$
                         a\ge R+2h+\beta+u-3 .
$$
Together with $c\ge2q$, $H\le23$ and the stronger
$\,a+c\le22\,$ for cuts, this gives
$$
 R+2(h+q)+\beta+u\le
       \begin{cases}26 & q=0,\\25 & q>0.\end{cases}          \tag{1}
$$
Since $R\ge8$ and $\beta\ge1$, always $h+q\le8$.
At $q>0,h+q=8$, all the lower population comparisons
are equalities: $R=8,\beta=1,u=0,a=2h+6,c=2q$.
Each occupied jump consumes at least two different cut
endpoints and their gaps are disjoint, so there is
exactly one cut at each occupied jump. The other
original components are single edges. The allowable
$(h,q)$ follow from $1\le q\le h$.

For the following refinements write $i$ for original pins
(isolates without any unit partner), $g$ for components of
the actual cut graph, and $j$ for noncut doubles (isolates
with exactly two active unit supports and no cut partner).
Take $g=0$ without cuts. The active unit disks have
strict common interior: from a retained $P_8$ take
induced diameter edges $01,34,67$ and add one from the
other component, giving four induced matching edges in
the original graph. The usual projective head exchange
gives $D\le\sec(\pi/8)<\sqrt2$. Indeed choose the
orientations of two consecutive diameter vectors to have angle
$\theta$ in projective cyclic order. The exchanged vectors sum
to the same vector and each has length at most one, since the
matching is induced. Thus $2D\cos(\theta/2)\le2$, and all four
such gaps sum to $\pi$. A bounding box of the actives has width
and height at most $D$, so its center is within $D/\sqrt2<1$
of every active. [2255, §2][arcs] gives exactly the positive arcs
of the retained centers, with at most two tight centers. Their
order is the cyclic center order: at a point $X$ on a smooth
arc with unique center $P$, expanding $|X-Q|^2<|X-P|^2=1$
shows that $P-X$ strictly exposes $P$ among the other centers
$Q$. As the boundary normal rotates, so does this exposing
normal, differing by a half-turn. The no-selector premise now
proved removes fan doubles. A cut separates the two
original active ends of each occupied ordinary side;
a noncut double would need both its disjoint unit
contacts to cross the cut, impossible with those ends
on opposite shores. Consequently $j\le2(h-q)$.
This argument includes singleton component blocks
and singleton shores and does not assume two isolates
when proving the active mark bound.

With cuts use the original identity of [1960][cuts],
where $k\ge0$ counts missing original active and boundary
slots. Without cuts use that same identity with
$q=g=0$, $k=a-\beta-u-e$ and $e$ the active unit count
from [1964, §2][word]; the other pairs number $n-a-i+j$.
In both cases
$$
 \mu(1)-n=j+2q-g-i-\beta-u-k,\qquad
                   g+i+\beta+u+k\le2h-1 .                 \tag{2}
$$
At $n=25,h=8,q=0$, $\mu(D)\le14$ gives $a\le22$,
whereas the lower bound gives $a\ge22$. Then
$R=8,\beta=1,u=0$, so the forest is a bare $P_8$ plus
seven edges. As $j\le n-a-i=3-i$, the exact unit
identity and richness force $2i+k\le1$, hence $i=0$
and $j=2$ or $3$. All three isolates really are
supported. This argument uses neither a numerical
chart nor rare distances on a subset.

## 3. Two components with an actual cut

Let $h=2$ and $q>0$. In order 25, $a-h\le14$ gives
$a\le16$. If $a+c=22$, then $c\ge6$ and the actual
cuts form a matching by [2444][cutarc], so $g=c/2\ge3$.
But (2) and $\beta\ge1$ give $g\le2$. Thus $a+c\le21$,
a strict improvement of the cut incidence cap in this
case.

For either order, $\beta=1$ or 2. If $\beta=2$, two
occupied jumps would give $j=0$ and $\mu(1)\le n$
by (2). Thus $q=1$, and since $j\le2$ and $g\ge1$,
the identity forces $j=2,g=1,u=i=k=0$. Both original
trees are bare paths of at least three vertices, so
$a\ge R+3$. In order 25 we get $R\le13$.

If $\beta=1$, the other component is a single edge.
The no-selector alternative of [2579, Corollary][barecuts]
excludes every bare long path plus edge with either
one or two occupied jumps (the path here has at least
eight vertices, above its required five). For $q=2$
the identity forces $u=0$ (since $j=0$ and $g\ge2$),
hence that literal bare case. Thus $q=1$ and a remaining
failure must have $u\ge1$. Then (2)'s identity with
$j\le2$ forces $u=1,g=1,j=2,i=k=0$. This is the
order-free local saturation argument of [3071, §1][edgecut]. Its Step 1 starts with the
pair budget for its own smaller orders, but the displayed unit
identity and local bare-case elimination above do not use that
budget, its theorem at orders 23/24, or its eleven-label charts.
Now $a=R+3$, again giving $R\le13$ at order 25.

Finally at order 26, if $a+c=22$ with $h=2,q>0$,
2444 makes the cuts a matching. The just-proved
original role count gives $g=1$, so $c=2$ and $a=20$.
If $\beta=2$, the two bare paths have orders summing
to twenty. If $\beta=1$, then $R=17$, with the
unique original intermediate leaf and the disjoint
edge. The unit identity gives exactly $n+1$ units in
both cases, with the stated full vacancy and no
remaining losses. This is an exact necessary role
description, not an assertion that the boundary
geometries are attainable. $\square$

**Reproduction.** Run `sha256sum -c 3200.sha256`
and `python3 -IB verify.py | diff -u replay.txt -`.
The integer checker verifies the population and equality
implications only, not the geometric antecedents.

[fish]: https://doi.org/10.1016/0925-7721(94)00020-V
[ef]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=4
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[three10]: https://github.com/blakestone-x/math/blob/04c3c2877a2dc37889e67c35a705c70128ef33dd/Erdos-132-convex-lattice/ten-label-no-cut-three-and-few-edges-2363/theorem.md
[separate11]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-separated-single-edges-2378/theorem.md
[many11]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md
[bare3]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-three-diameter-components-two-single-edges-2393/theorem.md
[cut11]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-diameter-components-2434/theorem.md
[cutarc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[barecuts]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[many10]: https://github.com/blakestone-x/math/blob/3af39790e378d427d92b831f41405bbadf8dd0a4/Erdos-132-convex-lattice/weak-no-cut-many-components-2771/theorem.md
[edgecut]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/edge-long-path-weak-cut-3071/theorem.md
[small2]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/two-components-no-selected-seam-3113/theorem.md
