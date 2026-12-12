# Six matched centers cannot carry fifteen spokes

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices and fifteen spokes from six centers at the second
length, the diameter graph induced on those centers **cannot
be a perfect matching**. No count of second-length hull pairs
is prescribed.

## Matching setup

Suppose it is a perfect matching. Use
[1442](../n19-h9-six-center-vacancy-matching-weak-gap-1442/theorem.md),
including its consequences of
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md).
Write H for the hull vertices, C for the six centers, V=H−C
and I for the other ten sites. Normalize the second length to
one. The diameter D and minimum m satisfy
```
          0<p=D²−1 ≤ 1/3,         p≤m²+sqrt(3)m.              (1)
```
All distances touching I are at most one, all I-pairs low
(strictly below one). The seven low lengths lie in [1/128,1)
by the rich factor-two bound. Indeed a larger successive
ratio gives equivalence classes under distance at most the
shorter length. Its pairs would be diameter pairs in their
classes, at most nineteen in total by the planar diameter
theorem, whereas each length except D occurs at least twenty
times. A mark is a unit hull pair; a spoke is a unit pair
from H to I. There are at least five marks.

The intersection K of the closed unit disks at C has six
positive short arcs in cyclic center order. Five junctions
are occupied by I-sites with exactly their two indicated
supports. The sixth junction (the gap) is vacant. The other
five I-sites are singles on open arcs. Every additional
diameter is from a member of V strictly between the gap
centers on the chain avoiding the other centers, to one
of the two opposite centers. There are no pivots (vertices
with two center partners at D).

## The large-p branch: a single away from both ends

When p>.32, (1) implies m>.16. **No noncenter is then
diameter-active.** Indeed otherwise consider the three
matching diameters and the additional diameter from such
a noncenter, sharing its endpoint with one of the three.
Any two of these lines, other than the two arms at the
shared endpoint, have smaller angle modulo π at least
δ=2 acos(1/D)=2 atan(sqrt(p)): orient to the smaller angle
and their sum has length at most two by the two cross
distances, since their endpoints have no other joining
diameter. The angle between the two arms is at most π/3
by the diameter bound and at least m/D by the chord bound.
Thus the four cyclic gaps modulo π have total at least
3δ+m/D (at most one gap joins the arms, and δ>m/D).
But δ>1.01 by atan x≥x−x³/3 at x=sqrt(.32), and
m/D>.16/(6/5), a contradiction.

Select a single R at least .05 from every junction. This
is possible because all occupied junctions are at least m
from each single and at most one single is within .05 of
the vacant junction. If O is its center and O' either
adjacent center, then
```
                       RO'² ≤ .995.                           (2)
```
To see this, put g=OO', α=acos(g/2). On the unit circle
at O the allowed angles relative to OO' are [−α,α]. The
arc of K at O lies inside this interval and its endpoints
are the two adjoining junctions. Hence R is at angular
distance at least .05 from both ends of the allowed
interval: on its own arc the two angular distances to the
junctions dominate the corresponding chords. Thus, with
θ the angle at O,
```
  1−RO'² = 2g(cos θ−cos α)
          ≥ 2g(cos(α−.05)−cos α) > .05g > .005.
```
Here α≥acos(D/2)>π/4 and sine exceeds 1/2 throughout
[α−.05,α]. This uses a selected single, not a separation
assumption on every site from the vacant junction.

## Mark and junction coverage

`masks.py` uses cyclic labels 0 through 8 with V={0,u,v}
and u≤v−u≤9−v by dihedral symmetry. Generate diameter
graphs in increasing edge order with disjoint diameters
crossing, all centers active, at most two center neighbors,
and no center intermediate in a diameter fan. Require the
matching, no pivot, and all active noncenters in the gap
chain as above. This gives 106 graph-gap assignments.

