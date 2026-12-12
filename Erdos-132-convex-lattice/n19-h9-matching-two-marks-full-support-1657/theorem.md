# Two center marks force full support and exactly twenty unit pairs

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices.
Normalize the second-largest length to one. Suppose exactly six
hull vertices have unit contacts to nonvertices (these hull
vertices are the centers), their induced diameter graph consists
of exactly three disjoint edges, and exactly two center pairs
have unit length.

Then all ten nonvertices have unit contacts and the unit length
occurs on exactly twenty unordered pairs. Moreover, for diameter
D and minimum m we have
```
                     D²−1 ≤ m²+sqrt(3)m.
```

## A surplus of one

Let e count marks (unit hull pairs), j nonvertices with two unit
contacts, and t nonvertices with none. By
[1632](../n19-h9-matching-augmented-junctions-1632/theorem.md),
```
             t ≤ e+j−10 ≤ 1.
```
We exclude e+j=11 **regardless of t**. This suffices since
e+j=10 gives t=0 and e+10−t+j=20 unit pairs. The weak gap
then follows from
[1590](../n19-h9-matching-full-support-weak-gap-1590/theorem.md).
We do not use it during the exclusion.

Use the census and disk geometry in
[1644](../n19-h9-matching-outside-fan-1644/theorem.md).
The intersection K of the unit disks centered at the six
centers has positive short arcs in center order and exactly
two contacts per junction. A vacancy below means a junction
not occupied by a nonvertex. All lengths below one (lows)
are at least 1/128 and successive ratios through one are at
most two; 0<p=D²−1≤1/3.

`masks.py` repeats 1644 through the final slot and inactive
tests, then takes the 35 labels with e+j=11 among its 1,399
two-center-mark labels. Use clockwise hull indices 0,…,8.
For I–III write
```
   hull            8 0 1 2 3 4 5 6 7
   names           A E F B M C X Q R
```
The noncenters are E,F,X. In I–III there are two center
marks chosen from BR,MQ,MA,CR (27,36,38,47). The diameters
include AC,BQ,MR (48,26,37). Here are the additional data
after reflecting the hull indices i↦1−i modulo nine and
the picture where necessary, a symmetry preserving these
sets and interchanging the slot pairs BM,MC and RA,QR.
```
   case  labels  extra diameters   other marks
   I       14      none            04 05 15 16 25 58
   II      12      none            04 05 15 16 25
   III      8      05              04 06 15 16 25 58
```
In II we reflect 58 to 25 if needed; in III we reflect the
alternative extra diameter 15 to 05, taking the other marks
04 05 14 16 25 58 to the stated set. The vacancy words index
the centers 234678 starting at zero. They contain 2,5 and in
I and III one more index from 0,1,3,4. Thus BM,MC,QR,RA all
have junctions occupied by nonvertices in II, while in I and
III at least one of the two neighboring pairs (BM,MC), (QR,RA)
does. The one remaining label IV is specified below.

## Three transfers

These are transfers of interval tests, **not** applications
of one-center-mark theorem statements. The tests use the
available junctions, exact contact lists and seven low ranks.
All distances from an occupied nonvertex junction to previous
sites except its defining contacts are low: it is not a diameter
endpoint, nonvertices have no mutual unit pair, and it has only
the specified contacts. No placement of other nonvertices or
assumption of their support is used.

* **I.** Use [1647](../n19-h9-matching-one-mark-fourteen-spokes-1647/theorem.md)
  verbatim, reflecting as there to take QR,RA occupied.
  The four unit rays XA,XE,XF,XB and the contacts EC,FQ
  are unchanged. None of BR,MQ,MA,CR occurs in the thirteen
  initial low tests. The R extension allows either or both
  RB,RC to meet one, replacing those tests by duplicate lows,
  and the M extension does the same for MA,MQ. The turn
  calculation uses the actual RB and the low BM as before.
  Therefore the same two ordering modes cover I.
* **II.** Use the six-active chart of
  [1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md), **removing**
  its weak-gap clipping. The rays XE,XF,XB, contacts EC,FQ,
  low XA and occupied BM,MC,QR are unchanged. None of the
  four potential center marks occurs in the nine initial
  lows. All are independently optional in the extensions;
  MQ in the turn calculation is actual, and QR stays low.
  `six.cpp` differs from its predecessor only by setting the
  lower clipping bound `tiny=T` (1/16384 for squared lows).
