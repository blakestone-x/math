# Three double contacts on an octagon of four disjoint diameters

**Local theorem.** Let a finite planar set have diameter
D>1 and all smaller distances at most one. Suppose eight
of its points induce exactly four disjoint diameter edges.
Suppose there are three further distinct sites with
the following properties:

* each is at distance one from exactly two of the eight,
  and below one from the other six;
* their three mutual distances are below one.

Require every distance below one among these eleven
sites to belong to a common list
```
         0<λ₁<⋯<λ₇<λ₈=1,       λ_{i+1}≤2λ_i.
```
Then among the eight endpoints the number of pairs of
length one **cannot be six or seven**.

Other sites and other diameter edges outside the induced
octagon are unrestricted. We do not exclude eight pairs
in the local theorem. The common list need not be fully
realized on the eleven sites.

**Application.** Consider a nineteen-point counterexample
to Erdős–Pach #132 with exactly nine distances, nine strict
hull vertices and five centers, where the **entire**
diameter graph on its endpoints consists of four disjoint
edges. Scale the second-largest length to one. Exactly
**five** unit hull pairs lie in the octagon. The one
remaining strict hull vertex is itself a fourth double
contact on the octagon, with the three nonvertex doubles
specified by [1787](../n19-h9-five-consecutive-matching-centers-excluded-1787/theorem.md).

Indeed [1783](../n19-h9-five-centers-pure-matching-three-doubles-1783/theorem.md)
gives seven unit hull pairs and three nonvertex doubles.
Every nonvertex has distance at most one to all sites,
and distances among nonvertices are below one. The
ratio hypothesis holds by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md),
since each nondiameter length occurs at least twenty times.
The ninth strict vertex, not a diameter endpoint, lies
in the eight endpoint disks. It can meet at most two
of their circles by the disk argument below. Thus five
to seven unit hull pairs are internal to the octagon.
The local theorem forces five and leaves two unit pairs
incident to the ninth vertex. This site is low to all
nonvertices by strict convexity of squared distance.
No exclusion of this remaining possibility is claimed.

## Internal marks and junctions

Call a unit pair a mark and a smaller distance low.
Diameter endpoints are strict vertices by strict convexity
of squared distance. The four edges cross pairwise, hence
pair opposite vertices when the eight are numbered cyclically
from 0. No mark has cyclic step one or two. Indeed, as
checked in marks.py, such an edge and a disjoint noncrossing
diameter can be chosen for which not both diagonals of their
quadrilateral are diameters. This violates strict diagonal
sum. Consequently every internal mark has step three.

The smaller line angle θ between any two of the four
diameters satisfies 2D cos(θ/2)≤2: add their vectors
oriented at that angle and use the two opposite sides,
both at most one. The least projective gap is at most
π/4. Hence
```
          p=D²−1 ≤ 3−2√2 < .172.
```
The intersection of the eight closed unit disks has
interior: at any of the specified double contacts the
two circles are transverse and the other constraints
strict. Every disk has a positive arc, since its partner
is outside that disk and in the other seven (interpolate
to an interior point). These arcs are connected and short
by the short-arc cuts of the other disks. Their cyclic
order is that of the endpoints, since each interior
outward normal strictly exposes the corresponding disk
center in the negative direction. At any common boundary
point there are at most two supporting circles. Otherwise
the vectors from the point to the supporting centers
are unit vectors in an open semicircle, by testing an
interior point. An intermediate such vector is a positive
combination of the outer two with coefficient sum above
one. Every other point in the two outer disks lies
strictly inside the middle one (expand squared distances
from the common point), contrary to its positive arc.

Each specified site is therefore a distinct transition
of two consecutive disks. In clockwise order an edge
L,N of length f has its junction on the right,
```
     (L+N)/2 − J(N−L)√(1−f²/4)/f,
```
where J is positive quarter-turn. This sign follows, for
example, because the successive outward radius vectors
at the transition turn clockwise. The formula is used
only as a necessary choice, not to presume feasibility.

