# Five marks on a matched octagon: only two four-junction layouts

**Local theorem.** Consider eight sites inducing exactly four
disjoint diameter pairs of length D>1, exactly five marks
(pairs at length one), and all remaining distances low (below
one). Suppose at least ten further sites are mutually at low
distances and each at distance at most one from each of the
eight. Assume all low distances used here belong to a palette
```
   0 < m = λ₁ < ⋯ < λ₇ < λ₈ = 1,      λ_{i+1} ≤ 2λ_i,
   m ≥ √(3/4+p) − √(3/4),               p = D²−1.
```
A double is one of the further sites at unit distance from two
of the eight. There are at most four doubles. With four, their
support pairs in cyclic octagon order are necessarily, up to
rotation and reflection,
```
                    01 07 23 56   or   01 23 45 67.
```
The checker gives fifteen necessary joint orbits with the marks;
no realization is asserted. The ten further sites need not
be nonvertices, nor all supported, and not every octagon
vertex needs a unit contact with one of them.

**Application.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices, if the **entire diameter graph** consists of four
independent edges on its endpoints, there cannot be exactly five
centers (hull vertices with a second-length contact to a
nonvertex). This does not treat extra diameter edges or
different center counts.

Normalize the second length to one. By
[1783](../n19-h9-five-centers-pure-matching-three-doubles-1783/theorem.md)
there are seven hull marks, all ten nonvertices are supported
and three are doubles. Hence
[1773](../n19-h9-seven-marks-full-support-forces-weak-gap-1773/theorem.md)
gives the displayed weak gap; the palette ratios are those of
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
By [1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md)
the octagon has exactly five internal marks: at least six are
impossible with three doubles, and the ninth hull vertex T
can supply at most two. Thus T is a fourth double, at low
distance to every nonvertex. This gives eleven further sites
in the local theorem. By
[1787](../n19-h9-five-consecutive-matching-centers-excluded-1787/theorem.md)
the three nonvertex doubles have support pairs 01 12 23
or 01 12 45. Neither triple is contained in either four-pair
layout above in any orientation. In particular the first would
need three consecutive edges, and in the second an edge is
opposite one of two adjacent edges. Neither is possible.

## Local inputs and enumeration

It suffices to examine any four doubles. Use the elementary
disk and line-angle arguments in 1794, section "Internal
marks and junctions", which do not use a lower bound on the
mark count. Briefly the eight endpoints are strict, opposite
pairs are diameter partners, only step-three edges can be
marks by the strict diagonal sum, and
```
               0 < p ≤ 3−2√2 < .172.
```
Indeed each angle between diameter lines is at least
2 acos(1/D), by orienting the diameters to an acute or right
angle and bounding their vector sum by two cross-pair lengths.
The unit disk intersection has interior (the midpoint of
two distinct further sites is strict). All disks have positive
short arcs in endpoint order: each has a diameter partner
outside it and in all the others. Only consecutive supports
meet at a transition, two at a time. Each double therefore
gives an actual junction of two successive arcs and its
distances to the other six endpoints are low. At clockwise
neighbors U,V its position, right of UV, is
```
           j(U,V)=(U+V)/2−l(r) J(V−U)/r,
           r=UV,        l(r)=√(1−r²/4),
```
with J positive quarter-turn. No two doubles use the same
pair. All measured junctions are genuine sites.

Number clockwise after reflection if necessary and write
```
                B  P  K  Y  F  Q  R  A
                0  1  2  3  4  5  6  7
```
up to a cyclic shift. Thus BF=PQ=KR=YA=D. The eight
possible marks are BQ, PF, BY, AF, PR, KQ, AK, YR.
Choose five of the eight and four of the eight consecutive
pairs independently. For each of these 3,920 labeled choices
try all sixteen readings. An occupied pair means one of
the four **selected** junctions. An unselected one is
never used as a site without a witness, nor is absence
of other contacts needed.

All tests require BP occupied and BQ=1. The first two
tests below require PF low; all others require PF=1.
There is no requirement that a measured pair is a side of
the full convex hull. Measured endpoints are in the stated
strict order. The only distances from a selected double
to an endpoint that are not low are its two supports;
the double has low distances to all other further sites.
Consequently the local rotations on adjacent arcs and
their signs are unaffected by intermediate unmeasured
sites or by which doubles are extreme.

## Reused certificates

