# A five-vertex diameter path, a larger star and a unit cut

**Theorem.** Let nineteen distinct planar sites have at least
twelve strict convex-hull vertices. Suppose their diameter graph
off its isolates consists of a five-vertex path and a disjoint
star with $t\ge3$ leaves. Normalize the second-largest distance
to one. Suppose there is a **cut**, a unit pair between diameter
isolates. Then either the unit distance or the minimum distance
occurs on at most nineteen unordered pairs. In particular two
different distances have multiplicity at most nineteen.

The proof counts both ends of the distance list. Extra leaves
consume unit capacity but could earn minimum edges. Simultaneous
saturation would force a three-leaf star with both sibling gaps
minimal and four occupied seam junctions. Every such junction must be
matched at the minimum to its own pivot. This forces two short chords
of the path, contradicting a diameter inequality. No minimum-gap
assumption or third-rank rarity assertion is needed. The theorem
does not treat sets without cuts or the unrestricted conjecture.

## 1. The retained polygon and its scale

Write $\mu$ for multiplicity on unordered pairs, $D>1$ for the
diameter, $m$ for the minimum distance, $d_{xy}$ for the distance
between sites $x,y$, and
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3 w .
$$
The active set $A$ of diameter endpoints has $8+u$ sites where
$u=t-2\ge1$. There are $6+u$ diameter pairs and at least two
isolates, so $u\le9$ and $D$ is rare. Suppose
$\mu(1),\mu(m)\ge20$.

For the unit and order counts retain only the two extreme star
leaves along their short arc about the center, setting aside the
other $u$ leaves. By
[2156 §1](../short-sibling-pruning-credit-2156/theorem.md)
every two leaves are at distance below one and no unit pair
is lost. The presence of three distinct lengths needed there
also follows from sibling separation: a diameter of the other
component crosses all spokes, so two leaves are on the same
side in its unit lens, at separation less than one. To see this,
put the diameter at $(\pm D/2,0)$ with the leaves above it.
Both abscissas have modulus less than $D/2$. The distance
between the leaves is strictly less than that of the higher
leaf to its farther diameter endpoint, which is at most one. The interior leaves are
strictly
closer than one to every site other than the center by strict
convexity of squared distance along the relevant angular interval.
The diameter and unit lengths persist, the latter at least at the
cut. Isolates and cuts are unchanged. We use the **original**
minimum throughout, not the minimum of the retained set.

Label the retained actives in cyclic order $0,1,\ldots,7$ with
diameter paths
$$
                      0,4,1,5,2\ ;\qquad 6,3,7 .
$$
For clarity, diameter endpoints are strictly exposed by their
mates' diameter disks. Disjoint diameters cross by strict diagonal
sum. Thus either spoke separates $0,1,2$ from $4,5$, by crossing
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
 w<\frac p{\sqrt3}\le\frac1{3\sqrt3}<\frac{\sqrt3}{8},\qquad
 w<\frac{2\sigma}{\sqrt3}.                                      \tag{1}
$$
The last inequality follows by rationalizing and using
$\sqrt{D^2-1/4}>\sqrt3 D/2$.

## 2. A forced strict gap

Write $B$ for the isolates with unit partners, $C\subseteq B$
for cut endpoints, $E=B\setminus C$, and $I$ for isolates
without unit partners. Use the counts
$$
            i=|I|,\qquad b=|B|=11-u-i,\qquad c=|C|.
$$
All isolates are counted, including those on the hull.
A support is a unit partner. Each site of $E$ has one or two
active supports by the abstract local degree bound of
[1030](../second-distance-local-degree2-1030/README.md),
since there are at least two isolates. All its supports survive
the pruning. Call a site in $E$ with two supports a double.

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
same-side lens argument in §1, applied to two spokes of the pivot
and a diameter of the other component. The other gaps are
**ordinary**, organized into two jumps
$$
                          (23,56),\qquad (34,70).
$$
By [1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md),
cut endpoints are strict hull vertices and every cut crosses every
diameter and disjoint unit. Thus it separates $0,1,2$ from $4,5$
and $3$ from $6,7$. According to which side contains $3$, it joins
one of the two displayed pairs of gaps. Let $r=1$ or $2$ be the
number of jumps containing cuts. Their gaps are disjoint, so
$c\ge2r$.

