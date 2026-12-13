# At five centers, six hull marks force the weak gap

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there
are nine strict hull vertices, exactly five with contacts
to nonvertices at the second length, and exactly six pairs
of hull vertices at that length. With second length one,
diameter D and minimum m,
```
                   D²−1 ≤ m²+√3 m.
```
Consequently at five centers **any** strict gap requires
seven hull marks, one unsupported nonvertex and four doubles.
This does not exclude the weak gap or the unsupported case.

## The four occupied junctions

Use [1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md).
Call the nine strict vertices H; the ten other sites I;
the five hull vertices with unit contacts to I the centers C.
Write G for the diameter pairs, N(i) for the partners of i,
A for all diameter endpoints, and M for the unit hull pairs
(marks). We have |A|≥8, C⊆A, |M|≤7. All I-pairs are
low (below one) and all contacts from hull to I are at most
one. If j counts doubles (sites in I with two unit contacts)
and t unsupported sites, then
```
                  10−|M|+t ≤ j ≤ 4.
```
The theorem concerns |M|=6, so j=4 and t=0. The consequence
for |M|=7 uses [1773](../n19-h9-seven-marks-full-support-forces-weak-gap-1773/theorem.md)
when t=0. Each of the seven low lengths and the unit length
occurs at least twenty times. The low lengths are ≥1/128
with factor-two successor bound including the step to one
by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

Here are the graph and disk details for the census, as in
[1778](../n19-h9-at-least-five-contact-centers-1778/theorem.md).
Number H cyclically. Generate G with disjoint diameters crossing,
keeping the least under the dihedral group. Remove from A
the intermediate partners of each vertex, ordering its partners
cyclically starting after it. These removed sites are leaves.
Their disks strictly contain the reduced unit disk intersection
by the positive-combination argument of
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md).
Hence C lies in the reduced list B. Require |B|≥5.

Already at this stage the checker confirms that two disjoint
diameters induce just those edges on their four endpoints, or
B induces a five-cycle. This gives D≤√2 as in 1766: use
the vector sum at line angle at most π/2 in the first case;
in the second take a removed leaf edge and two disjoint
cycle edges avoiding its pivot, giving two lines at angle
at most π/3 and √3 D≤D+1 (no diameter four-cycle).
Thus D(D−1)<1. By disk insertion in 1778, using just these
bounds, positive short arcs of all reduced disks occur
cyclically with exactly two supports at each transition.
The intersection K has interior and contains I and the
possible inactive vertex in H−A.

Four occupied transitions on five centers therefore require
five consecutive members of B and occupation of their four
linear adjacencies. If |B|=5 start after the sole vacancy.
For each G take the six-mark sets up to the stabilizer of G,
testing all five-term runs without further quotient. For
disjoint noncrossing edges, a diameter and mark need both
diagonals to be diameters, two marks at least one, by strict
diagonal sum. Reject if C meets every edge of G and M,
since the other fourteen sites would then use at most seven
distances, impossible by
[1024](../n19-nine-core14-unrestricted-1024/README.md).
The possible inactive vertex can have at most two marks;
two make it a junction at a transition not occupied by I.

This gives 8,026 labels. Each graph has no triangle or
four-cycle and has two disjoint diameters inducing exactly
two edges, all verified by masks.py.

## Mixed minima with a possible inactive hull vertex

Suppose for contradiction
```
           D²−1 > m²+√3 m,       D>1+√3 m/2.                 (1)
```
Let J=I∪(H−A). The I-sites are exposed in J by their
supporting unit disks, the possible inactive vertex globally.
Here J has diameter below one. Thus m≤π/|J|<.315, by
perimeter, and D+m<√3.

We use the local minimum estimates of 1773, not its
seven-mark census. A minimum pair in J is a side: at two
supported sites the unit contact normals differ by at most
D+m<√3, and at an inactive hull end a global unit normal
has dot product above −m with the other normal. The shorter
turn below 120° permits no intervening vertex. Similarly,
a minimum pair within H is a hull side by the diameter
disk normals as in
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md):
two active normals differ by at most (D+m)/D and at an
inactive end the dot product bound is −m/D. These arguments
use only the endpoints in question.

