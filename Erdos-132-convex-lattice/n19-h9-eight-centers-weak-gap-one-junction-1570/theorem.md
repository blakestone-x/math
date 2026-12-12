# Eight or more marks and the weak gap: at most one occupied junction

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices and eight centers, suppose there are at least
eight marks. Under the weak gap at most one junction is
occupied by a nonvertex.

Consequently at **twelve spokes**, the gap must be strict and
at least one nonvertex must be unsupported. This is a
reduction, not an exclusion of twelve spokes.

## Counts

Normalize the second-largest length to one. A mark is a unit
hull pair and a spoke a unit pair from a hull vertex to a
nonvertex. Write D for diameter, p=D²−1, m for minimum,
s for spokes and e for marks. The weak gap is

    m ≥ w(1),    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

The strict gap is m<w(1). Label the strict hull cyclically
0,…,8, with centers 0,…,7 supplying the spokes, and T=8.
As in [1566](../n19-h9-eight-centers-thirteen-spokes-excluded-1566/theorem.md),
all ten nonvertices are pairwise low (below one); each
is low to all hull vertices other than its unit supports.
We use only that every **center** supplies a spoke, not
that every nonvertex receives one. The intersection of the
eight closed center unit disks has its positive short arcs
in center order. A supported nonvertex lies on an open arc
(one support) or at a junction (exactly the two consecutive
supports). The seven low lengths belong to [1/128,1),
each with a successor at most twice as large. There are
at least twenty unit pairs, so e≥20−s.

With **at least six marks**, 1566 gives s≤12. In particular
this applies here. Under the weak gap, [1560](../n19-h9-eight-centers-thirteen-spokes-seven-hull-marks-1560/theorem.md)
gives at most two occupied junctions for s≤12. Below we
exclude exactly two, using e≥8.

At s=12, let t be the number of unsupported nonvertices.
Counting spokes gives 2+t junctions and 8−2t singles.
Thus e≥8, so the weak gap is impossible. Full support
would force that gap by
[1537](../n19-h9-eight-centers-full-support-weak-gap-1537/theorem.md).
The remaining necessary counts are therefore

| t | Junctions | Singles |
|---:|---:|---:|
| 1 | 3 | 6 |
| 2 | 4 | 4 |
| 3 | 5 | 2 |
| 4 | 6 | 0 |

## Two-junction scan

Use the exact graph and mark rules of 1560. Generate
diameter sets G with all centers active, disjoint diameters
crossing, at most two center partners per vertex, and
only T allowed as an intermediate diameter neighbor in
the radial fan. The broad packing bound p<.335 applies to
every graph as in 1537. Every flank (the two center
partners at one vertex) is vacant: with their separation
h<1, an occupied flank gives distance w(h)<w(1).
Choose all pairs of remaining junctions among
01,12,…,67,07; call the occupied set J. For complete
mark sets M of sizes 8 through 10 retain the diagonal
and radial conditions: disjoint noncrossing diameter and
mark require two diameter diagonals, two such marks at
least one. Only T can be an intermediate marked neighbor
in the radial high list. Inactive T with two marks must
hit a vacant pair. These give 2,736 labels.

The following **local** tests use earlier incidence
functions with the new J, not the earlier conclusions on
different populations of junctions.

1. Apply 1560's classify, excluding 2,447 labels. The
   vacancy, diameter packing, ordered high lists, precise
   junctions, strict sides where needed and automatic
   unshared contact tests remain those of 1560. No full
   perimeter chart or flank case is selected. As in 1560,
   where a doubly marked inactive T is added as a genuine
   junction, it is not among the measured hull letters.
   The new split test there uses exactly BP,QR within
   six letters and the unshared F,K spokes.
2. Apply [1562](../n19-h9-eight-centers-thirteen-spokes-equilateral-subcases-1562/theorem.md),
   excluding 154 labels. With doubly marked inactive T,
   its three-site augmented set is used only with T outside
   all measured hull letters. T lies on the two marked
   circles and is low to all other centers and every
   nonvertex. This also permits the following modes not
   selected in 1562's own augmented pass:
   * 1513 halfD and new2. The required center contacts
     are unshared in the word by the augmented-set test.
     The new2 width restriction from a strict hull side
     remains true for T itself, since the whole closed
     hull lies in that side's supporting half-plane.
   * 1534 mode 1. The hull apex and its diameter partner
     are letters distinct from T. The two required
     junctions have both supports among the letters, so
     the extra partner is low to either, including T
     when used.
   The opposite and other transfers in 1562 use their
   stated local guards; its two equilateral tests use
   only the real J.
