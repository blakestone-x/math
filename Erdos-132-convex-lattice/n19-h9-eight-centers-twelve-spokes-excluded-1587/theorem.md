# Eight centers exclude twelve spokes at nine hull vertices

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices and eight centers, exactly twelve spokes
are impossible. Hence with at least six hull marks there
are at most eleven spokes, by
[1566](../n19-h9-eight-centers-thirteen-spokes-excluded-1566/theorem.md).
This does not exclude the lower spoke counts.

## The last occupancy

Normalize the second length to one. Marks are unit hull
pairs, spokes unit pairs between the hull and nonvertices.
Assume twelve spokes. By
[1585](../n19-h9-eight-centers-twelve-spokes-four-unsupported-1585/theorem.md)
four nonvertices are unsupported. By
[1581](../n19-h9-eight-centers-twelve-spokes-two-marks-1581/theorem.md)
the sole hull noncenter T is inactive in the diameter graph
and has two marks. Use the bounds and local rules of
[1576](../n19-h9-eight-centers-twelve-spokes-support-1576/theorem.md).
The diameter D and minimum m satisfy

    D<1.155,     D>1+.86m,     1/128≤m<w(1)<.176,
    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

There are only seven low lengths (below one). Give the
hull cyclic labels 0,…,8 with T=8 and centers C=0,…,7.
Write G for diameter edges, N for diameter neighborhoods
and U for the complete set of marks.

The six supported nonvertices Y have two supports each,
at junctions between consecutive center arcs on the
boundary of the intersection K of the center unit disks.
Insert T at its own junction as in 1576. Thus the polygon
I of Y and T occupies seven of the eight junctions, with
**no singles**. Every pair within I is low and each site
is low to all nonsupporting centers. Each center supports
a site in Y, so the vacant junction cannot have a center
in common with T's junction.

As in 1576, the four unsupported sites account for at
most fifteen minimum pairs: if b attain three external
neighbors, these b are independent, giving the bound
8+b+6−binom(b,2)≤15. Thus the minimum pairs M within C,
L from C to I and R within I satisfy

    |M|+|L|+|R| ≥ 5.

The scan generates the same 65 inactive-T graphs and
157 doubly marked T labels as in 1576: all centers active,
at most two diameter partners, disjoint diameters crossing.
Use eight to ten marks. For a disjoint noncrossing mark
and diameter both diagonals must be diameters, for two
such marks at least one. In the radial list of diameter
and mark neighbors only T can be an intermediate marked
neighbor; the two centers marked to T must be consecutive.
The resulting center graphs are path forests, checked
before the mark test. Separate out the 16 spanning path
labels for the last section.

## The 141 nonspanning labels

For each, take all five allowed vacancies. In arc order
starting with the outgoing junction of center 0, skipping
the vacancy, give sites labels 9,…,15; the site of T
uses only this polygon label in the minimum graph.

* Take every subset M of eligible hinges: sides of the
  full hull with identical singleton diameter neighborhoods.
  A pivot is a degree-two center. Its flank is its pair of
  partners and it is occupied if that junction is in I.
  By 1576, L is a matching and every support of the target
  of a mixed source (a center used by L) belongs to its
  diameter neighborhood. As all sites are doubles, choose
  any subset of occupied pivots as sources, each going to
  its flank junction. At an occupied pivot with flank
  length h, w(h)≥m with equality if mixed. Thus if an
  occupied flank is in M, every mixed flank belongs to M
  by strict monotonicity.
* All pairs in R must be polygon sides. A side traverses
  one whole arc, or both arcs incident to the vacancy.
  These arc lists partition C. A minimum side has short
  normal turn below 90° by D+m<sqrt(2), as in
  [1573](../n19-h9-eight-centers-inactive-noncenter-1573/theorem.md);
  each constituent chord is at most m. Ban a side if any
  constituent arc has a leaf diameter partner. This uses
  1573's endpoint loss: the two neighboring centers are
  within one of both the arc center and the leaf, since
  no consecutive centers are diameter partners and the
  leaf has just the one partner. No mixed edge is needed
  for this loss. Also ban a side if an arc center is an
  occupied pivot with a mixed pivot partner, by the
  zero-single span test in 1576. Only in this latter test
  is D≤1+m needed; there is then a mixed edge and comparison
  with its target's support gives the bound.
