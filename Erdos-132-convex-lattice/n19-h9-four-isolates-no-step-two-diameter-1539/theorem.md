# Four isolates: the sole center diameter cannot have cyclic step two

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices, suppose
the six second-length spoke centers have exactly one diameter
among them. Its cyclic step in the **six-center order** must be
one or three. The 781 labels in
[1536](../n19-h9-six-centers-four-isolates-strict-gap-1536/theorem.md)
reduce to 511: 480 of step one and 31 of step three. Neither
remaining step is declared feasible or excluded.

## Incidence

Use 1536 and its notation; D≤2/sqrt(3) is the diameter, the second
length is one and the minimum is m. All distances below one are
called low. A mark is a unit hull pair. An occupied junction for
two consecutive centers is a site of I (the ten nonvertices)
having exactly those two unit contacts; all distances to the
other hull vertices and to the other occupied junctions are low.

The script repeats 1536's graph/mark/gap census through the strict
gap test. For each residual label try cyclic shifts and reversal
of the **nine hull vertices**, reflecting the plane if necessary
so the new labels run counterclockwise. Test these seven modes.
All hull distances other than the listed diameters and marks
must be low.

Modes 0–4 have
```
        diameters  04 05 16 27 38
        marks      03 06 15 17 26 28 37 48    less the omission below

 mode   omission   require occupied among                 at least
   0       06        12 23 34 67 78                           2
   1       48        12 23 56 67 78                           2
   2       —         12 23 56 67 78                           1
   3       37        01 12 34 56 67 08                        1
   4       28        01 12 34 56 67 08                        1
```
Modes 5–6 have
```
 mode   diameters            marks                         require
   5    03 04 15 16 27 38    05 14 17 26 28 37 48          none
   6    04 05 15 16 27 38    03 06 14 17 26 28 37 48       67 or 78 occupied
```
Counting each hit once at the first successful relabeling:
```
 step   input    0    1    2    3    4    5    6    remaining
   1     704    36   36   48   36   36   12   20       480
   2      30     4    4   11    4    4    1    2         0
   3      47     2    2    8    2    2    0    0        31
```

## Three linked trapezoids

Put p=D²−1, w=sqrt(p) and let R denote a positive quarter-turn.
Use a sequence of directed diameter segments A_i B_i. Wherever
two successive segments are linked by
```
 A_i B_{i+1}=A_{i+1} B_i=1
```
and their four vertices occur on the hull in order A_i, A_{i+1},
B_i, B_{i+1}, the two B's lie on the same side of the A baseline.
Their swapped distances make them reflections across its
perpendicular bisector. With e the unit vector from A_i to A_{i+1},
x=|A_{i+1}−A_i| and y=|B_{i+1}−B_i| we get
```
 B_{i+1}−B_i=−y e,    xy=p,          z=(x−y)/2,
 f=sqrt(p+z²),        g=sqrt(1−z²),   x=f+z,  y=f−z,
 B_i−A_i=f e+g Re,    B_{i+1}−A_{i+1}=−f e+g Re.
```
Indeed the projection of B_i−A_i on e is (x²+p)/(2x)
and the perpendicular component is positive. All x,y used
are low. Hence −1/2≤z≤1/2 and m≤w≤1/sqrt(3).
Use s=f/D, c=g/D for each link.

In modes 0–4 take A_i=i for 0≤i≤4, B_i=i+5 modulo nine,
**except** that in mode 0 first replace each label i by −i
modulo nine and reflect to keep counterclockwise order. In all
cases B₄=A₀. The code stores A₀,...,A₃ in slots 0–3, B₀,...,B₃
in 4–7, and A₄ in slot 8 when used. The first two links always
join segments 0 to 1 and 1 to 2. Position
```
 A₁=(0,0),  B₁=(0,D),    e₀=(c₀,−s₀),    e₁=(c₁,s₁).
```
Build segments 0 and 2 by stepping backward or forward with the
two baseline formulas. Use w and one z per link as the four
independent parameters, with the third link indexed 2 regardless
of which segments it joins.

### Modes 0–2

Link segments 2 and 3. With K=(1−2s₁²,2c₁s₁) we have
B₂−A₂=D RK, so e₂=c₂K+s₂ RK. Its ordinate is nonnegative:
the angle is 2 asin(s₁)+asin(s₂), with each summand angle
asin(s_i) below 60° by p≤1/3 and z_i²≤1/4.