Apply the counts of 1960 to the **retained** set. Its two
nontrivial components have at least two edges each, and there
are no straight-step defects since all retained degrees are at
most two. Thus the number of active unit pairs is at most
$8-2-2r=6-2r$. There are at most $4r$ active-to-$C$ units
(first and last contacts in each of the two shores per occupied
jump) and at most $c-r$ cuts (ordered cut cells in each jump).
No original unit has been dropped. The supports of a double are
on the same side of any cut, as both unit edges must cross it.
Thus no ordinary gap of an occupied jump can give such a double.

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

Restore all $u$ leaves. The active-pair argument in
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
for a forest with $D<5/4$, before assuming sibling separation,
shows that active distances exceed $w$ unless both sites are
leaves at a common pivot. It uses Ptolemy or projection without
a common mate and a three-edge path when a common mate exists
but one endpoint is not a leaf. Thus the active minimum count
$\varepsilon$ comes only from star leaves, and
$\varepsilon\le t-1=u+1$ by strict chord increase on their
short arc.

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
$\varepsilon=u+1$. Also $q\ge5$, so $m\ge\sigma$: compare
a matched pair with any diameter mate of the active endpoint,
which is within one of the inactive endpoint.

## 4. All four seam displacements are minimum

The equality in (3) gives more than the number of matches:
$q=b-c-o$. The matching therefore covers **every** site of
$E$ except its ordinary doubles. In particular all four seam
doubles are matched. The matching active must be their common
diameter mate, and this mate is unique since the diameter graph
is a forest. Thus each seam double is at distance exactly $m$
from its own pivot. By strict increase of $F$ all four spans
agree.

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

### A cross-check on short distances

For clarity, the saturated data of §3 also permit at most 39
pairs within $w$. This bound is **not** used to force the
equal spans in §4; doing so would require another multiplicity
assumption. Here are the details of this alternative check.

There are now nine actives and ten isolates. Both consecutive
leaf gaps of the three-leaf star are minimum. Its extreme span
$d_{67}$ is at most $2m$ by the triangle inequality and exceeds
$w$: if the common consecutive angle at the pivot is $\theta$,
then $2\theta\le\pi/3$ and
$$
 d_{67}=2m\cos(\theta/2)>\sqrt3 m>w
$$
by (1) and $m\ge\sigma$. Thus there are at most two active
pairs within $w$.

Among isolates the segments of length at most $w$ give a plane
graph. Indeed $w<2m/\sqrt3<\sqrt2m$, so no site lies inside
an edge, and crossing edges would be the diagonals of a convex
quadrilateral. A right or obtuse angle would force at least one
diagonal to be at least $\sqrt2m$. Each of the $b=10-i\ge8$
sites of $B$ is strictly extreme among the isolates, exposed by
the unit disk at any support, active or inactive. Triangulation
therefore bounds these edges by $3\cdot10-3-b\le19$.
One may perturb slightly to general position retaining strict
vertices and the plane drawing: no edge passes through a third
site and disjoint segments are separated.

The closed-threshold comparison of the mixed theorem applies
since $m\ge\sigma$ and bounds each active's inactive neighbors
within $w$ by two. This gives at most
$$
                         2+19+2\cdot9=39
$$
pairs in all within $w$.

### Reproduction

The proof is analytic. The optional [diagnostic](verify.py)
checks the reduced orders, both pairs of opposite gaps, and
the inequalities for all possible star sizes. In particular
it allows every $1\le u\le9$, $r=1,2$, $0\le i\le10-u$,
$2r\le c\le b$, all seam and ordinary counts from §2 and
all $0\le\varepsilon\le u+1$, $1\le k\le b$,
$0\le q\le b-c-o$. The two surviving integer rows before
§4 have $i=1,2$ and give short-pair bounds 38 and 39.
They are not realizability claims.

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions.
The [replay](replay.txt) is not formal proof-assistant verification.
Linked inputs were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
