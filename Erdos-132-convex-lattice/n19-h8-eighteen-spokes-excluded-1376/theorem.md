# At most seventeen spokes at eight active hull vertices

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight strict hull vertices
H, all diameter-active. Then at most seventeen pairs at the
second-largest length join H to the eleven other sites I. If
exactly three pairs in H have that length, the spoke count is
therefore exactly seventeen.

This does not exclude seventeen or fewer spokes or settle the
eight-hull case.

## A forced marked quadrilateral

Normalize the second-largest length to 1, the diameter D>1.
A *mark* is a unit pair in H, a *spoke* a unit pair from H to I.
By the [spoke bound](../n19-h8-eight-active-nineteen-spokes-excluded-1357/theorem.md)
only eighteen spokes need to be excluded. By the
[eighteen-spoke reduction](../n19-h8-at-least-three-second-pairs-1375/theorem.md), this forces a perfect
matching of diameters and all eight centers and junctions
occupied. In cyclic order 0 through 7, the diameters are
04,15,26,37. Each adjacent-center pair has its own occupied
junction, an I-site whose only unit contacts are to that pair.
The unit disk intersection has positive short arcs in center
order. All pairs within I are low (below one); there are
seven low lengths. Only the diameter is rare, so the unit
length requires at least twenty pairs, hence there is a mark.

Every mark spans three hull steps. Indeed up to dihedral
symmetry the alternatives 01 and 02 are disjoint noncrossing
with diameter 37, which by strict diagonal sum would require
two diameter diagonals, contrary to the matching.

Rotate so that 05 is a mark. We claim some rotation gives
**both** marks 05 and 14. If not, 14 is absent. Unless 47
is a mark too, the six centers
```
            A,B,P,F,Q = 7,0,1,4,5,       T=2
```
give the [one-mark wing obstruction](../n19-h9-two-second-pair-complete-1358/theorem.md).
Indeed on the five centers the exact diameters are BF,PQ and
the only mark BQ. The four required junctions AB,BP,PT,FQ
are occupied, and A,B,P,T and F,Q are consecutive in the
specified order. No distances to T enter the test. All other
nonlisted pairs on the five centers and four junctions are low
by the exact mark and contact conditions. Thus the signed
turns and seven-low-rank certificate apply just as in
[the matching transfer](../n19-h8-two-second-pair-eighteen-spoke-matching-1365/theorem.md).
Consequently 47 is forced. It is the rotation of 05 by
one step backward, so iterating forces every such rotation
including 14, a contradiction.

## Joint test with additional marks allowed

Label so 05 and 14 are marks. Use the joint notation of the
[full-pair calculation](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md)
and the [two-choice checker](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md):
```
        B P C E F Q T S
        0 1 2 3 4 5 6 7.
```
Here BF=PQ=D and BQ=PF=1; BP and FQ are low. The six
junctions BP,FQ,PC,SB,EF,QT are all occupied and distinct.
All 31 low squared distances in the two-block join of 1360
use only the four corners B,P,F,Q and those six sites. Thus
no further marks can affect that test. The seven low levels
and factor-two ratio bound hold as there, since every length
below D occurs on at least twenty pairs.

The extension adds C via the PC junction and E via EF.
Each has its indicated unit junction distance and five low
distances to the remaining junctions. Their four corner
distances are low **except that CQ and EB may each be unit**:
these are the only step-three pairs in question. In detail, C's
steps to B,P,F,Q are 2,1,2,3 and E's are 3,2,1,2. Neither
center can be a diameter partner of a corner. The distance
CE is only required to be at least 1/128. These conditions
are invariant under exchanging the two bases or reflecting
and exchanging the roles of B,P and of F,Q, with the added
centers relabeled accordingly. In particular the reflected
choice S,T permits the original SF and TP to be unit:
their steps to B,P,F,Q are 1,2,3,2 and 2,3,2,1. They too
have exactly one contact among the six junctions each, and
their mutual distance is only used for separation. No test
uses a distance to an unselected additional center. Thus
all width sorting, reflections and both final choices of
centers in 1360 remain valid.

The supplied checker is the C++20 checker from 1360 with
just one additional conditional in the center test. In its
array of sites the corner indices are B,P,F,Q=0,1,2,3.
For C (`up=false`) the possibly marked distance is to corner
3, and for E (`up=true`) it is to corner 0. If that squared
interval contains one, omit it entirely from the low-distance
test. Otherwise it must be low and the original test applies.
The omission is a relaxation even if the true value is low.
The ten-site core geometry, the two-block join and all
integer interval and rank rules are unchanged: closed dyadic
bisection with outward operations at scale 2^34, square-root
seeds corrected by integer comparison, then disjoint-interval
packing at the center stage. See 1347 and 1360 for the
coordinates, sign choices and rank tests.

Of 649,484 joined visits, 3,808 require the center extension;
none survives. Run with assertions enabled:
```sh
g++ -std=c++20 -O3 joint.cpp -o joint
./joint | diff -u receipt.txt -
```
For the unmodified wing test use the linked 1358 replay.
This rules out eighteen spokes. With three marks, at least
seventeen spokes are needed to reach twenty unit pairs.

