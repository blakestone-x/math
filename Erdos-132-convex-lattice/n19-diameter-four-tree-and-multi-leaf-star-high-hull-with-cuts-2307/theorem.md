# A diameter-four tree and a star: a unit cut with at least nine active sites

**Theorem.** Let nineteen distinct planar sites have at least
twelve strict convex-hull vertices. Suppose the diameter graph
off its isolates consists of two components:

* a tree of graph diameter four (four edges in a longest path);
* a star with $t\ge2$ leaves.

Assume there are at least nine active sites (diameter endpoints).
Normalize the second-largest distance to one. If two diameter
isolates form a unit pair (a **cut**), then either the unit
distance or the minimum distance occurs on at most nineteen
unordered pairs. In particular two different distances have
multiplicity at most nineteen.

This includes extra leaves at the central pivot, either end of
the three-pivot spine, the star, or any combination. It excludes
the bare five-vertex and three-vertex paths together, which would
have only eight active sites. The proof forces a strict minimum
gap from unit richness, then counts actual minimum matches. It
does not assume rarity at the third rank. The set retained below
is geometric bookkeeping only: **all** multiplicities, including
active units touching omitted leaves, are on the original set.

## 1. The four pivot fans

Write $\mu$ for multiplicity on unordered pairs, $D>1$ for the
diameter, $m$ for the minimum distance and $d_{xy}$ for the
distance between sites $x,y$. Put
$$
     p=D^2-1,\quad
     w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3 w .
$$
The active set $A$ has $a=8+u$ sites, with $1\le u\le9$
since a cut needs two isolates. The $a-2$ diameter pairs are
rare. Suppose $\mu(1),\mu(m)\ge20$.

Here are the order facts needed from
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
and the first part of
[2234 §2](../two-caterpillars-low-third-rank-structure-2234/theorem.md),
before any hypothesis on the third length. All active sites are
strict vertices by their diameter disks at their mates. Disjoint
diameters cross by strict diagonal sum. A cut separates the active
sites into two hull chains; each diameter crosses the cut.
Write each diameter as an index cell in the two chains, each
listed forwards in cyclic order. The cells are coordinatewise
ordered by crossing, and every index occurs. Thus each step in
their list advances one or both coordinates by one. There is a
simultaneous step between components and the other simultaneous
step is the wrap, interchanging chains. Indeed the first and last
cells use both first and both last indices, respectively, and
a simultaneous step separates disjoint components, while single
steps preserve connectedness.

A pivot is a nonleaf in either tree. Each maximal run of like
single steps lists all mates of one pivot. Strictly intermediate
mates in such a list occur only once, hence are leaves.
Retain the extreme mates, setting aside the intervening ones.
Now every pivot has degree two, and the components are paths on
the same pivots, with two retained leaves each. Thus pivots
induce a path in each component (a single vertex is allowed).
A longest path has the number of pivots plus one edges: one
can extend the pivot path at both ends by leaves, and no path
can have other internal vertices. So there are three pivots in
the first component and one in the star. Exactly $u$ letters
have been set aside. This is also the straight-step defect
count of 1960: a pivot of degree $d$ gives $d-1$ consecutive
single steps of one kind, with $d-2$ repetitions. The count
is on the original list.

Label the retained actives in cyclic order $0,1,\ldots,7$ with
diameter paths
$$
                      0,4,1,5,2\ ;\qquad 6,3,7 .
$$
Indeed either spoke separates $0,1,2$ from $4,5$, by crossing
every path edge. The two leaves are in the same gap of the path
letters, opposite the center. Orient from the center $3$ toward
the leaves through $4,5$, numbering these two in this order by
reversing the path if necessary, and then naming the leaves in
order. On the other arc $0$ precedes $1,2$ by crossing $04$
with $15,25$; and $1$ precedes $2$ by crossing $14$ with $25$.

On the six endpoints of $04,25,36$ there is no other diameter.
Two of these three unoriented lines make angle at most $\pi/3$.
Orient at that angle and exchange heads: the sum vector is
unchanged with norm at least $\sqrt3 D$, and each exchanged
length is at most one. Thus
$$
 D\le2/\sqrt3<1.16,\qquad
 w<\frac p{\sqrt3}\le\frac1{3\sqrt3}<\frac{\sqrt3}{8}.            \tag{1}
$$

## 2. Unit contacts on the original sites

Write $B$ for the isolates with unit partners, $C\subseteq B$
for cut endpoints, $E=B\setminus C$, and $I$ for isolates
without unit partners. Use the counts
$$
           i=|I|,\qquad b=|B|=11-u-i,\qquad c=|C| .
