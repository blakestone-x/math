# A long retained path forces a selection in the three-component strict branch

Let $S$ consist of $n\le26$ distinct planar points. Normalize its
two greatest realized lengths to $D>1$ and one. Write $\mu(r)$
for the number of unordered pairs at distance $r$, and set
$$
 m=\min_{X\ne Y}\lvert XY\rvert,\qquad
 p=D^2-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Thus $p=w^2+\sqrt3\,w$. Say a length is rare if $\mu(r)\le n$.
A selector is a diameter-isolate at unit distance from two
different diameter mates of one original pivot. Retention suppresses
only original true leaves strictly intermediate among the mates of
their pivot, and has no effect on any pair counts.

**Theorem.** Suppose the diameter graph has $h\ge3$ edge-bearing
components and some retained path has at least eight vertices.
If $m<w$ and there is no selector, then two different lengths
are rare. There is no palette, cut count, pin count, or hull
condition. The proof does not cover the weak band $m\ge w$ or
two nontrivial components.

## 1. Original scale and unit multiplicity

Assume failure. By [2199][forest] the original diameter graph
is a forest, so its diameter is rare and all smaller realized
lengths are rich. Acyclicity ensures that the diameter edges
between the chosen retained vertices are exactly the path
edges. From eight consecutive such vertices take the three
edges $01,34,67$, in graph order. Their six ends induce a
matching because the only consecutive index pairs among
$0,1,3,4,6,7$ are the three designated edges.
Add one diameter from every other component. These $h+2$
disjoint original edges induce a matching in the original
set; suppressed leaves are not endpoints of these edges.

For clarity the matching scale follows from the direction
budget. Endpoints of diameters are strictly exposed, and
disjoint diameters cross properly by the strict diagonal-sum
inequality. Thus the unoriented directions of the chosen
segments are distinct. For a consecutive angular gap
$\theta$ in their projective direction circle of length $\pi$,
orient the two segments to have angle $\theta$. Their vector
sum is the sum of the two exchanged-head vectors, each
of length at most one since their endpoints do not form a
diameter. Hence $2D\cos(\theta/2)\le2$. Summing over the
$h+2$ gaps, including the wrap with the chosen signs, gives
$$
 D\le\sec\!\frac{\pi}{2(h+2)},\qquad
 p\le\tan^2(\pi/10)=1-\frac2{\sqrt5}<\frac18 .
$$
In particular $D<11/10$ and $m<w<p/\sqrt3<3/25$.
The active unit disks have strict common interior: the
center of the bounding box of their centers is at distance
at most $D/\sqrt2<1$ from every center.

Let $a$ be the original active count (diameter endpoints),
$\beta$ the number of multiedge components, $s_*$ the
number of multiedge star components, and $u$ the number
of original intermediate fan leaves. The long component
is not a star, so
$$
                      a\ge2h+6,\qquad \beta-s_*\ge1.
$$
Let $i$ count unsupported isolates (pins), $B=n-a-i$
the number of supported isolates, and $c$ the number of cut
endpoints. A cut is an actual unit pair of diameter isolates.
Count its occupied ordinary jumps by $r$ and the nontrivial
components of the cut graph by $g$, with $c\ge2r,\ g\ge r$.
Put $r=c=g=0$ when there are no cuts. Finally, let $j$
count the noncut isolates having exactly two active supports.

The rolling diameter list of [1964][word] has $h$ jumps
between component blocks, including the wrap with exchanged
coordinates, and $a-2h$ single advances. The steps inside
one block add successive vertices at a fixed mate until
the moving coordinate switches. Repeated like single advances
account for precisely the $u$ intermediate true leaves.
Their omission compresses the interior of a run to a single
advance between the two original extreme mates of its pivot.
It removes neither endpoint of any ordinary jump: a removed
letter is bracketed by two single advances of the same
coordinate, whereas an ordinary jump advances both coordinates.
In particular a surviving consecutive pair of centers is
either the original extremes at a common pivot or an
unchanged side of an original ordinary jump. No skipped
interval crosses a jump.

By [2255, §2][arcs], with the strict interior just verified,
the positive tight arcs of the unit lens correspond exactly
to the retained centers, with at most two tight centers at
each point. The arcs occur in the cyclic order of their
centers: the negative of an arc's outward normal exposes the
center among the active centers by subtracting the squared
disk inequalities. The cyclic normal orders in the two
strict convex boundaries therefore agree. A double is at
a junction of two consecutive arcs, with at most one per
junction. Interior-in-a-fan transitions are ruled out by
the no-selector hypothesis. For any occupied ordinary jump,
a cut across its opposed gaps strictly separates the ends
of each of its two ordinary sides. A noncut isolate unit to
both side ends would have both unit segments cross that cut
properly by the lens inequality of [1960, §1][cuts]. This
places the two supports on the same side of the cut, a
contradiction. Consequently
$$
                              j\le2(h-r).
$$
No support on a cut endpoint has been charged to $j$.

