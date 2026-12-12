# A finite-palette extension test removes all double-base full pairs

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting for Erdős–Pach #132 with nine strict
hull vertices, eight centers and fourteen spokes, **no full
pair has both bases occupied**. There are at most eight
marks, and only 1,790 necessary labels in the census below:
1,666 at six marks, 120 at seven and four at eight. These
labels are not asserted realizable. This does not exclude
the fourteen-spoke row.

Normalize the second-largest length to one. A full pair
has four centers B,P,F,Q in cyclic order with BF=PQ=D
the diameter and BQ=PF=1. Its bases are BP and FQ. A
base is occupied if it is a pair of successive centers
with a common unit contact among the ten sites outside
the strict hull. In fact the exclusion still holds if
we additionally count the sterile hull vertex as a
junction when inactive and doubly marked.

## Incidence input and first two stages

Use [1509](../n19-h9-eight-centers-fourteen-spokes-weak-gap-1509/theorem.md).
Label H=0 to 8 cyclically, C=0 to 7 the centers, T=8 the
sterile vertex with no spoke (unit contact outside H).
In the intersection K of the eight closed center unit
disks all ten nonvertices are supported: six on open
arcs and four at junctions, each with just the indicated
one or two supports. The positive short arcs occur in
center order. Thus four junctions are vacant, including
all flanks (the two center diameter partners of any
pivot). All pairs among nonvertices or from them to T
are low (below one). For the minimum m and p=D²−1,

    m ≥ w = sqrt(3/4+p)−sqrt(3/4).

All seven low lengths lie in [1/128,1). Every length
below D occurs on at least twenty pairs, so with fourteen
spokes we need at least six marks (unit pairs in H).

The checker uses the graph and word tests of
[1499](../n19-h9-eight-centers-six-marks-at-most-fourteen-spokes-1499/theorem.md),
with **four** vacancies instead of three. We detail the
transfer since their finite conclusion does not apply.

* Generate all increasing diameter lists with crossing
  disjoint edges, each center active, at most two center
  partners at a vertex and T the only possible intermediate
  diameter neighbor in radial order. Extend the flank set
  to four vacancies among 01,12,…,67,07. Test complete
  mark sets of sizes 6 to 10. The radial rule gives the
  upper bound: at most two marks at each center among
  center pairs, at most two at T. For disjoint noncrossing
  high pairs a diameter and mark require two diameter
  diagonals, two marks at least one; an intermediate marked
  neighbor among high pairs must be T.
* Inactive T (no diameter) having at least two marks must
  have precisely two at a vacancy. Its own site is then an
  extra genuine junction of K; it has low distances to
  every nonvertex and all centers except its two supports.
  A center with sole partner T has mark neighbors contained
  in a vacant pair if nonempty. These are the disk tests
  of [1444](../n19-h9-five-second-pairs-eight-center-208-labels-1444/theorem.md).
* Through choose, each word uses just its listed high
  pairs, additional contact restrictions and graph bounds
  from 1444. In the inactive double case the script also
  checks that T does not occur among the measured hull
  letters. Single, full, side, joint, armP, armQ, wing and
  the unrestricted four-junction flip need no tighter
  numerical restriction. In particular the perimeter test
  in full still has ten exposed sites, eleven after adding
  T, with all its required junctions checked. Opposed uses
  four induced disjoint diameter edges. The reg-gap and
  automatic contacts use the path or matching hypotheses
  of 1444, including the matching angular condition when
  applicable; only a center with no shared contact within
  the word supplies an automatic single-support-in-word
  site. The end, short, legD, wide-front, wide-flip and
  wide-mirror calls retain the respective path, sparse,
  broad or unrestricted clips and the 1444 word tests.
  These assertions refer to the same functions and
  branches, not a subset selected by dropping marks.
* The second stage uses pick from 1499 on the original
  four occupied pairs, i.e. not relying on T as a site.
  Apply just the opposite and short-lift certificates of
  [1447](../n19-h9-five-second-pairs-eight-center-74-labels-1447/theorem.md).
  Opposite requires four disjoint diameters inducing at
  most five, the two extra flanks and low ER; short-lift
  requires the broad bound and the specified extra
  diameter. No second-stage leg shortcut is used.

The first stage leaves 6,147 of 58,984 initial labels
(including 5,878 refusals at the sole-T-partner disk test).
The second removes 563 opposite and 80 short-lift labels.
No old interval certificate is rerun in these stages.

## Third stage: an additional center

For the remaining 5,504 labels include doubly marked
inactive T as a real junction where available. The checker
verifies no occupied base has a high length. It takes
every double-base full pair in both orientations and
searches the following words. We use clockwise B,P,E,F,Q,
where E is an additional center. Require X at BP, Y at
FQ, with EP,EF,EQ low and BE=ρ high.

| Mode | Name | ρ | Extra site U | Labels |
|---|---|---|---|---:|
| 0 | D | D | E-contact unshared within the five | 1111 |
| 1 | unit | 1 | E-contact unshared within the five | 2511 |
| 2 | EF | 1 | actual EF junction | 88 |
| 3 | lift | 1 | another center with EU=D | 4 |