3. Apply [1564](../n19-h9-eight-centers-thirteen-spokes-apex-chain-1564/theorem.md)
   on J, excluding 87 labels. This needs just BP occupied,
   the listed high pairs and packing, with the extra
   letters and availability checks in the specified
   modes. In particular available letters still supply
   real spokes.

All completion tests count **nonvertices**, not supported
sites. Omitting measured nonvertices or an additional T
leaves at least the stated number, with the same low or
unit bounds. The unit-anchor test of 1564 still has nine
nonvertices other than X. Thus none of these transfers
uses the number of singles.

## Last 48 labels

All have eight marks. Read every cyclic order after
reflection if necessary.

**Spanning path (6).** After cyclic relabeling of the
nine hull vertices the complete high lists are

    G 04 05 15 16 26 27 37 38
    M 03 06 14 17 25 28 36 48.

Use the polynomial and strict-side exclusion of
[1488](../n19-h9-nine-centers-twelve-spokes-p9-excluded-1488/theorem.md).
The graph, not a nine-center assumption, gives its
alternating angles, polynomial and low palette bounds.
In its diameter-one units the first root bracket is
impossible and the second forces every squared length
above .087. A double contact on a strict hull side gives
a smaller squared length by the final argument there:
the seven flank sides give distance below .13, the
two others squared distance below .223²+.04². Here
there really is a double contact on a strict side, as
at least one of our two different occupied pairs is not
07 in the **original** center labeling.

**Chain transfers (10).** Apply the two local chain tests
of 1566 (eight chain0, two chain1). The scanner checks
the four-edge induced matching, entire high lists on the
words and BP,YF plus, in chain1, KY. Allow inactive T
with two marks as a junction only outside all measured
hull letters. As above its distances are correct and the
anchors still leave at least eight nonvertices. In
particular chain1's additional hull letter is not a
support of either anchor.

The other 32 labels take three new numerical tests.
Renumber **only the centers** 0,…,7 in clockwise order.
In each list G is the entire diameter set, M₀ the
entire mark set among centers. T's marks are not needed.
The checker tests rotations and reflections, with the
following patterns:

| Test | G | M₀ | J | Count |
|---|---|---|---|---:|
| path | 03 04 14 15 26 37 | 05 13 16 25 27 36 47 | 12 67 | 24 |
| extra | 04 15 26 37 | 03 05 14 25 27 36 47 | 12 34 | 4 |
| unit | 03 04 15 26 27 | 02 05 14 16 25 37 | 01 56 | 4 |

Write L(r)=sqrt(1−r²/4), R(v,z)=(1−z²/2)v+z L(z) Iv
for counterclockwise quarter-turn I. For clockwise
center order at a junction write

    j(A,B)=(A+B)/2−L(r) I(B−A)/r,      r=AB.

This selects the right-hand intersection by the turn of
the disk normals. The same formula gives a hull letter
at unit distance from A,B when the three make a clockwise
triangle, without implying that a junction is occupied.

### Path

Follow the diameter path 5,1,4,0,3,7. Its three
three-step chords 05,13,47 are unit. As in 1566's
path argument the signed directions, flipping every
second edge, turn counterclockwise: at each interior
vertex the successor precedes the predecessor in the
clockwise fan by this order. All four turns are in
(0,π/3), since the opposite chords are low. For
successive turns u,v the squared three-step chord
divided by D² is 3−2 cos u−2 cos v+2 cos(u+v),
symmetric and strictly decreasing in either variable
since 2u+v,u+2v<π. Thus the turns alternate α,β,α,β.
Set a=2 sin(α/2), b=2 sin(β/2). Then

    f=1−2ab(L(a)L(b)−ab/4),     D=1/sqrt(f).

Start at the origin with vector (D,0); add the vector
with alternating signs starting positive, rotating
the vector by R with chords a,b alternately. Recover
the other two centers by 2=j(5,7), 6=j(1,3) from the
unit pairs and clockwise triples. Require 26² to meet
D². Add the actual junctions j(1,2), j(6,7).
Among these ten sites 45−6−7−4=28 pairs are low.
Eight strictly disjoint squared intervals already
contradict the palette.

### Extra

