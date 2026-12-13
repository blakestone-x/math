# Six centers on a strict nonagon: only two disjoint diameter edges

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose exactly six hull vertices have a second-length contact
to a nonvertex. Their **induced** diameter graph consists of
two disjoint edges and two isolated vertices. In cyclic numbering
the remaining necessary types up to rotation and reflection are
```
                     02 13       02 14       03 14 .
```
This does not assert that any is realizable; the full diameter
graph, including the other hull vertices, need not have this form.

Indeed [1791](../n19-h9-six-centers-exactly-two-isolates-1791/theorem.md)
leaves these types and three four-vertex paths with two isolates;
[1795](../n19-h9-six-centers-separated-isolates-path-excluded-1795/theorem.md)
excludes 02,03,25. Here we exclude both remaining paths
```
               I    01,02,15       II    02,03,13 .
```

## Ledger and common coordinates

Use [1814](../n19-h9-six-centers-p4-octagon-reduction-1814/theorem.md)
including its induced octagon, in **new clockwise numbering**.
Write D for diameter, one for second length, p=D²−1<.21,
and low for below one. The pairs 04,15,26,37 are diameters.
The lengths (03,47) are (D,1) in I and (1,D) in II.
There are four further unit marks, and every other octagon
pair is low. The occupied pairs 45,56,67 have distinct
nonvertex doubles, low to each other and low to all hull
vertices except their two unit supports. We use here the
support count of [1808](../n19-h9-six-centers-p4-two-unsupported-excluded-1808/theorem.md)
and its predecessors: all nonvertex pairs are low.
The minimum is at least 1/128 and by full support and seven hull marks
at least p/(√(.75+p)+√.75), as in 1814.

Group the nine remaining internal lists of 1814 **in each type**
by the four further marks:
```
 middle      05 16 25 27      05 16 25 36      14 16 25 27      14 16 25 36
 side        05 14 25 27      05 14 25 36      05 16 27 36      14 16 27 36
 double_side 05 14 27 36
```
The reflection i↦3−i modulo eight preserves 03,47, interchanges
05 with 36, 14 with 27 and 16 with 25, and swaps the two end
occupations. Reflect the geometry as well to keep clockwise order.
Thus in side it suffices to treat the first two lists.

Write l(s)=√(1−s²/4), J for counterclockwise quarter-turn,
and U(v,s)=(1−s²/2)v+s l(s)Jv. For unit v this gives rotation
through signed chord s on the short arc. A double on successive
centers A,C has position
```
       (A+C)/2−l(AC) J(C−A)/AC .
```
Indeed, viewed as contacts of the intersection of the closed
unit disks, the normals there occur in clockwise order with
turn less than π; it is the right intersection. Consecutive
doubles sharing a center follow clockwise on that center's
short arc, as in 1814.

In each chart choose clockwise B,P,F,Q with BF=PQ=D,
PF=BQ=1, X the double on BP, and use the full trapezoid
of 1814:
```
     a=BP, b=FQ, p=ab, L=l(a−b), u=(2a−b)/(4(L+l(a))),
     B=0, P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
     X=(a/2,−l(a)), FX²=QX²=b²(1/4+u²)<b² .
```
Here |u|≤1/(2√3). All low slots in the tests are squared.

## Middle

Take B,P,F,Q=5,6,1,2: the marked legs are 25 and 16.
Let W be the double on 67, Z on 45, w=XW, h=XZ.
Reflect if necessary so h≤w. With primary variables a,b,h,w,
```
 c(s)=l(a)l(s)−as/4,      f(s)=(l(a)s+a l(s))/2,
 W=P+U(X−P,−w)=X+w(−c(w), f(w)),
 Z=B+U(X−B, h)=X+h( c(h), f(h)).
```
The twelve primary low slots in order are
```
 a b FX   w BW FW QW   h PZ FZ QZ   WZ .
```
For instance BW²=1−2aw c(w) and
FW²,QW²=FX²+w²+bw(±c(w)+2u f(w)) in that order.
For PZ replace w by h in BW; for FZ,QZ use h and
reverse the signs in the last two formulas. Thus QW<FW,
FZ<QZ, w<FW and h<QZ: c≥1/2, 0≤f≤1, and if u is
negative then 2|u|≤1/(2√3). These give strict edges.

Recover first 7, then 4. In the first case take A=P,G=W,
sign +; in the second A=B,G=Z, sign −. For r the low
distance from A to the recovered vertex C, invert the
double formula:
```
               v=G−A,     C=A+v r²/2 ± Jv r l(r).
```
Distances from C to B,P,F,Q,X,W,Z except CG are low,
with only 27 (when C=7) or 14 (when C=4) possibly unit.
Also 1≤47≤D. Finally use vertex 3. The unit vector
from 7 to 6, with the first recovery's v,r, is
```
                v76=−v r/2−Jv l(r).
```
The turn from 76 to 73 is counterclockwise by convex
order and acute since 73=D, 36≤1. Thus 3 is
7+D U(v76,s) in point notation, for 0≤s≤3/2.
Distances to B,P,F,Q,X,W,Z and 4 are low, except that
36 can be unit. In each possibly-unit test require at
most one and enter a low slot only when certified below one.

