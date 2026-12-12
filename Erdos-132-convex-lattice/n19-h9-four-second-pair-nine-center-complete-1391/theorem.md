# Sixteen spokes, four marks and full support exclude nine centers

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample sector of Erdős–Pach #132, assume nine strict
hull vertices, exactly four pairs among them at the second
length, and exactly sixteen spokes. If all nine vertices have
spokes, at least one of the ten remaining sites is unsupported.

We use the [six-junction reduction](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md),
including its minimum bookkeeping and receipt. Normalize the
second length to one. A mark is a unit hull pair, a spoke a unit
pair between a hull vertex and a remaining site. Write D>1 for
the diameter, p=D²−1, m for the minimum, and call a distance
below one low. There are seven low lengths; all lengths but D
occur on at least twenty pairs.

Suppose all ten sites off the strict hull are supported. The nine
unit disks centered on the hull have a boundary of nine positive
short arcs in cyclic center order. Six junctions are occupied;
each is a site with exactly its two indicated spokes. The other
four supported sites are in open arcs. Inner pairs are low.
By the linked reduction we can label the cyclic hull 0 through
8 so that the diameter graph is exactly
```
                       04 05 16 27 38.
```
The junction at 45 is vacant. The receipt leaves 88 assignments
of marks and three vacancies. We exclude all 88 without using
any site at a vacancy.

## A strict bound from the five line directions

First,
```
        m ≥ w(1),     w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
Indeed, otherwise the strict-cone estimates of the preceding
reduction hold directly, since m<w(1) is equivalent to
p>m²+sqrt(3)m. They are local and do not require an occupied
flank once this inequality is given. There can be at most ten
inner minima and nine mixed minima. A hull minimum requires the
ends of an isolated three-vertex diameter path, here only 4,5.
Thus all nine hull vertices must have mixed minima. But the six
ends on the isolated diameter edges all require singly supported
sites on their respective partner arcs. These six distinct
centers cannot be served by four single contacts.

For diameters chosen from different components, let γ be the
smaller angle between their lines. Orient their vectors to that
angle; the vector sum has length 2D cos(γ/2) and can also be
written as the sum of two vectors between components. Both have
length at most one. Thus
```
                 γ ≥ δ = 2 acos(1/D) = 2 atan(sqrt(p)).
```
Choosing one edge per component gives four line directions on
the circle of circumference π, so δ≤π/4. In particular
D≤sec(π/8)<13/12 (square and use cos²(π/8)=(2+sqrt(2))/4).

The two arms of the three-vertex path have smaller line angle
β=2 asin(|45|/(2D)), since |45|<1 makes the angle acute.
Consequently
```
 β ≥ m/D ≥ w(1)/D
   = p / (D(sqrt(D²−1/4)+sqrt(3)/2)) > p/2.
```
For the last bound use D<13/12, sqrt(D²−1/4)<97/100 and
sqrt(3)/2<87/100. Also δ>p/2: for 0<z=sqrt(p)<1,
2 atan z≥z>z²/2 by the derivative bound.

In the cyclic list of all five line directions, at most one
adjacent interval can have endpoints from the same component.
Such an interval, if present, is at least β; the other intervals
are at least δ. If the two arms are not adjacent, all five
intervals are at least δ. In both cases
```
                   π > 8 atan(sqrt(p)) + p/2.
```
If p≥1/6, the right side is at least
8·17/(18 sqrt(6))+1/12 > 22/7, using atan z≥z−z³/3 at
z=1/sqrt(6) and sqrt(6)<49/20. This proves **p<1/6**.

## Assignment ledger

The checker `masks.py` reads the 88 open rows of the preceding
receipt. Its output repeats the three vacancies and four marks,
then gives a chart, five hull labels and the extra occupied
junctions. A two-digit word denotes a pair, not a number.
The tests allow either cyclic orientation by reflection. Each
chart requires the exact diameter and mark pattern within its
five labels, as specified below. The extra center at each
listed continuation is checked to lie outside those labels.
The remaining distances from that new junction to selected
sites other than its rotation center are therefore low.

Let J denote counterclockwise quarter-turn and l(r)=sqrt(1−r²/4).
For a point X on the unit circle about T write
```
 move(T,X,r,ε) = X − (r²/2)(X−T) + ε r l(r) J(X−T).
