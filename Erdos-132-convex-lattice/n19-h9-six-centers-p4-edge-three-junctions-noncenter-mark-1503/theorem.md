# A noncenter pair is marked: 594 labels on the three-junction path-plus-edge graph

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, let the nine strict hull vertices H have
six second-length spoke centers C inducing P₄ plus P₂ at the diameter,
with exactly three occupied junctions. Then

* each of the three hull noncenters V=H−C has at most one mark to C;
* at least one pair within V is marked;
* there are seven or eight marks in H and at most one unsupported
  non-hull site.

There are at most 594 labeled assignments in the convention below.
These are necessary conditions, not a realizability or closure claim.

Use [1501](../n19-h9-six-centers-p4-edge-three-junctions-exactly-three-marks-1501/theorem.md):
a mark is a unit hull pair, with second length normalized to one,
diameter D<6/5 and minimum m in [1/128,1/2]. Number the centers
P₀,...,P₅ in counterclockwise order with diameters 02,03,14,25.
Exactly three center pairs are marked, among 04,13,15,24,35.
With t unsupported sites, there are 13−t spokes and thus e≥7+t
marks in H.

## Census

Use the incidence tests of
[1500](../n19-h9-six-centers-p4-edge-three-junctions-three-marks-1500/theorem.md)
with exactly three center marks rather than two. In `masks.py`
place center 0 first in H labeled 0,...,8, choose all three
noncenter positions and recursively enumerate the additional
diameters with disjoint diameters crossing. Discard intermediate
centers in a diameter fan. Try all mark counts e≥7, requiring
both diameter diagonals for disjoint noncrossing mark versus
diameter and at least one for two disjoint noncrossing marks.
Use each possible gap triple. As in 1500, every noncenter outside
the open gap chains requires its diameter partners to have two
center diameter partners and its marked neighbors to have at
least one.

1. A noncenter without a center diameter partner and marked to
   at least two centers must be precisely a vacant junction with
   those two contacts. This excludes 42,958 assignments by the
   four-measurement transfer of 1500, which needs **at least**
   two center marks, not exactly two. Its distance to every
   actual occupied junction is low because it has no spokes.
2. At e=7 full support follows. When X₂ or X₅ is occupied
   (X_i is the junction of centers i and i+1 modulo six), the
   strict-gap minimum argument of 1500 applies to the following
   tested subcases. Require at most one unmarked inactive vertex,
   no diameter triangle or four-cycle, and a center on each open
   chain of each diameter. The polygon on non-hull and inactive
   sites has no minimum diagonal, mixed minima form a matching
   and active minima require hull sides with identical singleton
   diameter neighborhoods. With no such side the total is below
   twenty (10,056 assignments). With just one such side, require
   the common partner in C and at least one end with no inactive
   hull neighbor. Then saturation and the linked-pair contradiction
   of 1500 apply (2,426 assignments). Other cases are retained.
3. Among the 2,362 assignments left, 1,768 have a noncenter with
   at least two center marks. For each the script finds the
   following chart, trying the identity and reflection i↦2−i.
   There is a noncenter T in the forward slot 0 to 1 (slot 1
   to 2 before reflection if reflected), with just 3 as center
   diameter partner and just 2,4 as center marks. The three marks
   on C are among 13,15,24,35.
4. The other 594 all have a mark within V, with e=7 in 478
   and e=8 in 116. The script checks these statements directly.

## A two-parameter reflection test for step 3

Use the mirror geometry of 1500. Set T at the origin and
```
   dir(s)=(1−2s²,2s sqrt(1−s²)),
   P₃=(D,0),   P₂=dir(−a),    P₄=dir(b).
```
At T the angular order is 1,2,3,4,5,0. The angle between the two
unit rays to 2 and 4 is at most 60° since their chord is at most
one. Hence a,b∈[0,1/2] and b≤(sqrt(1−a²)−sqrt(3)a)/2.
If 24 is marked equality holds, leaving D,a as parameters.

Put p=D²−1, x=23 and y=34 (pair lengths), so
```
      x²=(D−1)²+4Da²,            y²=(D−1)²+4Db².
```
Place P₀ at the left intersection of the D-circles at 2,3.
For 13 marked take P₁=(P₃−P₄)p/y²; for 35 marked take
P₅=(P₃−P₂)p/x². These are reflections of T in the bisectors
of 34 and 23 respectively, since the distances to the two
ends are interchanged and the reflected vertex is on the
same side of the baseline as T. If 13 is unmarked, the marks
include 15 and 35, so place P₁ at the left intersection at
distances D,1 from 4,5. If 35 is unmarked, use 13 and 15
and place P₅ at the right intersection at distances D,1 from
2,1. All choices follow the indicated hull order.

## Eliminating D when 24 is unmarked

Here 13,15,35 are marked. Put
```
  q=|P₂−P₄|²=4(a sqrt(1−b²)+b sqrt(1−a²))²,
  g=(D−1)²/D,          B=q−a²−b².
```
The two reflection formulas give
```
              1=|P₁−P₅|²=p² q/(x² y²).
```
Indeed for nonzero vectors u,v the squared distance between
u/|u|² and v/|v|² is |u−v|²/(|u|²|v|²). Using
p²/D²=g(g+4), x²/D=g+4a² and y²/D=g+4b² gives
```
            (1−q)g²−4Bg+16a²b²=0.
```
We have q<1 and q≥4(a²+b²) by expanding the squared sine of
the sum of the two half-angles (the cross term after subtracting
a²+b² is 2ab times the cosine of that sum). Thus B≥3q/4.
Also T1=p/y=x/sqrt(q)≤1, so g<x²≤q. The larger root is at
least 2B/(1−q)>q, impossible. Use only the smaller root:
```
    g=8a²b²/(B+sqrt(B²−4(1−q)a²b²)),
    D=1+(g+sqrt(g(g+4)))/2.
```
Thus b,a alone suffice. Clip q to [1/128²,1], B (variable
`z`) to [1/(2·128²),1], and g to [0,1/30] since D<6/5.

## Replay

The checker runs all twenty junction triples for each omitted
center mark among 13,15,24,35. It uses the same left junctions,
pivot bisectors and circle-intersection formulas as 1500.
Slots 0 through 6 are the centers and T; 7+i holds X_i.
Test the three center marks for equality to one. List all
remaining squares except prescribed diameters and contacts,
including all T-to-junction squares since T has no spokes.
These pairs are low by the exact incidences. Clip low squares
to [1/128²,1]; check first the hull subset then the full list.
The 1500 seven-rank rule starts at the least of 1/4 and all
listed upper endpoints, then six times takes the least of one,
four times the bound and every upper endpoint of an interval
starting strictly above the bound. The final bound must be at
least 1/4 and every listed lower endpoint.

Take D in [1,6/5] and free half-angle sines in [0,1/2].
Use the same coordinate signs and clips as the mirror chart
of 1500: abscissas nonnegative by T3=D, coordinate magnitudes
at most one away from the horizontal diameter ends, P₁ below
the axis, P₅,P₀ above by order; reflected lengths in [1/128,1].
Arithmetic is dyadic in units 2^(−34), with outward rounding,
signed 128-bit products, positive divisors and integer-corrected
square roots on the nonnegative part. Bisect both variables at
each step from depth zero to 22 with closed children.

With Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 968,963 leaves close. To obtain the 594 remaining labels
run `python3 -B masks.py --residual`: each line gives V positions,
diameter pairs, marks (all in H labels), and the three missing
junction indices in center labels.
