# Two center marks force all actual junction pairs low

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices, six spoke centers and exactly three
disjoint diameters in the graph induced by the centers, with
no other diameter there. Suppose exactly two center pairs
realize the second-largest length. Then any two **actual**
junctions of the center disks are at distance strictly below
the second-largest length. This removes 279 of the 1,364
remaining labels of
[1657](../n19-h9-matching-two-marks-full-support-1657/theorem.md).

## The exceptional pairs

Normalize the second length to one. A unit hull pair is a mark,
and a unit pair meeting a nonvertex is a spoke; its hull endpoint
is a center. A junction of the unit disks at the six centers is
actual if one of the nineteen sites occupies it. The intersection
has six positive short arcs in cyclic center order, and each
junction contacts exactly its two supports. These facts and the
following bounds are as in 1657, with diameter D and minimum m:
```
    0 < p=D²−1 ≤ 1/3,     m ≥ (sqrt(3+4p)−sqrt(3))/2.
```
There are seven low lengths (below one), each at least 1/128,
and successive ratios through one are at most two. There are
e hull marks and j junctions occupied by nonvertices, with
e+j=10. All nonvertices have spokes.

Only two hull occupants could be at non-low distance: all
nonvertex pairs are low, and a hull occupant has no spoke
(it cannot be a center since all centers have a center
diameter partner). `masks.py` repeats the
[1644](../n19-h9-matching-outside-fan-1644/theorem.md)
census, restricting to the two-center-mark labels with e+j=10.
As there, J gives all hull occupants since a noncenter without
a center diameter partner lies in the intersection, with two
marks to centers exactly at a junction. The actual slots H
combine these with the j slots occupied by nonvertices.
The checker verifies these properties whenever a non-low
pair XE of actual junctions occurs:

* It is the unique non-low pair among actual junctions,
  and its slots are opposite. Four or five slots are actual.
* In clockwise center order A,B,M,C,Q,R, with X at AB and
  E at CQ, the diameters on the six are AC,BQ,MR. The two
  marks between centers belong to AM,MQ,CR,RB (start indices
  0,2,3,5 modulo six, starting at A).

The half-turn of indices and reflection i↦1−i (reflecting
the picture too) preserve the unordered pair of slots and
are transitive on the four potential marks. Take CR marked.
There are three pair types with the indicated label counts:
```
    kind    normalized marks    other forms     XE=D  XE=1
      0           CR RB           AM MQ           24    60
      1           CR MA           MQ RB           51    60
      2           CR MQ           AM RB           24    60
```

## Common primary charts

Use the two reciprocal charts of
[1639](../n19-h9-matching-one-mark-low-junctions-1639/theorem.md)
through their initial eight lows AE,BE,AB,CQ,XC,XQ,AQ,BC,
not its one-mark extension. The four contacts XA,XB,EC,EQ
are unit. The sector proof there applies unchanged: at X
the ray XE strictly separates XA and XB within their short
sector, using an actual nonvertex contact for each center
which is low to X,E and strictly inside the disk of the other
support. At E the analogous fact holds. By strict hull order,
E therefore lies between A and B on the chain avoiding X,
and X between C and Q on the chain avoiding E. More explicitly,
rays from a strict hull vertex follow hull order in an open
semicircle, and the support pair at a junction turns clockwise
in the listed order. Thus the eight letters have clockwise
order A,E,B,M,C,X,Q,R.

Write J₀ for a positive quarter-turn, c(a)=sqrt(1−a²/4),
and
```
     turn(V,a)=(1−a²/2)V+a c(a)J₀V.
```
Take X=(0,0), E=(XE,0). For XE=D the 1639 diameter chart
uses u=AE, v=BE, s=XC, t=XQ and p=us=vt. The centers are
```
   U=(f,−sqrt(1−f²)), W=(g,sqrt(1−g²)),
   f=(s+u)/(2D), g=(t+v)/(2D),
   A=E−uU, B=E−vW, C=sU, Q=tW.
```
Use b=max(u,v), a=max(s,t), x=min(u,v)/b with both orders
of the arm pairs (modes 0,1).

For XE=1 put a=AE, b=BE, s=XC, t=XQ. Use
```
   A=turn(E,a), B=turn(E,−b),
   C=(s²/2,−s c(s)), Q=(t²/2,t c(t)).
```
Now p=2as(c(a)c(s)+as/4)=2bt(c(b)c(t)+bt/4). As in
1639 temporarily order the pairs so a≤b, t≤s. With x=a/b
use x,b,s as primary parameters. Recover t by
```
   g=b/2−xs(c(a)c(s)+as/4),  k=sqrt(1−g²),
   c(t)=sqrt((1+c(b)k+bg/2)/2),
   t=(bk/2−c(b)g)/c(t).
```
Restore the actual order before building coordinates (modes
2,3 respectively without and with an exchange). All primary
coordinates in both charts, including the ratios, lie in
[1/128,1]. We use the same interval constraints on these
formulas as 1639, including both orders at equality.

