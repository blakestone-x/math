# Vacancy at sixteen spokes and the extra-flank transfer

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, suppose the seven strict hull vertices H are
all diameter-active and each has a spoke to the twelve remaining
sites I. A spoke has the second-largest length, normalized to one.
Write e for the number of unit pairs in H and n for the number
of spokes. Suppose all sites of I are strict vertices of I.

* For (e,n)=(4,16) there are at most **63** incidence labels.
  No two diameter neighbors of a common hull center share a
  spoke contact. At most one inner site is unsupported, and if
  present that site meets an inner diameter.
* For (e,n)=(5,15) the 290 labels of the
  [strict fifteen-spoke reduction](../n19-h7-five-pair-all-strict-fifteen-1310/theorem.md)
  reduce to **178**.

These are necessary patterns, not realizations. The strictness
assumption in the first assertion also follows from the
[sixteen-spoke perimeter proof](../n19-h7-four-pair-sixteen-strict-1296/theorem.md).

## Generating the sixteen-spoke labels

Use the [sixteen-label lift](../n19-h7-five-pair-sixteen-and-fifteen-reduction-1298/theorem.md)
with n=16, no nonvertices and **four** hull unit pairs. Its inner
arguments use eleven or more strict vertices, so D>1 is the global
diameter, R<1 the diameter of I and third-largest length. Call the
seven lengths at most R low. Every length except D occurs at
least twenty times; let μ be the minimum.

For clarity, with t unsupported sites and s smooth contacts there
are 4+t shared boundaries, hence 0<=t<=3 and s>=2. Smooth contacts
are single contacts between two others in the same list and
cannot meet R-edges. The bound s<=4 is still valid with four unit
pairs: deleting five smooth sites would leave seven sites necessarily
forming the step-three R-cycle by the independent-set test in the
lift. They receive eleven spokes, at most two per center; at least
four centers therefore have two cycle contacts and cannot have a
unit pair in H. The other three permit at most three unit pairs.

After smooth deletion there are b=12−s cyclic labels, 8<=b<=10,
with b+4 endpoint contacts in seven lists C. There are 10−b
singletons stored twice. The checker uses the same generation as
the lift: choose singleton locations and shared boundaries, put
t skips among the b−t increments including the wrap, and require
any skips internal to a list R-inactive. Enumerate the R-graph E
by incidence or crossing, eliminating three-covers with at least
two covering vertices each having at most two neighbors outside.
These are forbidden by the nine-site test of the lift. The
diameter and unit graphs G,M of H now give 420 masks or 37
dihedral representatives by the same fan and diagonal tests.
Use each with all patterns. As in the lift apply same-start and
same-end transfers, directional flanks and good-center tests;
none requires a fifth unit pair.

Apply the local tests of the strict fifteen-spoke reduction in
its order: mixed instances, opposed junctions, two-sided forks,
seven-rank chains, shared diagonals and the three-junction
obstruction. They use the stated local incidences and at most
seven low lengths, not the number of hull unit pairs or total
spokes. In particular the three-junction test checks all eight
additional low hull pairs and cannot use an extra marking as
a low pair.

## The extra flank in either sector

The following common incidence test uses six distinct hull
sites P,B,Q,F,U,V and four distinct inner sites X,Y,Z,W:
```
 PQ=BF=UV=D,    BQ=UQ=PX=BX=QY=FY=PZ=UZ=QW=1,
 XY=ZW=R,       B and U on opposite sides of PQ.
```
Require the following pairs low:
```
 BP FQ PU QV PV BU FU
 QX PY QZ YU FZ XU BZ PW BW UW FW.
```
If PF=1, these are the hypotheses of the
[full extra-flank obstruction](../n19-h7-three-pair-extra-flank-1301/theorem.md).
If PF is low they give the
[one-mark obstruction](../n19-h7-three-pair-two-half-flanks-1307/theorem.md);
FX is also low because X already has two contacts. Only these
local results are used, not the three-pair label conclusions.
Every inner site in the test meets an R-edge, so absence from a
list certifies an actual noncontact to its center. The side test
uses cyclic hull order. No assumption on VW is needed.

For sixteen spokes use both versions after the earlier local
tests. For fifteen spokes read the 290 retained labels and use
only the full version. Its 112 exclusions by b=8,9,10,11 are
17,44,39,12. Among the 178 survivors, 54 have t=0, 76 have t=1
and 48 have t=2; all but two of the t=0 labels have a full
instance (the quadruple P,B,Q,F and X,Y with PF=1, without
requiring U,V,Z,W).