For cuts present apply [1960][cuts]: with $k\ge0$ the total
number of missing original active and boundary slots,
$$
                  \mu(1)-n=j+2r-g-i-\beta-u-k .
$$
In the cut-free case the same identity holds for $r=g=0$,
with $k=a-\beta-u-e$ where $e$ counts actual active unit
pairs. Indeed [1964, §2][word] gives this active slot bound,
even with fewer than two supported isolates. The remaining
unit pairs number $n-a-i+j$ by the lens and absence of cuts.
This also handles zero or one isolate without invoking
the full inactive-count lemma in [1867][marks]. In particular
cut-free richness itself forces at least two isolates, since
otherwise $j\le1\le\beta$.

Using $\mu(1)\ge n+1$ and $j\le B-c$ now gives
$$
 \begin{aligned}
 j&\ge1+\beta+u+i-r,\\
 2i&\le n-1-a-\beta-u-c+r\le n-2-a,\\
 i+\beta+u+k+g&\le2h-1 .
 \end{aligned}                                                     \tag{1}
$$
These inequalities use the actual component and cut count,
not the numbers of available contacts.

## 2. Original minimum contacts and the supported order

Because $D<11/10<1.16$ and $m<w$, all the local
short-minimum hypotheses of [2221, case (a)][mixed] hold,
including at least two original edge-bearing components.
The minimum is strictly below one, so $\mu(m)\ge n+1$.

The minimum pairs within the actives consist of consecutive
true sibling leaves by [2787 A][siblings] and minimum
separation on the short fan arc. A nonstar has at most one
true leaf retained at any one pivot: a nonstar pivot with
true leaves has at least one nonleaf neighbor unless the
whole component is a star, and a nonleaf neighbor is not
strictly intermediate in a fan. Thus in any nonstar the
number of consecutive true-leaf minimum pairs is at most
the number of omitted leaves. At a multiedge star the same
count is at most its omitted leaves plus one, and a single
edge contributes none. There are at most $u+s_*$ such pairs.

The active-to-supported minimum pairs are a matching by
[2221, §2][mixed]: the strict cone at an active site permits
only one minimum neighbor, and the strict short comparison
rules out a common inactive minimum neighbor of two actives.
If $m<D-1$ there is no active-to-isolate minimum pair at all,
by the triangle inequality. Every unit support of a supported
isolate at an active minimum pair must be a diameter mate
of that active endpoint. In particular a cut endpoint cannot
appear there (its cut partner is not active), nor can a
double appear (it would be an actual selector). Thus there
are at most $B-c-j$ active-to-supported minimum pairs.

Each supported site is strictly exposed relative to the
other supported sites by the radius-one disk at any unit
support. The supported minimum graph has only consecutive
edges in that convex order by [2221, §3][mixed].
Here $2\le B\le14$: the upper bound follows from
$a\ge12$, and for the lower a cut supplies two supported
isolates or the cut-free inequality (1) forces $j\ge2$.
The supported minimum graph cannot contain a cycle:
if it did, it would be the whole supported polygon of
perimeter $Bm$. For each supported site $X$ choose an
actual support $T_X$ and the outward unit normal $X-T_X$,
which strictly exposes $X$ among the supported sites.
The normals are in the same cyclic order as those vertices.
Adjacent normals differ in length by at most $D+m<\sqrt2$,
so their minor angular gap is less than $\pi/2$. The actual
cyclic gap is less than $4\pi/3$, since each normal is in
the interior of its cone, the cones at consecutive vertices
share a boundary ray, and each has width at most $2\pi/3$:
the two incident sides are minimum edges, and the interior
angle is at least $\pi/3$. Thus the actual gaps all lie in
$(0,\pi/2)$. By concavity of the unit-circle chord function
on that interval and the sum $2\pi$ of the gaps, the normal
polygon has perimeter at least $4\sqrt2$. In any direction
its width is at most the width of the supported polygon
plus $D$, by subtracting support vectors. Integrating
widths over a half-turn gives the upper bound
$$
     Bm+\pi D<14\frac3{25}+\frac{22}7\frac{11}{10}<4\sqrt2 ,
$$
a contradiction. This is the local supported-order argument
of [3072][count], with the present population bound checked.
Supported minimum pairs therefore number at most $B-1$.

Let $G$ be the minimum graph on the $i$ original pins.
By [2221, §4][mixed] the number of minimum pairs touching
pins is at most $3i+\ell$ with
$\ell=|E(G)|-\operatorname{vc}(G)$, where $\operatorname{vc}$
is minimum vertex-cover size. This includes active–pin
pairs. Add the four classes above, and substitute the
actual lower bound for $j$ from (1):
$$
 \begin{aligned}
 n+1&\le
 (u+s_*)+(B-c-j)+(B-1)+(3i+\ell)\\
 &\le 2n-2a-(\beta-s_*)-(c-r)-2+\ell .
 \end{aligned}
$$
Consequently
$$
              2a+(\beta-s_*)+(c-r)\le n-3+\ell .            \tag{2}
$$
The same inequality holds with any valid upper bound on
pin-touching pairs of the form $3i+\ell$.

