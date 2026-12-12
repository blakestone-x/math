# Five centers cannot supply fifteen spokes

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose the strict
hull H has nine vertices. There cannot be exactly five spoke
centers and fifteen spokes at the second length. No prescribed
number of second-length hull pairs is needed.

Normalize the second length to one and call a unit hull pair
a mark. Let C be the five centers (hull vertices with spokes
to one or more of the ten sites outside H), D the diameter
and m the minimum. By
[1427](../n19-h9-five-centers-fifteen-spokes-no-cycle-1427/theorem.md)
the graph induced by the diameters on C is P₃+P₂ or P₅,
in each case a subgraph of the five center diagonals. All five
junctions of the intersection K of the centers' unit disks
are occupied by sites with exactly the two indicated unit
contacts; distances among the ten sites outside H are below
one. We have
```
       m<.315,     1+.86m < D ≤ 1+m
```
by the strict gap and mixed-minimum ledger in 1427. Indeed
(1+.86m)²<1+sqrt(3)m+m².

## Three charts

Label just the centers 0,1,2,3,4 in counterclockwise order,
reflecting if necessary. In P₃+P₂ let 0 be the pivot, so
the diameters within C are 02,03,14. In P₅ label so that
24 is the missing diagonal; the diameters are 02,03,14,13.
For the latter case we need no mark information.

**In P₃+P₂ at least one mark lies inside C.** The fifteen
spokes require at least five marks since the unit length has
at least twenty pairs. Each inactive noncenter belongs to K
and contributes at most one mark: all noncenters have K
strictly inside their unit disks by 1427, and two center
contacts would require an already occupied junction.

Every active noncenter T is an extra leaf at 0 between the
rays to 2 and 3, by 1427. No mark joins two such leaves or
one to 2 or 3, since their chord is shorter than 23≤1.
No mark joins T to 1 or 4 either. For either target the ray
from 0 lies in the same open angular range of width less than
180° as the leaf rays, by strict hull convexity. Its angular
separation from 0T is strictly smaller than the larger
separation from 02 and 03. By the cosine rule the distance
to T is strictly less than the larger endpoint distance,
at most one. The pair 0T is a diameter. Thus the at most
four inactive noncenters must account for every mark not
within C, proving the assertion.

The pairs 12,23,34 in P₃+P₂ cannot be marks. Against
diameters 03,14,02 respectively, strict diagonal sum
would require both diagonals to be diameters, which fails.
This leaves 01,04,13,24. Reflection interchanges 01 with
04 and 13 with 24. We thus cover both path types by
```
   mode     center graph     prescribed additional equality
     0        P₃+P₂                         01=1
     1        P₃+P₂                         13=1
     2        P₅                            13=D
```
where 02=03=14=D throughout. Other nondiameter center
pairs need not be assigned marks or nonmarks in advance.

## Coordinates and orientation

Write P_i for the centers. Set P₀=(0,0), P₁=(q,0).
The other three centers lie above the axis by convexity.
The rays 02 and 03 make acute angles α<β above the positive
horizontal: both lengths are D and the distances from P₁
are at most D, so both horizontal coordinates are at least
q/2. The ray 14 makes an acute angle γ above the negative
horizontal since 04≤1<D.

The checker uses the four variables D,a,b,c. Put
```
      a=sin(α/2),   c=sin(γ/2),   dir(s)=(1−2s²,2s sqrt(1−s²)),
      A=dir(a),     T=dir(c).
```
In mode 0 take q=1, b=sin(β/2), B=dir(b).
Otherwise take q=b and B=(h,sqrt(1−h²)), where by the
cosine rule
```
      mode 1:  h=(D²−1+q²)/(2Dq),     mode 2:  h=q/(2D).
```
Use h in [0,1], B_y≥A_y and A_x≥B_x. The centers are
```
      P₂=D A,   P₃=D B,   P₄=P₁+D (−T_x,T_y).
```

Write X_i for the junction between centers i and i+1
modulo five. At X_i the outward normals of the two disks
turn positively from the first to the second by less than
180°, since the positive short arcs follow cyclic center
order. Thus X_i lies on the left of the directed chord:
for U=P_i, V=P_(i+1), d=|V−U| and J counterclockwise
quarter-turn,
```
            X_i=(U+V)/2+sqrt(1−d²/4) J(V−U)/d.
```
Use this formula for i=1,3,4 and its special case
X₀=(q/2,sqrt(1−q²/4)). At 23 the pivot formula of 1427
gives the same intersection without normalizing a short
chord. The midpoint of 23 is at distance l from P₀; X₂
lies on this ray at distance t, where
```
          f=|P₂−P₃|²/4,      l=sqrt(D²−f),
          t=(D²−1)/(l+sqrt(1−f)),     X₂=(P₂+P₃)t/(2l).
```
Here t is the rationalization of l−sqrt(1−f). The other
intersection has radius l+sqrt(1−f)>1.

## Exact rank certificate

As in [1421](../n19-h9-six-full-centers-strict-stars-excluded-1421/theorem.md),
the seven low lengths m=d₀<...<d₆ below d₇=1 satisfy
d_(j+1)≤2d_j. Otherwise distances at most d_j define
equivalence classes, and the d_j pairs are diameters
within their classes, at most nineteen by the planar
diameter theorem, instead of the required twenty. Hence
m≥1/128.

Enclose m between D−1 and 50(D−1)/43 and intersect with
[1/128,.316]. Start D in [1,1.316], all variable half-angle
sines in [0,.708], and variable q in [1/128,1]. Rounding
the decimal upper ends down to the dyadic mesh is safe by
m<.315, D<1.315 and sin(45°)<.708−.0001. Use q,t,d in
[m,1], f in [0,1/4], and unit perpendicular components in
[−1,1]. Empty clips reject. Lower clips against m or m²
use the enclosing lower endpoint.

The code stores P_i at index i and X_i at i+5. All ten
junction pairs and fifteen nonincident junction-center
pairs are low. Test their squares and those of all
nondiameter center pairs against [m²,1]. List the 25
known low intervals and any nondiameter center pair whose
interval is strictly below one. As in 1421, with [a,b]
ranging over listed intervals set
```
 U₀=min(upper endpoint for m², all b),
 U_j=min({1,4U_(j−1)} ∪ {b : a>U_(j−1)})       (1≤j≤6).
```
Then d_j²≤U_j by induction: any listed square above
U_(j−1) has rank at least j, and the factor four follows
from the ratio bound. Thus reject if 4U₆<1 or any listed
lower endpoint exceeds U₆.

The outward arithmetic uses integer endpoints in units
of 2^(−34), signed 128-bit products, integer-corrected
square-root seeds on the nonnegative part and asserted
positive denominators. Bisect all four variables together
using closed children, starting at depth zero and stopping
on rejection or at depth fourteen. Use GCC C++20 with
assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
There are 2,584,968 terminal boxes and none unresolved,
excluding both remaining path types.
