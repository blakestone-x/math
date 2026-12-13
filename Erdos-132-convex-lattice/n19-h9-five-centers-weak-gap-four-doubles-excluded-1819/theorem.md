# Five centers and a weak gap require exactly three double contacts

**Theorem.** Suppose a nineteen-point counterexample to
Erdős–Pach #132 has exactly nine distances and nine strict
hull vertices. Normalize the second-largest distance to one,
and write D for the diameter, m for the minimum. Suppose
exactly five of the hull vertices are centers, i.e. have
unit contacts to nonvertices. Under the weak gap
```
                 p = D²−1 ≤ m²+√3 m
```
there are exactly seven unit hull pairs, all ten nonvertices
have unit contacts and exactly three have two contacts.

This does not exclude the three-contact-pair layout or the
strict gap. The new four-contact-pair test uses no earlier
interval searches as subroutines.

## Four successive transitions

Let H be the nine strict hull vertices, I the ten remaining
sites, A the diameter endpoints, G the diameter edges,
M the marks (unit hull pairs), C the five centers. Use
[1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md)
and its setup: |A|≥8, C⊆A, |M|≤7, and with j double
contacts and t unsupported nonvertices,
```
                   10−|M|+t ≤ j ≤ 4.
```
Thus it suffices to exclude j=4, when |M| is six or seven.
Every nonvertex is at most one from all sites; distances
within I are low (below one). The seven low lengths are
at least 1/128 and their successive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
since all nondiameter lengths occur at least twenty times.

Use the reduced disks of 1766, **not** the conclusion there
under occupation of all five junctions that the reduced
list equals C. Specifically remove from A the intermediate
partners of each diameter fan (order partners cyclically
starting after the pivot), leaving a list L. Removed
vertices are leaves whose unit disks strictly contain the
intersection of the reduced disks, so C⊆L and |L|≥5.
By the graph bound in 1766 at |L|≥5, D≤√2. Therefore
D(D−1)<1 and the disk-insertion argument in 1766 gives
a point violating just the chosen reduced disk at each
letter of L. Joining that point to an interior point gives
a positive arc. The intersection has interior since it
contains I and is strictly convex. As in
[1778](../n19-h9-at-least-five-contact-centers-1778/theorem.md),
these short arcs occur in cyclic order of L with just two
supporting circles at a transition. Each double occupies
one such transition; five centers using four transitions
form a five-term run in L. When |L|=5, start after the
single vacancy.

Here are all census filters in masks.py.

* Generate G with disjoint diameters crossing and at least
  eight endpoints, taking the least list under the nonagon
  symmetries. Skip |G|=4 by
  [1803](../n19-h9-five-centers-pure-matching-excluded-1803/theorem.md):
  such a graph is necessarily a pure matching. Generate
  M up to the stabilizer of G. Disjoint noncrossing edges
  need two diameter diagonals for a diameter and mark,
  at least one for two marks, by strict diagonal sum.
* Try all runs as above, prescribing their four linear
  transitions. An intermediate marked neighbor of an
  active vertex among all its diameter and mark rays
  cannot be a center, by radial projection as in 1766.
  The five centers cannot meet every edge of G and M,
  or the remaining fourteen sites would use at most
  seven lengths, contrary to
  [1024](../n19-nine-core14-unrestricted-1024/README.md).
* A possible inactive hull vertex in H−A lies in all
  active disks. Its mark neighbors lie in L, and there
  are at most two. If two, they must give a transition
  not already occupied; adjoin this actual site to our
  occupied transitions. It is low to all nonvertices
  by strict convexity of squared distance.
* Reject an occupied nonvertex transition between the two
  reduced partners of any reduced pivot if unmarked.
  Indeed their separation f is then below one: a diameter
  triangle cannot coexist with a disjoint diameter and
  |L|≥5 with reduced degrees one or two. More directly,
  three degree-two vertices in such a triangle would
  exhaust their degrees, leaving a disjoint edge.
  The nearer unit-circle intersection has distance
```
      √(D²−f²/4)−√(1−f²/4) < √(D²−1/4)−√3/2 ≤ m
```
  to the pivot by the weak gap, and the farther intersection
  has distance above one.

These tests leave 192 labels. All have eight active vertices
with the five centers consecutive even before fan deletion.
The remaining proof uses the active octagon numbering
starting at the first center, and may reflect it.

## A bound from interchangeable diameters

Each row has **two** induced triples of independent
diameters sharing two edges and with their third edges
sharing an endpoint. Induced means these are the only
diameters on each chosen six-set. This is checked separately
from the specific triple used in the coordinate proof.

For any such triple the three projective directions are
pairwise separated by at least δ=2 acos(1/D): orient two
diameters at their smaller angle and express their vector
sum using two cross-pair distances at most one. Hence
3δ≤π, D≤2/√3. In fact
```
                         p < 8/25.
```
Otherwise δ>1.02 since cos(.51)>.872>5/√33 (use the
alternating series through degree six). Both third directions
must then lie in the same gap of the shared two directions:
only one gap can have length at least 2δ. The possible
interval in it has length at most π−3δ<.083. But the
two third edges meet, so their actual angle is at most
π/3 by the diameter bound and equals their projective
separation. This angle is at least m/D, since the chord
between their other ends has length at least m.
The weak gap gives m≥√(3/4+p)−√3/2>.16, a contradiction.

