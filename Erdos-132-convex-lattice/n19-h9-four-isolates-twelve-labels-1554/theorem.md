# Four isolates: twelve labels by delayed angle tests

**Theorem.** Under the hypotheses and nine-vertex numbering of
[1552](../n19-h9-four-isolates-two-forced-marks-1552/theorem.md),
the two omitted marks must be
```
             03 and 17,   03 and 26,   06 and 28,   06 and 37.
```
Here the six marks are chosen from 03,06,15,17,26,28,37,48.
Thus 45 labels reduce to twelve, four choices with each of the
three center runs. No realizability or exclusion of those twelve
is asserted.

Use the full diameters 04,05,16,27,38 and original occupied
junctions in [1550](../n19-h9-four-isolates-exactly-six-marks-1550/theorem.md).
As there, the second length is one, m the minimum, D the diameter,
p=D²−1, and
```
       1/128≤m≤1/2,   p≤1/3,   m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
```
The two charts below first use four variables on seven selected
hull vertices. Surviving boxes are tested with an additional
vertex using a fifth angular variable. All selections merely
forget distances. A measured occupied junction always has its
original two unit contacts, with all distances to other measured
hull vertices and junctions low (below one).

## Mode 0: 21 labels

As in 1552 try omitting full vertex 4 or 5, then every labeling
in cyclic order of the eight, reflecting the plane as needed.
Require exactly
```
       diameters     04 15 26 37
       marks         03 05 14 16 25
```
on the eight. Take the lexicographically least available sorted
word of the three retained junction pairs. Their side masks,
with bit i for i to i+1 modulo eight, are
```
             11 22 26 52 56 112 131 161 176.
```

Use the first two links and the turn at 0 in mode 1 of 1552,
without its construction of vertex 7. To recall the formulas,
a complete link i has the swapped radii D,1 and 1,D to
P_i,P_{i+1} at P_{i+4},P_{i+5} respectively. By reflection its
bases have opposite directions and lengths x,y with xy=p.
For each link i=0,1 set
```
 z_i=(x−y)/2,   f=sqrt(p+z_i²),   x=f+z_i,   y=f−z_i,
 c_i=sqrt(1−z_i²)/D,   s_i=f/D.
```
Take P₁=(0,0), P₅=(0,D), e₀=(c₀,−s₀), e₁=(c₁,s₁). The two
links step by x e_i on the first chain and −y e_i on the second.
Write R for the positive quarter-turn and
```
  L(a,E)=(1−2a²)E+2a sqrt(1−a²) RE.
```
For a unit vector E this is rotation by 2 asin(a).
The direction from 0 to 4 is E=(2c₀s₀,1−2s₀²) so the mark 03
gives P₃=P₀+L(−t,E), clockwise by hull order. The four primary
variables are sqrt(p) in [1/128,.578], z₀,z₁ in [−1/2,1/2]
and t in [0,1/2]. These bounds follow from the low bases,
p≤1/3, and the angle bound below.

First test just vertices 0 through 6 and those junctions not
involving 7. In the additional test take
```
        P₇=P₃+D L(−a,P₀−P₃),        0≤a≤1/2.
```
Indeed 30 is unit, 37 a diameter, and turning from 30 to 37
is clockwise. Here and in the other turns between radii one and
D the angle is at most 60° since the two endpoints are at most
one apart. The only junctions deferred are on 67 or 70, never
both in one retained mask. Include all new low squares, including
those from any such deferred junction to the six nonincident
vertices and the two earlier junctions.

## Mode 1: 12 further labels

Return to full numbering and take omissions
```
              17,28     17,37     26,28     26,37.
```
Select the vertices in order 0,1,3,4,5,6,8, renumbering them
0 through 6. On these the diameters are 03,04,15,26, the marks
02,05,14,36, and the retained occupied junctions 23,45.
Use the two independent trapezoids from the construction of
[1543](../n19-h9-four-isolates-consecutive-centers-1543/theorem.md).
In detail, take
```
 P₀=(0,0),     P₂=(1,0),    P₁=(t,−u),    s=23,     z=06,
 p=sz,         F=((z−s)/2,sqrt(1−(z−s)²/4)),
 P₃=P₂+sF,     P₆=zF.
```
The last line follows since 0 and 6 have swapped radii to 2 and
3 and lie on the same side of that baseline. On 01 let x=01,
E=P₁/x and y=p/x. The same reflection yields
```
  M=P₁/2+sqrt(1−(x−y)²/4) RE,
  P₄=M+(y/2)E,     P₅=M−(y/2)E.
```
Use s,z in [1/128,1], t,u in [0,1] by the two unit disks
about 0,2. The ordinate of each point 3 through 6 is in [0,1]
by hull order and distance at most one to 0 or 2.

Exactly one of **full** 17 and 26 is marked. If 17 is marked
restore full vertex 7 with r=1; if 26 is marked restore full
vertex 2 with r=5 (selected slot for full 6). In either case
the additional point is
```
      P_r + L(a,(P_{6−r}−P_r)/D),       0≤a≤1/2.
```
Indeed the full triples 1,6,7 and 6,1,2 both have positive
orientation; the indicated base is a diameter. Neither restored
point has any diameter to the selected seven. Its possible
additional mark is to selected slot 2 for r=1 or 6 for r=5.
Require this square to be at most one, but it need enter the
low list only when the interval excludes one. All its other
squares apart from the prescribed mark, including both distances
to measured junctions, are low.

## Replay

For each occupied junction use the left unit intersection on
its directed side as in 1552: the midpoint plus the left unit
normal times sqrt(1−(side length)²/4). Test low squares on
the primary selection and with the junctions, and then with
the additional point. Require marks and clip low squares to
[m²,1] using the available minimum lower bound (possibly just
1/128). From the least of 1/4 and listed upper endpoints,
six times take the least of one, four times the current bound
and every listed upper endpoint whose interval starts above
that bound. This bounds successive squared ranks by the factor-two
length ratios through one. Require the final bound to reach
1/4 and all listed lower endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip low baselines to [1/128,1] or the applicable squared
range and unit components to [−1,1]. The shorter paired base
may be evaluated by p divided by the longer. Rounding .578
down still covers 1/sqrt(3). Bisect all four primary parameters
simultaneously through depth 14 with closed children. From
primary depth q≥9, a candidate surviving the primary tests must
also survive some angular interval after up to q+1 bisections
of the additional parameter a. A surviving child only sends
the primary box onward: every new primary box restarts the
angular test from the full range. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 11,266,877 primary leaves close.