Here we use only the cited local interval exclusions, **not**
their old occupancy censuses. All their seven-rank, factor-two,
weak-gap and diameter clips used below hold: in particular
m≥1/128 and .172 is below .21, .28 and .335. No 1/6 clip
is imported. For a continuation the second support lies
outside the measured endpoint letters; the site thus supplies
a contact unshared within the word.

* **front, flip**: [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md),
  widened .21 tests. Require FQ occupied and PF low.
  Front adds AB occupied and A as a letter (AF optional);
  flip adds PK occupied and K as a letter (KQ optional).
  These are exactly the allowed internal high pairs on the
  respective words.
* **leg**: 1431's widened leg, AB and YF occupied, FQ not
  selected, BY low. The word ABPFQY has AY=D and optional
  AF besides the full pair. Y is the preceding endpoint at
  F. The code there uses the designated YF site, not a
  site at FQ.
* **opp**: [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md),
  match-opposed, using four induced diameter edges. AB and
  FQ occupied in addition to BP, AF optional. The additional
  continuation is RA, PK, YF or QR. This is not the
  match-gap chart.
* **joint**: [1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md)
  with S=A and C=K. AB, PK occupied, continuation RA or KY.
  AK low and at most one of AF,KQ marked. Thus on BPFQAK
  only the two full-pair diameters and the prescribed marks
  occur as high pairs.
* **BY, AF**: AB occupied. On ABPYFQ there are three
  diameters including AY. Besides the full pair the only
  possible marks are BY and AF. When BY alone is added,
  apply [1525](../n19-h9-eight-centers-fourteen-spokes-shared-pivot-subcases-1525/theorem.md)
  mode 0 with its K=Y (YQ low). For AF alone use
  [1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md)
  lift mode AF with its K=Y. Neither uses an automatic contact.
* **unit**: FQ, KY occupied and BY=1. Apply
  [1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md)
  mode 1 with its E=Y. The KY contact itself supplies the
  required site, low to B,P,F,Q and to the BP,FQ sites;
  there is no need to infer a contact from a center count.
  YP,YF,YQ are all low. At least seven of the ten further
  sites remain after omitting the three, low to those three
  and low or unit to the five measured endpoints.
* **m2**: PR,KQ,AF marked, RA occupied. Apply
  [1534](../n19-h9-eight-centers-fourteen-spokes-double-full-chain-1534/theorem.md)
  mode 2 on BPKFQRA (its last Y is our A). The five marks
  are exhausted, in particular AK is low. The two anchors
  at BP and RA leave at least eight further sites for the
  completion test. Only distances to those two must be low;
  the six endpoint distances may also be unit.

## New lift and chain

For both write a=BP, b=FQ, L=l(a−b). As in 1512 the
full pair gives p=ab, by reflecting the interchanged
distances to B,P on the same side of their line. Put
```
     B=0,  P=(a,0),  F=((a+b)/2,−L),  Q=((a−b)/2,−L),
     X=j(B,P)=(a/2,−l(a)),          u=(2a−b)/(4(L+l(a))),
     T(V,z)=(1−z²/2)V+z l(z) JV.
```
Here T rotates by signed half-angle sine z/2.
Then X−F=b(−1/2,u) and FX<b since |u|≤1/(2√3).

**lift**: require FQ occupied, BY marked and AF low.
Use 1512's mode 3 frame with the **larger** p clip .172
and a new completion test. Put
```
     Z=j(F,Q)=(a/2,−L+l(b)),    E=Y=T(F,h)/D,  0≤h≤1.
```
BY=1, and at B the ray to Y precedes that to F clockwise.
Since EF²=(D−1)²+D h²<1 the displayed range suffices.
The ten initial lows are BP,FQ,FX,PZ,XZ,EP,EF,EQ,EX,EZ.
Use PZ<a by the reflected FX calculation. Now
```
                  A=E+D T(B−E,z),    −1≤z≤1,
```
since EA=D, EB=1, AB<1. Add all six lows from A to
B,P,F,Q,X,Z. In particular AF is not a mark. In the
source Z is named Y and A is U.