## The four words

The checker exhibits six letters B,P,K,F,Q,O inducing
the three diameters BF,PQ,KO. They are in counterclockwise
order B,P,K,F,Q,O except in front, which uses B,P,O,F,Q,K.
Indeed sig=1 exchanges the first two and the fourth and
fifth letters of the normal reading, after which we reverse
the traversal. Reflections are allowed. Require BQ marked
and BP,FQ low with actual junctions X,Y. Other conditions:
```
  mode    name    PF       W at     R at    labels
    0     full    unit     PK       KF        127
    1     half    low      PK       KF         34
    2     front   low      KB       QK         28
    3     extra   unit     PK       unused      3
```
Each indicated pair at W,R is low and occupied. In extra
also require KB,KF,OB,OF,OQ low and **at least one** of
OP,KQ marked. Other pairs of the six not specified are low
or marked. Every measured junction has precisely its two
displayed unit supports among A, other distances to A low.
All measured junctions are distinct, mutually low; one
may be the inactive hull vertex. Thus no extension depends
on a virtual site, or on a count of other contacts.

## Two rotations and the third diameter

Write a=BP,b=FQ,u=p/(ab), with 0<u≤1 by Ptolemy in
BPFQ. When PF is marked, u=1 by the full trapezoid:
F,Q are reflections of one another about the perpendicular
bisector of BP (interchanged distances and same side),
so the trapezoid is cyclic. Let J be counterclockwise
quarter-turn, l(s)=√(1−s²/4). As in
[1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md)
the primary frame is
```
    i=(a−ub)/2, j=(b−ua)/2, g=√(1−i²), k=√(1−j²),
    Q=(0,0), B=(1,0), P=(1−ai,ag), F=(bj,bk),
    t=(a/2+i)/(l(a)+g), M₀=(1+t²)/4,
    X=((ub)² M₀/2, (ub/2)(l(a)+at/2)).
```
Indeed subtract squares to get P,F and use the left-hand
unit intersection at BP:
X=(B+P)/2+l(a)J(P−B)/a. This sign follows from the
counterclockwise turn of outward disk normals, irrespective
of intervening singles. Rationalizing g−l(a) gives
g−l(a)=(ub/2)t and QX²=(ub)²M₀. Exchange a,b in X and
reflect horizontally about coordinate 1/2 to get Y.
Use also
```
      PF²=1−2ab(gk−ji−u),      XY²=1−2 X·(Y−B).
```

Define T(V,z)=(1−z²/2)V+z l(z)JV. Except in front put
U=P, V=B, ε=1; in front U=B, V=P, ε=−1. With w=XW,
r=UK recover
```
         W=U+T(X−U,εw),      K=W+T(U−W,εr).
```
Indeed W follows X on U's short arc, then K follows U
among supports at W, both directions reversed in front.
Using BP=a, the chord calculation in 1404 gives
```
             VW²=1−2aw(l(a)l(w)−aw/4).
```
The primary slots are a,b,QX,FX,BY,PY,PF,XY,QW,VW,FW,XW,YW
in squared form, duplicating BP at the PF slot if marked.
Add r and distances from K to V,F,X,Y,Q. In the source
K is called C locally and this ordered list uses S0 slots
2 through 6. The optional marks are KB,KQ in full and
half; KP,KF in front; only KQ in extra.

When R is used let E=F normally and E=Q in front. Then
```
        R=(K+E)/2 + ε J(E−K) l(KE)/KE.
```
This is the left intersection for KF or QK, respectively.
Add the six lows to W,X,Y and the three of B,P,F,Q other
than E. Finally use
```
                  O=K+D T(W−K,z),     −1≤z≤1.
```
Indeed OW²=(D−1)²+D z²<1. Test O to X,Y,W and R when
present as low; test O to B,P,F,Q permitting marks as
specified. Extra rejects if neither OP nor KQ can be
marked.

## Verification

Use Python 3 and GCC C++20 with assertions:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
The optional `python3 -B masks.py --ledger` prints G, M,
center run, active order on the nine labels, then the induced
diameters, internal marks and occupied pairs on octagon
labels, followed by test and B,P,K,F,Q,O. The first test
in table order, then least word, is chosen.

Closed intervals in units of 2⁻³⁴ use widened integer
products and integer-corrected square roots. Bisect all
four primary parameters a,b,u,w in [0,1] through depth 16
(with the singleton u=1 enforced in full and extra). From
depth i≥7 bisect r in [1/128,1] through i+2 halvings;
at terminal r intervals try z through twelve halvings.
An unresolved extension permits primary subdivision.
Only the outermost unresolved leaves count as open.

Measured squared lows use [1/16384,1]. Optional marks whose
interval permits one can be dropped or replaced by a duplicate
BP. Each child on r or z starts from the earlier stage, not
from a parent with optional slots. Strict interval separations
give directed edges; a walk of seven edges contradicts seven
low lengths. In the filter, a squared ratio above 4^h on
a strict edge requires a gain of at least h+1 low ranks.
No comparison requires equality inferred from overlapping
intervals. All four open counts are zero.
