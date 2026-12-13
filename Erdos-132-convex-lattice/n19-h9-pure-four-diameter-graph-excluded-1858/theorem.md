# Four independent diameters cannot be the whole graph on a nonagon

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distinct distances and exactly nine strict
hull vertices, the entire diameter graph cannot consist of four
pairwise disjoint edges. This handles all second-length hull
counts and all contact-center counts within that graph. It does
not exclude graphs with further diameter edges or settle the
nineteen-point question.

Normalize the second-largest length to one, write D>1 for the
diameter, p=D²−1, and call a unit pair a mark. All distances
below one are low. The diameter is rare, so each other length
occurs on at least twenty unordered pairs. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md),
the low palette and the next length satisfy
```
       m=λ₁<⋯<λ₇<λ₈=1,    λᵢ₊₁≤2λᵢ,    m≥1/128 .
```

## Eleven sites outside the endpoint list

Suppose the four edges constitute the whole diameter graph.
Write H for the nine strict hull vertices, A for the eight
diameter endpoints, T for the vertex in H−A, and I for the ten
sites not in H. The eleven sites S=I∪{T} are at most one from
each vertex of A. They are mutually at **low** distances: at
least one site of any pair lies in I and is a nontrivial convex
combination of vertices, while the other has distance at most
one to each vertex. Apply strict convexity of squared distance.
This handles points on open hull sides as well.

Use the elementary geometry of
[1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md),
“Internal marks and junctions”. Opposite members of the cyclic
octagon A are partners, and only step-three pairs there can be
marks. We have p≤3−2√2<.172 by adding two suitably oriented
diameters whose lines are at most π/4 apart. Every endpoint
disk of radius one contributes a positive short arc of the
common intersection: a midpoint of two sites in S is interior
and each diameter partner violates just one disk. The arcs
follow cyclic order with no triple ties. Thus each member of S
has zero, one or two contacts (marks to A); two mean an actual
junction of consecutive arcs, distinct for distinct members
and low to the six other endpoints.

Let k count marks internal to A, V be the support pairs of
the doubles in S, and t count sites of S with zero contacts.
A single contributes one contact, a double two. Counting all
unit pairs gives
```
      20 ≤ k+11−t+|V|,       9−k+t ≤ |V| ≤ 8.              (1)
```
In particular k≥1. By
[1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md)
the number e of marks in H is at most seven. The number
of contacts of T is e−k; the remaining marks are in A or
incident to I. At least 20−e≥13 unit pairs meet I, so at
least three members of I are doubles. By 1794 this excludes
k=6,7, leaving **1≤k≤5**. We distinguish the gaps according
to whether
```
     p ≤ m²+√3 m     (weak),  or    p > m²+√3 m    (strict).
```

## The strict gap costs a contact

Under the strict gap we claim t≥1. Indeed m<.1 and D<1.1.
Suppose all eleven in S are supported.

* No minimum pair lies in A. For such a pair i,j let their
  distinct diameter partners be P,Q, respectively. Project
  onto the line ij oriented from i to j, giving i,j coordinates
  0,m. Since Pj,Qi≤1, the coordinates satisfy
  ```
     Pₓ≥(p+m²)/(2m),      Qₓ≤m−(p+m²)/(2m).
  ```
  Thus PQ≥p/m>√3+m>D, impossible.
* Each i in A has at most one minimum neighbor in S. If iZ=m
  with Z in S then for the partner P of i and r=PZ≤1,
  ```
    cos(angle iZP) = (m²+r²−D²)/(2mr) < −√3/2 .
  ```
  Thus the ray iZ is within strictly less than 30° of iP,
  including the straight limiting arrangement at Z. Two such
  neighbors would be at distance less than m from one another.
* Every minimum pair in S is a side of its convex hull. In fact
  each X in S has a supporting disk at some i in A; the outward
  unit vector X−i strictly exposes X among S. Thus the eleven
  form a strictly convex polygon. For XY=m and supports i,j
  of X,Y, the norm of the difference of these normals is at most
  m+D<√3, so their shorter turn is less than 120°. Follow the
  polygon along that turn: successive side normals lie between
  the chosen exposing normals by convexity. The directed sides
  therefore lie in a sector of angle less than 120°, as do their
  nonempty consecutive sums. An intervening vertex Z would give
  angle XZY greater than 60°, since the directed chords XZ and
  ZY lie in this sector. But XY is a shortest side of triangle
  XYZ.

There would be at most 0+8+11=19 minimum pairs, contradicting
twenty. This proves the claim. It concerns all eleven sites,
not just the ten members of I.

## Word exhaustion

