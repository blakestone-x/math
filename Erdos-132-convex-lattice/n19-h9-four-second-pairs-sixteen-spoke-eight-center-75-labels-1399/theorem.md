# Four marks at eight centers force a diameter partner outside the centers

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample sector of Erdős–Pach #132, assume nine strict
hull vertices, exactly four hull pairs at the second-largest
length, exactly sixteen spokes, exactly eight centers and full
support of the ten other sites. Let T be the one hull vertex
without a spoke. Then:

* Some center has T as its **only** diameter partner.
* The entire diameter graph on the nine hull vertices consists
  of one three-vertex path and three disjoint edges. T is either
  the middle of the path or belongs to a disjoint edge.
* With second length one, the diameter D satisfies D²−1<1/6.

The tests leave 75 necessary labeled assignments, not certified
realizations. Neither this row nor the whole four-pair case is
closed here.

## Setup and vacancies

Label the cyclic hull 0 through 8 with T=8 and center set
C={0,...,7}. A mark is a unit hull pair, a spoke a unit pair from
a hull vertex to one of the ten other sites I. Call the seven
distances below one low and the minimum m. Let G be the diameter
graph and N its neighbor sets. Use the
[two-vacancy theorem](../n19-h9-sixteen-spoke-eight-center-two-vacancy-1396/theorem.md),
in particular
```
 p=D²−1 ≤ m²+sqrt(3)m,      m ≥ sqrt(D²−1/4)−sqrt(3)/2.
```
The intersection K of the eight closed center disks of radius
one has eight positive short arcs in cyclic center order. Six
junctions are occupied by I-sites; the other four sites of I
are singles. All I-pairs are low, and T's distances to I are
low because it has no spoke. Each vertex with two diameter
partners in C uses a different vacancy between them.

We use two more local observations.

1. **Inactive T.** If T has no diameter, it lies in K. If at
   least two marks meet T, they must be exactly two, and their
   other endpoints must be the center pair at a vacancy. Indeed
   the simple cyclic boundary has exactly two disks tight at
   each junction and one on an open arc. A junction occupied by
   a member of I cannot also equal T. In this case T itself may
   be used as a real site at the vacant junction for the two
   local tests specified below; its distances to all centers
   outside that pair and to all ten I-sites are low.
2. **An isolated center of the induced graph.** Suppose
   N(i)={T} for i in C. Then i lies in K but outside the unit
   disk at T. If marks meet i, their other endpoints must all
   lie in **one** vacant center pair. Indeed a double contact at
   i must be a vacant junction as above. For a single contact at
   i, its supporting arc cannot have both junctions occupied:
   both endpoints would be inside T's disk, forcing the whole
   short arc inside it. For a disk centered at S, the allowed
   directions u on its unit circle satisfy
   `u·(T−S) ≥ |T−S|²/2`, a single short arc when it contains two
   distinct points. This proves the assertion. The test says
   nothing when i has no mark.

## Enumeration and results

The checker chooses each simple diameter graph in increasing
edge order. Every center must be active, disjoint diameters
must cross, a vertex has at most two center partners and every
intermediate diameter neighbor in radial order is T. These
necessary conditions are as in 1396. Choose both vacancies
including all forced flanks, and all four marks among the
nondiameter hull pairs. By strict diagonal sum, a disjoint
noncrossing diameter and mark require both diagonals to be
diameters; two such marks require at least one diameter
diagonal. A marked neighbor in an intermediate position of the
radial list of marks and diameters must be T, by the fan bound.
We also impose the inactive-T restriction in item 1.

Each profile has three digits: the number of centers with
N(i)={T}, the number of vertices with two center partners
(counting T if applicable), and |N(T)|. Among diameter graphs
and graph-vacancy choices with at least one eligible mark list,
there are respectively 77 and 206. No reflections are identified.

| Profile | Initial labels | Removed by item 2 | Remaining after all tests |
|---|---:|---:|---:|
| 000 | 5,292 | 0 | 0 |
| 001 | 3,920 | 0 | 0 |
| 012 | 490 | 0 | 0 |
| 020 | 1,570 | 0 | 0 |
| 021 | 950 | 0 | 0 |
| 111 | 2,940 | 1,540 | 70 |
| 122 | 420 | 330 | 0 |
| 212 | 490 | 290 | 5 |
| Total | 16,072 | 2,160 | 75 |

For the last two surviving profiles the checker also verifies
the full degree list: eight ones and a two. In 111 the neighbor
of T has no other partner, giving an isolated edge; in 212 the
two neighbors of T have no other partner. This proves the graph
claims once the indicated local exclusions are justified.

## Local witnesses

The receipt gives the remaining 75 lines followed by counts.
With `--ledger` each assignment is printed in the same format:
profile, diameter pairs, two vacant pairs, four marks, then the
test and its witness letters. Read each edge field in consecutive
**pairs** of digits. Hull order uses all nine vertices, but the
cyclic order for consecutive **centers** is modulo eight.
Either orientation is permitted. In particular no arc at T is
assumed.

The following tests are inherited. They use exactly the tested
diameter and mark sets on the selected hull labels; the script
requires all junctions used to be occupied and checks that
additional supporting centers are outside the measured labels.
Distances from a junction to a selected hull site outside its
two supports are low, including when the selected site is T.
All required eight-center and five- or six-vertex orders are
checked or built into the selections.