Use every mark count from five up. By strict diagonal
sum, disjoint noncrossing mark and diameter require both
diagonals at D, and two such marks require at least one.
Each inactive hull vertex (no diameter partner) lies in
K. If it has two or more marks to centers it must have
precisely two, to the gap centers, since two contacts give
a junction and each occupied junction is already a different
point. Two inactive vertices cannot have a mark between
them if either is outside the gap chain: its **open** unit
disk contains K by the
[gap localization lemma](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md)
as applied in 1435. This last restriction is not imposed
between inactive and active vertices.

For each of the resulting 61,984 assignments select a word
A,B,P,U,F,Q in cyclic order, allowing reflection. These six
letters are distinct hull vertices, with A,B,P,U consecutive
centers and AB,BP,PU occupied. Require **exactly**
```
        BF=PQ=AU=D,       BQ=1,
```
allowing also PF and any subset of AP,UB,AF,UQ to be marks;
every other pair in the word is low. F and Q are not
automatically assumed to be centers. The checks are:

* **23,397 single and 1,491 inactive_single.** PF low; use a
  site Y at unit distance from F,Q.
* **28,580 full and 186 inactive_full.** PF marked; use Y
  as above and an occupied junction at UF or QA.
* **8,330 double.** PF marked; use both UF and QA occupied
  without assuming a site at FQ.

Here Y is the occupied FQ junction, or in the inactive
variants an inactive hull vertex outside the word with
FY=QY=1 and low distances to A,B,P,U. It then has low
distances to all I-sites because it is a noncenter. These
are counts of the first applicable test, not of realizations.

## Single-mark chart

`front.cpp` extends the front test of
[1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md),
with the widened clip p≤1/3, AP as well as AF optionally
marked, and one more junction. Use counterclockwise order,
X at BP, W at AB, Z at PU. Put l(v)=sqrt(1−v²/4) and J
for counterclockwise quarter-turn. Use
```
 a=BP, b=FQ, u=p/(ab), w=XW, i=(a−ub)/2, j=(b−ua)/2,
 g=sqrt(1−i²), k=sqrt(1−j²), Q=0, B=(1,0),
 P=(1−ai,ag), F=(bj,bk), t=(a/2+i)/(l(a)+g),
 M=(1+t²)/4,  X=((ub)²M/2,(ub/2)(l(a)+at/2)).
```
Obtain Y from X by exchanging a,b and reflecting the
horizontal coordinate about 1/2. These are the formulas
of [1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md):
Ptolemy gives 0<u<1 since PF is low, and the angle choice
at Q follows just from BY<1. The other ray QY would make
angle between 120 and 240 degrees with QB by adding
acos(j) and acos(b/2). Thus the
[1358](../n19-h9-two-second-pair-complete-1358/theorem.md)
comparisons QX<FX and BY<PY apply equally to inactive Y.
No turning at Y is used.

For chord r define
```
 move(O,V,r,ε)=V−(r²/2)(V−O)+ε r l(r) J(V−O).
```
On a unit circle this is a rotation by the angle below π
with that chord, sign + for counterclockwise. Use
```
 W=move(B,X,w,−),  A=move(W,B,AB,−),  Z=move(P,X,XZ,+).
```
The signs are from arc order and the outward-normal turn at
W. Test the primary lows BP,FQ,QX,FX,BY,PY,PF,XY,QW,PW,FW,
XW,YW using
```
 QX²=(ub)²M,   BY² by a,b exchange,
 PF²=1−2ab(gk−ji−u),    XY²=1−2 X·(Y−B),
 PW²=1−2aw(l(a)l(w)−aw/4).
```
Append A to B,W,P,F,X,Y,Q measuring its six lows except the
defining W contact and allowing the two optional marks AP,AF.
Append the seven low distances from Z to these eight sites
except P; its second support U is not measured here.

## Full-pair chart