$$
All isolates are counted, including those on the hull.
A support of any $B$ site is a unit partner. Each site of $E$
has one or two supports, all active, by the abstract local degree bound of
[1030](../second-distance-local-degree2-1030/README.md),
since there are at least two isolates. A site of $E$ with two
supports is called a double.

No omitted leaf supports an isolate. Indeed each isolate lies
within one of all retained active sites. Its unit disk clips the
radius-$D$ circle about a pivot to a short arc containing both
extreme mates. All intervening mates are strictly in the disk:
the mates lie on the minor arc between the extremes, since their
directions at the pivot are in convex order with total spread at
most $\pi/3$ by the diameter bound. This argument is **not**
applied to active unit partners of omitted leaves.

Each double occupies a distinct gap between successive retained
actives. Here are details. The intersection of their closed unit
disks contains all isolates, with a strict interior point at the
midpoint of two of them. Every circle supplies a positive arc:
for a retained active $Z$ choose a retained mate $P$. If $P$ has
no other retained mate, it violates only the disk at $Z$. Otherwise
its other retained mate is $V$; put $F=(1-h)P+hV$, $h=1-1/D$.
Then
$$
 FV=1,\quad FP=D-1,\quad FZ^2=1+hVZ^2>1,\qquad
 FW^2\le1-h+h^2D^2<1
$$
for every retained active $W$ other than $P,V,Z$. Use the
squared-distance identity for a convex average and $D(D-1)<1$.
Moving the violating point towards the strict midpoint until
entry into the disk at $Z$ gives a positive arc. Short-arc
clipping makes each arc connected. The negative outward normals
on its interior strictly expose the center among the retained
actives, so the arcs occur in cyclic center order. At a double
the two tight circles meet transversely and the other constraints
are strict. Thus it is a transition of successive arcs; each
ordered transition occurs at most once.

The **seams** $01,12,45,67$ are the gaps with common diameter
mate (the pivot). Their spans are strictly below one by the
same-side lens argument of
[2156 §1](../short-sibling-pruning-credit-2156/theorem.md):
a diameter of the other component crosses both spokes, putting
the two mates on the same side in its unit lens. With that
diameter at $(\pm D/2,0)$ and both mates above it, the mate
abscissas have modulus strictly below $D/2$; the distance
between mates is strictly less than that of the higher one to
its farther diameter endpoint, at most one. This also ensures
three distinct lengths. The remaining gaps are ordinary,
organized into two jumps
$$
                          (23,56),\qquad (34,70).
$$
Every cut crosses all diameters and disjoint units by 1960.
Consequently it separates $0,1,2$ from $4,5$ and $3$ from
$6,7$. According to which side contains $3$, it joins one of
the two pairs of gaps above. These are the original simultaneous
steps: setting aside inner leaves shortened only the single-step
runs, never removing either extreme mate. Let $r=1$ or $2$ count
the occupied jumps. Their gaps are disjoint, so $c\ge2r$.

Apply 1960 to the **original** set. There are $a=8+u$ active
letters, two components of at least two edges and $u$
straight-step defects. Thus at most
$$
                        a-2-u-2r=6-2r
$$
active units are possible, regardless of endpoints. The same
ledger gives at most $4r$ active-to-$C$ units (first and last
contacts in each shore per occupied jump) and at most $c-r$
cuts (ordered cut cells in each jump). Both supports of a double
must be on the same side of every cut since both unit edges cross
it. Hence a double cannot occupy an ordinary gap in an occupied
jump.

Count doubles on seams and ordinary gaps by $s,o$, respectively.
We have
$$
 s\le4,\qquad o\le4-2r,\qquad s+o\le b-c,
 \qquad 20\le\mu(1)\le(6-2r)+4r+(c-r)+(b-c+s+o).
$$
Consequently
$$
 u+i\le s+o+r-3,\qquad
 2(u+i)\le8-c+r\le8-r\le7 .                                    \tag{2}
$$
In particular $i\le2$. If $s=0$ then $u+i\le1-r\le0$,
impossible. The distance from a seam double of span $z<1$
to its pivot is
$$
         F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w .
$$
The opposite choice on the perpendicular bisector is more than
$\sqrt3>D$ from the pivot, and $F$ increases strictly for $z>0$
by rationalization. Therefore **$m<w$**, even though no strict
gap was assumed.

## 3. Simultaneous saturation of both counts

Use the active-pair argument in
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
on all active sites. For a forest with $D<5/4$, before assuming
extra sibling separation there, it shows every active distance
exceeds $w$ except possibly between leaves at a common pivot.
It uses Ptolemy or projection in the absence of a common mate
and a three-edge diameter path when one endpoint with a common
mate is not a leaf.

