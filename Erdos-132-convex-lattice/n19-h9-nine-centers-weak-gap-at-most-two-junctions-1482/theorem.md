# Nine centers under the weak gap: at most two occupied junctions

**Theorem.** Suppose an exactly-nine-distance counterexample to
Erdős–Pach #132 on nineteen points has nine strict hull vertices,
each a center. Normalize the second-largest distance to one,
write D for the diameter, m for the minimum, and p=D²−1. Under
the weak gap
```
              m ≥ w := sqrt(3/4+p)−sqrt(3/4)
```
there are at most **two occupied junctions**, hence at most
**twelve spokes**. In particular, thirteen spokes require a
strict gap and at least one unsupported site.

This does not exclude two junctions under the weak gap or
thirteen spokes under the strict gap.

## Incidences and the larger junction counts

Use [1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md)
for the nine-center setup: a mark is a unit pair on the strict
hull, a spoke a unit pair between a hull vertex and a nonvertex.
A center has at least one spoke. Among the ten nonvertices,
the t unsupported sites have no spokes, while the others lie on
the boundary of the intersection of the nine unit disks about
the centers in cyclic order. Exactly j have two supports, at
the occupied junctions between consecutive center arcs; all
others there have one. Thus s=10−t+j spokes occur. All pairs
among nonvertices have low lengths (below one); the seven low
levels are in [1/128,1) with consecutive ratios up through one
at most two. At least twenty pairs have each length except D.
By [1478](../n19-h9-nine-centers-at-most-thirteen-spokes-1478/theorem.md),
s≤13 and there are at least seven marks.

The diameter graph G has all degrees one or two, disjoint
edges crossing. A pivot (degree two) has consecutive partners;
their pair is its flank. Under the weak gap every flank is
vacant: at a flank of length h<1 the junction is at distance
sqrt(D²−h²/4)−sqrt(1−h²/4)<w from the pivot.

* For j≥6 retain any six occupied junctions and use the
  six-retained test of 1452. It treats omitted junctions
  only as omitted, not necessarily vacant. For j=5 use its
  five-retained test, with the weak gap explicitly supplied
  here for its smaller packing clip. Both use at least six
  marks, not an exact number or a single-site count.
* For j=4 take the four actual occupied junctions, not a
  subset of a larger list. Use the eight hundred eight
  labels with at least seven marks in
  [1469](../n19-h9-nine-centers-six-marks-fourteen-spokes-72-labels-1469/theorem.md)
  (722 with seven, 86 with eight). Its graph and mark
  enumeration includes every five-vacancy set containing
  all flanks. Its tests use the indicated high pairs, actual
  junctions, absence of specific second supports, and existence
  of a spoke at each center. None uses the support of every
  nonvertex. In particular the further contacts in autoQ,
  D and unit need not be singles. The weak gap supplies
  all small clips used there, and the seven low levels are
  unchanged. Thus the incidence searches apply, not the
  fourteen-spoke hypothesis of the theorem of 1469.

It remains to exclude j=3.

## The three-junction ledger

Cyclically label the centers 0 through 8. As in 1452 generate
graphs of degree one or two with disjoint edges crossing, keeping
the least labeling up to rotation and reflection. Choose the three
occupied junctions outside the flanks, with no further symmetry
reduction. Take every mark subset of size seven through nine
satisfying the diagonal and fan conditions: disjoint noncrossing
mark and diameter require two diameter diagonals, two such marks
at least one. In the radial list of diameter and mark neighbors
no mark is intermediate, giving at most two incident marks per
vertex. No marks are dropped to force a template.

There are 776 labels (696 with seven marks and 80 with eight).
The following inherited tests cover 722. Use either orientation;
the code checks the high pairs within each word, not just their
presence as a subset. A full pair BPFQ has BF=PQ=D, BQ=PF=1,
P immediately after B and Q immediately after F.

