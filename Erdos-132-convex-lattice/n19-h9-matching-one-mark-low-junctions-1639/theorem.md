# A single center mark forces all actual junction pairs low

In a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132, let the strict hull have nine vertices. Assume
there are six spoke centers, their induced diameter graph consists
of exactly three disjoint edges, and exactly one pair of centers
has the second-largest distance.

**Theorem.** All mutual distances among actual junctions are
strictly below the second-largest distance. In the incidence census
of [1632](../n19-h9-matching-augmented-junctions-1632/theorem.md)
this reduces 162 labels to 96: the 37 with four actual junctions
and 59 with five. No realizability assertion is made.

## The only two exceptions to check

Normalize the second length to one, call shorter lengths low,
and write p=D²−1 for diameter D. As in 1632, 0<p≤1/3, the seven
low lengths lie in [1/128,1), successive lengths through one
increase by at most a factor two, and at least one nonvertex has
precisely one unit contact (a single). The six centers are the hull
vertices with unit contacts to nonvertices. Their closed unit disks
intersect in a body with positive short arcs in cyclic center order
and just two contacts at each junction. A junction is actual if
one of the nineteen sites occupies it. Distances from an actual
junction to noncontact centers are low.

By 1632 only the five-actual case needs proof. In its notation
use lowercase letters: centers b,p′,u,f,q,a with bq=1, and
junctions x,z,o,y,t,w at the successive sides starting with bp′.
The only absent site is y. At most one pair of junctions is
non-low: tz or ow, each possible in 33 labels in the sense of a
necessary incidence test. Either realization of a non-low length
(one **or** D) will be excluded.

Use the following relabelings, reflecting the picture if needed
to make the new **uppercase** center order clockwise:
```
 non-low     A  B M  C Q R     X E J O
 tz          p′ u f  q a b     z t w o
 ow          f  u p′ b a q     o w t z
```
Thus AC=BQ=MR=D, RC=1 is the unique center mark, and
X,E,J,O are actual junctions at AB,CQ,QR,BM respectively.
Only XE is non-low among these four. The fifth actual
junction need not be measured.

## Ray order for both lengths

X and E are both noncenter hull vertices: nonvertex pairs are
low, as are distances from a nonvertex to a noncenter. Take
X=(0,0), E=(L,0), L=1 or D. The ray XE lies strictly in the
smaller sector between XA and XB. Indeed take a nonvertex
unit contact S of A, so
```
 B·S > A·S = |S|²/2,
 (E/L)·S > (|S|²+L²−1)/(2L) ≥ |S|²/2.
```
Here SB<1 since the junction is already X, SE<1 and |S|<1
since E and X are noncenters. The last comparison uses
(L−1)(L+1−|S|²)≥0. Relative to the unit vector A, both
unit vectors B and E/L must have transverse components of
the same strict sign as S, since their dot products against
S exceed A·S>0. Interchanging A,B gives the other side
test. This proves the assertion, and similarly at E.

The short contact directions turn clockwise in center order,
as negatives of outward disk normals at a junction. Thus A
is above XE and B below, C below and Q above. Each sector
has angle less than 60° since AB,CQ are low. Use
```
        c(v)=sqrt(1−v²/4),
        turn(V,v)=(1−v²/2)V+v c(v) rot(V)
```
with rot positive quarter-turn, so turn rotates by 2 arcsin(v/2).
The initial eight lows are AE,BE,AB,CQ,XC,XQ,AQ,BC.

## Diameter exception L=D

Set u=AE, v=BE, s=XC, t=XQ. By convexity and the side
orders, XAEC is a convex quadrilateral in that order, as
is XQEB. Reflection across the perpendicular bisector of
AE takes X to C since AX=CE=1, XE=CA=D and X,C lie on
the same side of AE. Thus XC and AE are parallel in the
same direction U. Similarly XQ and BE have the same
direction W. With C=sU, A=E−uU, the condition
|E−(s+u)U|=D gives 2E·U=s+u, then |E−uU|=1 gives
p=us. Likewise p=vt. Accordingly
```
 q₀=(s+u)/(2D),   w₀=(t+v)/(2D),
 U=(q₀,−sqrt(1−q₀²)),    W=(w₀,sqrt(1−w₀²)),
 A=E−uU, B=E−vW, C=sU, Q=tW.
```
For a₀=max(s,t), b₀=max(u,v), x₀=min(u,v)/b₀, use
```
 mode 0: (u,v,s,t)=(b₀x₀,b₀,a₀,a₀x₀),
 mode 1: (u,v,s,t)=(b₀,b₀x₀,a₀x₀,a₀).
```

