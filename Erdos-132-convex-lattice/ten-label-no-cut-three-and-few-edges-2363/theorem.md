# Ten distances without cuts: three components and a bounded number of single edges

Let $n\ge21$ distinct planar sites realize at most ten different
distances. Assume the diameter graph is a forest, and count only
its nontrivial components. Normalize the two largest distinct
lengths to $D>1$ and one. Assume **no cut** (two isolates of the
diameter graph are never at unit distance) and the weak gap
$$
         m\ge w=\sqrt{D^2-1/4}-\sqrt3/2
$$
for the minimum distance $m$.

**Theorem.** Each of the following cases has two distinct distances,
each occurring on at most $n$ unordered pairs.

1. There are exactly three nontrivial components, of arbitrary types.
2. There are $h\ge4$ nontrivial components, at most two of which
   are single edges. There is no restriction on the other trees.

In particular the ten-distance assumption can be dropped in these two
cases when $n=21$. Indeed the diameter has at most $20$ pairs, and ten
other rich distances (each on at least $22$ pairs) would exceed
$\binom{21}{2}=210$ pairs. This does not give such a removal at general
orders. It is not a theorem for arbitrary forests with cuts, or for all
numbers of single-edge components when $h\ge4$.

## 1. The score on the original set

Suppose the conclusion fails. If all components are stars, including
single edges as stars, apply the all-deficit corollary of
[2183](../three-diameter-stars-low-deficit-2183/theorem.md) at three
components and [2086](../diameter-star-forests-all-deficits-2086/theorem.md)
at four or more. We may assume that a nonstar is present. Hence in
both cases $k$, the number of components consisting of one edge,
satisfies $k\le2$. Write $\beta=h-k$.

Since the diameter is rare by acyclicity, every smaller length is rich.
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md) and padding
below $m$ by repeated halvings if necessary, the common palette is
contained in
$$
 0<\lambda_1<\cdots<\lambda_8<\lambda_9=1<D,\qquad
           \lambda_{j+1}\le2\lambda_j\quad(1\le j\le8).
$$
Call lengths below one low. The scale argument in
[2322 §1](../n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md)
is independent of the total population: use two disjoint diameters of
one nonstar and one in each of two other components. In the projective
circle, exchange of heads gives each direction gap at least
$2\arccos((1+1/D)/2)$ (both exchanged pairs cannot be diameters in a
forest) and at least two gaps are at least $2\arccos(1/D)$ across
components. Their sum is $\pi$, so
$$
                   D<1.12<2/\sqrt3,\qquad D^2-1<.255.
$$
Indeed at $1.12$ the cosine of the sum of the two half-gap bounds
is $(1325-\sqrt{327\cdot159})/1568<.7$.

Use the rolling list and active mark rule of
[1867](../second-distance-occupancy-defect-1867/theorem.md) and
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
As in 2322 §1, the $a$ diameter endpoints (actives) are in strict
convex position. Each component supplies one block in the cyclic
diameter list modulo the coordinate exchange. A jump between blocks
$(W,R)\to(N,S)$ advances both rows. Its possible active unit marks
are $WS,NR$; the ordinary sides $WN,RS$ are low. Indeed two components
meet at most once, since $h\ge3$. Write $b_J$ for the number of the
two marks missing at jump $J$.

Suppress just for description the $u$ strictly intermediate mates in
fans: all are leaves. The nonleaf vertices of each multi-edge tree
are connected and now have degree two. The retained path has length
$t$ in edges, the original graph diameter of the tree, with two
extreme leaves. A block from a single edge has $t=1$. The original
multi-edge block has $t-1$ alternating runs of single advances, with
$t-2$ possible internal unit marks, one at each change of direction.
The mark uses the two outside vertices of the three consecutive
diameters at the change, **before** suppression. Different changes
have different central edges and different marks by uniqueness of
tree paths. No internal mark is possible at $t=1$. Thus for $b$
missed internal marks the actual active unit count is
$$
    e=2h+\sum_{t\ge2}(t-2)-b-\sum_J b_J
      =a-u-\beta-b-\sum_J b_J,
$$
where $\sum$ over $t$ counts blocks and $a=u+\sum(t+1)$.

As in 2322 §1 each isolate has at most two unit supports. Here the
intersection of the active unit disks has interior by the bounding-box
center test $D/\sqrt2<1$. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
the contributing centers are the retained ones in cyclic order, with
exactly two tight centers at each junction. Thus a double support
selects a side of the retained active order, at most once per side.
Except for ordinary sides these join two mates of a common pivot.
Their chord $z$ is low: the two mates lie on the same side of a
diameter of another component by crossing both spokes, and $z\ge1$
would give a crossed diagonal sum exceeding two across components.
Of the two unit intersections, one misses the pivot disk, the other
has distance $\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w$ to that pivot by
strict increase in $z<1$. Neither can be an actual site, including
when $m=w$.

Write $j_J$ for the number of selected ordinary sides at jump $J$,
and $i$ for the number of isolates with no unit support. With no cuts
the unit count equals $e+n-a-i+\sum_J j_J$. Consequently the scores
$S_J=j_J-b_J$ satisfy
$$
                  \sum_J S_J\ge\beta+1+u+b+i.                 \tag{1}
$$
Use letters $F_j,A_j,B_j$ for jumps with $j$ selections and $0,1,2$
missing marks, respectively. Positive scores occur just at $F_2$
(score two) and $F_1,A_2$ (score one).

