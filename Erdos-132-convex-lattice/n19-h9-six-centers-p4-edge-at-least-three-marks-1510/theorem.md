# Three center marks at every remaining spoke count on a path plus an edge

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices
and exactly six second-length spoke centers inducing P₄ plus P₂ at
the diameter. Then **at least three** pairs among those centers have
the second length. No spoke count is prescribed. This does not exclude
the graph.

## Setup

By [1495](../n19-h9-six-centers-p4-edge-all-junction-counts-two-marks-1495/theorem.md)
we need only exclude exactly two center marks. Use the notation there:
second length one, diameter D, p=D²−1, minimum m. The six centers
P₀,...,P₅ in counterclockwise order have diameters 02,03,14,25.
Write ij for the pair or its length. A unit pair in the strict hull H
is a mark; only 04,13,15,24,35 can be marked on the centers C.
The remaining hull vertices are V=H−C. Write I for the other ten
sites; a spoke is a unit H-to-I pair, all I-pairs are shorter.
The intersection of the six centered unit disks has positive short
arcs in center order. Junction X_i between centers i and i+1 modulo
six is occupied if in I, otherwise a gap.

By [1507](../n19-h9-six-centers-p4-edge-at-most-two-junctions-1507/theorem.md)
the occupied count j is at most two. For t unsupported I-sites
there are 10−t+j spokes, hence e≥10−j+t hull marks by richness.
Use the same unconditional bounds D<6/5, 1/128≤m≤1/2 and
seven low ranks (lengths below one) with successive ratios at
most two through one.

## Census and local transfers

Use the [1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md)
census with all relevant gap counts. Put center 0 first, choose the
three V positions, and enumerate extra diameters incident to V,
requiring disjoint diameters to cross. No diameter fan can have a
center intermediate. For disjoint noncrossing pairs a mark versus
diameter requires both diagonals at diameter, and two marks need
at least one diameter diagonal. Try all mark sets of size e≥8 with
two center marks, all j from max(0,10−e) through two and all choices
of 6−j gaps. The multiple-gap projection of 1486 applies since each
center has a contact in I. A noncenter outside the open gap chains
has only diameter partners with two center diameter partners, and
only marked neighbors with at least one center diameter partner.

As in 1495, a noncenter without center diameter partner marked to
two or more centers must be a gap junction with exactly the two
corresponding contacts. Call such an index extra. It can be measured
together with occupied junctions since all nonincident center pairs
to it are low and it has no spokes. When measuring several extras
together require their mutual distances low by checking both
diameters and marks. No change to support, hull or spoke counts
is made. There are 1,584 assignments:
```
            (j,e)       count
            (1,9)          42
            (2,8)        1500
            (2,9)          42
```

1. In 480 assignments four junctions can be measured together.
   The local charts of
   [1494](../n19-h9-six-centers-p4-edge-at-most-three-junctions-1494/theorem.md)
   require only two center marks and these four measured junctions,
   including the bound from the pivot distance if X₂ or X₅ is
   measured. Hence these assignments are impossible.

2. For every remaining assignment with e+j=10 we have t=0 and
   claim
   ```
             p ≤ m²+sqrt(3)m.                              (1)
   ```
   Here we transfer the **full-support argument**, not the numerical
   counts, of [1506](../n19-h9-six-centers-p4-edge-three-junctions-weak-gap-1506/theorem.md).
   The checker verifies no diameter triangle or four-cycle, a center
   on each open hull chain of every diameter, and every inactive
   (not diameter-active) hull vertex marked. At most one H-side has
   equal singleton diameter neighborhoods. If present, the common
   partner is a center and at least one end has no inactive neighbor
   on H.

   Indeed, if (1) fails then D>1+.86m, m<.225, D+m<sqrt(3).
   Let A be the active vertices and J the polygon on I∪(H−A).
   As in 1486 and 1506, minima inside J are sides by full support
   and the marks at inactive vertices, mixed minima from A to J
   form a matching, and inside A only the indicated candidate side
   is possible. Thus twenty minima force that side, every side of J
   and a mixed target at every active vertex. In particular both
   pivots have mixed targets inside the six disks. Writing
   `w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4)`, the pivot distances give
   w(23),w(50)≤m<w(1), independent of any occupied pivot junction.
   Thus w(u)=m for u in [max(23,50),1), where
   u≥sqrt(D(D−1))>2m by the four-direction bound of 1486 and
   .86(1+.86m)>4m. Here 23,50 denote lengths, not integers.
   The mixed targets of the candidate pair cannot both be inactive
   by the adjacency check. The linked-pair strip argument as used
   in 1506 gives a J-side longer than m, a contradiction. This
   proves (1) without prescribing an occupied junction.

   Now an occupied or extra X₂ or X₅ gives m≤w(x)<w(1) from
   the corresponding flank of length x<1, impossible by (1).
   This discards 924 assignments.

