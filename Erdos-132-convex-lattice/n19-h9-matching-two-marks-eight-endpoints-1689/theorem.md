# Two center marks force eight diameter endpoints and four occupied junctions

**Theorem.** Suppose an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 has nine strict hull vertices
and six spoke centers. Suppose the graph induced at the diameter
by those six centers consists of exactly three disjoint edges.
If exactly two center pairs realize the second-largest length,
then **exactly eight** hull vertices are diameter endpoints,
and **exactly four** junctions of the six center disks are
occupied, counting both hull and nonvertex occupants.

There remain 29 necessary raw labels, not asserted realizable.
The new exclusions here are the 16 labels with normalized hull
noncenters 025 and exactly seven marks.

## Coverage

Normalize the second-largest length to one; a mark is a unit
hull pair and a center is a hull vertex at unit distance from
a nonvertex. By
[1675](../n19-h9-matching-opposite-two-marks-excluded-1675/theorem.md)
opposite step-two starts for the marks between centers are
excluded. Repeat the nonopposite census in
[1678](../n19-h9-matching-single-leg-rank-1678/theorem.md),
following [1663](../n19-h9-matching-two-marks-low-junctions-1663/theorem.md)
and its inputs. As there, D is the diameter, 0<p=D²−1≤1/3.
The seven low lengths (below one) are at least 1/128 with
successive ratios through one at most two. A nonvertex
double is a unit neighbor of two hull vertices and a junction
of successive center disks. It is low to every other hull
vertex since it cannot be a diameter endpoint and has just
those two supports. The actual slots H additionally count
each hull noncenter with no center diameter partner having
two unit contacts to centers.

From the 93 remaining labels remove 015 by
[1684](../n19-h9-matching-gaps-144-1684/theorem.md).
Of the 45, take the 16 with noncenters 025 and seven marks.
Use the following clockwise hull lettering:
```
 8 0 1 2 3 4 5 6 7
 A E B F M C X Q R
```
In particular AC=BQ=MR=D. Read digit pairs:
```
 diameter endpoints   diameter edges    marks touching 025
        8              1516263748        0405252758
        9              051516263748      0406252758
```
At eight endpoints, the center marks are one of 1436,1438,
1447,3638,3647. At nine endpoints only the last two words
occur. Each word occurs with both nonvertex-double lists
186778 and 183467; at eight endpoints 1436 also occurs
with 183478 and 346778. A double is specified by its two
supports. Thus in every case QR or RA has a nonvertex
double; at nine endpoints QR always does.

The ledger checks the other 29 labels have eight endpoints
and four actual slots, either four nonvertex doubles (24)
or three and a hull occupant (5).
The receipt
sorts these labels by noncenter triple, number of marks,
smaller step-two start separation, and normalized actual-slot
word as in 1678.

## The two cores

Write J for positive quarter-turn and put
```
 c(r)=sqrt(1−r²/4),
 turn(V,r)=(1−r²/2)V+r c(r)JV,  chord(r,s)=r c(s)+s c(r).
```
Fix X=(0,0), s=XC, t=XQ. The next constructions use only
the indicated high lengths and clockwise order in the
seven-letter core A,B,C,Q,X,E,F. They do not transfer
any conclusion requiring an exact count of center marks.

### Eight

Use the core of
[1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md).
With E=(1,0), a=AE, z=EF take
```
 A=turn(E,a), F=turn(E,−z), C=(s²/2,−s c(s)),
 AF=chord(a,z),    p=2as(c(a)c(s)+as/4),
 f=(t−p/t)/2,      V=fF+sqrt(1−f²) JF,
 Q=tV,             B=(t/2)V−sqrt(1+p−t²/4) JV.
```
Indeed XA=XF=EC=1, AC=FQ=XB=BQ=D, and X,F,Q are
counterclockwise while X,Q,B are clockwise. Measure
```
     AE AF EF XC XQ CQ BC FC EQ BE BA AQ BF
```
as lows except BC may be marked. Use
```
 FC²=1−2zs(c(z)c(s)−zs/4),
 BF²=(p/(2t))²+(sqrt(1+p−t²/4)−sqrt(1−f²))².
```

### Nine

Use mode 1 of
[1649](../n19-h9-matching-one-mark-four-actual-reduction-1649/theorem.md)
through its initial twelve lows. Here E=(D,0), u=p/s, v=p/t.
```
 i=(s+u)/(2D), j=(t+v)/(2D), U=(i,−sqrt(1−i²)), V=(j,sqrt(1−j²)),
 C=sU, Q=tV,  a=(s−u)/2, b=t/2, f=(t−v)/2,
 A=aU+sqrt(1−a²) JU,
 B=bV−sqrt(1+p−b²) JV,    F=fV−sqrt(1−f²) JV.
```
These follow from EC=EQ=XA=XF=1 and XB=AC=BQ=FQ=D
by projection and the hull order. Use the lows
```
         AE BE AF BF AB CQ EF XC XQ AQ BC FC.
```
As in 1649 use (s,t,u,v)=(yz,z,x,xy) and also the simultaneous
s,t and u,v exchange, so p=xyz, y,z in [1/128,1] and
x in [0,9/4] since p/min(s,t)≤D+1 by EC=EQ=1.

## A common extension

In both charts XF=FR=1. Set h=XR and use
```
            R=(h²/2)F+h c(h) JF
```
by the counterclockwise order X,F,R. Append the six lengths
to the core from R except RF. All are low except that RC
can be marked. For a clockwise double slot (U,V) at QR
or RA put
```
       Z=(U+V)/2−c(g) J(V−U)/g,    g=UV.
```
This sign follows from the clockwise turn of the two outward
normals at the junction. Append the six lows from Z to the
seven-letter core except its supporting letter Q or A.
Test QR and RA separately at eight endpoints, requiring
one successful test. At nine endpoints require QR. The
remaining center M is unnecessary.

## Exact replay

Use integer intervals in units of 2^−34 with signed 128-bit
products, outward positive-divisor reciprocals, C++20 signed
shifts and integer-corrected square roots enclosing the
nonnegative part. Checked narrowing below 2^61 in magnitude
leaves room for sums. Clip signed unit components to [−1,1],
nonnegative ones to [0,1]. Require 3p≤1. When the optional
squared BC interval at eight endpoints contains one, replace
it by a duplicate AE². Likewise use XR² for the optional RC
in both charts. Clip squared lows to [1/16384,1]. At most
25 entries use arrays of length 56 (eight) or 48 (nine).

As in 1684, start with the least upper endpoint as an upper
bound on the first squared rank. From H take the minimum of
4H, one and all upper endpoints with lower endpoint above
H for the next bound. The seventh bound must reach all
listed lower endpoints and four times it must reach one.

Use [1/128,1] for all free lengths. Bisect primary variables
simultaneously in closed halves, a,t,s,z to depth 12 at eight
endpoints and x,y,z to depth 15 at nine. At primary depth d
starting at 5 and 6 respectively, try h by binary subdivision
to d+1, adding Z at terminal h intervals. Only exhaustion
rejects; an unresolved extension allows further subdivision.

With assertions enabled:
```sh
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 1,788,029 primary leaves close. This proves the stated
restriction, not the exclusion of two center marks.