## Chart coverage

Number the eight clockwise, with reflection permitted:
```
              0 1 2 3 4 5 6 7
              B P K Y F Q R A.
```
Enumerating all subsets of size six or seven of the eight
step-three edges gives the following exact mark lists up
to dihedral transformations. The last column counts
labeled subsets, not realizations.
```
       chart       marks            count
         0      030514162527          8
         1      030514162536          8
         2      030514162547          4
         3      030514162736          8
         4      03051416252747        8
```
For charts 0–3 use precisely the four-coordinate
derivations of [1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md),
section “Four coordinates”. These use only the indicated
internal diameters and marks, strict convex order, and
each remaining internal pair low. In particular we do
**not** import an exterior ninth site, any preferred
junction position, or any of its exterior inequalities.
For clarity the chart choices are as follows.

* BPFQ has diameters BF,PQ and unit legs BQ,PF.
  The parallel bases BP=a,FQ=b have ab=p. Put
  B=(0,0), P=(a,0), F=((a+b)/2,−c(a−b)),
  Q=((a−b)/2,−c(a−b)), with c(x)=√(1−x²/4).
* In charts 0,1,2,4 the second full trapezoid PKQR
  gives PK=g, QR=p/g. Place K left of PQ. In 0 the
  last parameter z=BA determines A right of BK by
  KA=1, and then Y left of BA by BY=1 and YA=D.
  In 1, Y is the left unit intersection on BR;
  z is the unit-circle chord of the clockwise angle
  from YR to YA, between 0 and BR. In 2,4 a third
  full trapezoid ABYF gives BA=z and YF=p/z with
  A right of BF.
* In 3 the second trapezoid is KYRA with KY=g,
  RA=p/g. The last parameter z is the chord of
  the clockwise angle from PQ to PR, with PR=1.
  Set Y at the left unit intersection on BR and
  place R right of KY. As in 1756 we may take g≥p/g
  by reflecting the numbering i to 1−i modulo eight;
  all junction choices are tested.
* Chart 4 uses **the same coordinates** as 2. Its
  single additional mark is KA. Require its squared
  interval to contain one and **omit it** from the
  lows. All seventeen remaining internal lows are
  used. In every other chart there are eighteen.

## New interval checks

The certificate replaces the exterior witness test of
1756 by trying all triples of different edges, including
triples with shared endpoints. For indices i<k<l the
test first checks the six nonsupport lows of the i
junction. It tests each later junction with these lows
and their mutual low, recording each successful index.
Upon reaching l it tries every recorded k<l and uses
all eighteen nonsupport lows and all three mutual lows.
A rejected subset rules out triples containing
that specific subset; a primary box is retained if
**any** triple survives. No dynamically selected entry
is inherited by children. Consecutive clockwise turns
and the triple test begin at depth three.

All intervals have closed endpoints in units of
2^(−34). Products use widened integers with outward
rounding, divisors are positive, and square-root
estimates are corrected by integer comparisons. The
initial intervals for a,b,g are [1/128,1], for z
[0,1], using λ₁≥1/128. As in 1756 in chart 1
enumerate the larger of PK and QR as g and try both
assignments; in chart 3 use the reflection above.
Bisect all four parameters through depth 13 with
shared endpoints, except that the first two splits
omit z in chart 1 and g in chart 3.

Clip squared lows to [1/16384,1]. The least upper
endpoint bounds the first squared rank. Six times
replace this bound by the minimum of one, four
times the previous bound and all upper endpoints
whose lower endpoints strictly exceed the previous
bound (these need a later rank). The last bound must
reach every lower endpoint and four times it must
reach one. Other unit-vector component and cosine
clips are those of the same coordinate derivations
in 1756. With assertions enabled:
```sh
g++ -std=c++20 -O3 junctions.cpp -o junctions
(python3 -B marks.py && ./junctions) | diff -u replay.txt -
```
All five charts close in 32,784,588 primary leaves,
none open.