3. Try both the identity and reflection i↦2−i (junction i↦1−i).
   In 50 assignments use the mirror chart of
   [1500](../n19-h9-six-centers-p4-edge-three-junctions-three-marks-1500/theorem.md).
   The two center marks are among 13,15,24,35. A noncenter T on
   the forward chain from 0 to 1 has only center diameter partner
   3 and exactly the two center marks to 2 and 4. In the reflected
   case this is the original chain from 1 to 2. Measure X₃,X₄,
   or X₂,X₅ in the allowed cases with marks (13,15) or (13,35).
   Distances from T to occupied junctions are low because T has
   no spoke; to selected extra junctions this is checked directly.
   These are precisely the local inputs to the mirror chart, not
   an assertion of three occupied junctions.

4. The other 130 have e+j=10 and satisfy (1). In one of the two
   orders we obtain a triple of measured junctions, pairwise low,
   as follows:
   ```
       mode   marks     X₀,X₁,X₃   X₀,X₃,X₄
         0    04 13        42          4
         1    04 35        38          4
         2    13 35        38          4
   ```
   The script uses the first admissible choice lexicographically
   by type (mirror before rank), marks and measured indices.

## Four-parameter rank charts

Let R be the positive quarter-turn, dir(a)=(1−2a²,2a sqrt(1−a²)).
All junctions use the left unit intersection by disk order:
```
 X_i=(P_i+P_(i+1))/2 + sqrt(1−d²/4) Ru,
 d=|P_(i+1)−P_i|,   u=(P_(i+1)−P_i)/d.
```

**Mode 0.** Use the trapezoid of 1507 with q=01, r=34 in [1/128,1].
The two marks reflect P₀,P₁ in the perpendicular bisector of 34:
```
 P₀=(−q/2,0),   P₁=(q/2,0),   P₃=(r/2,t),   P₄=(−r/2,t),
 t=sqrt(1−(q−r)²/4),     p=qr ≤ 11/25,    D=sqrt(1+p).
```
Take a in [0,.708] for half-angle sine at 102, acute by 12≤1<D.
With b=05/(2D) in [0,1/2] put
```
 U=D dir(a),    P₂=P₀+U,
 P₅=P₀+2b²U+2b sqrt(1−b²) RU.
```
This rotates ray 20 clockwise to 25 through 2 asin(b), at radius D.
P₂,P₅ have ordinates in [0,1] by 12,05≤1 and cyclic order; P₂ has
larger abscissa than P₃ by the order of rays 02,03 of equal length.
Use X₀=(0,sqrt(1−q²/4)) and X₃=(0,t−sqrt(1−r²/4)).

**Modes 1 and 2.** Use D in [1,6/5], s=23/(2D) in [1/512,1/2]
and a,b in [0,1/2]. Set
```
 P₀=(0,0),    P₃=(D,0),    P₂=D dir(−s),
 x=2Ds,   u=(s,sqrt(1−s²)),    h=x/2+p/(2x),    l=p/(2x)−x/2,
 P₅=P₃+l u+sqrt(1−l²) Ru.
```
Here P₅ is at distances D,1 from P₂,P₃ and left of directed 23.
Thus u points along 23, with projections h and l from P₂ and P₃
respectively. Both P₄,P₅ lie above 03 and P₁ below. Put
```
 W=dir(a),    T=(1−D+2Db²)W−2Db sqrt(1−b²) RW,
 mode 1:     P₄=W,      P₁=T,
 mode 2:     P₄=P₃−T,   P₁=P₃−W.
```
For mode 1 angle 304 is 2 asin(a) and angle 041 is 2 asin(b).
For mode 2 angle 031 is 2 asin(a) and angle 314 is 2 asin(b).
In both cases the rays turn positively by convex order, and
each angle is at most 60° since the adjacent radii are one and D,
with opposite side at most one. The formulas follow by rotation.
The vectors P₅ and T have coordinates of magnitude at most one:
05≤1 and either 01≤1 or 34≤1. Both abscissas are nonnegative
by distance at most D to (D,0); T has nonpositive ordinate.

For tight junction directions at 0 and 3 consider the two vectors
T and W−P₃ in mode 1; mode 2 uses their negatives in reverse order.
For T use z=b, for W−P₃ use z=a. Both obey d²=(D−1)²+4Dz².
When z>0 put H=(D−1)/(2z), f=sqrt(1−z²), L=sqrt(H²+D).
Dividing the two vectors by d=2zL gives respectively
```
           ((Dz−H)W−Df RW)/L,    (−z−H,f)/L.
```
If the z interval contains zero, simply divide by sqrt(d²) using
the positive lower bound on actual lengths.

## Certificate

Test the centers first, then the two triples independently,
carrying surviving masks (11,25 initially) down the subdivision
tree. Require the marks to include unit length. Each list has
nine low center squares; each triple adds twelve low nonincident
center squares and three low mutual squares. Apply the seven-rank
test of 1507 using (1), i.e. m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
Clip low squares to [m²,1] using the enclosing lower endpoint.
Starting from the least upper endpoint of m² and the listed squares,
six times take the least of one, four times the current bound, and
every listed upper endpoint whose interval begins above the bound.
The final upper bound must reach 1/4 and every listed lower endpoint.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part. Clip
lengths to [1/128,1] or the squared range for nondiameter baselines,
direction components to [−1,1], h to [0,D] and l to [−1,1].
Round initial endpoints out. Bisect all four variables with closed
children from depth zero to fifteen. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
The 6,679,008 leaves close, excluding the two-center-mark case.