## Three one-parameter completions

For every kind append every distance from R and M to the
six primary sites A,B,C,Q,X,E as low except the two indicated
marks. In particular the distances to X and E are low because
their two contacts are already specified.

**Kind 0.** Since B,C,R are clockwise, R is the right-hand
intersection of the unit circles at B and C. Put
```
    R=(B+C)/2−c(BC)J₀((C−B)/BC),
    M=R+D turn(C−R,h).
```
The turn from RC to RM is positive by order R,M,C clockwise.
Take h in [0,1] since CM²=(D−1)²+Dh²<1.

**Kind 1.** Set h=AR and q=MC. Reflection across the
perpendicular bisector of MC sends A to R: AM=CR=1,
AC=MR=D and A,R are on the same side of MC. Write U in
the direction from M to C, which is also the direction
from A to R since AC>AM. Then |C−A−(q+h)U|=D gives
(C−A)·U=(q+h)/2. Thus |C−A−qU|²=1 implies qh=p.
Use h in [1/128,1] and
```
   q=p/h,  f=(h+q)/(2D),  Z=(C−A)/D,
   U=fZ−sqrt(1−f²)J₀Z,    R=A+hU, M=C−qU.
```
The minus sign follows from clockwise A,C,R.

**Kind 2.** Take h=ER in [1/128,1]. Both R and Q are
counterclockwise from E about C by the hull order just
proved. Since CR=CE=EQ=1,
```
   R=C+turn(E−C,h),   q=CQ,
   g=RQ²=1−2qh(c(q)c(h)−qh/4).
```
Indeed the rays to R,Q make angles 2 asin(h/2), acos(q/2)
from CE; expand the cosine of their difference. Using
RM=D, QM=1 and counterclockwise R,Q,M,
```
   U=(Q−R)/sqrt(g),    f=(g+p)/(2 sqrt(g)),
   M=R+fU+sqrt(1+p−f²)J₀U.
```
Clip g to the low squared range, f to [0,D] and U components
to [−1,1]. In kind 1 clip q to the low range and f to [0,1].

## Two junctions and one single

At least two more junctions are actual. For each oriented
side IJ among BM,MC,QR,RA try the right-hand intersection
```
          (I+J)/2−c(IJ)J₀((J−I)/IJ),
```
since the opposite contact directions turn clockwise in
center order. Test the six lows to the eight sites except
I,J. Try every pair passing their own tests, checking both
lists of lows together and the mutual low length. This is
valid even if one extra junction is a hull vertex because
only XE is non-low among all actual junction pairs.

One of A,B,C,Q must have a nonvertex contact T with no
other unit support. Indeed AB,CQ are occupied by X,E,
and at least one of BM,MC,QR,RA is not actual. Its endpoint
in A,B,C,Q has no nonvertex double on either side and is a
center. For P in A,B,C,Q use the corresponding O=X,X,E,E.
With w=OT try
```
          T=P+turn(O−P,σw)
```
where σ=+1 at A,C and −1 at B,Q. At A,C the following
junction is O, so the arc from it runs counterclockwise;
at B,Q it runs clockwise. Append all nine lengths to the
preceding ten sites except P, necessarily low.

## Exact verification

At most 8+10+13+9=40 low squares are tested in 48 slots.
Use the upper-rank test of
[1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md):
clip low squares to [1/16384,1] and the squared lower bound
on m above. The least listed upper endpoint bounds the first
rank above. Given such a bound H, the next rank is at most
4H, at most one, and at most any upper endpoint for which
the corresponding interval starts strictly above H. The
seventh bound must reach all lower endpoints and four times
it must reach one.

The arithmetic is outward in integer units of 2^−34, using
signed 128-bit products and reciprocal numerators, C++20 signed
shifts and square-root seeds corrected by integer comparisons.
Narrowings below 2^61 in magnitude leave room for signed
64-bit sums and differences. Bisect three primary intervals
simultaneously through depth 14. At depth d≥4 try h by
binary bisection through depth d+2. At surviving h leaves
test the actual pairs; when d≥9 try all single locations
with w in [1/128,1] to binary depth d. Keep endpoints in
both halves. Any undecided extension permits further primary
subdivision; rejection requires exhausting alternatives.

With assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
python3 -B masks.py > actual.txt
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 2,601,975 terminal primary boxes close. Thus the 279
exceptional labels are impossible, leaving 1,085 necessary
labels, not asserted to be realizable. This does not exclude
the two-center-mark case.
