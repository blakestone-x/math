# Matched centers: one more actual junction as a witness

In a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132, suppose the strict hull has nine vertices, six
are spoke centers, and the diameter graph **induced** by these six
consists of exactly three disjoint edges. Normalize the second
length to one. A unit pair of hull vertices is a mark; one meeting
a nonvertex is a spoke. Write k for the number of marks between
centers, e for all marks, and t for the number of nonvertices
with no spoke. Write j for the number of nonvertices with two
spokes.

**Theorem.** For k=1,2 we have
```
                  t ≤ e+j−10 ≤ k−1.
```
Thus for k=1 all ten nonvertices are supported and the unit length
occurs exactly twenty times. For k=2 at most one is unsupported.
In particular t≤k−1 for 1≤k≤3, using
[1623](../n19-h9-matching-effective-junction-bounds-1623/theorem.md)
for k=3.

For k=1 label the centers in counterclockwise order B,P,U,F,Q,A
with BQ the unique center mark, and write X,Z,O,Y,T,W for the
junctions at BP,PU,UF,FQ,QA,AB respectively. A junction is
**actual** if one of the nineteen points is there. Then:

* Either four are actual, all their mutual distances low (below
  one), or five are actual.
* In the five case one may reflect and relabel preserving the
  mark so that Y is absent. Of the other five junctions the only
  possible non-low pair is OW or TZ, not both. In particular
  X,W,Z and at least one of O,T are four actual junctions with
  all mutual distances low.

These are necessary conditions only.

## Augmenting the local tests

Use the geometry of [1623](../n19-h9-matching-effective-junction-bounds-1623/theorem.md).
Write C for the center set, V for the other three hull vertices,
I for the ten nonvertices and K for the intersection of the unit
disks centered at C. Its boundary consists of six positive short
arcs in center order and every junction has exactly two contacts.
No pair meeting I exceeds one, and I-pairs are low. Thus I has
j junction occupants, 10−t−j singles with one spoke and t
unsupported sites. There are 10−t+j spokes; adding e gives at
least twenty, proving the first inequality. We have j≤4, e≥6 and
at least one single by 1623.

Effective junctions in 1623 are those occupied by I or by
diameter-inactive hull vertices. Let d=j+q count them, where
q counts the inactive occupants. Actual junctions include those
and, possibly, **active** hull vertices from V. Indeed no center
lies in K, as each has a center diameter partner. A vertex of
V lies in K exactly when it has no center diameter partner,
and it then occupies a junction exactly when marked to two centers.

Cycle-index C modulo six and index a junction by the earlier
center i of its consecutive pair i,i+1. Index a center mark by
the start of its step-two pair; no other kind of center mark
is possible since consecutive center pairs are low by 1623.
Let H be the set of effective indices, augmented by **at most
one** additional actual junction. For each i the following local
exclusions of 1623 hold also on H:

1. If at least one of i+1,i+4 is a center mark index, H cannot
   contain i−1,i,i+1,i+3.
2. If both are center mark indices, H cannot contain
   i−1,i,i+1,i+2,i+4.

To check the transfer, the added vertex is a noncenter in K.
Its distances to all its noncontact centers are low, as are its
distances to all I-sites (including any single used by the
checker) since it has no spokes. Its distances to the other
chosen hull junctions are at most one by their inactivity. **No
second added active occupant is allowed in the same test**: a
diameter to one would invalidate that reasoning.

The sector argument in 1623 for a marked pair of junctions only
needs that both occupants lie in K and have no spokes. For each
contact of either junction take an I-spoke at that center, strictly
inside the other contact disk and the disk of the opposite
occupant. The first strictness uses distinctness from that junction
and the second uses the absence of spokes from V. Thus the rays
to the two contacts straddle the marked ray as there; such a pair
must be opposite in index, with both corresponding flank pairs
low. At most one such marked pair can occur because opposite
pairs are disjoint and there are only three noncenters. Consequently
in (1) the only possible opposite pair i,i+3 is low by the
mark assumption. In (2) at most one of the two possible opposite
pairs needs the optional unit-distance treatment of 1623.

All turn and circle formulas concern the same arcs of K, not the
hull status of their occupants. The one-mark front test of 1623
thus retains all its measured lows. For its two-mark test,
when p=(diameter)²−1>.33 the packing argument there puts all
of K strictly inside the center hexagon, so **no** augmented hull
occupant is possible and all its large-p witnesses remain valid.
Otherwise there are no such extra witness hypotheses. The single
in test (1) for two marks still has all its noncontact distances
low as required. Test (2) retains the same disjunction of
continuations, with at most one exceptional mutual pair. This
verifies both exclusions without a new interval calculation.

## Exact incidence census

`masks.py` labels hull vertices cyclically from 0 to 8 and takes
V={0,u,v}, u≤v−u≤9−v by dihedral symmetry permuting the three
spacings. As in 1623 enumerate diameter sets with disjoint edges
crossing, no center intermediate in a diameter fan and the
induced matching on C. Enumerate mark sets of every size e≥6
with k=1 or 2. By strict diagonal sum, a disjoint noncrossing
diameter and mark require both diagonals at diameter, two such
marks at least one. Use the same e≥9 restriction of 1623
(at least two inactive vertices).

For each v in V without a center diameter partner require that
two or more center marks specify exactly one consecutive pair,
distinct among these vertices. Store the resulting hull junction
occupants in J. For each max(0,10−e)≤j≤4 try every set of 6−j
junctions vacant of I, necessarily including the indices of J.

As in the insertion step of
[1624](../n19-h9-matching-zero-marks-two-patterns-1624/theorem.md),
a noncenter in the hull chain of an I-occupied slot has K in
its open unit disk. This uses positive arcs with an actual
I-spoke of each center strictly inside the inserted disk, and
preservation of the junction in that slot; it does not use
absence of center marks. Thus this noncenter cannot be marked
or at diameter to any vertex of V without a center diameter
partner. In the code W is the set of noncenters on chains of
slots vacant of I.

Apply the local exclusions first on the effective set and then
with each individual index of J added. The counts before these
tests, after the first stage and after both stages are
```
       k=1          883      282      162
       k=2       22,896    5,613    4,217.
```
These are labels, not counts of dihedral classes or realizations.
In the first line e+j−10 is always zero. In the second line it
is zero in 4,161 cases and one in 56.

For k=1 check the actual junctions, now including **all** of J.
Index B two positions after the start index of the unique center
mark. The reflection exchanging B,Q and P,F acts on junction
indices relative to B by i↦3−i. When five are present and X
absent, reflect so Y is absent instead. All 125 five-site labels
then have X,Z,O,T,W present; 59 have no non-low mutual pair,
33 have OW and 33 have TZ. The remaining 37 labels have four
actual sites, all mutual pairs low. In checking this last
incidence information we count both marks **and diameters**
between members of J, without any augmentation hypothesis.

Replay with assertions enabled:
```sh
python3 masks.py > actual.txt
diff -u replay.txt actual.txt
```