```
This rotates the unit radius through the short angle of chord
r, counterclockwise for ε=+1, clockwise for ε=−1. To recover
a center at a shared point, apply the same operation **about
the shared point**, rotating the old center. The outward normal
at the junction turns in the boundary traversal sense. These
rules concern arc endpoints, even if other sites lie between
them on the arc.

## Full pairs: 42 opposed and 34 with a vacancy

Read the first three chart types as ABPFQ in clockwise order.
A,B,P are successive centers and F,Q successive centers. Among
these labels BF=PQ=D, BQ=PF=1 and the other distances are low
except that AF may be marked. Put a=BP, b=FQ. As in the
[full-pair calculation](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md),
```
 L=l(a−b),  p=ab,  R=l(a)+l(b)−L,
 B=(0,0),    P=(a,0),   F=((a+b)/2,−L),   Q=((a−b)/2,−L),
 X=(a/2,−l(a)),          Y=(a/2,−L+l(b)).
```
X is the occupied junction BP. Y is the geometric junction FQ,
possibly unoccupied: the other unit-circle intersection lies
below vertical coordinate −1, outside B's disk. Write
```
 t_x=(2a−b)/(4(L+l(a))),         t_y=(2b−a)/(4(L+l(b))),
 c_a(h)=l(a)l(h)−ah/4,           s_a(h)=(l(a)h+a l(h))/2.
```
Use analogous c_b,s_b. For the occupied junction Z at AB put
h=XZ, so Z=move(B,X,h,+1)=X+h(c_a(h),s_a(h)).
By subtraction, writing c=c_a(h), s=s_a(h),
```
 FX²=b²(1/4+t_x²),         PY²=a²(1/4+t_y²),
 PZ²=1−2ahc,               FZ²=FX²+h²+bh(−c+2t_x s),
 QZ²=FX²+h²+bh(c+2t_x s).
```
The seven common low lengths are BP,FQ,FX,XZ,PZ,FZ,QZ.
Use FX<FQ, FZ<QZ and XZ<QZ as in
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md):
c≥1/2 and t_x≥−1/(4 sqrt(3)). Neither PY nor any other
distance to Y is assumed to be a low length when Y is vacant.

**Opposed (42).** Y is occupied. Add PY, XY=R and YZ to the
primary low list, using PY<BP and YZ²=R²+h²−2hsR. The primary
variables are a,b,h. For r=AB reconstruct A=move(Z,B,r,+1)
and add its six low lengths to B,P,F,Q,X,Y with the possible
AF mark exception. The last junction is one of
```
 move(A,Z,r',+1),   move(P,X,r',−1),
 move(F,Y,r',+1),   move(Q,Y,r',−1).
```
Here and below r' denotes the chord in that trial. Add its
seven low distances to the previous eight sites other than the
rotation center. All four trials are allowed.

**gapQ (28), gapP (6).** Y is vacant. E immediately precedes F
and H is the occupied junction EF. For the fourth primary
variable d=YH use [0,2], since Y is not a site. With
C=c_b(d), S=s_b(d) we have
```
 H=move(F,Y,d,+1)=Y−d(C,S),
 HQ²=1−2bdC,
 HB²=PY²+d²+ad(−C+2t_y S),   HP²=PY²+d²+ad(C+2t_y S),
 HX²=R²+d²−2dRS,             HZ²=(dC+hc)²+(R−dS−hs)².
