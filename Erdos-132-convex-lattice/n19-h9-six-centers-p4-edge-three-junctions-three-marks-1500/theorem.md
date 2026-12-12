# Three occupied junctions on the path-plus-edge graph require three center marks

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, let there be nine strict hull vertices, six
second-length spoke centers inducing P₄ plus P₂ in the diameter graph
and exactly three occupied junctions of their disks. Then at least
**three** pairs of centers have the second length. The statement does
not exclude this graph, nor assert the same bound at fewer junctions.

## Incidence and full-support tests

Use the normalization and notation of
[1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md):
diameter D, second length one, minimum m. Number centers P₀,...,P₅
counterclockwise with diameters 02,03,14,25. A unit hull pair is
a mark; on the six centers only 04,13,15,24,35 can be marked. By
[1495](../n19-h9-six-centers-p4-edge-all-junction-counts-two-marks-1495/theorem.md)
we may suppose **exactly two** are marked. Write I for the ten
non-hull sites, V for the three hull noncenters, X_i for the junction
of disks i and i+1 modulo six. If t I-sites lack unit support there
are 13−t spokes and hence e≥7+t marks.

`masks.py` uses the 1486 census with three gaps. Place center 0
first, choose all three noncenter positions and enumerate additional
diameters incident to V recursively with every stopping point,
requiring disjoint diameters to cross. No center may be intermediate
in a diameter fan. Try every mark set of size at least seven with
two center marks. For noncrossing disjoint mark versus diameter
require both diagonals at diameter, and for noncrossing disjoint
marks at least one diameter diagonal, by strict diagonal sum.
For every gap triple use multiple-gap localization from 1486: for
a noncenter outside the open gap chains every diameter partner has
two center diameter partners and every marked neighbor has at least
one. A noncenter lacking a diameter partner among the centers but
marked to two or more of them must be a vacant junction with
exactly the indicated two center marks.

* In 9,280 assignments there is such an extra junction. Use it
  for measurement with the three actual junctions. All six mutual
  distances are low: I-pairs are below one, and the extra site
  has no spokes. Nonincident center distances are low as well.
  Thus the local charts of
  [1494](../n19-h9-six-centers-p4-edge-at-most-three-junctions-1494/theorem.md)
  apply with two center marks and four measured junctions, without
  changing any incidence hypotheses. In particular if a pivot
  junction is measured its distance to the pivot is at least m;
  otherwise 1494 uses only m≤1/2.
* Next suppose e=7 with X₂ or X₅ occupied. Full support t=0
  follows. Use the minimum argument of 1486 under “Six marks:
  no minimum diagonal”, checking all its actual requirements.
  The same diameter graph gives D<1.2 and xy≥D(D−1) for the
  two flank lengths 23,50. Neither is marked. The occupied
  pivot gives the strict gap D²−1>m²+sqrt(3)m. The checker
  verifies no diameter triangle or four-cycle, a center on
  each open chain of each diameter, and at most one unmarked
  inactive. Thus no minimum diagonal in the polygon on I and
  the inactive vertices is possible by the supporting normals
  of 1486. The mixed minima form a matching; active minima
  are among hull sides with equal singleton diameter
  neighborhoods. In 1,918 assignments there is no such side,
  giving at most nineteen minima. In 212 assignments there is
  just one, with common partner in the centers and at least
  one end with no inactive hull neighbor. All active sites
  need mixed minima and all polygon sides must be minimal.
  As in 1486 this forces the occupied pivot's flank x>2m with
  pivot distance w(x)=m, so the linked mixed targets of that
  sole side give a polygon side longer than m. The adjacency
  check ensures the targets are not both inactive. This test
  uses no other information on the number of vacant junctions.

There are 174 assignments left. The script tries the identity and
reflection i↦2−i (junction index i↦1−i). In one of these orders
the two center marks are among 13,15,24,35. A hull noncenter T is
between centers 0 and 1 in the forward order. Either:

1. **Mirror** (168 assignments): T has sole center diameter partner
   3 and exactly the two center marks to 2 and 4. Use X₃,X₄
   (bit mask 24) or X₂,X₅ (mask 36); the latter need only be
   tested for center mark pairs (13,15) or (13,35).
2. **Bridge** (six assignments): T has sole center diameter
   partner 3 and exactly one center mark, to 4. A second
   noncenter L between centers 2 and 3 has sole center diameter
   partner 0 and exactly one center mark, to 5; LT=1.
   Use X₃,X₄. Pair 35 is not marked.

The reflection reverses the forward hull chains: in the original
order the reflected T slot is from 1 to 2 and the reflected L
slot from 5 to 0. The script tests all these facts, taking one
admissible chart per assignment.

## Circle notation