**chain**: require PR,KQ,BY marked and YF occupied.
Use the six-endpoint primary frame of
[1566](../n19-h9-eight-centers-thirteen-spokes-excluded-1566/theorem.md)
but a different seventh endpoint extension. Set g=PK,
h=QR=p/g by the second full pair PKQR. Then
```
     v=((g+h)(Q−P)/2+l(g−h) J(Q−P))/(1+p),
     K=P+g v,     R=Q−h v.
```
Indeed v is the unit PK direction, its dot product with
Q−P is (g+h)/2 and K is left of PQ. Use the same eleven
initial lows BP,FQ,PK,QR,BK,FR,BR,KF,FX,RX,KX as 1566.
For clarity the nontrivial squares are
```
     BK²=a²+g²+2ag vₓ,        FR²=b²+h²+2bh vₓ,
     BR²=1−p−2ah vₓ,         KF²=1−p−2bg vₓ,
     RX²=FX²+h²+bh(vₓ+2u vᵧ),
     KX²=1+g²+g(a vₓ+2l(a)vᵧ).
```
Extend with Y=T(F,z)/D, −3/2≤z≤3/2 (the lift argument
gives 0≤z≤1). Add its six lows to P,K,F,Q,R,X, then
Z=j(Y,F) and the six lows from Z to B,P,K,Q,R,X.
In particular YR is low, **not** the marked pair of
the old chain0 extension. The source calls Y,Z by T,U.

### Completion and arithmetic

Use X,Z as anchors. As in 1512, greedily select disjoint
closed intervals of squared lows by least upper endpoint,
requiring each next lower endpoint strictly greater than
the previous selected upper endpoint. Eight contradict
the palette. Fewer than seven, or a first interval not
bounded away from zero, give no completion rejection.
For seven, the first contains m² and all seven together
cover the low palette.

Both new tests need eight more distinct sites with low
distances to X,Z and low **or unit** distances to six
endpoints (B,P,F,Q,E,A in lift, B,P,K,F,Q,R in chain).
This includes allowing unit to the added hull letter A
in lift. For d=XZ, try every pair r,t of selected squared
radius intervals and both signs in
```
        f=(r−t+d²)/(2d),    V=(Z−X)/d,
        X + f V ± √(r−f²) JV.
```
In lift V is vertical upward. With insufficient positive
lower bound on d the test declines. Discard negative
radicands only if strictly negative throughout; otherwise
include zero when necessary. Require each of the six
squared distances to meet a selected interval or one.
If every surviving box has squared diagonal strictly
below the first interval, each holds at most one site,
so fewer than eight boxes reject. Overlap is harmless.

Use closed outward 2⁻³⁴ intervals, widened integer products
and integer-corrected root bounds. Chord lengths in
denominators may be clipped to [1/128,1], point coordinates
to [−2,2] since D<2. Apply low and weak lower bounds,
strict order and rank-gap propagation as in 1512. Disjoint
intervals and proved inequalities give strict edges;
a walk of seven edges contradicts seven low ranks. If
the higher square exceeds 4^k times the lower, the rank
gain must be at least k+1, also allowing for the final
step to one. In chain, extension children restart from the primary
comparisons. In lift, children retain strict comparisons
certified on their parent interval. These remain valid on
its subsets because all sixteen slots have fixed meanings,
including all six distances from A. Passing an extension depth only permits
primary subdivision, never rejection.

Bisect all three primary parameters in closed halves:
a,b in [1/128,1], plus h in [0,1] in lift or g in
[1/128,1] in chain. At primary depth i≥7 in lift try z
through depth i+3; at i≥8 in chain try z through i+2.
Apply completion at terminal extension intervals. Primary
depth caps are 20 and 16 respectively. The counts in
replay.txt give open, bounds, strict order, rank-gap
and failed-extension leaves, with no open leaves.

## Replay

Use Python 3 and GCC C++20 with assertions enabled:
```sh
g++ -O3 -std=c++20 lift.cpp -o lift
g++ -O3 -std=c++20 chain.cpp -o chain
(python3 -B masks.py && ./lift && ./chain) | diff -u replay.txt -
```
The incidence script chooses the first certificate in
lexicographic order of (test, octagon reading). Use
`--ledger` for the full list, each line giving the four
pairs, five marks, test and oriented BPKYFQRA where
applicable. Of 3,920 labels it rejects 3,704. For the
216 not rejected, canonicalize both fields simultaneously
under the sixteen symmetries. The two layout counts are
176 and 40, with eleven and four joint orbits respectively.
No five selected junctions have all four-subsets in the
two layouts, checked on all 56 choices. The last two
lines of the incidence replay also check all 280 labels
for each of the two application triples, adjoining every
possible fourth transition. Previous interval certificates
are cited locally and not rerun by these commands.
