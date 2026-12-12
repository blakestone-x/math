# One center mark is impossible for an induced matching

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices
and exactly six spoke centers. Suppose their induced diameter graph
consists of exactly three disjoint edges. Then it is impossible
that exactly one pair of centers has the second-largest distance.

Normalize the second length to one; call a unit pair of hull
vertices a mark and a unit pair meeting a nonvertex a spoke.
Centers are the hull vertices with spokes. Write D for diameter,
p=D²−1, and call lengths below one low. As in [1632](../n19-h9-matching-augmented-junctions-1632/theorem.md),
the matching gives p≤1/3. The seven low lengths lie in [1/128,1),
and successive ratios through one are at most two.

## The last ten rows

Suppose there is exactly one center mark. By
[1647](../n19-h9-matching-one-mark-fourteen-spokes-1647/theorem.md)
there are six marks, fourteen spokes and all ten nonvertices
are supported. By [1649](../n19-h9-matching-one-mark-four-actual-reduction-1649/theorem.md) there are
four actual junctions of the unit disks at the centers.
Thus in the 39-label ledger, 1647 removes the 12 rows with
seven marks (all with four actual junctions), and 1649 removes
the 17 rows with five actual junctions (all with six marks).
Read the remaining ten rows from [1644's ledger](../n19-h9-matching-outside-fan-1644/replay.txt)
in clockwise hull order 0,…,8.

```
                    Six active          Eight active
 number of rows     8                   2
 noncenters         0,1,5               0,2,5
 diameter pairs     26 37 48            15 16 26 37 48
 required marks     04 05 15 16         04 05 25 27 58
 further marks      one of 25,58        one of 14,36
                    one of 27,36,38,47
 vacant slots       46 82               13 46
```

Here active means incident to a diameter; the slot for successive
centers is vacant if the corresponding junction is not occupied
by a nonvertex. In the first column reflect the indices by
i↦1−i modulo nine and the picture if needed so 25 is marked.
This swaps 25 with 58 and preserves the other prescribed sets.
In 1644's slot indexing this is vacancy word 25 for the
first column, 02 for the second (center lists 234678 and
134678 respectively, indexed from zero). Both have occupied
slots 67 and 78. Use these names:

```
 hull          8 0 1 2 3 4 5 6 7
 Six active    A E F B M C X Q R
 Eight active  A E B F M C X Q R
```

The clockwise center order is A,B,M,C,Q,R. The intersection of
the six center disks has positive short arcs in this order.
At the junction for oriented side UV the outward normals and
hence the opposite contact directions turn clockwise from U
to V, so the right-hand intersection is used. With rot positive
quarter-turn and c(v)=sqrt(1−v²/4), write
```
  junction(U,V)=(U+V)/2−c(|UV|)rot((V−U)/|UV|),
  turn(H,v)=(1−v²/2)H+v c(v)rot(H),
  chord(v,w)=v c(w)+w c(v).
```
Here turn rotates by 2 arcsin(v/2); chord combines two successive
angular chords. We also use
```
       opp(v,w)=1−2vw(c(v)c(w)−vw/4).
```
For two unit vectors meeting at angle 2 arcsin(v/2), take the
point at distance w from the origin in the direction obtained
by turning the first vector through arccos(w/2) **toward** the
second, possibly past it. Its squared distance to the second
unit vector is opp(v,w), by expanding the cosine difference.

Throughout take X=(0,0), E=(1,0), z=EF, s=XC, t=XQ.
Since XF=CE=1 and triples X,E,F and X,E,C are clockwise,
```
           F=turn(E,−z),     C=(s²/2,−s c(s)).
```

## Six active

The parameters are b=FB, t,s,z. The unit directions XE,XF,XB
are in clockwise order in a sector below 60° since EB is low.
Since FQ=1, the clockwise triple X,Q,F gives
```
 BE=chord(b,z),   B=turn(E,−BE),
 Q=turn((t²/2,t c(t)),−z).
```
Computing BQ² gives p=2bt(c(b)c(t)+bt/4). Use the nine low
lengths FB,BE,CQ,EF,XC,XQ,BC,FC,EQ, with the last three squares
opp(BE,s),opp(z,s),opp(z,t).

1. X belongs to the unit circle at B and is low to all five
   other centers. Although a hull vertex, it is on the open
   arc at B. The junction W at BM follows X clockwise on this
   arc. For h=XW put W=B+turn(X−B,−h). Its squared distances
   to E,F are opp(BE,h),opp(b,h) by the same angle formula.
2. For r=BM put M=W+turn(B−W,−r) by contact order at W.
3. Add L=junction(M,C).
4. For G=D(Q−M)/|Q−M| take R=M+turn(G,−y). The turn from
   MQ to MR is clockwise by strict hull order; it is acute
   because QR<1<MR. Thus the chord y of directions in [0,2]
   has y²≤2.
5. Add J=junction(Q,R).
6. By counterclockwise C,E,A take A=C+D turn(E−C,v).
   Here v is a chord of directions in [0,1] because
   AE²=(D−1)²+Dv²<1.

All W,L,J are occupied by nonvertices. Append distances to
all earlier sites as low except the unit contacts WB,MW,LM,LC,
JQ,JR, diameters RM, AC and possible marks MQ, RB, RC, MA.
For G use the actual MQ, including a possible unit length.

## Eight active

The parameters are a=AE, t,s,z. The unit directions XA,XE,XF
are clockwise within 60° by AF low. Thus A=turn(E,a),
AF=chord(a,z), and AC² gives p=2as(c(a)c(s)+as/4).
Set
```
 f=(t−p/t)/2,     V=fF+sqrt(1−f²)rot(F),
 Q=tV,            hb=sqrt(1+p−t²/4),
 B=(t/2)V−hb rot(V).
```
Indeed FQ=D fixes F·V=f, with X,F,Q counterclockwise.
XB=BQ=D fixes the projection t/2, with X,Q,B clockwise.
By expressing F in this same frame,
```
          BF²=(p/(2t))²+(hb−sqrt(1−f²))².
```
Use AE,AF,EF,XC,XQ,CQ,BC,FC,EQ,BE,BA,AQ,BF, allowing
BC to be marked, with FC²=opp(z,s). The alternative center
mark MQ is not needed.

1. Here FR=FX=1. By clockwise F,X,R, take
   R=F+turn(X−F,−h) for h=XR. Distances to the earlier
   sites except F are low.
2. Add the two occupied junctions at RA and QR. Require low
   distances from each to A,B,C,Q,X,E,F except the defining
   contact with A or Q respectively. No mutual test or M
   placement is required.

## Arithmetic and coverage

When an optional mark square could equal one, use a duplicate
of a known low instead: BM² for the six-active extensions and
AE² for the eight-active core. This is a relaxation, not an
assumption on which marks coexist. The other measured pairs
are low by the listed incidences and actual double supports.
There are at most 9+5+6+6+8+8+10=52 entries in the first chart
and 13+6+12=31 in the second, with 80 and 56 slots respectively.

Clip measured low squares to [1/16384,1]. In the six-active
chart also use the [full-support weak gap](../n19-h9-matching-full-support-weak-gap-1590/theorem.md)
to bound each low length below by
(sqrt(3+4p)−sqrt(3))/2. All ten nonvertices have spokes and
the induced matching is exact, as required. The smallest
listed upper endpoint bounds the first low square above.
From a bound H the next is at most 4H and at most each upper
endpoint of a listed interval starting strictly above H, since
its rank must be later. The seventh bound must cover all
lower endpoints and four times that bound must reach one.

Chord parameters that are site distances use [1/128,1]. Require 3p≤1.
Clip unit direction components and f to [−1,1], components
of G to [−2,2], MQ² in the six-active chart to [1/16384,1].
Endpoints in the interval arithmetic are integers in units
of 2^−34. Products and positive reciprocals round outward
using signed 128-bit intermediates and C++20 signed right
shifts. Integer comparisons correct square-root seeds to
enclose the square root of the nonnegative part. Bounds
below 2^61 in magnitude on narrowing leave sums and differences
in signed 64-bit range.

Bisect the four primary intervals together to depth 14
(six active) or 12 (eight active). At primary depth d≥5
try h by binary subdivision through depth d+1. In the
eight-active chart add the junctions at h leaves. In the
six-active chart when d≥8, try r at h leaves through depth
d+1 and add L. At r leaves for d≥9 try y in [0,2] through
depth d+2, adding J at y leaves. When d≥12 at these same leaves
try v in [0,1] through depth d+1. Retain endpoints. An
extension allowing survival permits deeper primary subdivision;
rejection requires exhausting all alternatives.

With assertions enabled:
```sh
g++ -std=c++20 -O3 six.cpp -o six
g++ -std=c++20 -O3 eight.cpp -o eight
./six > actual.txt
./eight >> actual.txt
diff -u replay.txt actual.txt
```
The extra counters W,M,R,A or R count extension boxes visited.
All 9,080,221 six-active and 1,138,876 eight-active terminal
primary boxes close. This excludes the one-center-mark case,
not other center-mark counts or the nine-hull setting at large.