Let $l,h,j$ be the numbers of leaves attached at the successive
pivots of the first tree. We have $l,j\ge1$, $h\ge0$ and
$l+h+j+t=4+u$. Leaf siblings can attain the minimum only at
consecutive positions among those leaves on the short arc.
The original active minimum count therefore satisfies
$$
 \varepsilon\le(l-1)+(h-1)_++(j-1)+(t-1)=u+1-[h>0].
$$

Apply case (a) of the
[mixed theorem of 2221](../strict-gap-matched-seam-geometry-2221/mixed.md)
to the original set: there are two components, $D<1.16$ and
$m<w$.

* Minimum pairs from $A$ to $B$ form a matching of size $q$.
  Every support of a matched site in $B$ must be a diameter mate
  of its matching active. Cut sites are therefore impossible, as
  is a double on an ordinary gap (no common mate).
  Hence $q\le b-c-o$.
* The minimum graph on $B$ has maximum degree two and no cycle
  of order at most eleven. Here $2\le b\le10$, so it has $b-k$
  edges for $k\ge1$ path components, isolated sites included.
* Sites in $I$ contribute at most $3i$ minimum edges in total.
  Indeed the bound from $I$ to $A\cup B$ is $3i$ minus the
  minimum vertex-cover size inside $I$, which pays for every
  internal edge since $i\le2$.

Consequently
$$
 20\le\mu(m)\le\varepsilon+q+b-k+3i,\qquad
 9-2i\le9+u-2i+k-\varepsilon\le q\le11-u-i-c-o .
$$
The outer bounds give $u+c+o\le2+i$. On the other hand (2)
and $s\le4$ give $o\ge u+i-r-1$. Combining in the indicated
directions yields
$$
 2u+c-r+i-1 \le u+c+o \le 2+i,\qquad
               3\le2u+r\le2u+c-r\le3 .                         \tag{3}
$$
Since $u,r\ge1$ and $c\ge2r$, equality forces
$$
              u=r=1,\quad c=2,\quad s=4,\quad
              k=1,\quad\varepsilon=2 .
$$
Indeed equality in the lower bound on $o$ requires all four
seams, while equality $q=9-2i$ requires $k=1$ and
$\varepsilon=u+1$. In particular $h=0$.

## 4. All four seam displacements are minimum

The equality in (3) gives more than the number of matches:
$q=b-c-o$. The matching therefore covers **every** site of
$E$ except its ordinary doubles. In particular all four seam
doubles are matched. The matching active must be their common
diameter mate, and this mate is unique since the diameter graph
is a forest. Thus each seam double is at distance exactly $m$
from its own pivot. By strict increase of $F$ all four spans
agree.

If the sole extra leaf lies in the tree then $t=2$. Equality
in the sibling bound forces the star leaves to be a minimum
pair. Thus $d_{67}=m=d_{45}$. But $4,5$ are two nonleaves,
so $d_{45}>w$ by the active-pair test of §3, whereas $m<w$.
Specifically its common-mate case applies on the three-edge
path $5,1,4,0$: the two spans are below one, and $50$ is not
a diameter since the original graph is a forest.
This excludes both possible end attachments; a central one
already fails the sibling bound.

It remains that the extra leaf lies in the star, $t=3$.
Both consecutive leaf gaps of the three-leaf star are minimum
since $\varepsilon=2$. Its extreme span is therefore at most
$2m$ by the triangle inequality. In particular
$$
                  d_{01}=d_{45}=d_{67}\le2m .
$$
On the diameter path $0,4,1,5$ use position vectors $Z_j$.
Since $05$ is not a diameter,
$$
 \begin{aligned}
 p&\le D^2-d_{05}^2\\
  &=d_{04}^2+d_{15}^2-d_{14}^2-d_{05}^2\\
  &=2(Z_0-Z_1)\cdot(Z_5-Z_4)\\
  &\le2d_{01}d_{45}\le8m^2<\sqrt3m<p .
 \end{aligned}
$$
The last two strict inequalities use $m<w<\sqrt3/8$ and
$p=w^2+\sqrt3w$. This contradiction proves the theorem.
$\square$

## Reproduction

The proof is analytic. The [diagnostic](verify.py) checks both
pairs of opposite gaps and the inequalities for all
$1\le u\le9$. It first allows the upper bound
$\varepsilon\le u+1$ and enumerates both budgets, permitting
all $r,c,i,s,o$ in §2 and $1\le k\le b$, $0\le q\le b-c-o$.
There are two possible rows before placing the extra leaves.
It then checks every ordered distribution $(l,h,j,t)$, including
the central-pivot debit. In each of the two rows just three
placements reach the required $\varepsilon$: either end
attachment or the larger star. None is geometrically asserted.

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions.
The [replay](replay.txt) is not formal proof-assistant verification.
Linked inputs were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
