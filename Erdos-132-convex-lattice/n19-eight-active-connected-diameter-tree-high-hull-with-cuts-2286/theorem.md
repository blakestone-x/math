# Eight actives, one long tree, a cut and at least eleven hull vertices

**Theorem.** Let $S$ be nineteen distinct sites in the plane with at
least eleven strict vertices of their convex hull. Suppose that apart
from isolated vertices the diameter graph is one tree on **eight**
vertices, of graph diameter at least five (measured in edges).
Suppose also that some pair of diameter isolates realizes the
second-largest distinct distance. Then at least two distinct distances
each occur on at most nineteen unordered pairs.

This concerns only the stated cut and hull range. The key is that two
kinds of contact at the occupied seams require disjoint ranges of
the **same** span. No conclusion for smaller hulls or for a tree
without a cut is asserted.

Assume a counterexample and normalize the second distance to one.
The diameter $D$ has seven pairs, so all other lengths are rich:
their multiplicities $\mu$ are at least twenty. Thus there are at
most seven lengths strictly below one, called low lengths, since
$7+9\cdot20>\binom{19}{2}$. Any rich length has a successor
strictly below twice itself by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Set
$$
 m=\min_{X\ne Y}XY,\qquad p=D^2-1,\qquad
 \sigma=D-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Here $XY$ also denotes distance. We have $p=w^2+\sqrt3w$ and
$\sigma<w<2\sigma/\sqrt3$.

## 1. The unit ledger

Use $A$ for the eight active sites (diameter endpoints), $B$ for
inactive sites with at least one unit neighbor, and $I$ for the rest.
A unit neighbor is a **support**. A unit pair of inactives is a
**cut**; write $C\subset B$ for all its participants, allowing all
cuts, and $g$ for the number of components of this cut graph on $C$.
Lower case letters count sites: $b+i=11,\ c\ge2,\ g\ge1$.

Apply the order and disk arguments of
[2265 §§1–2](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md)
through its junction formula, **before** its weak-gap assumption,
and the cut count through (1) in
[2273 §1](../n19-long-retained-tree-many-actives-strict-cuts-2273/theorem.md)
before its active-count restriction. Here is the precise interface.

* Omitting strictly intermediate mates in diameter fans (all leaves)
  retains the induced path $P_1,\dots,P_r$ with $r-1$ the graph
  diameter, $6\le r\le8$, $u=8-r$ omissions. The increasing odd and
  even rows, including their inserted leaves, are consecutive blocks
  in cyclic hull order up to reflection. A cut crosses every diameter,
  separating the rows; all its ends are strict hull vertices, in the
  two ordinary gaps between rows. Each cut crosses every disjoint
  unit segment, by the closed half-lens argument of
  [2265, cuts](../connected-diameter-trees-weak-minimum-gap-2265/cuts.md).
* In the intersection of the active unit disks just the retained
  circles have positive arcs, in center order; omitted constraints
  hold strictly, without triple junctions. Every member of
  $B\setminus C$ thus has either one active support or two,
  the latter both opposite the site across every cut, so in one row.
  These $j$ doubles occupy distinct seam junctions: at index
  $l\in\{2,\ldots,r-1\}$ the supports are $P_{l-1},P_{l+1}$, with
  span $z_l=P_{l-1}P_{l+1}<1$. Call the index **selected**. Its site
  $X_l$ lies strictly between its pivot $P_l$ and the midpoint of
  its supports, at distance
  $$
    P_lX_l=f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}.
  $$
  In particular $X_l$ is interior to that active triangle, and
  $f$ increases strictly from $\sigma$ to $w$ on $[0,1]$.
* There are $c-g$ cuts and at most four unit contacts from $C$
  to $A$ (only the extreme arms). The same-row ordinary legs are
  not unit since there is a cut. Thus the $e$ active unit pairs
  occur among only $r-3$ turn candidates, one at each pair of
  consecutive pivots. We call such a candidate **marked** when
  it is unit. The count is on the original sites, including
  intermediate leaves.

Consequently
$$
 \begin{aligned}
 20&\le\mu(1)\le e+4+(c-g)+(b-c)+j=e+4+b-g+j,\\
 5+i+g&\le e+j,\qquad u+i+g\le j\le\min(r-2,b-c),\\
 2i&\le3+r-c-g .
 \end{aligned}                                                     \tag{1}
$$
In particular there is a selected seam and $m<w$. The bounds on $i$
for $r=6,7,8$ are respectively $1,3,4$, using $j\le r-2$ too.

## 2. Turns and scales

