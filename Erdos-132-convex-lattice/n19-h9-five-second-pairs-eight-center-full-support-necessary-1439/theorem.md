# Five marks and eight centers require full support

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices,
suppose five strict-hull pairs have the second-largest length and
eight hull vertices have contacts at that length to the other ten
sites. Then **all ten** have such contacts. There are fifteen
contacts, five occupied junctions and five singles, every pivot
flank is vacant and D²−1≤m²+sqrt(3)m, where D is the diameter
and m the minimum in second-length units.

This excludes the one-unsupported row of
[1437](../n19-h9-five-second-pairs-eight-center-fifteen-spokes-1437/theorem.md).
It uses [1438](../n19-h9-five-second-pairs-eight-center-two-unsupported-excluded-1438/theorem.md)
for the two-unsupported row. The full-support row remains open here.

## Setup

Normalize as in the theorem. Suppose there is exactly one
unsupported site Z. Label the strict hull H cyclically 0 through
8, with C={0,...,7} the eight centers and T=8 the only vertex
of H having no spoke (unit contact outside H). A unit pair in
H is a mark. By 1437 the nine supported sites Y have fifteen
spokes: they occupy six junctions and three positions on open
arcs of the intersection K of the unit disks at C. The latter
sites are called singles. The eight positive short arcs occur
in cyclic center order. Every pair touching Y or Z has length
at most one, and pairs among the ten sites outside H are low
(below one). All seven low lengths, as well as one, are each
needed on at least twenty pairs.

Use the diameter graph G and its neighbor sets N(i), active
vertices A, pivots B (vertices with two partners in C), and
X the pivots with occupied flank junction, as in 1438.
Each flank, the two center partners of a pivot, is a consecutive
center pair with length h<1. The nearest point to the pivot
in the two partner disks is the near circle intersection, at
distance
```
       w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
When the flank is occupied this is an actual site.
The strict gap is
```
       m<w(1),       equivalently D²−1>m²+sqrt(3)m.           (1)
```

We use two numerical bounds from 1438. When G has any pivot,
D<1.18. A graph is called packed in the checker when three
disjoint diameters induce no further diameter on their ends,
or four disjoint diameters induce at most seven in total.
In that case D<1.155 by the line-angle estimates there: the
first condition gives D≤sec(π/6), and the second D<1.143.
This uses only the indicated edges, not inactivity of T. We
check packing where we use this stronger bound.

## Minimum accounting under (1)

Take M,L,R to be the minimum edges inside A, from A to Y,
and inside Y respectively, and set E=M union L union R.
Whenever (1) holds and D<1.18, the following rules from 1438
apply without requiring a particular number of single sites:

* M consists of hinges, hull sides whose ends have identical
  singleton diameter neighborhoods. There are at most three
  by the graph argument of 1437. L is a matching and **each**
  supporting center of a site used in L is a diameter partner
  of the corresponding active vertex. Indeed the hypotheses
  of [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
  hold as in 1438: no diameter triangle or four-cycle and
  at least one center on each open hull chain between diameter
  ends. With at least two partners the support test cannot
  give another center, by the four-cycle exclusion.
* A vertex in X contributing to L uses its own junction. If
  any flank in X belongs to M, m≤w(m), so every pivot using
  L has flank length m with w(m)=m, and must use its actual
  junction. This follows by strict increase of w.
* R consists of sides of Y. For inactive T the minimum pairs
  in Y union {T} are also sides in this larger polygon: T is
  a strict hull vertex in K and the supporting disk normals
  still expose Y, as in 1438.
* By part 3 of 1434, Z contributes at most three minimum
  pairs, including any ZT even when T is inactive. Outside
  those pairs, inactive T contributes at most three more
  by the open inward semicircle at T. Thus
  ```
          |E|≥17  if T is active,    |E|≥14  otherwise.        (2)
  ```

## No occupied flank

Suppose X is empty. Use the same graph enumeration as in
1437: include all centers among active vertices, require
disjoint diameters to cross, at most two center partners per
vertex and no intermediate neighbor of a diameter fan other
than T. The checker verifies packing for all 77 graphs with
at most two flanks. There are 206 graph-gap choices putting
every flank among the two vacancies. Under (1), L could use
no junction since every junction use requires the corresponding
pivot. Thus |E|≤3+3+9=15. If T is active this contradicts
(2). If T is inactive there are at most two hinges since
the graph on C has maximum degree two and each hinge requires
a separate three-vertex path. Moreover a hinge requires an
isolated three-vertex path with a pivot, and in that case
one can refine the count as follows: **R cannot use all
nine sides**, since inserting T into the cyclic order of Y
gives a nonconsecutive pair in the enlarged polygon, not
a minimum. Therefore |E|≤2+3+8=13. This proves (1) false.

### A replacement for the ten-site perimeter estimate

We claim m≤57/200=.285. At least four center arcs have
both junctions occupied: two gaps meet at most four centers.
For each such center i, any diameter partner V satisfies
N(V) intersect C={i}, since otherwise an occupied flank
would result. Its unit projection Q along iV is interior to
the i arc: every other center is within one of V, so its
squared distance from Q is at most (D−1)²+1/D<1. This
uses C only, even when V has another partner T.

For any supported site y on this arc one has
```
               D·Qy²=Vy²−(D−1)².