* ArmP, armQ and wing are exactly the three-junction words
  of 1452, including a continuation to a center outside the
  measured word. Front and flip use the three-junction words
  with PF low and four disjoint diameters inducing at most
  five diameter edges (sparse four, p<.21). Short, autoQ,
  chain0 and chain1 use only G=04 05 16 27 38, where the weak
  gap gives p<1/6 as in
  [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md).
  In particular autoQ uses the actual FQ vacancy, both occupied
  AB,BP and the presence of F,Q spokes with no second support
  in the word. The chain tests use actual FQ and BP or PK.
* D and unit are the two full-pair tests of 1469 with both
  bases occupied and an extra center without occupied junctions
  in the word. The unit version uses only the same last G.
  For D, four disjoint diameters inducing at most six diameter
  edges are checked for every label, so p<1/4 as in 1469.
* HalfD, halfU, fork0 and fork1 use
  [1476](../n19-h9-nine-centers-fourteen-spokes-45-labels-1476/theorem.md).
  Both half versions check sparse four and the required absence
  of second supports at E. Fork uses the last G and the specified
  pair of occupied junctions. Fork0 checks that T has no occupied
  junction in the word; its extension is a unit rotation based
  on TE=1.
* Marked checks the eight distinct letters of 1478, in particular
  the fourth crossing diameter, the at-most-five induced diameter
  edges, the immediate predecessor A, and precisely BP,EF
  occupied on the measured six centers. This ensures that the
  Q and A contacts used there have no other supports there.
  AF is never required low.

These local arguments use no other occupied junction or total
number of supported sites. Next we exclude the 54 remaining
labels. Letters below are local to the new tests. Let J denote
counterclockwise quarter-turn and write
```
   l(x)=sqrt(1−x²/4),    T(v,x)=(1−x²/2)v+x l(x) Jv.
```
T rotates by signed angle 2 asin(x/2).

## Two consecutive full pairs

Use B,P,K,F,Q,T counterclockwise (the letter T in a word denotes
a vertex). BPK and FQT are consecutive triples. The only high
hull pairs among these six are
```
       BF=PQ=KT=D,      BQ=PF=PT=KQ=1.
```
Four disjoint diameters inducing at most five diameter edges
give p<.21 by 1431. Write a=BP,b=FQ,c=PK,d=QT. As in the chain
frame in 1431, reflection in the perpendicular bisector of the
first base interchanges the opposite base endpoints, hence
ab=cd=p. With P=(0,0), Q=(D,0), put
```
    e=((a+b)/2,l(a−b))/D,      f=((c+d)/2,−l(c−d))/D,
    B=P+a e,    F=Q−b e,       K=P+c f,     T=Q−d f.
```
The signs follow from the cyclic order, and BQ=KQ=1 fixes
the horizontal components. The possible contacts used are
```
    X=P+(a/2)e−l(a) Je     at BP,
    Y=Q−(b/2)e+l(b) Je     at FQ,
    U=P+(c/2)f+l(c) Jf     at PK.
```
The perpendiculars point to the interior of the hull at each
side. X is always present, so b≤2a: in the full pair, separation
of the parallel bases is l(a−b) whereas X lies l(a) from BP
inside the hull; l(a)≤l(a−b). This is the closed clip of 1478.

Use all low lengths among the six vertices and the indicated
junctions, omitting just the seven high hull pairs and two
unit spokes per indicated junction. In each row, the table
lists **all** occupied junctions on pairs of these six centers.

| Test | Labels | Junctions | Further sites |
|---|---:|---|---|
| new0 | 20 | X,Y,U | none |
| new1 | 8 | X,Y | a hull vertex C with KC=D |
| new2 | 16 | X,U | Q- and F-contacts in order |
| new3 | 6 | X | Q-, F-, then K-contacts |

For new1 require all other distances from C to the six hull
letters low. Also CX,CY are low: those sites already have two
supports. Use C=K+T(T−K,z), |z|≤1, since CT=D|z|<1.
For new3 the last G above is required, giving p<1/6.
For new2 and new3 take any indicated spokes. A contact at a
center W in the list has no second support among the six,
since no occupied junction there involves W. It is distinct
from each previously chosen contact for the same reason.
For its paired diameter endpoint V use
```
               W+T((V−W)/D,z),        −1≤z≤1.
```
The squared distance to V is (D−1)²+D z²<1, giving the range.
Append all distances from each further site to those already
present except to its defining center, for C as well as contacts.