## Occupied-center exclusions at sixteen spokes

The checker verifies t<=1 and that all unsupported sites meet
R-edges on the 369 remaining labels. As in the strict fifteen-spoke
reduction, a center S with diameter neighbors A,F is occupied
if they share an inner contact J. At least one such center exists
on 306 labels. For each of those labels the checker verifies
AF<1 for every occupied center and finds two disjoint diameters
whose four cross-pairs are at most one, so D<=sqrt(2) by Ptolemy.

Here are the exact uses of the minimum-pair tests of that
reduction. They need twelve strict sites all supported or meeting
an R-edge, not fifteen spokes. In particular 12μ<=πR, and the
mixed-radius normal test restricts inner minimum pairs to the
twelve polygon sides. At an occupied S write h=AF and
```
 p=D²−1,    Δ=1−R²,
 μ<=w(h)=SJ=p/(sqrt(1+p−h²/4)+sqrt(1−h²/4)).
```
At any hull site i, for each fixed diameter neighbor v, at most
one minimum neighbor Z of i has vZ<=1, by the cone of half-angle
less than thirty degrees. We use two possible gap certificates:

1. A full instance gives Δ>p²/2 and D−R>μ by the same full
   trapezoid bounds.
2. At some occupied center S' with partners A',F' and contact J',
   an R-neighbor Y of J' absent from both partner lists gives
   Δ>Dμ and D−R>μ. These are exactly the two conclusions (1)
   of the [junction witness test](../n19-h7-three-pair-full-support-1249/theorem.md)
   after restoring units. That argument averages the two disk
   inequalities for Y and uses S'Y<=1. It does not use the
   later seventeen-spoke counts.

For 252 labels, choose a diameter partner f(i) at every hull
vertex so that every hull pair ij other than possibly AF has
f(i)j or f(j)i at most one. This charges every minimum edge
meeting H except possibly AF to one of the seven cones, using
one fixed cone per center. The checker requires a gap certificate
and one of A,F with distinct successive endpoint labels (no skip).
If h=μ then μ<p/2 from μ<=w(μ); both certificates give Δ>2μ²
since μ<1/2. Along the specified partner's list the actual next
contact K after J, possibly smooth, is an inner polygon neighbor.
It cannot contact both partners. Thus Δ<=2h·JK, losing one
minimum side. Whether AF is minimum or not, at most nineteen
minimum edges remain.

For 48 further labels use either gap certificate in the
multiple-cone test. Since D−R>μ, a hull minimum edge ij must
have every diameter neighbor of i at distance 1 or D from j
and conversely. A mixed minimum at i requires a contact to
every diameter partner, impossible at a vacant degree-two center.
The function `best` maximizes the number of selected hull
minimum edges plus mixed allowances, requiring the two containments
and counting at most one neighbor per cone. A selected edge using
any cone of i removes the mixed allowance at i. The checked
maximum is at most seven in every case.

For six final occupied labels a single charge map again forces
AF minimum or gives an immediate contradiction. When h=μ the
tight-flank argument of the strict fifteen-spoke reduction excludes
mixed minima at vacant degree-two centers even without either
gap certificate: for partners at separation k the minimum
distance to their unit-disk lens is w(k)>=w(μ)>=μ with equality
only at their common near contact. Then `best` with no containment
requirements still gives at most seven. In both multiple-cone
counts twelve plus seven is too few.

## Replay

```
 b   R-graphs    patterns   incidence    retained
 8         89       1,239         501          12
 9      1,360       1,183       2,014          24
10     12,098         560       2,580          27
```
Of the 63 retained labels, 51 have t=0 and 12 have t=1.
There are 50 with a full instance, ten with a one-mark
instance, and three with neither. All diameter-partner junctions
are vacant.

Run with Python 3.10+ and assertions enabled:
```sh
python3 ../n19-h7-five-pair-all-strict-fifteen-1310/verify.py --residual > rows.txt
python3 verify.py rows.txt
```
The input is pinned by digest. Use `--ledger` for decisions and
`--residual` to print remaining labels before their respective
summaries, sixteen spokes first. The underlying circle and
interval certificates of the linked proofs are inherited.