```
Add precisely these five low lengths. The strict comparison
HB<HP is valid even without assuming C positive throughout a
box: at any feasible point HQ<1 forces C>0. The PY² on the
right is auxiliary only. Reconstruct A as before, now using H
instead of Y in its six entries. The final point is
move(Q,Y,r',−1) in gapQ with r' in [0,2], or move(P,X,r',−1)
in gapP with r' an actual low chord. Its seven distances to
B,P,F,Q,X,H,Z,A except the rotation center are low.

## Flipped single-mark chart: 12 labels

Read BPCFQ **counterclockwise**, with B,P,C consecutive and
F,Q consecutive. The only diameters are BF,PQ; BQ is marked,
and CQ may be marked. In particular PF is low. X,Y,W,H are
occupied junctions at BP,FQ,PC,EF respectively, with E just
before F.

Use the [one-mark coordinates](../n19-h9-two-second-pair-complete-1358/theorem.md)
for a=BP, b=FQ, u=p/(ab), w=XW. Ptolemy gives 0<u<1 from
D²≤ab+PF. Write
```
 i=(a−ub)/2,  A=(b−ua)/2,  g=sqrt(1−i²),  k=sqrt(1−A²),
 Q=(0,0),  B=(1,0),  P=(1−ai,ag),  F=b(A,k).
```
The scalar A here is not a fifth hull label. Compute
```
 t=(a/2+i)/(l(a)+g),          M=(1+t²)/4,
 X=((ub)²M/2,(ub/2)(l(a)+at/2)).
```
For Y exchange a,b in this computation and reflect the first
coordinate about 1/2. Thus QX²=(ub)²M, with the corresponding
formula for BY². Also PF²=1−2ab(gk−Ai−u),
XY²=1−2 X·(Y−B). Use the one-mark strict comparisons
QX<FX and BY<PY, which need only these four corners and X,Y.

Instead of the earlier continuation on B take
```
 W=move(P,X,w,+1),     BW²=1−2aw(l(a)l(w)−aw/4).
```
The last identity follows in a frame P=0, B=(−a,0),
X=(−a/2,l(a)). The thirteen primary low entries are
```
 BP FQ QX FX BY PY PF XY QW BW FW XW YW.
```
For r=PC reconstruct C=move(W,P,r,+1), giving its six distances
to P,B,F,X,Y,Q with the possible CQ exception. Finally
H=move(F,Y,r',−1) adds seven low lengths to the previous eight
sites excluding F.

## Certificate arithmetic

All primary coordinates start on [0,1] except d in [0,2].
Use p≤1/6. Actual low lengths are in [1/128,1] by the rich
factor-two bound of the preceding reduction. Center chords
and final chords between actual sites start on that closed
interval. A possible AF or CQ mark is omitted as a low value
whenever its squared interval contains one; in the flip chart
a duplicate BP keeps the array size fixed. Otherwise it is
tested as low.

Reject range failures and chains of eight strictly ordered
low lengths by disjoint squared intervals and the indicated
extra edges. On primary entries also propagate zero-based
rank lower bounds: along a strict increase x<y, if 4^k x²<y²
at least k+1 ranks are gained by the factor-two bound. Seven
or more is impossible. Bisections are closed, primary coordinates
bisected simultaneously. The center chord is tried from primary
depth j as indicated, to secondary depth j+2; at that depth
the final chord is tried. A surviving secondary trial permits
further primary subdivision, not acceptance.

| Chart | First center trial j | Maximum primary depth | Final chord depth | Primary leaves |
|---|---:|---:|---:|---:|
| opposed | 6 | 15 | 12 | 41,497 |
| gapQ | 7 | 14 | 13 | 1,960,336 |
| gapP | 7 | 14 | 13 | 1,955,281 |
| flip | 7 | 13 | 12 | 585,586 |

The checker uses outward integer intervals in units of 2^(−34)
with signed 128-bit products; floating square-root seeds are
corrected by integer comparisons. Run with Python 3, GCC C++20
and assertions enabled:
```sh
python3 masks.py ../n19-h9-four-second-pair-nine-center-reduction-1386/receipt.txt > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```
There are 4,542,700 primary leaves and zero unresolved. This
eliminates exactly the stated full-support row, not the entire
four-mark branch.