A minimum in A joins leaves with the same partner, by the
exclusive-partner inequalities of 1773 using (1), m<.315
and no diameter triangles or four-cycles. Each active vertex
has at most one mixed minimum (a minimum to J): the ray to
it is within 30° of the ray to any diameter partner since
the angle at the mixed end exceeds 150° by (1). Write a
for the number of minima in A, r for the number of active
vertices without mixed minimum, l for the number of
nonminimal J sides, and
```
   L(P)={leaves with partner P},       k=∑_P max(0,|L(P)|−1).
```
Leaf pairs at the minimum are successive in the short fan
at P. Thus
```
        20 ≤ a+|A|−r+|J|−l,       r+l ≤ a−1 ≤ k−1.          (2)
```
In particular there is a mixed minimum (k<|A|), so D≤1+m
and D<4/3. The checker rejects 4,649 labels with k=0.

A possible **inactive** T in H−A can be the mixed end for
at most one active vertex. Indeed in its open semicircle of
hull rays, each minimum ray to an active vertex is over
150° from the ray to its partner. Two minimum rays are
separated by at least 60°, so they would have to be in
opposite end zones of width 30°. The partners would then be
over 120° apart at radii ≥D−m, giving distance above
√3(D−m)>D. Also iT=m requires i,T adjacent on H.

