# Eight hull vertices, six active: the two marked trapezoids are impossible

**Theorem.** In the exact nine-distance, nineteen-point
counterexample setting of the
[six-mark exclusion](../n19-h8-six-active-six-mark-matching-excluded-1349/theorem.md),
the only remaining hull masks are type 1 of the
[matching reduction](../n19-h8-six-active-low-contact-matching-1348/theorem.md).
With the cyclic labels there, the complete data are
```
 diameters:       15 26 37
 second distance: 03 04 05 14 47 plus any three of 16 25 27 36.
```
These four labels are equivalent by reversal and swapping the
inactive vertices. Necessarily e=3, u=v=2, f=14, and the second
distance occurs exactly twenty times: e+u+f+1. The type 1
configuration itself is not excluded here.

It suffices by 1349 to eliminate types 2,3,4. Normalize the
second distance to 1, diameter D, and call the other seven
ranks low. Use the 1348 names
```
 label   0 1 2 3 4 5 6 7
 site    U H P B V C Q F,
```
now choosing B,P,H,U,F,Q,C,V **counterclockwise**.
U,V are the inactive hull sites, the six others active.
In all three types
```
 BF=PQ=HC=D,     PF=BQ=HQ=PC=BU=UV=1.
```
Of HV,FV type 2 has only HV unit, type 3 only FV and
type 4 both. Every unspecified hull pair is low.

## Forced nonhull junctions

As in 1348 each of the eleven sites off these strict hull
vertices contacts at most two active centers at 1, and
any two such centers are on the same side of UV. Since
UV is the only unit pair among all inactive sites, at
least 20−1−4=15 contacts go from active to inactive sites.
Subtracting the contacts at U,V leaves at least thirteen
in types 2,3 and twelve in type 4. Thus select **two**
nonhull doubles for types 2,3, or **one** in type 4.

The possible center pairs on the same side of UV are
BP, PH, BH and FQ, QC, FC. But BH has Q as a common
unit contact, and FC has P. A second intersection would
be farther than 1 from that active site: at center
separation k<1 the two unit intersections are separated
by sqrt(4−k²). This rules out BH,FC. The same separation
also means no two nonhull contacts can use the same pair.
Hence we select distinct indices among BP,FQ,PH,QC.
Each selected double is at low distances to **all** other
hull sites, and two selected doubles are at low distance
from one another.

## Common coordinates

Put P=0, Q=(D,0), B above and H below PQ, and let J
be positive quarter-turn. The two marked trapezoids
give, by the
[reflection identity](../n19-h8-six-active-three-marks-excluded-1336/theorem.md),
```
  a=PB, b=PH, c=FQ, z=CQ,    p=D²−1=ac=bz.
```
With L(s)=sqrt(1−s²/4), abbreviate
```
  E(s,t,σ)=((s+t)/(2D), σ L(s−t)/D),
  q(s,t)=(2s−t)/(4(L(s)+L(s−t))),
  K(s,t,σ)=E(s,t,σ)/2−σ q(s,t) J E(s,t,σ),
  M(s,t)=1/4+q(s,t)².
```
These are the outputs E,K,M of the common-contact
construction in [1345](../n19-h8-six-active-fifteen-contacts-excluded-1345/theorem.md).
Use
```
  e=E(a,c,+1),   h=E(b,z,−1),
  B=ae,    F=Q−ce,    H=bh,    C=Q−zh.
```
This use of vector e is local, unrelated to the hull
count. The directions follow from the unit legs and
orientation. Besides a,b,c,z and BH,FC test BC,FH by
their normalized deficits n[AB]=(1−AB²)/p:
```
 n[BC]=1−2(z/c) e·h,    n[FH]=1−2(c/z) e·h.
```
For instance expand |Q−ae−zh|² using BQ=PC=1.

The possible double locations and one special low squared
distance for each are
```
  BP   Q−c K(a,c,+1)     to Q: c² M(a,c)
  FQ     a K(c,a,+1)     to P: a² M(c,a)
  PH   Q−z K(b,z,−1)     to Q: z² M(b,z)
  QC     b K(z,b,−1)     to P: b² M(z,b).
```
Indeed each special distance is low and thus selects the
near intersection in 1345. The other three low distances
from a selected double to active centers are tested directly.

## Inactive hull sites

Write W(A,B)=(A+B)/2+(L(k)/k) J(B−A), k=|B−A|, for
the left unit intersection of a directed chord of length k.

In type 4 put V=W(H,F), U=W(V,B). These sides follow
from the counterclockwise order. Both are within 1 of P,Q,
so their horizontal components are in [0,1]; V is above
and U below PQ. This gives the nine further low hull pairs
```
  BV PV QV CV    PU HU FU QU CU.
```
Include also the two low distances from the chosen nonhull
double to U,V.

For types 2,3 jointly, use a signed chord parameter τ with
R=(F−B)/D:
```
 U=B+(1−τ²/2)R+τ L(τ) JR,    FU²=(D−1)²+Dτ².
```
As FU<1 the full range is covered by [−1,1]. Test the
low distances FU,HU,PU,QU,CU and from U to both selected
doubles. In type 2 V=W(H,U), and in type 3 V=W(U,F),
by the counterclockwise hull edges. Test BV,PV,QV,CV,
the unmarked one of HV,FV, and from V to the two doubles.

## Counting the remaining contacts

For fixed choices and parameters there must still be at
least 13−4=9 contacts to other nonhull sites in types 2,3
and at least 12−2=10 in type 4. Apply the angular capacity
proof of 1349 at each of the six active centers. To recall
the exact test, for a further contact site X at a center A
with diameter partner O, use the signed chord formula above
with X,A,O replacing U,B,F. Always include OX among the low
ranks: OX cannot be unit by opposite sides of UV. Require
distances to the other six hull sites besides A,O in
[1/128,1] and include each only when its interval certifies
strictly below 1. Additionally include **every** distance
from X to a previously selected double among the low ranks,
since UV is the sole inactive unit pair and those selected
sites have already been removed from the required count.

At fixed parameters each surviving closed interval of width
1/256 after nine bisections of [−1,1] permits at most one
contact: the angle derivative is at most 2/sqrt(3) and the
minimum distance at least 1/128. Overlap at common boundaries
can only increase the count. Stop the count early only to
retain a box once enough slots have been found.

## Exact replay

Run `g++ -std=c++20 -O3 ranks.cpp -o ranks && ./ranks`
with assertions enabled. As in 1349 use intervals with
integer endpoints in units 2^(−34), outward rounding,
128-bit products and exactly corrected square roots. All
low lengths lie in [1/128,1] by the
[global ratio bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md).
Compare squared lengths and additionally compare n[BC],
n[FH] in reverse order. A strict comparison raises the
rank by at least one, a squared ratio strictly above 4^j
by at least j+1. A zero-based rank seven is impossible.

The box parameters are a,b,c, all starting in [0,1] and
clipped to the low range; use the same range for z=ac/b.
The unused fourth slot is fixed for subdivision purposes.
Bisect all three including common faces. In chart 4 use
the angular test after fourteen levels with at most 23
outer levels. In chart 23 for types 2 and 3, begin the
U test after eleven levels with at most twenty outer
levels; bisect the U parameter twelve times before
applying the two V alternatives. Begin the remaining
contact capacity test after fifteen outer levels. Failure
for **every** admissible double selection and applicable
inactive-site choice is required for rejection.

The terminal counts are 437,648 outer boxes in chart 4
and 635,076 in chart 23, both with zero unresolved.