* **IV.** The noncenters are 025; the diameters are
  15 16 26 37 48, marks 04 05 14 25 27 36 58, vacancy word
  02 on center order 134678. Interchange letters F,B in
  the hull list as in the eight-active chart of 1654.
  This chart can be used verbatim: both BC and MQ are
  marked, BC is optional among the thirteen low tests
  and M is not measured. The contacts at E,F,X and occupied
  junctions QR,RA are unchanged; no weak-gap clipping was
  used in this chart.

## III: a single outside diameter

Use the three-parameter coordinates of
[1649](../n19-h9-matching-one-mark-four-actual-reduction-1649/theorem.md),
now with XA=XB=XF=EC=EQ=FQ=1 and XE=AC=BQ=D.
Thus E is the CQ junction, X the AB junction. Take
```
 X=(0,0), E=(D,0), s=XC, t=XQ, u=p/s, v=p/t,
 U=(i,−sqrt(1−i²)), V=(l,sqrt(1−l²)),
 i=(s+u)/(2D), l=(t+v)/(2D), C=sU, Q=tV.
```
This uses the clockwise triples X,E,C and X,Q,E. With rot
positive quarter-turn, projections onto U or V now give
```
 a=(s−u)/2, b=(t−v)/2, f=t/2,
 ha=sqrt(1−a²), hb=sqrt(1−b²), hf=sqrt(1−f²),
 A=aU+ha rot(U), B=bV−hb rot(V), F=fV−hf rot(V),
```
since X,C,A is counterclockwise and X,Q,B and X,Q,F
are clockwise. Test the twelve lows AE,BE,AF,BF,AB,CQ,
EF,XC,XQ,AQ,BC,FC. By the same projections
```
 AE²=u²+(ha+D U_y)²,  BE²=v²+(hb−D V_y)²,
 EF²=(v/2)²+(hf−D V_y)², BF²=(v/2)²+(hb−hf)².
```
Also require det(F−E,B−E)<0 by strict clockwise order.

Follow the two extension sides of mode 0 of 1649. For
side 0 use occupied QR,RA. For side 1 use occupied BM,MC
by reflecting all coordinates across XE and exchanging
A,B and C,Q and M,R after the initial tests. This maintains
clockwise center order and the CQ junction E. With
`turn` the rotation by 2 asin(chord/2), take
```
 J=Q+turn(E−Q,−h),  R=J+turn(Q−J,−r),
 Z=(R+A)/2−sqrt(1−RA²/4) rot((A−R)/RA).
```
Here h=EJ follows the Q arc clockwise to J, the QR junction;
r=QR turns the support directions clockwise at J, and Z is
the right intersection for RA. Measure lows to all previous
sites except contacts JQ,RJ,ZR,ZA. RB,RC are optional as in
1649, using a duplicate r² for any interval meeting one;
in side 1 these pairs are the original MA,MQ. No other
center-mark choices enter the test.

`outside.cpp` uses x=p/min(s,t), y=min(s,t)/max(s,t),
z=max(s,t) as in 1649, including both assignments.
It retains the ranges, outward interval arithmetic, rank
test and subdivision depths of 1649: x in [0,9/4], y,z,h,r
in [1/128,1], primary depth 15, extending by h at d≥6 and
r at d≥8 each through binary depth d+1. The altered
projections are all projections of unit vectors, so the
[−1,1] clipping is valid.

## Replay

With assertions enabled, in addition to the unchanged
1647 and 1654 eight-active certificates:
```sh
g++ -std=c++20 -O3 six.cpp -o six
g++ -std=c++20 -O3 outside.cpp -o outside
python3 -B masks.py > actual.txt
./six >> actual.txt
./outside >> actual.txt
diff -u replay.txt actual.txt
```
All 9,287,941 primary leaves in II and 181,036 + 204,423
in III close. This excludes exactly the surplus case. The
other 1,364 labels remain necessary candidates, not asserted
to be realizable.
