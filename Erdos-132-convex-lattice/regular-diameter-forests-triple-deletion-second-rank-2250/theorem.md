# Sharp second-chord multiplicity for a regular diameter forest

Take a regular polygon of odd order H≥7, with circumradius one.
Traverse its vertices along the cycle of longest chords. Delete
h≥1 maximal blocks of **one to three consecutive vertices**,
keeping at least two vertices between successive blocks, also at
the cyclic wrap. This includes one block, with a single complementary
interval. Put
```
 k = total number deleted,     A = H−k,
 b = number of blocks of size three,
 e = number of complementary intervals of size two.
```
Write a=π/H, D=2cos(a/2), L=2cos(3a/2). Keep the A undeleted
vertices as the exact set of diameter endpoints of a planar
configuration, and add f≥0 distinct extras. Require that the
actual second largest distinct distance be L; in particular extras
are allowed to make L-pairs with one another.

**Theorem.** For every such deletion pattern, the sharp maximum
number of unordered pairs at L is
```
               H−2k+e + f + min(f,A+b).                         (1)
```
This holds for every f for which the class is nonempty: all f≥1,
and f=0 if and only if H−2k+e>0.

In particular the maximum excess over n=A+f is
min(f,A+b)−k+e; the unrestricted plateau is H−2k+e+b.
The result is about the **specified second rank**, not a
rarity assertion for the third or later ranks. No other
regular-forest result is needed.

## 1. The body and its large pairs

In traversal indices modulo H let
```
 O_j=(cos(j(π−a)), sin(j(π−a))).
```
An ordinary angular step 2a changes the index by −2. Chords
of length D and L are precisely the strides ±1 and ±3,
respectively, by their deviations a and 3a from opposition.
Every retained site, called active, has a retained diameter
mate. The diameter graph on these sites consists of exactly h
paths with at least one edge each. There are A−h diameters.
Each deleted site removes two L-pairs from the H such pairs,
with a duplicate precisely when two holes have stride three.
A forward three-step hole pair must cross exactly two retained
sites, since blocks of four holes and singleton retained runs
are excluded. Conversely each size-two retained interval gives
one such pair. Thus there are H−2k+e active L-pairs.

Every extra lies in the closed body K cut out by the L-disks
of the active sites. A point on its boundary has one or two
active supports, meaning centers at distance L: they are the
directions nearest the point's opposite direction. The maximum
allowed radius on a ray is
```
 R(u)=√(L²−sin²u)−cos u,
```
where u is the angular distance from the opposite ray to the
nearest active direction. This follows by the cosine law,
and R increases strictly on [0,3a] since L>1. Two ordinary
angular neighbors are missing simultaneously only if they have
indices j−1,j+1 at a triple block centered at j (stride two).
Hence all active angular gaps have widths 2a,4a or 6a; 3a
is the largest possible offset. The A angular gaps give
exactly A two-support points, the corners at the antipodal
midpoints of the gaps. We have
```
 g=L−1 < r=R(a) < W=R(2a) < R(3a)=1,       2W<L.
```
For the last inequality, 1+L cos(2a)−3L²/4 is positive:
with x=cos(a/2)>.9 it factors as
```
 (1−x)[32x²(1−x²)(2x²−1)+8x³(3−2x²)−5x+1].
```
Thus radius L/2 gives squared distance greater than L²
at angular offset 2a.

For each triple center j the sites O_{j±2},O_{j±3} are active.
There are two opposed corners
```
              C_j=O_j,             Y_j=−W O_j,
```
supported respectively by j±3 and j±2. They are incompatible,
since 1+W>L. This distinction is necessary: the body need
not have diameter below L. For instance one may add C_j
and −g O_j as actual extras. They make an L-pair; the latter
has no active support, by strict triangle inequality against
each retained direction other than the absent O_j. All added
lengths are ≤L<D and the active endpoints are unchanged.

**Localization.** Every pair X,Y in K with XY≥L belongs, up
to exchanging X,Y, to one triple center j. The point X has
radius >W and lies in the open angular sector of half-width
a about O_j; Y has radius ≤W and lies in the closed sector of
half-width a about −O_j. At the angular boundary on the Y
side the only possible pair is C_j with rO_{j±1}.

Indeed one radius exceeds W, and this requires offset >2a
from active antipodes, hence puts that site in the indicated
open sector of a triple. Two such radii could not occur:
in the same sector the distance is at most max(1,2sin a)<L.
Distinct triple centers have cyclic traversal spacing at least
five, so their directions miss opposition by at least 5a
(strides one and three are impossible). The open sectors then
miss opposition by more than 3a and again the distance is
strictly below L. In both comparisons radii at most one
suffice: by convexity along the two rays the extremal tests
are the origin and radius one.

We use a short-arc fact. If two different points on an
L-circle are within L of a site other than its center,
the open short arc between them is strictly within L of
that site. Indeed on the circle the test cuts out an arc
of width less than π by the cosine law. The body K excludes
every active site by its retained diameter mate.