## Side

Take B,P,K,F,Q,R=4,5,6,0,1,2. The known legs are
BQ=14, PF=05 and PR=25, **not KQ=16**; KQ is low.
The fourth mark 27 or 36 will not be used.
For Y the double on PK take a,b,g=PK,r=XY as primary
variables. Ptolemy on PKQR gives D²≤g QR+KQ·PR,
so 0<h=p/g≤QR<1; do not treat h as a distance.
Use
```
   Y=P+U(X−P,−r), v₀=Y−P, v=v₀ g/2+Jv₀ l(g), K=P+g v,
   R=P+v (g−h)/2−Jv l(g−h).
```
Indeed v is the unit direction of PK from the double formula,
and R is right of PK with PR=1, KR=D. Use low slots
```
 a b g BK KF FX KX r KQ RB RF RQ RX RY   YB YF YQ,
 BK²=a²+g²+2ag vₓ,   KX²=1+g²+g(a vₓ+2l(a)vᵧ).
```
The 67 double Z=K+U(Y−K,−z) with z=YZ contributes
low distances to B,P,F,Q,R,X,Y.

## Double side

Use the same letters as in side, T=7 and E=3.
Now **both** 16 and 25 are low. The second full trapezoid
is K,T,R,E in that clockwise order with legs TR=27 and KE=36.
Take a,b,g=KT,d=FT as primary variables; h=RE=p/g
is now low. Put
```
                   kind 0 (I)           kind 1 (II)
      BT,FE          1,D                   D,1
      c              (d+p/d)/2             d/2
      α              d/2                   (d−p/d)/2 .
```
Since T is right of FB, the unit direction v from F to T
with v·(B−F)=c is given by
```
     v=(c(B−F)−√(D²−c²) J(B−F))/D²,     T=F+d v.
```
E is left of FT, ET=D, so
```
     E=F+α v+√(FE²−α²) Jv .
```
For the unit direction w of KT the second full trapezoid gives
E−T=−(g+h)w/2−l(g−h) Jw. Invert:
```
    w=(−(g+h)(E−T)/2+l(g−h) J(E−T))/D²,
    K=T−g w,    R=E+h w .
```
Use the doubles X,Y,Z of 45,56,67, respectively, taking
Y from the double formula and Z=T−g w/2−l(g) Jw.
All 39 low distances among these eleven sites are entered:
of 55 pairs omit exactly ten hull highs and six unit contacts.

## Certificate

With assertions enabled run
```sh
g++ -std=c++20 -O3 paths.cpp -o paths
./paths | diff -u replay.txt -
```
Use the rank tests of 1814: a strictly increasing walk of
seven edges in the low slots is impossible. In primary tests
propagate lower bounds on zero-based low ranks using the
successive ratio bound two through one. A strict squared ratio
above 4^k forces rank gain at least k+1. Use the preceding
minimum bounds where tested; omitting a constraint only
weakens rejection. The arithmetic is outward as in 1814,
in units of 2⁻³⁴ with widened products and integer-corrected
roots; square roots on intervals straddling zero include
zero, and coordinate clipping to [−2,2] is safe as B=0.
The code clips auxiliary variables only to necessary bounds
(e.g. c≤D, |α|≤D and the stated ranges of h).

Start all primary variables in [1/128,1], bisecting all four
in closed halves to depth 13,11,10 for middle, side, double
side respectively. At primary depth i≥7 in middle, bisect
each of the two extra distances r in [1/128,1] through i+1
levels in succession. For i≥11 require both completion below
and an extension in s with i+1 halvings on [0,3/2]. In side
at i≥8 use i+1 halvings on z in [1/128,1], with completion
on surviving extensions. A primary box fails an extension
only if no choice remains.

Completion is the two-anchor test of 1814. Select disjoint
closed low intervals greedily by least upper endpoint; eight
reject and fewer than seven decline this test. Seven contain
all seven low squares in order. For anchors A,C try all
49 ordered choices r,t of their low squared distances to
a further nonvertex and both signs in
```
      d=AC, V=(C−A)/d, f=(r−t+d²)/(2d),
      A+fV ± √(r−f²) JV .
```
Skip strictly negative radicands. Decline if d has uncertified
lower bound 1/256 or the first squared interval has nonpositive
lower endpoint. In middle take anchors X,W and seek the
seven nonvertices other than X,W,Z. Require low distance to Z
and low or unit to B,P,F,Q,7,4. In side take X,Y and seek the
other eight, **including** Z; require low or unit to B,P,K,F,Q.
If any retained box can have squared diagonal at least the first
lower endpoint, decline. Otherwise each box holds at most one
point and too few boxes reject, regardless of overlap.

The transcript records open, bound, strict-walk, rank-gap
and failed-extension leaves. No leaf is open. This excludes
both paths for the stated hypotheses only.