## 3. Three or more components

First suppose $h\ge4$. Then $a\ge14$ and (1) gives $i\le5$.
For at most five pins we have $\ell\le4$. To verify this
last numerical bound, a planar minimum graph on five sites
has at most seven edges: if triangle-free use Mantel's
bound; otherwise each outside vertex meets at most two
vertices of a minimum triangle. If both outside vertices
meet two, they are the exterior equilateral apices of
different sides of that triangle and have distance $2m$,
so there is no extra edge. If one meets at most one, there
are at most seven edges even with the outside edge.
Graph orders at most four have at most five edges. A
two-vertex cover of a five-site graph cannot cover seven
edges: that would require the two cover sites to be adjacent
and have three mutual radius-$m$ neighbors, impossible for
two circles. A cover of size at most one gives at most
four edges. With cover size at least three the seven-edge
bound gives $\ell\le4$. Now (2) would give
$29\le2a+1\le n+1\le27$, impossible.

Let $h=3$. Then (1) gives $i\le4$. For at most three
pins, $|E(G)|-\operatorname{vc}(G)\le1$. For four pins,
[3073][fourpin] bounds the entire pin-touching contribution
by 14, because $D<11/10$, $m<w$ and there are at least
two original edge-bearing components. It allows cuts,
actual active–pin minima, and arbitrary palette. Thus use
$\ell\le2$ in (2). Since $a\ge12$, (2) is impossible at
$n\le25$. At $n=26$ it forces $a=12$, $i=4$, and
$c-r=0$. Since $c\ge2r$ there are no cuts. The original
components are a bare $P_8$ and two single edges by the
original active count, and the remaining deficits in (1)
are zero. The unit identity gives $j\ge6$, so all six
ordinary doubles are actual and all crossed unit legs at
the three jumps are present. Indeed $\mu(1)>n$ requires
$6\le j\le6$ and $k=0$; the original distinct formal
active slots must all be spent. Equality in the minimum
bound forces all $B-1=9$ supported minimum edges, hence
one path through the ten supported sites. Any two of them
have distance at most $9m$.

At a full jump take opposite diameter cells $WR,NS$
and cyclic order $W,N,R,S$. Its crossed legs $WS,NR$
are units. Put $x=WN,y=RS$, each at most one since the
cells are in different components. In coordinates
$W=(-x/2,0)$ and $N=(x/2,0)$, the swapped $D,1$ equations
place $R,S$ at abscissas $p/(2x),-p/(2x)$ with their
common positive height $H=\sqrt{1-(x-y)^2/4}\le1$
(up to reflection). The two actual doubles are
$$
 X=(0,\sqrt{1-x^2/4}),\qquad
 Y=(0,H-\sqrt{1-y^2/4}) .
$$
The other circle intersection in either case misses
opposite-row unit disks by vertical separation at least
$\sqrt3>1$, since $H,\sqrt{1-x^2/4},\sqrt{1-y^2/4}\ge
\sqrt3/2$. Thus the supported sites $X,Y$ are separated
by at least $\sqrt3-1$. On the other hand
$$
         9m<9p/\sqrt3<9/(8\sqrt3)<\sqrt3-1 .
$$
The last inequality is equivalent to $\sqrt3<15/8$.
This contradicts the length of their supported path and
eliminates the last roster. No subset multiplicity or
small-palette numerical test was used. $\square$

## Corollary at orders 25 and 26

Let $n=25$ or $26$. If $h\ge3$, a retained path has at least
eight vertices, and $m<w$, two lengths are rare **whether or not
there is an actual selector**.

Suppose failure, so there is an original diameter forest by
[2199][forest]. The new theorem treats absence of a selector.
If a selector $Y$ exists, its active supports in the given fan must be the two
original extremes: the intersection of its unit disk with the
pivot's radius-$D$ circle is a short connected arc containing
every original mate, and the two distinct tight mates are
the two ends of that arc. They therefore remain after retention
(the pivot survives too). If the selector is in the component of
the designated long path, apply [3194][same] to that actual
internal pivot, taking eight consecutive retained vertices that
include both mates. If it is in any other component, apply
[3197][outside], with the actual selector and the designated
outside path. The diameter forest is original in either invocation.
No claim for $m\ge w$ or $h=2$ follows from this corollary.

**Reproduction.** Run `sha256sum -c 3198.sha256`
and `python3 -IB verify.py | diff -u replay.txt -`.
The verifier checks only the exact scalar inequalities and
integer consequences of (1)–(2), not the geometric lemmas.

[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[count]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[fourpin]: https://github.com/blakestone-x/math/blob/b787fc9571414b24d2c9707a18da12e377b99c3c/Erdos-132-convex-lattice/four-pin-minimum-contact-debit-3073/theorem.md
[same]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/theorem.md
[outside]: https://github.com/blakestone-x/math/blob/60cbe9c9c84c9577655d595a99b6be5b372b168f/Erdos-132-convex-lattice/exterior-selected-fan-eight-path-3197/theorem.md