Write $\theta_l$ for the turn at $P_l$, i.e. the angle between
its two retained mate rays, and $Z(x)=2D\sin(x/2)$, so
$z_l=Z(\theta_l)$. Each turn is in $(0,\pi/3)$. Direct all
diameters from one row to the other. Their arguments move strictly
in the same sense as one end at a time advances on the strictly
convex polygon, also through intermediate fan mates. As in
[2273 §2](../n19-long-retained-tree-many-actives-strict-cuts-2273/theorem.md),
they lie in a strip of width $\pi-2\beta$:
$$
 \beta=\arccos((3-D^2)/(2D)),\qquad
 \tau=\arccos((1+1/D)/2).
$$
Indeed they all cross a fixed cut in the same sense and both the
sum and difference with its oriented unit vector have norm at most
two by exchanging ends.

Two consecutive retained turns $x,y$ give
$$
 p\le D^2-d_3^2=H(x,y):=2Z(x)Z(y)\cos((x+y)/2),                 \tag{2}
$$
where $d_3$ is the end distance in that three-edge path.
The same applies to the **actual candidate**, taking the last
subturn of the left fan and first of the right, since those are
the immediately adjacent fan edges at the change of pivot.
A candidate is marked exactly at equality. We use strict increase
of $H$ in both arguments, $H(\tau,\tau)=p$ and $xy\ge\tau^2$,
by [2230 §1](../n19-h9-connected-nine-active-strict-2230/mixed.md):
at fixed product replacing the two turns by their geometric
mean increases $H$ weakly. In particular $Z(\tau)^2=D\sigma$.

Four turns give $4\tau+2\beta\le\pi$, hence $D<1.174$ and
$w<.1962$. For $r\ge7$ the first five turns give
$2\sqrt6\,\tau+2\beta\le\pi$ as in 2273 §2, hence $D<1.14$,
$w<.16$. For $r=6$ and $m\ge\sigma$ take the actual subturns
for the two disjoint pivot pairs $(2,3),(4,5)$; the two other
subturns restored by the omissions are each at least $\sigma/D$
by their chord lengths. Thus $4\tau+2\sigma/D+2\beta\le\pi$,
so $D<1.144,\ w<.163$. All these scalar tests use increasing
left sides.

## 3. Minimum pairs

[The contact proof](contacts.md) establishes the following facts,
in particular taking care of the central diameter at $r=6$ and
of supports that are themselves inactive.

* We have $\sigma<m<w$, and $m$ is the only realized length at
  most $w$. Consequently all selected turns have a common value
  $\lambda$ and common span $z=Z(\lambda)$, with $X_lP_l=m$.
* Minimum edges between $A$ and the inactive sites form a matching;
  call the latter endpoints **attached**. Every support of an
  attached site is a diameter mate of its attachment. Thus no
  member of $C$ is attached. Let $\theta$ be the number of
  unattached sites of $B$, so $F=b-\theta\le8$ are attached,
  including all $j$ seam sites. The symbol $\theta$ without an
  index is a count, not a turn.
* The minimum graph on $B$ is a union of $k\ge1$ paths including
  isolates, with every edge consecutive in cyclic order. The
  number $\varepsilon$ of active minimum pairs is at most $u-v$,
  where $v$ counts pivots of index $3,\ldots,r-2$ with omissions.
  For $i\le3$ the total minimum pairs meeting $I$ are at most
  $3i+\Delta$ with $\Delta=[i=3]$.

For $i\le3$ we therefore have
$$
 20\le\mu(m)\le\varepsilon+(b-\theta)+(b-k)+3i+\Delta,\qquad
 k+\theta+v\le 10-r+i+\Delta .                                \tag{3}
$$

We record how to rule out $k=1$ in the fully matched cases
below. For any cut, a member $X$ of $B$ attached to $P$ has
an active support $U$, with $PU=D$. Both $XU$ and $PU$ cross
the cut, so $X$ lies on the **same** side as $P$. The cut's
two ends are strict vertices even of the inactive set, with
all other sites of $B$ off their line. Indeed other sites on
the line must be strictly between the ends and hence are at distance strictly below one
from every site by strict convexity of squared distance.
The two open boundary arcs of the $B$ polygon between the cut
ends are on the two respective sides (one may be empty).
If $k=1$ just one cyclic adjacency is missing, so **one of
the two arcs** is unbroken. If each side has at most five
intervening $B$ sites, either arc would give $1\le6m<1$.

The [six-site argument](six.md) now excludes $r=6$. The
[longer-path argument](long.md) excludes $r=7,8$. This proves
the theorem. $\square$

## Replay

The proof is analytic. Run `python3 -IB verify.py | cmp - replay.txt`
in this directory to reproduce the auxiliary rational margins and
ledger tests. These check the numerical reductions, not a
realization census. All cited inputs may be read at
[one common snapshot](https://github.com/blakestone-x/math/tree/3605a29233eb70628560acbdec38cef719390cbf/Erdos-132-convex-lattice).
