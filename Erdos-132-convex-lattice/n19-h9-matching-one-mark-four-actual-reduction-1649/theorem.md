# One center mark: five actual junctions excluded

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, suppose exactly
six vertices are spoke centers and their induced diameter graph
consists of exactly three disjoint edges. If exactly one pair of
centers is at the second-largest distance, then **exactly four**
junctions of the center disks are occupied by sites of the set.

Normalize the second length to one; call shorter lengths low, unit
hull pairs marks and unit pairs meeting nonvertices spokes. Centers
are the hull vertices with spokes. Use the disk geometry and census
of [1644](../n19-h9-matching-outside-fan-1644/theorem.md). In
particular the six unit disks at the centers intersect in a body
with positive short arcs in center order and two contacts at each
junction. An actual junction is occupied by a nonvertex or a hull
vertex. We have 0<p=D²−1≤1/3 for diameter D. The seven low
lengths are all at least 1/128, with successive ratios through one
at most two.

## The seventeen labels

Of 1644's 39 one-center-mark labels, four junctions are actual
in 22 and five are actual in 17. Read the latter in its
[receipt](../n19-h9-matching-outside-fan-1644/replay.txt)
with clockwise hull labels 0,…,8.

* **Mode 0.** Sixteen labels, all with noncenters 0,1,5.
  Reflect by i↦1−i modulo nine if necessary, reflecting the
  picture too, to take diameters 05,26,37,48,58 and marks
  04,06,15,16,25 with one of 27,36,38,47. Indeed this reflection
  takes diameters 15,25,26,37,48 to those displayed, and marks
  04,05,14,16,58 to the common five displayed; it permutes the
  four options. The two slots without a nonvertex are 46
  and one of 23,34,67,78. Thus at least one of the two groups
  (67,78), (23,34) has both junctions occupied by nonvertices.
* **Mode 1.** One label, with noncenters 0,2,5, diameters
  05,15,16,26,37,48 and marks 04,06,25,27,36,58. The slots
  without a nonvertex are 13 and 46. Thus 67,78 are both
  occupied by nonvertices.

Use the names
```
 hull      8 0 1 2 3 4 5 6 7
 mode 0    A E F B M C X Q R
 mode 1    A E B F M C X Q R
```
The centers have clockwise order A,B,M,C,Q,R. In both modes
E is the actual CQ junction: EC=EQ=1 and its distances to
all other centers are low. It has diameter partner X, a
noncenter.

## A common three-parameter chart

Write m for the mode, either 0 or 1. Set X=(0,0), E=(D,0),
s=XC, t=XQ, u=p/s, v=p/t. Since EC=EQ=1 and X,E,C
and X,Q,E are clockwise,
```
 i=(s+u)/(2D),   j=(t+v)/(2D),
 U=(i,−sqrt(1−i²)),   V=(j,sqrt(1−j²)),
 C=sU,   Q=tV.
```
Write rot for positive quarter-turn. Use the other constraints
```
 AC=BQ=D,  XF=1,
 XA²=1+(1−m)p,   XB²=FQ²=1+mp.
```
Project A onto U and B,F onto V. The projections are
```
 a=(s−mu)/2,   b=(t−(1−m)v)/2,   f=(t−mv)/2.
```
The oriented triples X,C,A counterclockwise and X,Q,B and
X,Q,F clockwise give
```
 ha=sqrt(1+(1−m)p−a²), hb=sqrt(1+mp−b²), hf=sqrt(1−f²),
 A=aU+ha rot(U), B=bV−hb rot(V), F=fV−hf rot(V).
```
The initial lows are AE,BE,AF,BF,AB,CQ,EF,XC,XQ,AQ,BC,FC.
For tighter enclosures the checker uses the same projections:
```
 AE²=((1+m)u/2)²+(ha+D U_y)²,
 BE²=((2−m)v/2)²+(hb−D V_y)²,
 EF²=((1+m)v/2)²+(hf−D V_y)²,
 BF²=(v/2)²+(hb−hf)².
```

Use three parameters z=max(s,t), y=min(s,t)/z,
x=p/min(s,t). Thus p=xyz. Start with
```
              (s,t,u,v)=(yz,z,x,xy)
```
and also try exchanging s,t and u,v simultaneously.
Take y,z in [1/128,1]. Both u and v are at most D+1<9/4
by the reverse triangle inequality at E, so take x in [0,9/4].

## Two neighboring occupied junctions

Use side 0 for the case when QR,RA are occupied by nonvertices.
For mode 0 also try side 1 when BM,MC are so occupied. In
the latter case reflect the already reconstructed coordinates
across XE and exchange A,B and C,Q and the names R,M. This
preserves clockwise center order and the measured list of low
values (kept as an unordered list **before** the renaming).
In particular E is still the CQ junction. In either side we
now have junctions J at QR and Z at RA occupied by nonvertices.

For c(w)=sqrt(1−w²/4) use the rotation
```
       turn(V,w)=(1−w²/2)V+w c(w)rot(V).
```
At Q the arc runs clockwise from E to J. At J the support
directions turn clockwise from Q to R by outward normal order.
Therefore
```
   J=Q+turn(E−Q,−h),  h=EJ,
   R=J+turn(Q−J,−r),  r=QR,
   Z=(R+A)/2−c(RA)rot((A−R)/RA).
```
The last formula is the right-hand intersection in clockwise
center order. At each step measure distances to all previous
sites as low, except the unit contacts JQ,RJ,ZR,ZA and the
following:

* In mode 0 allow either RB or RC to be marked. After the
  side-1 exchange these stand for MA or MQ; all four options
  were permitted. Whenever an optional interval meets one,
  replace it with a duplicate QR² rather than requiring it
  to be low. Even multiple such replacements are a relaxation.
* In mode 1 enforce RF=1, replacing this known mark by a
  duplicate QR². The other center M is not needed.

This uses only 12+6+7+7=32 low entries in 48 slots.

## Exact exhaustion

Clip low squares to [1/16384,1]. The least upper endpoint
bounds the first low square above. From bound H the next
is at most 4H and at most every upper endpoint for which
the corresponding lower endpoint exceeds H, since that
interval requires a later rank. Require the seventh bound
to cover every lower endpoint, and four times that bound
to reach one.

Bisect the three primary intervals simultaneously through
depth 15, retaining endpoints. Use 3p≤1 and the low bounds,
clip i,j to [0,1] and a,b,f to [−1,1] (each is either a
projection of a unit vector or half a low length); clip
unit directions componentwise to [−1,1]. At primary depth
d≥6 try h by binary subdivision of [1/128,1] through depth
d+1 and, at surviving leaves when d≥8, try r the same
way. Test Z at surviving r leaves. A possible extension
allows further primary subdivision; rejection requires
exhaustion of alternatives.

Intervals use integer endpoints in units of 2^−34. Products
and positive reciprocals round outward using signed 128-bit
intermediates and C++20 signed shifts. Integer comparisons
correct square-root seeds to enclose the square root of
the nonnegative part. Narrowings are bounded below 2^61
in magnitude, leaving endpoint sums and differences in
signed 64-bit range.

With assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```
The 665,643 terminal primary boxes all close. This rules out
the seventeen five-junction labels only. Separately,
[1647](../n19-h9-matching-one-mark-fourteen-spokes-1647/theorem.md)
excludes the twelve seven-mark labels in that same ledger.
Together this leaves ten six-mark labels with four actual
junctions, not a closure of the one-center-mark case.