In the first sector the boundary consists of two short
L-arcs from C_j to points of norm W, each centered at one
of O_{j±3}. They are short since they lie inside the unit
disk, cutting each supporting L-circle in a short arc.
If C_jY≤L then the arc ends of norm W see Y strictly
within L by 2W<L, so both open arcs do too. Contracting
toward the origin preserves the strict bound, except for
the uncontracted C_j itself when C_jY=L. Thus XY≥L
implies C_jY≥L, strictly unless X=C_j. Now −Y/|Y|
must be at least as close in angle to O_j as to every
active direction (and Y cannot be the origin). The retained
neighbors O_{j±2} at angular offsets ±2a force it into the
closed a-sector about O_j. At equality of the angular offset
one such neighbor ties O_j, so C_jY=L, |Y|=r and X=C_j.

The sectors of different triples are disjoint even with
their boundaries: centers cannot have angular separation 2a
(stride two), nor miss opposition by less than 5a. This
also handles the cyclic wrap. Only C_j and Y_j are corners
in this pair of sectors: in the second sector each half of
the boundary runs on the circle of O_{j±2} from Y_j to
an end rO_{j±1}, where that active support is still unique.

## 2. The exact local allowance

Call an L-pair between extras a cut. In a given pair of
sectors write t for the number of extras there. Count all
their active incidences and all their cuts. We claim a bound
```
                       t+min(t,3).                              (2)
```
If t=0 this is immediate. With no cuts the count is at most
t+1, since at most one of the two incompatible corners can
be present. Suppose there is at least one cut. Each selected
corner in those sectors must participate in a cut: for C_j
this follows from localization and C_jY≥L. For Y_j the
reflected interpolation works as follows. Against X the two
far ends rO_{j±1} are within L by the boundary clause of
localization (equality requires X=C_j). If XY_j<L, the
open half-arcs on its side and all inward contractions are
strict as well. The only possible cut would then have
X=C_j, incompatible with selecting Y_j. Therefore a selected
Y_j has XY_j=L. In particular every nonparticipant has at
most one active incidence.

Among the c participating sites there are at most c−1 cuts.
To verify this directly, the participants are strictly exposed
by the L-disks at their cut neighbors, since all extras have
mutual distances at most L. The opposite sectors put the two
groups in two blocks of convex order, separated by a line.
Disjoint cuts must cross, since otherwise the sum of the
two diagonals on their four sites would exceed 2L by strict
triangle inequalities. In the two blocks both read in forward
cyclic order the cut index pairs therefore form a chain in
the product order, allowing shared ends. Each new pair
increases the sum of the indices by at least one. This
gives c−1, also immediate when c=2.

The participants have at most four active incidences in
total. Each half-arc at C_j supplies at most one: if two
participating positions were on the same half-arc, take a
cut partner of the farther position along it from C_j.
It sees the nearer position within L and the far end
strictly within L. Short-arc strictness excludes the farther
position. The same proof holds on the Y_j side when C_j
is absent: the far ends rO_{j±1} see all opposite
participants strictly within L. When C_j is selected,
the only participating positions on that side having active
support are among those two far ends:
on the open arcs between Y_j and the ends the distance
to C_j exceeds L, since the direction O_j is strictly nearer
the opposite ray than either retained neighbor. Thus **active
incidences** on the second side occur only at those two
ends (interior sites with no active support are allowed).
Count a participating corner on both of its half-arcs.

Accordingly the count is at most
(t−c)+(c−1)+4=t+3. It is also at most
(t+1)+(c−1)≤2t by the corner bound. This proves (2).
Outside all such sectors there are no cuts and at most
A−2b double-support positions, hence at most one extra
credit per site up to that limit. Adding (2) over the
disjoint sectors yields at most f+min(f,A+b) pairs
meeting extras. This proves the upper bound.

## 3. Attainment at all feasible orders

Choose first the A−2b corners outside the indicated sectors,
in any order. For each triple then choose in order
```
                       C_j,   rO_{j−1},   rO_{j+1}.
```
The first has two active supports. Each of the other two
has its unique active support O_{j±2}, and its distance to
C_j is exactly L by the radial equation at offset a.
The latter two are within 2W<L of one another. All other
extra pairs are strictly shorter than L by localization.
Thus any prefix of this list up through A+b positions
contributes exactly two L-pairs per new site.

For larger f when b>0, take arbitrarily many distinct points
of one open boundary half-arc at C_j in its open sector.
Each is supported by just its one active center. It is
strictly within L of both rO_{j±1} by short-arc interpolation
from C_j to the far end of norm W. All pairs of points on
the C_j side (including C_j) are shorter than L by the
same-sector bound, and comparisons with every other extra
are strict by localization. Thus each adds exactly one new
L-pair; the same construction proves (2) sharp for every
t≥3 in a single pair of sectors. For b=0 simply add any
distinct open-arc positions after the corners, since all
extras then have norm ≤W.

None of the constructed extras is active: all are in K,
which excludes all retained sites, and every new distance
is ≤L<D. The construction gives the claimed rank for any
positive f, and the empty choice gives L exactly when the
active count is positive. This proves (1). □

The exact small check in verify.py enumerates cyclic words
with a distinguished block start for odd H from 7 to 21.
It checks the construction by angular indices and rational
radius bounds, including two extra open-arc points beyond
the threshold. It is not the argument for general H or f.