## Unit exception L=1

Now AE,BE are chords at X with respective angles α,β to XE;
XC,XQ are chords at E with respective angles φ,ψ to EX.
Write a=AE, b=BE, s=XC, t=XQ. Thus a=2 sin(α/2) etc., and
```
 A=turn(E,a),   B=turn(E,−b),
 C=(s²/2,−s c(s)),   Q=(t²/2,t c(t)),
 AB=a c(b)+b c(a),   CQ=s c(t)+t c(s).
```
Computing AC² and BQ² gives
```
 p=2as cos((α−φ)/2)=2bt cos((β−ψ)/2).
```
Each expression increases strictly in either angle separately:
the derivative of sin(α/2)cos((α−φ)/2) in α is
cos(α−φ/2)/2>0, and similarly for the other variable.

Order the two **parameter pairs** (a,s),(b,t) so a≤b,
hence t≤s. Set x₀=a/b. Recover t from x₀,b,s by
```
 f₀=p/(2b)=x₀s(c(a)c(s)+as/4),
 m=b/2−f₀=sin(β/2−ψ), k=sqrt(1−m²)=cos(β/2−ψ),
 c(t)=sqrt((1+c(b)k+bm/2)/2),
 t=(bk/2−c(b)m)/c(t).
```
The sign follows from −60°<β/2−ψ<30°. Restore the actual
assignment before computing the coordinates: use the ordered
pairs directly in mode 2 and exchange them in mode 3.
All modes include ties.

## Common extension

1. J=Q+turn(E−Q,−h), h=EJ. This follows the short arc of
   the disk at Q clockwise from its junction with the previous
   center C to that with its following center R.
2. R=J+turn(Q−J,−r), r=QR, by the clockwise contact turn
   at J. Require RC=1.
3. M=R+D turn(C−R,y). Indeed RC=1, and RM turns positively
   from RC through less than π by strict convex order R,M,C.
   Here y is a chord of directions, not necessarily measured.
   CM²=(D−1)²+Dy² is low, so 0≤y≤1 suffices.
4. With G=(M−B)/|M−B| use O=(B+M)/2−c(|BM|)rot(G),
   the right-side intersection by clockwise contact order.
5. Try one single on each possible center circle. For centers
   A,B,C,Q,R,M in this list use respective starting junctions
   X,X,E,E,J,O and signs +,−,+,−,−,− in turn about that
   center. From the junction with a following center the arc
   extends counterclockwise; from the preceding one it extends
   clockwise. The chord to the starting site and distances
   to all other sites except the contact are low since a single
   is a nonvertex with exactly one contact.

At each step append distances to all previous sites as low except
the prescribed unit contacts and diameter. The only non-low mutual
junction pair XE was already handled. The list grows from eight
to 8+5+5+7+7+9=41 entries in 48 slots.

## Exact replay

`ranks.cpp` clips low squares to [1/16384,1]. The least listed
upper endpoint bounds the first low square from above. From upper
bound H the next rank is at most 4H and at most each upper
endpoint of a listed interval starting strictly above H (its rank
must be later). The seventh bound must cover all lower endpoints,
and four times it must cover one.

Use [1/128,1] for all three primary parameters in each mode,
including ratios x₀ since the numerator is low and denominator
at most one. Use p≤1/3 and the low bounds, clip q₀,w₀ to [0,1],
m to [−1,1], c(t) to [sqrt(3)/2,1] and t≤s in the ordered
calculation. Bisect all primary parameters together through depth
16, retaining endpoints. At primary depth d≥5 try h to depth
d+1 and at its surviving leaves r to depth d+1. At r leaves
when d≥7 try y to depth d+2 and at its leaves add O. There,
when d≥10, try all single locations to depth d. All extension
parameters use binary subdivision from [1/128,1] except y from
[0,1]. A surviving extension allows further primary subdivision;
rejection requires exhausting all alternatives.

Integer interval endpoints are scaled by 2^34. Products and
positive reciprocals use signed 128-bit intermediates and outward
rounding, including C++20 signed right shift rounding down.
Square-root seeds are corrected by integer comparisons to enclose
the square root of the nonnegative part. Bounds below 2^61 in
magnitude upon narrowing leave pairwise endpoint sums and
differences in signed 64-bit range.

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```
The two diameter modes close 299,266 terminal primary boxes;
the two unit modes close 198,039. No non-low pair survives.
