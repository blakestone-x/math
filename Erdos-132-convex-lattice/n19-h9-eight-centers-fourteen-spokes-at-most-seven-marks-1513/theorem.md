# Opposite contacts on a chain force at most seven marks at fourteen spokes

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices, eight centers and fourteen spokes, there are six or
seven marks. Of the 1,790 necessary labels of
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md),
1,048 remain after these tests: 1,016 at six marks and 32
at seven. This does not claim realizability or close the row.

## Incidences and transfers

Keep 1512's cyclic hull labels 0 through 8, with 8 the sterile
vertex (no unit contacts to nonvertices) and the other eight
the centers. Normalize the second length to one. A mark is a
unit hull pair, a spoke a unit from a center to a nonvertex.
All ten nonvertices are supported: six at single contacts
and four at junctions of successive center arcs of the disk
intersection of 1512. A junction has precisely its two
stated supports. Here **only** the original four nonvertex
junctions are counted as occupied; never use vertex 8 as a
site on an arc. Distances among nonvertices and from 8 to
nonvertices are low (below one). The seven low lengths lie
in [1/128,1); each length below the diameter D has a successor
at most twice as large. With p=D²−1 the minimum satisfies

    m ≥ w = p/(sqrt(3/4+p)+sqrt(3/4)).

The scanner tries both orientations, requiring all listed high
hull pairs on each word and no others. Each word uses four
disjoint diameter edges inducing at most five edges, so p<.21
by sparse packing as in 1512. This is a test of the whole
diameter graph, not a requirement on letters in the word.

* **halfD and halfU (112 and 318).** In counterclockwise order
  B,P,E,F,Q, take BF=PQ=D, BQ=1, and BE=D or one respectively.
  Use occupied BP,FQ and no occupied E junction with another
  of the five centers. These are the two half tests of
  [1476](../n19-h9-nine-centers-fourteen-spokes-45-labels-1476/theorem.md).
  E is a center, so its required extra spoke exists and goes
  to a site low to the other four, distinct from both used
  junctions. The one-mark frame requires just cyclic order
  and the occupied junctions, not adjacency in the strict
  hull or a ninth center.
* The other tests use counterclockwise B,P,K,F,Q,R with
  BF=PQ=KR=D, BQ=PF=PR=KQ=1. Require BP occupied and FQ
  a side of the strict hull. Thus for a=BP, b=FQ we have
  b≤2a by the hull-side containment of
  [1482](../n19-h9-nine-centers-weak-gap-at-most-two-junctions-1482/theorem.md).
* **new2 and new3 (52 and 169).** Use the corresponding chain
  tests in 1482 with R in place of its T. Within the six
  letters the only occupied junctions are BP,PK for new2,
  and BP alone for new3. Q,F,K must be centers. Thus the
  successive extra Q,F contacts and, for new3, K contact have
  no second supports within the six. They are distinct from
  the prescribed junctions and one another. New3 uses
  [1483](../n19-h9-nine-centers-strict-gap-required-1483/theorem.md)
  with p≤43/250: require an induced matching of four diameter
  edges, or diameter degrees eight ones and a two, giving
  p<1/6 under the weak gap by 1399. The signs in both frames
  require only the indicated order, not consecutiveness of
  all six letters. Their only extra base-width bound comes
  from FQ being a hull side. R need not be a center: no
  contact at R is used.

## Across: the two outside bases

On the remaining test require the same chain, with BP and QR
occupied, PK and FQ both **strict hull sides**, F a center
without a shared junction with any other letter, and diameter
degrees eight ones and a two. Thus p<1/6 as above. Use any
F-spoke; its endpoint U is distinct from both junctions and
low to the other five letters. No K-spoke is required.