```
If m>.285 then Qy>.222 since
`.285²−.155²>1.155·.222²`. The two supported sites bracketing
Q on this arc thus form a side of Y of length greater than
`2·.222 sqrt(1−.222²/4)>.44`, by adding their angular
separations from Q on the short unit arc. Four distinct
such sides plus five others give perimeter greater than
4·.44+5·.285>π. This contradicts the width formula since
the diameter of Y is below one.

### Reuse of the five-mark ledger

Now the six-retained scan in 1437 applies. We explain why
this transfer is valid despite having only nine supported
sites. The graphs, two vacancies including all flanks, five
marks, diagonal and fan tests, and the two disk tests are
identical. None involves the number of singles. The matching
and unprefixed chart bounds apply exactly as there, including
the p<1/6 bound (p=D²−1) for the specified three-vertex
path and three edges, since (1) is false.

The full-pair test had a dependence on the number of
supported sites. The [1367 perimeter step](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
used that number only to justify appending an interval
containing m² with upper end (.285)² on certain boxes. That
append is now valid on **every** box by the preceding bound,
so in particular on all original calls. For the added-site
tests T is an inactive vertex at its true double contact,
with low distances to Y and to all centers other than its
two supports. No interior-of-hull condition is needed. The
single, side, arm, joint, wing, flip, opposed, gap and leg
tests use only their specified contacts and hull incidences.
Thus the same 14,168 labels, including the six final wing,
gapP and leg witnesses, are excluded. These incidence
counts and the interval certificates are inherited, not
included in the new minimum census.

## Occupied flank: arc losses

Now X is nonempty. We have m≤w(h)<w(1)<.21 at an occupied
flank, so (1) and (2) apply. Also D≤1+m since (2) forces
an active minimum to Y: |M|+|R|≤12.

Use the same span and end losses as in 1438. We specify
their use with two gaps. A center arc touches a side of Y
if it contributes positive length to the boundary portion
between these successive sites. A side at m has every
partial chord at most m. Indeed the outward unit normals
at its ends differ by at most D+m<1.39, giving a shorter
normal turn below 90° which cannot pass another Y site.
Forward displacements on this portion have nonnegative
mutual dot products as in 1438. Since **every center has a
spoke**, no side can cross both gaps: between any two
vacant junctions in either direction there is at least
one supported site. A gap side thus touches precisely the
two incident center arcs. Each arc with q singles touches
q+1 sides.

Call a diameter partner outside B loose. Charge an arc
at i under either condition:

* No single, and either a loose partner, or i in X with a
  pivot partner contributing to L.
* Exactly one single, i in X, and either two loose partners
  or a loose center partner and a center pivot partner
  contributing to L.

The span inequalities of 1438 use only the local geometric
endpoints (not their occupation), the mixed-pivot bounds
w≤m, the bounds w≥m at X, and the number of singles
**on this arc**. The corresponding span exceeds
(q+1)·2 asin(m/2) for q=0,1 respectively. Thus a charged
arc must touch a side missing from R. A loss at either gap
can pay for both incident arcs. No charge is made by these
rules on arcs with more than one single.

Also apply the end loss of 1438: if i in X has exactly two
partners, contributes to L and its flank UV belongs to M,
then when both U,V arcs have no singles and all their
endpoints are occupied, their sides cannot both be in R.
This local calculation uses just those three junctions,
the two unit contacts at each and the two flanking centers'
distances at most one to i. In particular neither gap
can be incident with U or V in this test.

## Path bounds and replay

For each graph and two-gap choice with X nonempty try
every multiset of three single centers, indexing Y from
9 to 17 in center order, singles on each arc in their
actual order before its outgoing junction. Discard layouts
missing a center contact. Try every hinge subset M and
every matching L respecting the support and pivot tests.
Prune if (2) fails even counting all remaining vertices
with L options and all nine sides. Try every subset R of
sides large enough for (2) and apply the arc charges and
end loss.

| T | Graphs with pivots | Gap choices | Layouts through M | Trials through R | Span | End |
|---|---:|---:|---:|---:|---:|---:|
| Active | 147 | 4,018 | 912,648 | 32,200 | 736 | 192 |
| Inactive | 64 | 1,768 | 309,504 | 2,719,100 | 10,554 | 5,382 |

The checker verifies packing in **every** trial reaching
the path stage. Hence D<1.155 and m<w(1)<.176. In any
graph of minimum pairs a path joining diameter partners
needs at least d edges, and one joining spoke endpoints
at least d−1, with these choices:

* d=7 always suffices. Indeed D/w(1) decreases with D,
  and 1.155/.176>6 while 1/.176>5.
* Use d=8 if some flank in X belongs to M. As in
  [1414](../n19-h9-four-second-pairs-eight-center-excluded-1414/theorem.md),
  rationalizing w(m) gives
  `m≤w(m)≤(D−1)/sqrt(1−m²/4)<1.01(D−1)`.
  At D=1.155 this yields D/m>7 and 1/m>6.

These are triangle-inequality bounds. The checker uses
breadth-first traversal in E, allowing disconnected pairs.

| T | d | Trials | Pass | Extensions tried | Extensions passing |
|---|---:|---:|---:|---:|---:|
| Active | 8 | 192 | 0 | 0 | 0 |
| Inactive | 7 | 3,090 | 256 | 416 | 0 |
| Inactive | 8 | 2,292 | 240 | 1,440 | 0 |

Every path survivor has |E|=14. Since Z contributes at
most three, T must have three minimum neighbors outside Z.
One must be active and two must be the polygon neighbors
of T in Y union {T}: at most two can belong to Y by the
normal test, and at most one can be active by the inward
semicircle argument of 1438. The active vertex is outside
X and unused by L by uniqueness of the nearest junction
and the strict cone at each active vertex. The two Y sites
must bound a side missing from R.

Try **every** such active vertex and missing side, adding
the three minimum edges at T and repeating the path test.
In particular we do not assume that the active vertex is
adjacent to T on the strict hull. No extension survives.
This exhausts the one-unsupported row.

Run Python 3.10+ with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
python3 verify.py --ledger > ledger.txt
```
The optional ledger adds the 496 initial path survivors:
diameters, gaps, single centers, hinges, L, R and d.
Read the first two and fourth fields in digit pairs.