* `single`, `full`: the [eight-center tests of 1371](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md).
  In the first, ABPFQ has BF=PQ=D and BQ=1, with AF optionally
  marked. Use AB,BP,FQ and one outer junction from P or into F.
  In the second, BPFQ has BF=PQ=D, BQ=PF=1. For consecutive
  strings SBPC' and EFQR require SB,BP,PC' and two of EF,FQ,QR.
  The printed extra center S or C' has only low distances to
  the corners and differs from E,R. The unselected center may
  coincide with E or R as justified in 1371. Its
  [perimeter test](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
  uses the two specified disjoint chains, not occupancy elsewhere.
* `add-single`, `add-full`: the same two tests with T added at
  its true junction as in item 1. T is not a selected center.
  For `add-full` the perimeter test remains valid: the eleven
  points I union {T} are exposed on K, all their mutual distances
  are low, and their perimeter is less than π. The two chains
  along the indicated center arcs still have disjoint sides.
  Their maximum numbers of sides under the contrary minimum
  hypothesis are unchanged, leaving **at least** as many unused
  sides as the proof with ten sites. No position inside the
  convex hull of the centers is required.
* `side`, `armP`, `armQ`: the [tests as in 1386](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md).
  The side extension uses the preceding junction into A or
  the next from Q in the single pattern. The arm tests have
  BPFQX with X between P and F, BF=PQ=BX=D, BQ=PF=1, junctions
  BP,FQ and a continuation from P or Q. X can be T: no
  junction at X is used.
* `joint`, `wing`: the [six-label tests of 1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
  The joint word is BPFQSU with S before B and U after P.
  It has the full pair, one optional mark SF or UQ, and
  junctions SB,BP,PU with one further outer continuation. The
  wing word BPFQXR has the arm pattern, with RP optionally
  marked, using FQ,QR and a continuation beyond R. In each
  case exactly the printed extra junction is needed in
  addition to the three specified ones.

## The 1391 charts and the new angular bound

Use the notation, signs, low-distance lists and comparisons of
[1391](../n19-h9-four-second-pair-nine-center-complete-1391/theorem.md).
The five-label word ABPFQ for `opposed`, `gapQ`, `gapP`
has the full pair and optional AF mark. AB and BP are occupied.
The first has FQ occupied with a further junction; the other
two have FQ absent, EF occupied and a continuation from Q or
P respectively. Here E immediately precedes F. The `flip`
word BPC'FQ has BF=PQ=D, BQ=1, PF low, optionally C'Q=1, with
BP,PC',FQ,EF occupied. These charts involve only the prescribed
local sites and arcs. In the gap charts Y at FQ is auxiliary
and no distance to Y is entered on the low list.

**Unprefixed full-pair charts.** For each such call the script
checks the degree list and profile giving the three-vertex path
and three isolated edges above. The proof of p<1/6 in 1391 now
applies: its only minimum hypothesis m≥sqrt(D²−1/4)−sqrt(3)/2
is supplied by 1396. To make this transfer explicit, put
δ=2 acos(1/D)=2 atan(sqrt(p)). Diameter lines from different
components differ by at least δ: orient to the smaller angle
and bound the vector sum by two cross-component lengths at most
one. Four directions modulo π give δ≤π/4 and D<13/12. The angle
of the two arms is at least m/D>p/2 by rationalizing the minimum
bound as in 1391 (the arm base is at most one). Among the five
cyclic gaps at most one joins the two arms; all others are at
least δ, itself greater than p/2. Hence 4δ+p/2<π. For p≥1/6
this would exceed 22/7 by atan z≥z−z³/3 at z=1/sqrt(6).
This proves p<1/6, including for T on the three-vertex path.
The same argument applies to the surviving labels.

**Matching charts.** For `match-opposed` and `match-gapQ` the
induced graph on C is a perfect matching. Thus the four
diameters in C still have line angles at least δ by the vector
sum argument, whether or not T is active. We can require
```
 δ≤π/4,      D≤sec(π/8),      p≤3−2sqrt(2)<43/250.
```
The smaller bound 1/6 has **not** been assumed.

For a full pair let a=BP, b=FQ, p=ab. In the coordinates of
1391 the two directed diameter vectors BF,PQ have horizontal
components ±(a+b)/2 and equal vertical components. As a,b<1,
a+b≤1+p=D². Consequently their angle γ is acute and satisfies
```
                  sin(γ/2)=(a+b)/(2D) ≤ D/2 < 11/20.
```
For p>1/6, sin δ=2 sqrt(p)/(1+p)>2·(2/5)/(6/5)=2/3.
Because δ≤π/4 we have γ<2δ. Therefore the shorter interval
between the two line directions contains no other matching
direction: otherwise it would have length at least 2δ.
The complementary interval comprises three gaps of length
at least δ. Hence γ+3δ≤π, so
```
 (a+b)/(2D) ≤ cos(3δ/2) = 4/D³−3/D,
                     (a+b)(1+p)+6p ≤ 2.
```
Only `match-gapQ` uses this additional bound, and only on
intervals certified to have p>1/6.

**Unrestricted flip.** No upper cut on p is used. In particular
the other diameter components need not form a matching.

The supplied C++ checker is 1391's verifier with precisely the
three changed primary clips just described and a driver running
those three new searches. All depth limits, center and chord
ranges, optional marks, rank tests, integer endpoints and
root corrections are unchanged. In particular it uses closed
outward intervals in units of 2^(−34) and tests the conditional
bound only by strict separation. An intermediate extension
reaching its depth permits further primary subdivision, not
acceptance. All three searches have zero unresolved primary
boxes. No previous finite ledger is used in place of the new
mark and vacancy enumeration.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```