On these eight vertices test the low hull distances and the
additional mark A₀A₃ in modes 1 and 2. Test occupied junctions on
the indicated sides among A₁A₂, A₂A₃ and B₀B₁, B₁B₂, B₂B₃.
Try all pairs of these junctions in modes 0 and 1, and all
single choices in mode 2.

In modes 0 and 2 use A₄ at distances D and one to A₀ and B₃.
Take the right intersection on directed A₀B₃ by hull order.
Add the low distances to the other six vertices, and in mode 2
also test the full list with a single chosen junction.

Mode 1 does not construct A₄. Write F=B₀−A₀, U=B₃−A₀. We know
|F−U|≤1, hence F·U>0; det(F,U)>0 by hull order. The ray to A₄
at A₀ is clockwise by angle θ from F, with
```
    sin θ ≥ sqrt(3)m/(2D) ≥ 3/512
```
since m≤|A₄−B₀|≤1 and both radii are D (use m≥1/128 below).
Expanding the square using A₄−A₀=F cos θ−RF sin θ gives
```
   1 ≥ |A₄−B₃|² ≥ |F−U|²+(3/256)det(F,U).
```

### Modes 3–4

Link segments 3 and 4 instead. Write W for the unit vector
along A₃A₄ and T=A₃−A₀. By B₄=A₀,
```
 T=−z₂W−g₂RW,      |T|=1,      W=g₂RT−z₂T,
 B₃=A₀+y₂W,       A₄=A₃+x₂W.
```
In mode 3 use |B₃−A₂|=1 to place B₃ on the left of directed
A₀A₂ with radius y₂ about A₀, recovering W and hence T.
In mode 4 use |A₃−B₂|=1 to place A₃ on the right of directed
A₀B₂ with radius one about A₀, recovering T and hence W.

Test all low hull distances. For the first six constructed
points the code also uses expanded squares. With
d=c₀c₁−s₀s₁ these are
```
 |A₂−A₀|²=x₀²+x₁²+2x₀x₁d,
 |B₂−B₀|²=y₀²+y₁²+2y₀y₁d,
 |B₂−A₀|²=1+x₀²−2x₀(c₀c₁y₁+s₀(D−s₁y₁)),
 |A₂−B₀|²=1+y₀²−2y₀(c₀c₁x₁+s₀(D−s₁x₁)).
```
These follow by substitution, using |B₂−A₁|=|A₂−B₁|=1.
All determinant tests are necessary signs for triples in hull
order. Try each single indicated junction on the six linked
bases, including B₃B₄ directed from 8 to 0.

## Modes 5–6

Use the original nine slots in hull order. Now take just two
links with segments 16,27,38; set 2 at (0,0) and 7 at (0,D).
Use the same two-link construction as above. On directed
baselines take the **left** intersections:
```
 vertex    baseline    radii mode 5     radii mode 6
    4         81          1,1              1,1
    0         34          D,D              1,D
    5         01          1,D              D,D
```
Check the remaining mark 06 in mode 6 and the low hull squares
in both modes. In mode 6 try one occupied junction at 67 or 78.

## Interval certificate

A left or right circle intersection on AB at radii r,q is
```
 A+tE ± sqrt(r²−t²) RE,   E=(B−A)/l,  l=|B−A|,
 t=(l²+r²−q²)/(2l),
```
with plus for left. The code's `build` receives squared radii.
An occupied junction on a directed side AB in center order is
the left unit intersection, by the center order of the positive
short arcs as in
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
On linked bases use the known unit direction e or −e. In each
junction test add the low squares to nonincident measured hull
vertices and the mutual square if testing a pair.

Use [1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md)
for the seven low lengths with successive ratios at most two
through one. Thus m≥1/128, and m≤1/2 by partitioning a unit
square containing I into nine equal squares. Test low squares
in stages, allowing repeated entries. Clip to [1/128²,1].
Start at the least of 1/4 and listed upper endpoints; six times
take the least of one, four times the current bound and each
listed upper endpoint whose interval starts above that bound.
This bounds the successive squared ranks. Require the final
bound to reach 1/4 and every listed lower endpoint.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip low baselines to [1/128,1] or their squared range and
unit components to [−1,1]. Either shorter base length may be
evaluated by p divided by the longer one. Use w in [1/128,.578]
(upper endpoint rounded down but still above 1/sqrt(3)) and
z's in [−1/2,1/2]. Bisect all four parameters in modes 0–4,
all three in modes 5–6 with closed children from depth zero to
17. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 20,961,630 leaves close. The other 511 labels have not been
tested here.