In the weak case k=5 is impossible by
[1852](../pure-four-diameter-double-contact-closure-1852/theorem.md):
there are eleven mutually low further sites, at least four
doubles by (1), and the weak gap is exactly the required
m≥√(3/4+p)−√(3/4). In the strict case k=1 is impossible
by (1) and t≥1. For each remaining k, retain just 9−k actual
junctions in the weak case, 10−k in the strict case, forgetting
any others. In every test ten mutually low further sites can
be chosen to include all the measured junctions. No site is
required at an unselected transition.

Read the octagon as B P K Y F Q R A clockwise after reflection
if necessary (A here denotes the last letter). On any six
consisting of three opposite pairs the induced diameters are
exactly those three. The following rules are local exclusions.

* **1832:** BP, PK, FQ occupied and BQ or PF marked. Apply
  [1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
  on BPKFQR with its O=R. It requires neither the weak gap nor
  any other prescribed marks.
* For the other modes require BP occupied and **both** BQ,PF
  marked. The table lists all additional marks on the selected
  six, with all their nonlisted nondiameter distances low.
  This follows from the step-three list; among BPKFQR only
  BQ,PF,KQ,PR can be marks, and among BPYFQA only BQ,PF,BY,AF.
  ```
    mode   six      additional mark    further occupations
     0    BPKFQR          none                PK QR
     1    BPKFQR          KQ                  PK
     2    BPKFQR          PR                  PK
     3    BPYFQA          BY                  KY YF
     4    BPYFQA          AF                  KY YF
  ```
  In the weak case these are precisely modes 0–4 of
  [1841](../n19-h9-six-centers-six-marks-excluded-1841/theorem.md),
  **not** its six-mark census. All denominator and p bounds
  hold. In particular the KY site in 3,4 has just Y as support
  on BPYFQA and precedes the YF junction on the clockwise Y
  arc. Seven further sites for three-junction completion or
  eight for two-junction completion are available.
* In the strict case use only 1832 and **wide 0**, the separate
  verification below of mode 0 without its weak floor.

The checker enumerates k of the eight possible marks and the
indicated number of the eight support pairs independently;
there is no symmetry quotient. It takes the lexicographically
first (test, reading) among both directions from every starting
letter. All labeled choices close:
```
              k  choices   1832    0    1   2   3  4
   weak       1        8      8
              2      224    216    8
              3     1568   1472   96
              4     3920   3416  376   56  40  24  8
   strict     2       28     28
              3      448    448
              4     1960   1936   24
              5     3136   2944  192
```
The strict 0 column uses wide 0 exclusively. These counts refer
to selections in the relaxed tests, not realizable point sets.

## Wide 0

Use the adjacent chart in 1841 with X=j(B,P), W=j(P,K),
Z=j(Q,R) the actual junctions there, and
```
       a=BP, b=FQ, w=XW, r=PK, p=ab .
```
The interchanged distances to B,P exchange F,Q by reflection,
so p=ab regardless of the minimum. The two clockwise rotations
about P and W, the strict comparison FX<b, and the signed turn
from KW to KR used in 1841 depend only on these contacts, the
induced marked distances and RW<1. In particular if z is the
signed unit chord of that last turn,
RW²=(D−1)²+D z² gives −1≤z≤1, with no weak-gap condition.

The included checker specializes that chart and all its low
slots to mode 0. It drops the check against
(√(3/4+p)−√(3/4))² entirely, retains only the [1/16384,1]
bounds for squared lows and uses 1000p≤172 from the four
matched diameters. Comparisons, rank gains for squared ratios
above powers of four, denominator clipping and the seven-known
completion rule are unchanged: seven other mutually low sites
are needed at low distance to X,W,Z and at low or unit distance
to the six letters. As in 1841, seven disjoint intervals give
the seven squared low ranks. Enumerate ordered pairs of these
radii at X,W, both circle-intersection signs, testing Z and
the six letters; do not reject by site count if a surviving
box could hold two sites. Fewer than seven surviving boxes of
capacity one contradict the required seven sites when all
boxes have that capacity.

Run closed dyadic intervals with outward arithmetic at scale
2⁻³⁴, widened products and integer-corrected square roots.
Bisect all four primary variables from [1/128,1] at each step
through depth 14. From depth i≥7 bisect z from [−1,1] through
i+1 steps, checking Z and completion at terminal extensions.
All primary leaves are resolved. Thus the two counts of
occupations suffice in their respective gaps, proving the
theorem.

Reproduce with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -O3 -std=c++20 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
Use `python3 -B masks.py --ledger` to print the chosen mark
set, selected junctions, test and reading on every row.