Use the clockwise word B,P,K,Y,F,Q,R₀,A = 4,3,2,1,0,7,6,5.
Take the full-pair frame of chain1 in 1566 with R₀
in place of its letter R. The six primary hull letters
B,P,K,F,Q,R₀ have just the high list BF=PQ=KR₀=D,
BQ=PF=PR₀=KQ=1. X is the BP junction and the four
induced matching edges give p<.172 as there. Set
a=BP, b=FQ, g=PK, h=QR₀=p/g, p=ab, and use the
same eleven initial lows and strict FX<b. Also
A=j(K,F) by AK=AF=1 and order. Include its five
lows to B,P,Q,R₀,X.

Unlike chain1, **BY is one**, KY is occupied and
YF need not be. Set Y=A+D R(K−A,z) with |z|≤3/2
since KY²=(D−1)²+D z²<1. Require BY² to contain
one; include Y's six lows to P,K,F,Q,R₀,X.
Take U=j(K,Y) and append the seven lows to
B,P,F,Q,R₀,X,A. Use the two-anchor completion of
1566 on X,U with eight other nonvertices. The source
variable T in extra denotes Y, not the sterile vertex.

### Unit

Take the **counterclockwise** chain B,P,K,F,Q,R₀
of 1560 split, indices 0,1,2,4,5,6 in the displayed
pattern after reflecting the whole figure. The high
list is BF=PQ=KR₀=D, BQ=PF=PR₀=KQ=1, and in addition
**BK=1**. Use actual junctions X at BP and W at QR₀.
F and K each have a spoke, unshared within the six
because the only occupied pairs are BP,QR₀. Use one
from each, in that order.

Use 1560's split coordinates, four width charts and
seventeen primary entries with exactly one change:
require BK² to contain one and omit it from the low
list. There are sixteen primary lows. In particular
the parallel bases still follow from the two separate
full pairs, neither of which contains both B and K.
For each selected center S with diameter partner O in
the word, extend by S+R(O−S,z)/D, |z|≤1 as the
squared distance to O is (D−1)²+D z²<1. Include
every distance to earlier points except S. The
three-site completion of 1560 uses X,W and the latest
spoke site; seven other nonvertices are necessary.

## Exact replay

With Python 3.10+, GCC C++20 and assertions enabled in
a checkout with the cited sibling folders:

    python3 -B scan.py > actual.txt
    for n in path extra unit; do
        g++ -O3 -std=c++20 "$n.cpp" -o "$n"
        ./"$n" >> actual.txt
    done
    diff -u receipt.txt actual.txt

Use --ledger for all assignments or --last for just
the last 48 plus totals. After profile the edge lists
are diameters, occupied pairs, marks. In the last stage
1488 and the three new tests give the original labels
in local numerical order, chain0/1 in 1566 word order.

As in 1566 use outward 2⁻³⁴ integer arithmetic with
signed 128-bit products and corrected roots, clipping
low denominators to [1/128,1]. Coordinates and signed
directions may be clipped to [−2,2] as D<2 and the
origin is a site. Use closed halves throughout.

* Path: bisect a,b in [0,1] through depth 18, clipping
  f to [1000/1335,1]. Counts give open, initial rejection,
  diameter mismatch, low bounds and disjoint palette
  leaves.
* Extra: bisect a,b,g in [1/128,1] through depth 16,
  trying z through depth i+2 from primary depth i≥8.
* Unit: use the four charts of 1560 for BP,FQ,PK,QR₀
  divided by their maximum: (1,uv,u,v), (uv,1,u,v),
  (u,v,1,uv), (u,v,uv,1). Bisect maximum in [1/128,1]
  and u,v in [0,1] through depth 13. From depth i≥7
  try the first spoke parameter through depth i+2,
  and the second through depth 13.

Extra and unit use the weak and low bounds, strict comparison
walks and factor-two rank tests as in 1560. Subdivision
of a rotation restarts from its pre-extension data.
Apply completion at terminal extension intervals: seven
strictly disjoint squared low intervals in greedy upper
endpoint order cover the palette and the first contains
m². Try all 49 squared-radius pairs and both signs
about the anchor line. Require possible low or unit
distance to each of the six primary hull letters, and
low distance to the third site in unit. Decline on
insufficient intervals or denominator bounds, or if a
viable box lacks certified diameter below m. Otherwise
count each box at most once. Extra and unit lines give
open, bounds, strict-order, rank-gap and failed-extension
primary leaves; unit adds completion rejection counts.
All open counts are zero.
