# Nine centers force the strict gap

**Theorem.** In an exactly-nine-distance counterexample to
Erdős–Pach #132 on nineteen points with nine strict hull vertices,
suppose each hull vertex has a contact to a nonvertex at the
second-largest length. Normalize this length to one. For diameter
D, minimum m and p=D²−1 we necessarily have
```
         m < w := sqrt(3/4+p)−sqrt(3/4),
         equivalently p > m²+sqrt(3)m.
```
This is a necessary condition, not an exclusion of nine centers.

## One or two occupied junctions

Assume instead the weak gap m≥w. Use
[1482](../n19-h9-nine-centers-weak-gap-at-most-two-junctions-1482/theorem.md)
for notation and the bound j≤2 on occupied junctions. The
ten nonvertices have pairwise distances below one. With t of
them unsupported, the number of unit spokes is s=10−t+j.
The number e of unit hull pairs (marks) is at most nine and
e+s≥20, so j≥1. Each degree-two diameter vertex has its
two partners consecutive and their junction vacant.

Use the exact diameter and mark enumeration of 1482: cyclic
hull labeling, degrees one or two, disjoint diameters crossing,
least diameter graph G in its dihedral orbit. Require the same
diagonal and radial tests on **all** marks. For j=1 we need e=9.
Only one graph and mark assignment passes at e=9, and the
program verifies that all nine junctions are pivot flanks,
so none can be occupied. Thus j=2 requires e=8 and t=0.

Choose every two occupied junctions outside the flanks, with
no further symmetry reduction. There are fifty necessary labels.
The 46 inherited calls below use **only** local certificates of
1482 and its cited predecessors, not a three-junction assumption.
The checker uses the exact two occupied junctions and checks all
high pairs within each specified hull word.

* D (5) and unit (2) use the full pair with both occupied
  bases and a contact of another center without a second
  support inside the word. D uses four disjoint diameters
  inducing at most six diameter edges, verified for every
  row. Unit uses G=04 05 16 27 38, hence p<1/6 by the
  weak-gap packing in
  [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md).
* For that same G the autoQ (7), chain0 (2), chain1 (2),
  fork0 (1), fork1 (2) and new3 (8) calls have the same
  small clip. AutoQ uses AB,BP and a truly vacant FQ, with
  both neighboring centers outside the word. The chain calls
  use FQ and BP or PK. Fork uses FQ and EU or BT, with the
  absence of other supports in the word at T for fork0.
  New3 uses just BP within its six letters and three more
  contacts at centers with no occupied junction within them.
* Marked (10) tests the full eight-letter order including
  the fourth diameter and the at-most-five induced edge
  condition of
  [1478](../n19-h9-nine-centers-at-most-thirteen-spokes-1478/theorem.md).
  The occupied pairs among its six measured centers are
  precisely BP and EF, allowing any Q and A contacts.
* New1 (1) and new2 (6) of 1482 use four disjoint diameters
  inducing at most five edges, so p<.21. New1 uses BP,FQ
  and the extra diameter KC with the remaining distances from
  C to the six letters low. New2 uses BP,PK and Q,F contacts.
  For each test no unlisted junction within the six is present.

## Widening the one-junction chain

The four other rows have
```
        G=04 05 15 16 27 38,    marks=03 06 14 17 26 28 37 48.
```
The occupied pairs and words are
```
      08 12   123678           08 67   678123
      12 34   123678           34 67   678123
```
Read the words as BPKFQT in counterclockwise order (reflect if
necessary). They satisfy the incidences of new3, but not its
graph hypothesis. Here deleting vertex 5 leaves the induced
matching 04,16,27,38. Every pair of those diameter directions
has line angle at least 2 acos(1/D), by the vector-sum proof
of 1431 since neither connecting side can be a diameter. The
four gaps modulo π give
```
    8 acos(1/D) ≤ π,     p ≤ tan²(π/8) = 3−2 sqrt(2) < 43/250.
```
We therefore **rerun** the chart on this wider domain; no
p<1/6 bound is presumed.

Explicitly BF=PQ=KT=D and BQ=PF=PT=KQ=1 are all the high hull
pairs on these letters. Only BP is occupied within the word,
at X. With a=BP,b=FQ,c=PK,d=QT and l(x)=sqrt(1−x²/4), the
two consecutive full pairs give ab=cd=p and the frame of 1482:
```
   P=(0,0),  Q=(D,0),     e=((a+b)/2,l(a−b))/D,
   f=((c+d)/2,−l(c−d))/D, B=a e,  F=Q−b e, K=c f, T=Q−d f,
   X=(a/2)e−l(a) Je,
```
where J is counterclockwise quarter-turn. Use b≤2a because X
lies on or inside the line of the opposite hull side FQ. The
twelve primary low lengths are
```
        BP FQ PK QT BK BT FK FT FX QX KX TX.
```
Append contacts at Q, F and K in order. None of these centers
has an occupied junction with another of the six, so these
contacts are distinct and have low distances to all preceding
sites except their own support. For each center U with paired
diameter endpoint V, use
```
        U+(1−z²/2)v+z l(z) Jv,     v=(V−U)/D,     −1≤z≤1.
```
The squared distance to V is (D−1)²+D z²<1, justifying this
range. The new low lengths number six, seven and eight
respectively, with fixed indices at each stage.

## Replay

Use Python 3.10+ and GCC C++20 with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -O3 -std=c++20 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```

The receipt gives G, marks and occupied junctions (read in
pairs), test and word for all fifty rows. The four numerical
lines give width case, open, bounds, chain, gap and extension
leaves. The widened replay uses exactly the width domains,
depths and interval rules of new3: h=max(a,b,c,d) in [1/128,1],
u,v in [0,1], and (a,b,c,d)/h varying over
```
   (1,uv,u,v), (uv,1,u,v), (u,v,1,uv), (u,v,uv,1).
```
Use simultaneous closed bisections through depth fourteen.
At depth i≥7 try the Q-contact through depth i+2, then the
F-contact through depth thirteen, and for i≥13 the K-contact
through depth thirteen. A surviving extension only permits
further primary subdivision. Use outward intervals in units
of 2^(−34), 128-bit products and integer-corrected square
roots. Require the low lengths in [max(w,1/128),1] and
apply strict ordering and factor-two rank propagation on
the seven low levels as in 1482.

The widened search closes 581,956 primary leaves with none
open. This excludes the remaining weak-gap cases.
