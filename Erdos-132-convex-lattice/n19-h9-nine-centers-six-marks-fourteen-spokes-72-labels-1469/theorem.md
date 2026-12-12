# Fourteen spokes at nine centers force six marks and 72 necessary labels

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices,
all nine supporting spokes, and fourteen spokes in total. Then
there are exactly **six** hull pairs at the second-largest
distance. No two occupied junctions on disjoint center pairs
can be the two bases of a full pair: that would require two
crossing diameters between those pairs and both remaining
cross distances equal to the second length. There are only
**72 necessary labels** in the enumeration below.

In particular, with nine centers and at least seven marks there
can be at most **thirteen** spokes, by
[1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md).
The 72 labels are not claimed realizable and the six-mark
fourteen-spoke case remains open.

## Incidences and inherited searches

Normalize the second length to one. Use the conclusion of
[1466](../n19-h9-nine-centers-fourteen-spokes-no-three-unsupported-1466/theorem.md).
The ten sites off the nine strict hull vertices H are supported
on the positive short arcs of the center-disk intersection, six
at open-arc singles, four at junctions of consecutive arcs.
All distances among these ten are low (below one); a spoke is
a unit contact to H and a mark is a unit hull pair. At least
six marks are needed to reach twenty unit pairs. For diameter
D, minimum m and p=D²−1 we have
```
      m ≥ w(1)=sqrt(D²−1/4)−sqrt(3)/2.
```
All diameter pivot flanks (partner pairs at degree-two vertices)
are vacant.

Use the exact graph and mark enumeration of 1452. Generate
diameter graphs G on cyclic 0,...,8 with degrees one or two
and disjoint edges crossing. Keep the least label under the
dihedral action. Take all **five**-vacancy sets containing the
flanks, and all mark subsets of size at least six satisfying
the diagonal and fan tests. A mark and a disjoint noncrossing
diameter require two diameter diagonals; two such marks require
at least one. No marked neighbor can be intermediate among
a vertex's diameter and marked neighbors in radial order,
so there are at most nine marks. No symmetry reduction of
vacancies or marks is made after fixing G.

The following local certificates are used with the exact
letter conventions of
[1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md)
and 1452. In either cyclic orientation write B,P,F,Q in order,
BF=PQ=D, BQ=1; full means PF=1. In these templates P follows
B immediately, Q follows F immediately; where used A precedes
B, U follows P, E precedes F and R follows Q immediately.
Only the specified high incidences are allowed within the
tested word. A continuation has its other center outside
the measured letters.

* **armP, armQ, wing, joint** are the full words of 1452.
  For arms add T between P and F with BT=D; use BP,FQ and
  a continuation beyond P or Q. Wing adds T as above and R
  with RP optionally marked, uses FQ,QR and the continuation
  beyond R. Joint adds A,U with at most one optional AF or
  UQ mark, using AB,BP,PU and the continuation before A
  or after U.
* **front, flip, leg** require four disjoint diameters inducing
  at most five diameter edges, hence p<.21 as in 1431.
  Front and flip use PF low and respectively add A with
  possible AF mark or U with possible UQ mark. Use AB,BP,FQ
  or BP,PU,FQ respectively. Leg uses the full word with
  A,E, AE=D and optional AF mark, AB,BP,EF occupied and
  FQ vacant.
* **opposed** requires four disjoint diameters inducing only
  those edges, so p<43/250. Use full ABPFQ with optional AF
  mark, AB,BP,FQ occupied and a continuation before A,
  beyond P, before F or beyond Q. This is match-opposed,
  as in 1452.
* **short, autoQ, chain0, chain1** use only G=04 05 16 27 38.
  Its five-direction packing with the weak gap gives p<1/6,
  as in 1431. Short uses full ABPFQ with optional AF mark
  and AB,BP,FQ occupied. AutoQ uses those letters with AB,BP
  occupied but FQ vacant, E,R outside the word. Any contacts
  at F,Q are then distinct with no second supports in the
  word, as required. The chain words, locally relabeled
  B,P,K,A,F,Q,T, have diameters BF,PQ,KT,BA and marks
  BQ,PF,PT,KQ, and use FQ plus either BP or PK respectively.

These tests use the displayed contacts, high pairs, clips and
the seven low levels, not the total number of singles or marks.
Their inherited searches account for 3,257 labels.

## An extra center with an unshared contact