For modes 0,1 no occupied junction joins E to B,P,F,Q;
take any actual spoke at E. In mode 2 exactly E,F support
U. In mode 3 U is outside the five and has **low** distances
to B,P,F,Q by the mask. In all cases U differs from X,Y
and its distances to both are low.

Use p≤.335 by the broad graph test of 1444: three disjoint
diameters inducing only these three, or four disjoint ones
inducing at most seven. In mode 3 the checker additionally
requires diameter degrees eight ones and a two, so by 1399's
path-plus-three-edges packing under the weak gap, p<1/6.

Adapt [1469](../n19-h9-nine-centers-six-marks-fourteen-spokes-72-labels-1469/theorem.md)
with these clips and the new completion test below.
Let J denote counterclockwise quarter-turn,
l(x)=sqrt(1−x²/4), L=l(a−b), a=BP, b=FQ. Then

    B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
    X=(a/2,−l(a)), Y=(a/2,−L+l(b)), p=ab.

The coordinates follow by subtracting squared distances
from B and P. The alternate junctions would be too far
from the opposite centers. With

    T(v,h)=(1−h²/2)v+h l(h) Jv,

we have E=(ρ/D)T(F,h), 0≤h≤1: BE precedes BF
in the clockwise fan at B and EF²=(D−ρ)²+Dρ h²<1.
For d=EU (one except D for mode 3),

    U=E+(d/ρ)T(B−E,z),     −1≤z≤1,

since UB²=(d−ρ)²+dρ z²<1. Both signs are included.

The ten primary low lengths are

    BP FQ FX PY XY EP EF EQ EX EY.

As in 1469 use FX<FQ and PY<BP from
FX²=b²(1/4+t²) and PY²=a²(1/4+v²), with
t=(2a−b)/(4(L+l(a))) and v=(2b−a)/(4(L+l(b))).
Extend by distances from U to B,P,F,Q,X,Y. In mode 2
require the UF interval contain one and put a duplicate
BP in its slot, **not** UF as a low. All slots retain
their meanings across subdivisions.

## A finite-palette completion test

Use this test only for modes 0,1,2. Here X,Y,U are
nonvertices or the extra inactive T. At least seven of
the ten nonvertices remain after omitting these sites.

Whenever seven strictly disjoint low squared-length
intervals can be chosen, **all** low squared lengths
are covered, with exactly one in each interval. In
particular the first contains m². Use sorting by
upper endpoint, accepting a next interval only if
its lower endpoint strictly exceeds the last upper
one. Eight intervals already contradict the count.
When fewer than seven have been found this test
makes no rejection.

Let W be a remaining nonvertex. Both WX² and WY²
must be low. Try all 49 ordered choices r,t of their
intervals. With b₀=XY=l(a)+l(b)−L>0, use

    h₀=(r−t+b₀²)/(2b₀),
    W=X+(±sqrt(r−h₀²),h₀).

These formulas are interval enclosures since Y is
vertically above X. Discard a strictly negative
radicand; include zero on a crossing. Require WU²
to meet at least one low interval. Each squared
distance to B,P,F,Q,E must meet a low interval or
contain one. If any surviving placement box has
squared diagonal not certified smaller than m²,
make no rejection. Otherwise each surviving box
can hold at most one W. **Fewer than seven boxes
are impossible.** Overlap or duplicate boxes only
weaken this upper bound; we never infer coincidence
or equality from interval overlap.

## Exact replay

With assertions enabled, Python 3.10+ and GCC C++20:

    python3 -B masks.py > actual.txt
    g++ -O3 -std=c++20 full.cpp -o full
    ./full >> actual.txt
    diff -u receipt.txt actual.txt

The incidence replay accepts --ledger for all labels,
or --open for just the survivors and totals. Fields are
profile from 1444, diameter pairs, vacancies, marks,
test and any witness. Read the three pair lists in
digit pairs. Third-stage words give BPEFQ followed in
mode 3 by U. For each remaining label the code asserts
the absence of any double-base full pair, **not** just
absence of an eligible extra letter.

The new interval search uses 1469's outward integer
arithmetic in units of 2⁻³⁴, signed 128-bit products
and corrected square roots. The primary domain is
a,b in [1/128,1], h in [0,1]. Use the weak lower
bound w as well as [1/128,1] on lows, strict-order
walks of seven steps and the primary factor-two rank
propagation of 1469. The latter uses that from lower
length x to higher y the rank difference must be
at least j when y>2^(j−1)x. All primary variables
are bisected in closed halves to depth twenty. From
depth i≥7 try the z extension through depth i+3;
only a failed extension rejects a primary box.
Strict-order edges inherited by extension children
remain valid on their subintervals. Try the completion
test at terminal z intervals in the first three modes.
The receipt gives primary open, bound, chain, rank-gap
and extension leaf counts, plus extension statistics
and completion rejections. Each mode has zero open
primary leaves. This removes the 3,714 labels above.