Use the frame of 1482. Put c=PK, d=QR, l(x)=sqrt(1−x²/4),
and write J for counterclockwise quarter-turn. The two full
pairs give ab=cd=p, with parallel bases in each pair.
For P=(0,0), Q=(D,0), use

    e=((a+b)/2,l(a−b))/D,    f=((c+d)/2,−l(c−d))/D,
    B=P+a e,  F=Q−b e,  K=P+c f,  R=Q−d f.

Indeed BQ=KQ=1 gives the horizontal projections, and B,K
lie on opposite sides of PQ by order. The junctions X at
BP and W at QR have coordinates

    X=P+(a/2)e−l(a) Je,     W=Q−(d/2)f−l(d) Jf.

In each case the sign chooses the left of the directed
chord (BP or QR) in counterclockwise order, as follows
from the turn of the two outward disk normals there. X
lies l(a) above the BP line towards FQ, whose separation
from BP is l(a−b). The hull-side condition at FQ forces
l(a)≤l(a−b), i.e. b≤2a. Applying the same argument at
the opposite end to W gives c≤2d. Both allow equality.

Use these seventeen low lengths:

    BP FQ PK QR BK BR FK FR FX QX KX RX BW PW KW FW XW.

Extend by U=F+((1−z²/2)(B−F)+z l(z) J(B−F))/D,
−1≤z≤1 since BU²=(D−1)²+D z²<1. Append all seven
distances from U to the six hull letters excluding F,
and to X,W. In the source G,H denote K,R respectively.

### Completion in a rotated frame

Apply the finite-palette rule of 1512 at a terminal
extension. If seven pairwise disjoint low squared-length
intervals are found by sorting by upper endpoints and
greedily accepting strictly separated ones, all low squared
distances lie in them and the first contains m². Eight
already reject. With fewer than seven do not use this rule.

For each of the seven other nonvertices Z let b₀=XW and
v=(W−X)/b₀. For r=XZ², t=WZ² use all 49 ordered interval
pairs and both signs in

    y=(r−t+b₀²)/(2b₀),     Z=X+y v ± sqrt(r−y²) Jv.

Require the radicand not strictly negative, allowing zero
on a crossing. Require ZU² to meet a low interval and all
six squared distances from Z to the hull letters to meet
a low interval or contain one. If a positive lower bound
for b₀ is unavailable or any surviving box lacks a certified
diagonal strictly below m, decline the test. Otherwise each
box can contain at most one Z; fewer than seven boxes are
impossible. No equalities are inferred from overlaps.

## Reproduction

Run Python 3.10+ and GCC C++20 with assertions enabled:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/masks.py --open > input.txt
    python3 -B scan.py < input.txt > actual.txt
    g++ -O3 -std=c++20 across.cpp -o across
    ./across >> actual.txt
    diff -u receipt.txt actual.txt

Only the across search is new. Use the four width charts
of 1482, h=max(a,b,c,d) in [1/128,1] and u,v in [0,1].
The lists for (a,b,c,d)/h are (1,uv,u,v), (uv,1,u,v),
(u,v,1,uv), (u,v,uv,1); these cover all ties by ab=cd.
Require huv≥1/128. Bisect each axis into closed halves
through depth fourteen. From primary depth i≥7 try z
through depth i+2. A surviving extension permits further
primary subdivision, never rejection.

As in 1482 use integer intervals in units of 2⁻³⁴ with
128-bit products and corrected integer roots. Enforce the
weak lower bound w and [1/128,1] on low lengths, strict
order walks and factor-two rank bounds. The seventeen
primary and seven extension slots have fixed meanings,
so inherited comparison edges remain valid in z children.
The four numerical rows give chart index, open, bounds,
chain, rank-gap and extension leaves, each followed by
the count of completion rejections among z tests. All
four have zero open primary leaves.

The optional scan.py --ledger shows all assignments;
--open prints just survivors and totals. Fields reproduce
1512's profile, G, vacancies and marks, then test and
word (BPEFQ for half, BPKFQR otherwise). The 91 across
calls include all four eight-mark labels.