For a possible mixed neighbor Z of i, bound the set of its
supports R (unit contacts in A) as follows. Allow every
partner of i in B. Additional supports must be in B and
must be diameter partners of **every** partner P of i:
otherwise iR≤1, PR≤1, PZ≤1, RZ=1 contradict the
disk-margin test in [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
This uses the local comparison in “Partner and support tests”,
as in 1773, not its global chain assumptions. Thus only a
leaf i with partner P needs alternatives R∈N(P)−{i}.
Keep such an R only under both following conditions.

1. For each disjoint noncrossing diameter with iR, one
   diagonal is a diameter. Indeed iR>2−D by 1773: the
   angle RiP is acute, so RiZ<120°, and
   1<iR²+m·iR+m² would fail at iR≤2−D<1−.86m.
2. At least one open hull chain between P and R lacks a
   center outside N(P). Otherwise use the local projection
   argument in 1434, proof of part 2, on the intersection
   of all H disks. The point X on Pi a unit from P lies
   strictly inside all other disks by (D−1)²+1/D<1.
   Thus X is the projection of i, and XZ<m/2 by (1).
   The normals X−P and Z−R differ by less than D+m<√3.
   On the shorter turn there is a supported site W in I
   of such an intervening center by boundary order. It is
   not X by strictness, nor Z by the margin test since
   that center is outside N(P). Hence WZ≥m. But angle
   XWZ is over 60° by the short turn and below 30° by
   XZ<m/2. This argument also applies when Z=T: that
   vertex too lies in every disk, and all nonvertex
   contacts survive the use of all H disks.

Call the resulting set S(i). Each i with S(i) disjoint from
C must miss a mixed end unless it uses T. Thus among these
i allow one exception only if T exists and some such i is
adjacent to T with **all** of T's mark neighbors in S(i).
Reject when the number still forced to miss is at least k,
by (2). This removes 2,635 further labels.

## Short leaf groups

The remaining 742 labels have |A|=8. Twelve have k=4 and
are treated separately below. On the other 730 labels
the checker verifies k≤2, T has a mark, and no alternative
support survives for any leaf in a group with ≥2 leaves.
In particular all of J lies on the boundary of K. If such
a leaf has a mixed end, its sole support is its partner.

We can now use the section “When a pair uses two mixed ends”
of 1773. For leaves at distance m sharing P, both with mixed
ends, those ends are distinct on P's unit circle. The angular
separation of the leaves is θ=2 asin(m/(2D)); each mixed
ray turns from its leaf ray through the same magnitude α
with 4D sin²(α/2)=m²−(D−1)²<m²/4. Hence their separation
is less than twice β=2 asin(m/2). The shorter arc belongs
to K; no other J vertex can intervene. The resulting J sides
are distinct for distinct leaf pairs, by the sole support
and injectivity within each group. If such a side is minimal,
the equal chords are parallel with common bisector and
```
        m=w(m),     w(x)=√(D²−x²/4)−√(1−x²/4).
```

**Equality case.** If m=w(m), each pivot not having
precisely two partners both leaves lacks a mixed end:
some partner separation f>m forces distance at least
w(f)>m by bisector projection. Thus fewer than k pivots
can be of this exceptional kind (not precisely two leaves).
For those labels the checker verifies three induced disjoint
diameters. The vector-sum bound gives D≤2/√3 and hence
D>7m as in 1773: if D≤7m, then
```
   m+2√(1−m²/4)=(D²−1)/m ≤ 7(D−1/D) ≤ 7/(2√3),
```
impossible with 1/7<m<.315. If l=0 then at least one
diameter has both mixed ends, since r≤1. The ends are at
most five steps apart on J, so D≤7m, impossible. Hence
l=1 and r=0. Now every component is an edge or a two-leaf
star. **All eight** active vertices must supply supports:
on a single edge the mixed end of each uses the other
(no alternative R); on a star the leaves use their pivot
and the pivot needs both leaf supports. Indeed if assigned,
the pivot's two leaves must have separation m, since
w is increasing, and the unique nearest point of their
two disks is their common junction. But supports belong
to C or the at most two mark neighbors of T, at most
seven vertices. This avoids any bipartiteness assumption.

**Nonequality.** If m≠w(m), each minimum leaf pair whose
ends are both assigned costs one distinct nonminimal side.
Thus (2) forces a=k=2, r=1, l=0 and the two minimum
pairs meet at the unique unassigned leaf. Only the 212
three-leaf labels can have this property. Apply the final
three-leaf proof and chart of 1773, starting at “Only a
three-leaf fan could remain”. Its exact remaining inputs
hold: three consecutive leaves Q,J₀,R with J₀ unassigned,
the other two assigned on their partner's circle, all J
sides minimal, and the pivot assigned. The four vertices
outside the fan and pivot have two disjoint diameters
and at most one further diameter among them, with at
most one edge from the pivot to those four, checked
on every label. The pivot's mixed neighbor has a support
and every support must be a diameter partner by the
no-four-cycle argument. All the palette and strict-gap
bounds are unchanged. Thus its short-direction proof
and three-mode interval exclusion apply without needing
a seventh mark.

## The twelve remaining assignments

In each the reduced list B has six letters. After reflection
or rotation take counterclockwise P,Q,X,R,S,Y. On those six
the full diameter and mark lists are
```
       PX=PR=QS=QY=D,      PQ=PS=QR=XY=1.
```
The pairs RS and SY have genuine junctions W,U respectively.
These may use T exactly when its two marks give that pair;
then T does not enter the six letters, and is low to every
nonvertex and every endpoint outside its supports. The checker
verifies these incidences with both orientations available.

Put x=QX and y=PY. By the full trapezoid Q,X,Y,P, the
interchanged distances to Q,X place P,Y as reflections
in their perpendicular bisector. Thus xy=p=D²−1.
Put z=(y−x)/2, b=√(1−z²), u=(1−p)/2, h=√(1−u²).
In coordinates, by the stated high distances,
```
     P=(0,0), Q=(1,0), X=(1+xz,xb), Y=(yz,yb),
     R=(1−u,h), S=(u,h).
```
All heights are positive by the counterclockwise order.
Thus RS=p is low. With J₊ a positive quarter-turn,
```
     W=(1/2,h−√(1−p²/4)),
     U=(Y+S)/2 + J₊(Y−S) √(1−SY²/4)/SY.
```
These are the left intersections, by the counterclockwise
turn of the outward unit normals at each junction.

The verifier uses lows x,y,p,XR,XS,YR,YS, distances from
W to P,Q,X,Y and from U to P,Q,X,R,W. Bisect x,y in
[1/128,1] through depth 19. Use closed intervals in units
of 2⁻³⁴, widened products, outward reciprocals and corrected
integer square-root floors. Clip squared lows to [1/16384,1].
Their smallest upper bound bounds the first squared rank.
Six times replace this bound by the minimum of one, four
times the previous bound and every upper bound of an interval
starting strictly above it (which needs a later rank). The
last bound must reach all lower endpoints and its quadruple
must reach one. All 2,530 leaves close.

## Replay

With Python 3 and GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 stars.cpp -o stars
(python3 -B masks.py && ./stars) | diff -u replay.txt -
```
Use `--stars` for the twelve assignments as diameter list,
mark list, center run and P,Q,X,R,S,Y. The earlier 1773
chart is cited locally, not rerun by these commands.
