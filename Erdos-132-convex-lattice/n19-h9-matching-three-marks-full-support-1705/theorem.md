# Three center marks force full support at eight or nine diameter endpoints

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 suppose nine points are strict
hull vertices, of which at least eight are diameter endpoints.
Exactly six are centers (have second-distance contacts to
nonvertices), and the diameter graph induced on them consists of
exactly three disjoint edges. Suppose exactly three center pairs
have the second-largest length.

Then every nonvertex has a second-distance contact, and the
second-largest length occurs on **exactly twenty** pairs. With
that length normalized to one, diameter D and minimum m,
```
                      D²−1 ≤ m²+√3 m.
```
The ledger leaves 1,112 necessary raw labels, not realizations.

## Census without the gap assumption

Call unit hull pairs marks; write e for their number. A unit
pair to a nonvertex is a spoke. Let j count nonvertices with
two spokes and t those with none. Use
[1623](../n19-h9-matching-effective-junction-bounds-1623/theorem.md):
the six closed center unit disks intersect in a body K with
positive short arcs in center order and exactly two contacts
per junction. Every nonvertex is in K; nonvertex pairs are
low (below one), and nonvertices are low to all hull noncenters.
We have j≤4 and e+10−t+j≥20, so
```
             e≥6,          0≤t≤e+j−10.
```
The seven low ranks are at least 1/128 with ratios through one
at most two. Also 0<D²−1≤1/3 by the matching direction bound in
[1701](../n19-h9-matching-three-marks-gap-123-bases-1701/theorem.md).

Label hull vertices 0 to 8 cyclically and take noncenters V
of the form 0,u,v with u≤v−u≤9−v by dihedral symmetry. Use
the basic diameter and mark rules of 1623: disjoint diameters
cross; no center is intermediate in a diameter fan. The
center diameters are 03,14,25 in the separate center indexing
0 through 5 in increasing hull order. For disjoint noncrossing
pairs a diameter and mark require two diameter diagonals,
two marks at least one by the strict diagonal sum. Center
marks are step-two pairs. At eight or nine active vertices
e≤8 by the nine-mark restriction in 1623. Require exactly three
center marks and remove alternating starts by
[1612](../n19-h9-matching-three-alternating-excluded-1612/theorem.md).

Call a slot vacant when its junction is not occupied by a
nonvertex. Each v in V without a center diameter partner lies
in K; if it has at least two center marks they must be precisely
one successive pair, making v the occupant of a distinct vacant
slot. Try every vacant set of size 6−j, with 10−e≤j≤4.
Include every such hull occupant and every nonvertex occupant
in the set H of **actual** junctions. Use the insertion test
in [1632](../n19-h9-matching-augmented-junctions-1632/theorem.md):
a hull noncenter on the chain of a slot occupied by a nonvertex
has K in its open unit disk and so is low to all members of V
in K. This uses a spoke at each center, not the number of
center marks. These tests give the base ledger.

The next three cuts are:

1. The outside-fan lemma in
   [1644](../n19-h9-matching-outside-fan-1644/theorem.md)
   forces any noncenter with a center diameter partner onto
   the chain of a vacant slot. Each center has just one
   center diameter partner, D≤√2, and every center arc
   contains a nonvertex. No restriction on e beyond those
   above is used.
2. Index slots and step-two center marks by their starts,
   modulo six. Suppose i is marked but i+3 is not. Slots
   i+2 and i+5 cannot both belong to H with a third actual
   slot such that all three mutual distances are low.
   Apply the **local theorem** of
   [1678](../n19-h9-matching-single-leg-rank-1678/theorem.md):
   in order from i write Q,A,B,P,U,F. Then BQ is marked,
   PF low, the four other step-two pairs at most unit, and
   BP,FQ are the specified slots. Each chosen occupant is
   low to its noncontact centers. Mutual distances are low
   unless two hull occupants are a diameter or a mark;
   the code explicitly tests both possibilities.
3. If both i and i+3 are marked, slots i+2 and i+5 cannot
   both be actual by 1701. The starts have spacing type
   123: the remaining start is adjacent to one of the pair.
   By reversing and rotating, take starts 0,1,4 as there,
   so the paired bases are at 0 and 3. This cut needs no
   third occupant.

Without using the additional augmented tests in 1632 the
counts are
```
      base    outside   single    full
     33312     8660      4158     1155
```
Of the last set exactly 43 have e+j=11; all others have
e+j=10. We rule out the 43 by transferring local geometry,
**not** the global two-center-mark conclusions.

## The 43 surplus labels

Read digit pairs for edges. All slots used below are nonvertex
doubles, low to every hull site other than their two supports.

**32 labels, noncenters 015.** Reflect by i↦1−i modulo nine
if needed. All these rows have
```
 diameters 0526374858,   marks touching 015 0406151625,
 three center marks chosen from 27363847,   double 28.
```
Use the Seven chart of
[1684](../n19-h9-matching-gaps-144-1684/theorem.md)
with clockwise lettering A,E,F,B,M,C,X,Q,R on 8,0,1,2,3,4,5,6,7.
The extra center mark does not meet the initial low list:
neither BC=24 nor AQ=68 is marked. The double 28 is preserved
under reflection. For 24 rows 27 is marked, giving side 0;
otherwise 47 must be marked, giving side 1. These tests allow
either status at the other of 27,47. Both 36 and 38 involve
M, not used. Thus all required distances and orientations agree.

**10 labels, noncenters 025.** Use
[1689](../n19-h9-matching-two-marks-eight-endpoints-1689/theorem.md)
with its clockwise lettering A,E,B,F,M,C,X,Q,R on the same
indices. The ledger checks
```
  rows   diameters      marks touching 025  center marks
    8    1516263748      0405252758         three of 14363847
    2    051516263748    0406252758         363847
```
In the first line there is a double 67 or 78, in the second
always 67. These are the Eight and Nine charts respectively.
BC=14 may be marked only in Eight, RC=47 is optional in both,
and 36,38 involve the unused M. There is no other change to
lengths used in those charts or their double extensions.

**One label, noncenters 025.** The last row is
```
 diameters 151626273748,   marks 04051417253658,   doubles 18346778.
```
Use chart 4 of
[1697](../n19-h9-matching-two-center-marks-excluded-1697/theorem.md)
with BFRPQUA=1652784, decreasing digits counterclockwise,
T=0. The slots BU, QF, UQ are 18,67,78. The only additional
mark compared with its fourth line is 36, involving the
omitted hull site 3. Scale the diameter to one as there.
To avoid circularity **remove** the p²/4 lower bound on
squared lows in that scale, retaining only 1/65536 and
d²/16384, where d is the rescaled second length. The explicit
`ranks.cpp` is the 1697 checker with exactly this bound change
and the starting chart set to 4. All 66,907 leaves close.

Now e+j=10 forces t=0 and exactly twenty unit pairs. Apply
[1590](../n19-h9-matching-full-support-weak-gap-1590/theorem.md)
only now to obtain the stated gap inequality.

## Replay

With assertions enabled:
```
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
The receipt groups the remaining labels by center-mark spacing
type, diameter endpoint count, e and number of actual junctions.
For the raw label list append `--left` to the Python invocation:
the four fields are noncenters, diameters, marks and nonvertex
double support pairs. The 1684 and 1689 interval computations
are dependencies and are not rerun in this receipt.