For the two new tests use a fresh letter E between P and F,
not necessarily adjacent to F. The full pair has both BP,FQ
occupied. Require BE=D (test D) or BE=1 (test unit), with
EP,EF,EQ low. Also require that E has no occupied junction
with B,P,F,Q. Choose **any** spoke from E to a site U.
It has no second support among those four centers. It is
distinct from both selected junctions since those have exactly
their two indicated supports. No assumption on the other
possible support of U is made.

Take clockwise order B,P,E,F,Q, set a=BP, b=FQ, and write
l(x)=sqrt(1−x²/4), L=l(a−b). The full-pair frame and its
two actual junctions X at BP and Y at FQ are as in 1431:
```
 B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
 X=(a/2,−l(a)), Y=(a/2,−L+l(b)),      p=ab.
```
Let J be the counterclockwise quarter-turn and put
```
 T(v,z)=(1−z²/2)v+z l(z) Jv,      ρ=BE.
```
The direction BE precedes BF in the clockwise fan at B of
width less than π. Thus E=(ρ/D)T(F,h) for the positive
unit-direction chord h. Since
```
               EF²=(D−ρ)²+Dρ h²<1,
```
we can use 0≤h≤1. Finally
```
         U=E+T((B−E)/ρ,z),       −1≤z≤1.
```
Indeed UB²=(ρ−1)²+ρ z²<1, and both signs are covered.

Here are the clips on p,h.

* In test unit require the same last graph as short, so p<1/6.
* In test D exclude only the simultaneous inequalities p>1/4,
  h>1/2. Except for three isolated three-vertex paths, every
  listed graph has four disjoint diameters inducing at most
  six edges, checked in masks.py. Of their four cyclic direction
  gaps modulo π, at least two have no joining diameter and
  are at least δ=2 acos(1/D); every gap is at least
  ε=2 acos((D+1)/(2D)), by the vector-sum argument of 1431.
  At p≥1/4 we have δ>.924 and ε>.65 by the rational degree-six
  cosine lower bounds checked in the script. This contradicts
  2δ+2ε≤π. For three isolated paths, the two diameters at B
  are one component. Its turn is 2 asin(h/2)≥h. The disjoint
  direction intervals of the three paths leave three gaps of
  at least δ each, as in
  [1458](../n19-h9-nine-centers-fourteen-spokes-no-one-unsupported-1458/theorem.md).
  Thus p>1/4 and h>1/2 would require π>3·.924+.5.

Use the ten low lengths
```
          BP FQ FX PY XY EP EF EQ EX EY.
```
With t=(2a−b)/(4(L+l(a))) and v=(2b−a)/(4(L+l(b))),
```
 FX²=b²(1/4+t²),  PY²=a²(1/4+v²),  XY²=(l(a)+l(b)−L)².
```
Both |t| and |v| are below 1/3, so FX<FQ and PY<BP.
Append the six low lengths from U to B,P,F,Q,X,Y.

## Replay and residual scope

Use Python 3.10+ and GCC C++20 with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -O3 -std=c++20 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
python3 masks.py --ledger > ledger.txt
```
The optional ledger includes each chart word. The receipt
prints all surviving rows as G, vacancies, marks (read in
pairs), followed by `open`. The script checks directly that
none of these has two disjoint occupied bases of a full pair,
testing both pairings of their endpoints.

The new charts use outward integer intervals in units of
2^(−34), 128-bit products and corrected square roots as in
1458. The low interval is [1/128,1] by the rich factor-two
bound; also apply w(1) as a lower bound. Reject eight ordered
lengths by disjoint squared intervals and the stated strict
comparisons. On the primary ten lengths also propagate
factor-two rank gaps as in 1458. Primary boxes use the closed
domain a,b in [1/128,1], h in [0,1], bisecting all three
through depth eighteen. From depth j≥7 try the extension z
by closed bisection through depth j+3. An extension reaching
depth permits further primary subdivision. Strict order edges
from an enclosing extension interval remain valid on either
child. Test D closes 212,360 primary boxes; test unit closes
98,638. Both have zero open leaves.

| Marks | Labels | Excluded | Remaining |
|---|---:|---:|---:|
| 6 | 2,676 | 2,604 | 72 |
| 7 | 722 | 722 | 0 |
| 8 | 86 | 86 | 0 |
| 9 | 0 | 0 | 0 |

Of 3,484 labels, 133 use test D and 22 use test unit in
addition to the inherited exclusions. The residual diameter
graphs are 03 04 15 16 27 38 (4), 04 05 15 16 27 38 (4),
04 05 15 26 27 38 (4), and 04 05 16 27 38 (60).