Let R be a positive quarter-turn. For ordered sites A,B and
d=|B−A| put u=(B−A)/d. Use
```
   E_r^±(A,B)=(A+B)/2 ± sqrt(r²−d²/4) R(u),
   F^±(A,B)=A+h u ± sqrt(D²−h²) R(u),   h=(D²+d²−1)/(2d).
```
These are the left/right intersections at distances (r,r) and
(D,1) from (A,B). For hull triples the signs below follow from
the displayed cyclic orders. Let dir(s)=(1−2s²,2s sqrt(1−s²)),
the unit vector at angle 2 asin(s).

## Mirror chart

Set T at the origin, P₃=(D,0), P₂=dir(−a), P₄=dir(b).
The order around T is 1,2,3,4,5,0 within a strict hull angle.
Since 24≤1 and both radii are one, a,b in [0,1/2] obey
```
     b ≤ (sqrt(1−a²)−sqrt(3)a)/2,
```
with equality for 24 marked. Use
```
 x²=23²=(D−1)²+4Da²,          y²=34²=(D−1)²+4Db²,
 P₀=E_D^+(P₂,P₃),             p=D²−1.
```
Here 23² means the squared length of pair 23. For 13 marked,
T and P₁ lie on the same side of line 34 with swapped distances
D,1 to its ends. Hence P₁ is T reflected in the perpendicular
bisector of 34. Similarly 35 marked reflects T in the bisector
of 23 to P₅. Thus
```
   13 marked:   P₁=(P₃−P₄)p/y²,     T1=p/y;
   35 marked:   P₅=(P₃−P₂)p/x²,     T5=p/x.
```

When 24 is unmarked the free parameters are D,a,b. When 24
is marked replace b by its equality value and use the third
free parameter w in [0,1/2] for a rotation specified below.
Construct 5 from its reflection if available, then 1:

* Use the 13 reflection if available. Otherwise if both 15
  and 35 are marked use P₁=F^+(P₄,P₅).
* In all remaining cases 24 is marked. At 4 turn ray 4T
  positively to 41 through angle 2 asin(w), taking radius D.
  This angle is at most 60° since T4=1, T1≤1 and 41=D.

If 5 is not yet placed and 15 is marked take P₅=F^−(P₂,P₁).
Otherwise the marks are 13 and 24 and the free w has not yet
been used. At 2 turn ray 20 clockwise to 25 through 2 asin(w)
at radius D. Both radii are D and 05≤1, so this angle also
does not exceed 60°.

## Bridge chart

Set L at the origin, P₀=(D,0), T=dir(a), P₅=dir(−b).
The order around L is 3,4,5,0,T,1,2. The same inequality
for a,b follows from T5≤1. Use
```
   x²=|P₀−T|²=(D−1)²+4Da²,    y²=|P₀−P₅|²=(D−1)²+4Db²,
   P₃=E_D^+(P₀,T),             P₂=E_D^−(P₀,P₅).
```
If 24 is marked take P₄=E_1^+(T,P₂), then P₁=F^−(P₄,P₃)
for 13 marked or F^+(P₄,P₅) for 15 marked. Otherwise the
marks are 13 and 15, so P₁=E_1^+(P₃,P₅) and P₄=F^−(P₁,T).

## Test and replay

At either origin the other end of the horizontal diameter
forces all site abscissas nonnegative. For sites within one of
the origin the checker can clip coordinates to [−1,1] and use
the signs just given by the angular order. Use the two indicated
junctions via E_1^+ at consecutive centers, the positive sign
by disk order. At X₂,X₅ equivalently use the pivot bisector
formula of 1494. In slots 0 through 6 use the six centers and
T; L, if used, is the implicit origin. Junction slots are 7+i.

List all squared distances among the sites used except the
prescribed diameters and unit pairs. Every listed pair is low
by the exact incidence conditions and the fact that T and L
are noncenters. Test first the nonjunction sites, then the full
list. Use the 1494 rank test: clip low squares to [1/128²,1],
start with the least of 1/4 and all listed upper endpoints and
six times replace this bound by the least of one, four times
the bound and the upper endpoints of all intervals beginning
strictly above the bound. Reject if the final bound is below
1/4 or any listed lower endpoint exceeds it. This uses only the
seven low ranks, the rich factor-two rule and m≤1/2.

As in 1494 use dyadic intervals of step 2^(−34), signed
128-bit products, positive divisors and integer-corrected
square roots on the nonnegative part. Take D in [1,6/5]
with the upper endpoint rounded up. Clip squared baselines
in the circle constructions to [1/128²,1], normalized direction
components when computed to [−1,1], apex projection h to [0,D]
and reflected lengths to [1/128,1]. All three free variables
bisect together from depth zero to fourteen, children closed.

With Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
The eleven charts close in 26,118,705 leaves with none unresolved.
Thus a three-junction configuration would need at least three
marks on the centers.