* Take all subsets of remaining sides meeting the budget.
  This leaves 4,862 assignments. Apply only the following
  local exclusions, not any earlier occupancy conclusion.

Hinge, Opposite and Turn use the incidences of 1576.
For Hinge and Opposite use cyclic UVQFP up to reversal,
with just diameters UQ,UF,VP and marks UP,VF. Require
a junction X at QF with UX=QF=m and a junction at UV
or FP respectively. Turn uses a marked third-step chord
across an adjacent pair of mixed pivots to require a
marked third-step chord across every such pair.

Share and Rank are the tests of
[1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md)
for inactive T. Two mixed doubles sharing a support cannot
be joined in R; their diameter path is in a forest on C.
For Rank require a five-center diameter path, its three
internal pivots mixed, at least one third-step chord marked,
and any mixed double having a minimum neighbor in I with
a common support. All mixed flanks have the same length
by w(h)=m, so the eight-length chain there applies.

The remaining tests are the unrestricted local calls
specified in
[1553](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-one-noncenter-mark-1553/theorem.md)
and [1555](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-two-patterns-1555/theorem.md).
In each word allow reversal; no other diameter or mark
is permitted within the word. J denotes occupied pairs.

* armP, armQ: cyclic BPXFQ, diameters BF,PQ,BX, marks
  BQ,PF. Require BP,FQ in J and an outside junction
  following P or Q respectively.
* single: cyclic ABPFQ, diameters BF,PQ, mark BQ,
  optionally AF. Require AB,BP,FQ in J and an outside
  junction following P or preceding F.
* flip: cyclic BPUFQ, diameters BF,PQ, mark BQ,
  optionally UQ. Require BP,PU,FQ in J and an outside
  junction preceding F.
* wing: cyclic BPXFQR, diameters BF,PQ,BX, marks BQ,PF,
  optionally RP. Require FQ,QR in J and a junction RV
  to the following center outside the word.

All measured hull letters are centers. The sites in the
calls are actual occupied junctions, including T where
appropriate, with the requisite mutual and nonsupport
lows. These tests require no larger-polygon perimeter or
weak-gap estimate. The counts in first-rejection order are:

| Tests | Counts |
|---|---:|
| Hinge, Opposite | 1251, 295 |
| Share, Turn, Rank | 296, 64, 428 |
| armP, armQ, single, flip, wing (interleaved) | 2144, 294, 40, 28, 22 |

## The spanning path and one missing chord

Index the diameter path as V₀,…,V₇. By direct check
the center marks consist of the five third-step and two
sixth-step chords, with at most one omission. The two
complete rows are excluded by the regular nonagon argument
of 1581: at least six of the seven occupied junctions are
on ordinary neighboring regular pairs, more than the four
needed there. This includes a junction supplied by T.

For an omission, reverse the path if needed to minimize
the starting index of the omitted chord. The scan checks
that, up to cyclic relabeling and reflection on C, the
path in center labels is

    7,3,0,4,1,5,2,6.

Use a reflection of the plane if necessary to put the
relabeled centers in counterclockwise order. No position
of T in that order is required. Use these four modes:

| Mode | Omitted path pair | Labels | Block [s,e] |
|---:|---|---:|---|
| 0 | 0,3 | 4 | [1,7] |
| 1 | 1,4 | 4 | [2,7] |
| 2 | 2,5 | 2 | [0,4] |
| 3 | 0,6 | 4 | [0,7] |

For the chart only divide lengths by D, writing r=1/D,
A=r² (variable r in the code). The low lengths lie in
[1/256,r). We have 3/4<A<.988. The upper bound uses
D>1+.86m; the lower uses the even-order direction packing
of [1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md):
four matched diameters with at most three connectors give
D<1.144 without assuming any mixed edge.