`joint.cpp` modifies the joint test of
[1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
In this chart only, write Z at AB, W at PU, X at BP. Take
h=XZ≤w=XW by reflecting and swapping A,U and B,P and F,Q
if necessary, which preserves the allowed marks and swaps
UF with QA. In clockwise order use
```
 a=BP, b=FQ, L=l(a−b), p=ab, B=0, P=(a,0),
 F=((a+b)/2,−L), Q=((a−b)/2,−L), X=(a/2,−l(a)).
```
These are the full-pair isosceles trapezoid formulas of
1374. When used, Y=(a/2,−L+l(b)); the opposite intersection
is outside B's unit disk, irrespective of Y's status.

Use the same move rule with the signs for clockwise traversal:
```
 W=move(P,X,w,−), Z=move(B,X,h,+),
 U=move(W,P,PU,−), A=move(Z,B,AB,+).
```
The primary low entries are BP,FQ,FX,XW,BW,FW,QW,XZ,PZ,FZ,
QZ,WZ. With t=(2a−b)/(4(L+l(a))), c(r)=l(a)l(r)−ar/4 and
s(r)=(l(a)r+a l(r))/2 use
```
 FX²=QX²=b²(1/4+t²),  BW²=1−2aw c(w),
 FW²=FX²+w²+bw(c(w)+2t s(w)),
 QW²=FX²+w²+bw(−c(w)+2t s(w)),
 WZ²=w²+h²+2wh(c(w)c(h)−s(w)s(h)).
```
Reflect BW,FW,QW to get PZ,QZ,FZ at h. Use FX<FQ, QW<FW,
FZ<QZ and certified comparisons of FW to XW and QZ to XZ
by the signs above. For each primary squared length v use
also p≤v+sqrt(3v) by (1).

Append U then A to B,P,F,Q,X,W,Z. Omit their defining
contacts, allow marks UB,UQ,AP,AF, and require the AU
squared interval to meet 1+sqrt(BP²·FQ²). Next choose
```
 T=move(U,W,r,−) at UF   or   T=move(A,Z,r,+) at QA.
```
Omit the rotation center, check the second support, and
measure all remaining lows. Try either Y at FQ or the
other continuation at QA or UF, constructed by the same
formula with its own chord. Check both unit contacts
(by construction or interval) and all other distances as
low including to T.

Finally when the box certifies p>.32, all six letters must
be centers by the large-p argument, since all six are
diameter-active. Use the selected single of (2). Try every
one of the six centers O, rotating a known unit contact
both ways on O's circle by a low chord. For B,P use X; for
A,U use Z,W respectively. For the member of F,Q in the
first continuation use T; for the other use the final site
(Y or the other continuation). Even inactive Y is valid
since its distance to the single is low. Test low distances
to B,P,F,Q,X,W,Z,U,A except O and also to T (or the final
site instead when it is the rotation anchor). Enforce (2)
on the neighbors in cyclic order A,B,P,U,F,Q. Only this
last stage uses (2).

## Replay

```sh
python3 masks.py > actual.txt
for chart in front joint; do
  g++ -std=c++20 -O3 "$chart.cpp" -o "$chart"
  "./$chart" >> actual.txt
done
diff -u replay.txt actual.txt
```

Keep assertions enabled. Closed intervals use integer endpoints
in units 2^−34, signed 128-bit products, outward division and
square-root seeds corrected by integer comparisons. Reject
certified violations of the displayed inequalities or disjoint
required ranges (low lengths [1/128,1]). When a possible mark
interval meets one, omit the low test; omissions can use a
duplicate BP entry. Strict comparisons and disjoint squared
intervals give directed edges; seven successive strict steps
are impossible. On primary entries also propagate rank lower
bounds from zero: on x<y, if 4^k x²<y² then the factor-two
bound requires at least k+1 steps.

Start all four primary variables in [0,1], bisecting all
four at once. At depth d≥7 try the new center chord through
depth d+2. In front then try XZ through depth sixteen. In
joint the first new center is U; next try AB through depth
fourteen, adding the two continuation stages and single
test at primary depth fourteen. These extra chord searches
each use depth fourteen. All nonprimary chords start on
[1/128,1]. A surviving extension merely permits further
primary subdivision. The primary caps are sixteen for front
and fourteen for joint. Both close with zero unresolved.