## 2. Two selections and the single-edge interface

First, $F_2$ can occur only between two single edges. In fact if a
multi-edge block is incident, orient it to end at the jump with last
two diameters $(Z,R),(W,R)$, then $(N,S)$ as above. The five active
sites occur in order $W,N,R,S,Z$ up to reversal. Here $WZ$ is low
by the common mate, $ZN,ZS$ low since they are excluded from this
jump's marks and there is no other jump between these blocks. This
uses the actual $Z$, even if intermediate. The doubles $X,Y$ on
$WN,RS$ have only their stated supports, see each other below one
and see the $n-7\ge14$ remaining sites below one, by no cuts and
exact supports. This is forbidden by
[2341](../ten-label-full-diameter-jump-obstruction-2341/theorem.md).

We will also use the following direct consequence of
[2359](https://github.com/blakestone-x/math/blob/6ae3beb91a275bf4639ca803d295f9f058bd1909/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md).
At $F_2$ or $A_2$, there cannot exist a further site at **one**
of the four active ends at unit distance, and low to the other
three and both doubles. Indeed the order $W,N,R,S$ is cyclic up
to reversal, $WR=NS=D$. Put $(B,P,F,Q)=(W,N,R,S)$ for $WS=1$
or $(N,W,S,R)$ for $NR=1$, renaming doubles by their sides.
All unlisted pairs are low. In the asymmetric single-mark mode
the $n-6\ge15$ remaining sites, including the proposed further site,
are low to both doubles. In the other modes use that further site
as the seventh, with at least fourteen remaining sites low to both
doubles. No restriction on other contacts of those auxiliaries is
needed.

Suppose now $F_2$ does occur, necessarily at the sole meeting of two
single-edge components. In the order
$$
                  (Z,T),\quad(W,R),\quad(N,S)
$$
let $WR,NS$ be those components. Both $Z,T$ are low to $N,S$:
for $h>3$ these are nonadjacent blocks, and for $h=3$ the
third component must be a nonstar, whose two terminal edges
are disjoint (already in the original list). Hence a mark at
its other end cannot involve $Z,T$.

If $ZR=1$, then $Z$ is low to $W,N,S$ and to both doubles
by their exact supports, violating the consequence above. If
$TW=1$ use $T$ in the same way. If the preceding jump selects
$ZW$, its actual double is at unit distance from $W$ but low to
$R,N,S$ by exact supports and to both other doubles by no cuts.
If it selects $TR$, use that double with $R$. All three blocks
are distinct and the selected sites are distinct. Thus the
preceding jump must be $B_0$, of score $-2$. Reading backward
gives the same conclusion at the following jump. The two flanks
are different even for $h=3$. All remaining jumps score at most
one, so $\sum S_J\le 2-4+(h-3)=h-5$, contradicting (1).

## 3. The two ends of a nonstar

Every score now is at most one, so (1) becomes
$$
              \sum_J (1-S_J)+u+b+i\le k-1\le1.               \tag{2}
$$

Choose a nonstar block. Consider either end, reading toward
the jump. Unless there is an intermediate mate at the terminal
pivot or the first inward change misses its mark, the literal
entries have the form
$$
            (Z,V),\quad(Z,R),\quad(W,R),\quad(N,S)
$$
with $WV=1$. Indeed the final run has length one, and the
preceding advance is on the other row. The third edge from
the end, $ZV$, may use an intermediate $V$. The six actives
occur in the cyclic order $W,N,V,R,S,Z$ up to reversal.
$WZ,RV$ are low by common mates; $ZN,ZS,VN,VS$ are low
because this is the only jump between the two blocks and
none of these pairs is its crossed leg. No other active high
pair remains except the crossed legs, the marked $WV$ and
the four diameters displayed.

If the jump is $F_1$, the selected isolate is supported by
$W,N$ or $R,S$ and is low to all other sites. The fourteen
further witnesses are available since $n\ge21$; this is
[2352](https://github.com/blakestone-x/math/blob/beab8072fbdff39f633471fe032699f9dfc0826c/Erdos-132-convex-lattice/ten-label-one-selected-marked-run-2352/theorem.md),
impossible in both orientations. At $A_2$ take $V$ as
the further site of §2: $VW=1$, and $V$ is low to $R,N,S$
and to both doubles. This too is impossible.

Hence each of the two ends requires at least one of these
items on the left of (2):

* a loss $1-S_J\ge1$ on its incident jump;
* one of the $u$ intermediate leaves at its terminal pivot;
* a missing internal mark at its first change.

The two jumps are distinct; the two terminal pivots of a
nonstar are distinct and their intermediate leaves disjoint.
The first and last changes are distinct at $t\ge4$, even if
one or more runs were lengthened. Three different types of
items use different summands of (2). The only possible
reuse is therefore the very same missing internal mark when
$t=3$. In that case (2) forces $b=1$, $u=i=0$, and every
jump scores one. A second nonstar could not have even one
end covered, since the mark belongs to the chosen block.
Thus the original nonstar is a **bare** path on four vertices,
and all other components are stars. Apply
[2180](../three-components-one-hinge-2180/theorem.md) for
$h=3$ or [2157](../mixed-diameter-hinges-and-stars-2157/theorem.md)
for $h\ge4$. Both allow arbitrary isolates and stars, including
single edges. This gives the final contradiction. $\square$