Each path triple is clockwise. At each pivot the ray to
the previous vertex turns counterclockwise to the next
through an angle in (0,π/3). The squared third-step chord
at consecutive angles a,b is

    3−2 cos a−2 cos b+2 cos(a+b).

It is symmetric and strictly decreasing in each variable:
sin(a+b)>sin a since 2a+b<π, and likewise for b.
As every third-step chord within the block is marked,
the angles there alternate. Use parameters h,g in
[1/256,1] for the first two two-step chord lengths
2 sin(a/2),2 sin(b/2). With J now counterclockwise
quarter-turn, put V_s=(0,0), V_(s+1)=(1,0) and iterate
inside the block, alternating x=h,g starting at h:

    v=V_(i−1)−V_i,
    V_(i+1)=V_i+(1−x²/2)v+x sqrt(1−x²/4) Jv.

Set A=|V_(s+3)|². For squared radii x,y write

    d=v−u,    q=|d|²,    t=(x−y+q)/2,
    B(u,v,x,y,±)=u+(t d ± sqrt(x q−t²) Jd)/q.

The sign is positive to the left of uv. Complete the
path as follows, writing path indices for B's first
two arguments. The final column gives the corresponding
oriented triples in **center labels**, justifying each
sign by strict convexity.

| Mode | Completion in order | Triples |
|---:|---|---|
| 0 | V₀=B(1,6,1,A,−) | 327 |
| 1 | V₁=B(2,7,1,A,−), V₀=B(1,3,1,A,+) | 063, 347 |
| 2 | V₆=B(0,3,A,A,−), V₅=B(4,6,1,1,+), V₇=B(6,1,1,A,+) | 742, 125, 236 |
| 3 | none | |

Each radius here is a specified diameter or unomitted
mark. Check all seven diameters, six marks and fifteen
low center pairs, including the omitted pair as low.

The six pivot flanks are six distinct consecutive center
pairs. At least five must be occupied since only one
junction is vacant. For pivot i let z be the flank
midpoint and q=|V_(i+1)−V_(i−1)|²/4≤1/4. Its junction
must be

    X_i=z+(V_i−z) sqrt((A−q)/(1−q)).

The other intersection is at least sqrt(3/4)+sqrt(1/2)
from V_i, greater than the normalized diameter. This
also applies if the junction is T. From depth five test
each candidate's coordinates and six low distances to
nonsupporting centers together with the fifteen lows.
Require at least five passing candidates. From depth
eight try **every** five-subset of these candidates:
the ten mutual distances must be low, and the combined
15+10+30 low distances must fit seven values. One viable
subset suffices to keep a box; no particular vacancy
or assignment of T is presumed.

## Replay and arithmetic

With Python 3.10+ and GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 path.cpp -o path
    (python3 -B scan.py && ./path) | diff -u receipt.txt -

The optional --ledger on scan.py prints G,U and the
path mode and original vertex order for each spanning
label; otherwise G,U,vacancy,M,L,R and the rejecting
witness. Read edge strings in digit pairs. The arm and
wing words print BPFQX and BPFQXR respectively.

The chart bisects both axes on closed boxes through
depth 18. Fixed point endpoints use units 2^−34 with
signed 128-bit products, floor and ceiling shifts and
integer-checked square roots. Coordinate clips to [−1,1]
are valid since the origin is a center. Squared distances
between distinct centers used as denominators are
intersected with [1/65536,1]. Radicands may be restricted
to nonnegative values; a wholly negative interval passed
to the root routine merely returns an enclosure of the
empty set. Require high squared intervals to intersect
their prescribed values, lows to be compatible with
[1/65536,A]. Eight disjoint low intervals refute the
palette: sort by right endpoint and take an interval
when its left endpoint strictly exceeds the last taken
right endpoint.

In each mode the receipt columns count open boxes,
initial bounds, failed intersection, high miss, low
miss, center palette, fewer than five candidates and
no viable five-subset. All four open counts are zero.
Together with the nonspanning and regular cases this
excludes the last twelve-spoke row.