## Full pair with AF marked (new4, four labels)

Here the clockwise hull word ABPFQ has ABP and FQ consecutive.
The only high pairs are BF=PQ=D and BQ=PF=AF=1. Only AB and
BP are occupied within this word. An induced matching of four
diameters gives p<43/250 by 1431. Put a=BP,b=FQ,g=AB:
```
 B=(0,0),    P=(a,0),     L=l(a−b),      p=ab,
 F=((a+b)/2,−L),   Q=((a−b)/2,−L),   X=(a/2,−l(a)),
 u=(p/g+g)/(2D),   v=(uF−sqrt(1−u²) JF)/D,
 A=g v,            Z=A/2+l(g) Jv.
```
The contact X at BP again implies b≤2a. Since AF=1, the
projection of v on BF is u and BA lies clockwise from BF
in the fan at B. The inward perpendicular at AB is Jv, so Z
is its occupied junction. Use the eleven low lengths
AB,BP,FQ,FX,AP,AQ,AX,XZ,FZ,PZ,QZ. Add contacts at F, then Q,
using the same unit-rotation formula with V=B,P respectively.
Both are available and distinct with no second support in this
word, by the displayed occupancy. Include all distances from
each to the earlier sites except its own support.

## Replay

Use Python 3.10+ and GCC C++20 with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -O3 -std=c++20 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
python3 masks.py --ledger > ledger.txt
```

The optional ledger gives G, marks, occupied junctions (read
in pairs), chart, word, and continuation where used. New0–3
print BPKFQT with C appended for new1; new4 prints ABPFQ.

For new0–3 take h=max(a,b,c,d) in [1/128,1], u,v in [0,1].
The four lists for (a,b,c,d)/h are
```
 (1,uv,u,v), (uv,1,u,v), (u,v,1,uv), (u,v,uv,1).
```
These cover all ties and positive widths since ab=cd. The
smallest width is huv. Bisect all primary coordinates together
through depth fourteen. New4 uses a,b,g in [1/128,1] through
depth fifteen. Start the first extension at primary depth
j≥7 (new4: j≥6) using depth j+2. Each further extension uses
depth thirteen, starting at the previous terminal intervals;
new3 uses the K-contact only for j≥13. All extension intervals
start at [−1,1]. A possible extension permits further primary
subdivision, never a rejection. A failed extension requires
all its subintervals excluded.

Use outward intervals and the low-length rank test of 1478:
scale 2^34 with signed 128-bit products and exact correction of
square roots. Reject disjoint low bounds, eight strictly ordered
low lengths, or impossible rank gains by successive factors of
four on squared levels up to unit rank seven. Impose the lower
bound w on all extension low lengths and the new0–3 primary
lengths. Comparison slots are fixed by the chart and stage;
inheriting strict comparisons in each extension therefore
preserves the letter pairs.

The numerical rows give test number, width case, then open,
bounds, chain, gap and extension leaf counts. The new primary
leaf totals are 215,142; 251,787; 384,157; 572,891; and
211,569 respectively. All 1,635,546 leaves close.

## The thirteen-spoke consequence

Under the weak gap j≤2 now gives s≤12. Suppose s=13 and all
ten nonvertices supported, so the gap must instead be strict.
Apply the local minimum rules of
[1458](../n19-h9-nine-centers-fourteen-spokes-no-one-unsupported-1458/theorem.md),
not its fourteen-spoke enumeration. The three-isolated-path
graphs permit only six marks by the diagonal check there.
Otherwise at most one minimum pair is within the hull and
the strict gap gives m<.163. Mixed minimum pairs form a matching
of size at most nine, and among the ten supported nonvertices
only polygon sides can be minimum. To reach twenty minimum
pairs requires all ten sides and nine mixed pairs. From any
mixed hull endpoint follow its minimum pair then at most five
polygon sides to a contact of that center. This joins a unit
pair in at most six minimum steps, contradicting 6m<1. Thus
at least one unsupported site is necessary.
