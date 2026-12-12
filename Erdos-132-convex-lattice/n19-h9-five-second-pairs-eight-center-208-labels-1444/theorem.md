# Five marks and eight centers: 208 necessary full-support assignments

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices,
five second-length pairs within the hull and eight hull vertices
having second-length contacts to nonvertices. If all ten nonvertices
have such contacts, the diameter graph, vacant junctions and
second-length hull pairs must form one of the **208** labeled
assignments in the receipt. These involve just twelve labeled
diameter graphs. No sufficiency or realizability is asserted.

## Enumeration

Use [1437](../n19-h9-five-second-pairs-eight-center-fifteen-spokes-1437/theorem.md).
In its notation t=0, s=15, j=5. Write H for the strict hull
vertices labeled cyclically 0 through 8, T=8 for the vertex with
no spoke (unit contact to a nonvertex), C=H minus T for the
centers, and I for the ten nonvertices. Normalize the second
length to one. The diameter D, p=D²−1 and minimum m satisfy
```
     m ≥ w(1),    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
All I-pairs and T-to-I pairs are low (below one). All seven
low lengths lie in [1/128,1) by the rich factor-two bound.
The eight closed unit disks centered at C have an intersection K
bounded by eight positive short arcs in cyclic center order. Five
sites of I are at distinct junctions, each supported by its two
consecutive centers; the other five are on open arcs.

Use the graph and marking rules of 1437, now choosing **three**
vacancies among the eight consecutive center pairs (including
07). In detail:

* Generate each diameter list G once in increasing edge order,
  with all centers active, disjoint diameters crossing and at
  most two center neighbors at any vertex. A diameter neighbor
  intermediate in the cyclic fan must be T. Include among the
  vacancies every pair of center partners of a pivot, since
  their distance h is low and w(h)<w(1).
* Take every five-element mark set M of nondiameter hull pairs
  satisfying the diagonal and fan tests. For disjoint noncrossing
  edges, a mark and a diameter require both diagonals in G, two
  marks at least one. In the fan of diameters and marks any
  intermediate marked neighbor must be T.
* If T is inactive (no diameter partner), it lies in K. Two or
  more marks at T must be exactly two to the ends of a vacancy.
  This finishes the initial count. For a center with T as sole
  diameter partner, any marked neighbors must all be in one
  vacant pair: the center lies in K but outside the disk of T,
  whereas a whole short arc with both junctions occupied lies
  in that disk. This is the separate vacancy test of
  [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md).

Profile digits are the number of centers having T as sole
diameter partner, the number of vertices with two center
partners, and the degree of T in G. The initial count covers
106 graphs and 761 graph-vacancy choices admitting mark lists;
reflections are retained.

| Profile | Initial | Removed by vacancy test | After all tests |
|---|---:|---:|---:|
| 000 | 12,152 | 0 | 64 |
| 001 | 6,272 | 0 | 28 |
| 012 | 1,176 | 0 | 0 |
| 020 | 7,494 | 0 | 0 |
| 021 | 3,372 | 0 | 0 |
| 032 | 294 | 0 | 0 |
| 111 | 7,056 | 3,300 | 84 |
| 122 | 1,680 | 1,120 | 0 |
| 131 | 392 | 240 | 6 |
| 212 | 1,176 | 580 | 26 |
| 232 | 108 | 76 | 0 |
| Total | 41,172 | 5,316 | 208 |

When inactive T has two marks, use T itself at its true junction
in the local tests. It has exactly its two indicated unit
contacts to C and all distances to I low. The checker confirms
that none of these cases needs a separate flank rejection and
that T is never simultaneously a measured hull letter in its
selected test. Thus the use as a junction site demands no
assumption that T is interior to the hull of C.

## Incidence certificates reused

Use either orientation of hull order by reflection. Unless
otherwise stated, B,P,F,Q are cyclic with BF=PQ=D and BQ=1.
Full means PF=1, single-mark means PF low. The listed high pairs
are exhaustive on the measured hull letters; any unlisted
pairs there are low. Consecutive **centers** need not be
consecutive vertices of H. Junctions used are occupied, and a
continuation at a measured letter has its second support
outside the word. No particular position of an open-arc single
is presumed.

Here are the numerical conditions checked separately in the
script:

* `path`: the degrees of G are eight ones and one two. Thus a
  three-vertex path and three isolated edges give p<1/6 by the
  weak-gap five-direction calculation in 1399.
* `pack`: four disjoint diameters induce only those four edges.
  By 1399, p≤3−2 sqrt(2)<43/250. For `matching` these are the four
  diameters induced on C. Then in a full pair with both corner
  diameters in C, if p>1/6 use also
  (BP+FQ)(1+p)+6p≤2 by the angular bound of 1399.
* `sparse`: four disjoint diameters induce at most five
  diameter edges. Then p<.21 by the three large direction
  gaps and one smaller gap of
  [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md).
  This uses no nine-center assumption.

The following are local applications, not appeals to earlier
finite censuses with different numbers of junctions or marks.

1. `at` uses single, full, side, joint, armP, armQ and wing
   exactly as in 1399. In particular the full perimeter test
   uses ten supported sites, or eleven when adjoining inactive T:
   all are exposed on K, of mutual distances below one; the same
   two disjoint chains have the same bounds on numbers of sides,
   leaving at least as many unused sides (1399, add-full).
   `tests` also allows the local words catalogued in
   [1408](../n19-h9-four-second-pairs-eight-center-occupancy-1408/theorem.md).
   The four-junction flip uses no p clip. Opposed requires
   `pack` and uses match-opposed of 1399 without a further
   angular constraint.
2. `regular` uses gapP and gapQ of 1399, requiring `path` or,
   for gapQ only, `matching` with the angular restriction above.
   The words ABPFQ are full with AF optionally marked, AB and BP
   occupied, FQ missing, and the extra contacts at F and P or Q.
3. `finish` uses the local patterns of
   [1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md).
   The prefix end- means either the `path` clip of 1404, or in
   the three-junction front/flip tests the `sparse` clip of
   1431. In end-gapP, Q=T and the second support at the F contact
   may be on either side. In end-leg, E precedes F and AE is
   low or D. In end-mirror, F=T, E precedes Q, AE=D, AF=1.
   The three-junction flip here differs from the unrestricted
   **four**-junction test.
4. `extra` uses the full ABPFQ pattern with AF optionally marked,
   AB and BP occupied. Short requires FQ occupied and `path`,
   using 1431. With FQ not occupied, legD requires EF occupied,
   E preceding F, AE=D and E otherwise low to the word, using
   1431 with `sparse`. The autoP and autoQ words require
   `path`, or for match-autoQ, `matching` and both corner
   diameters in C. They supply gapP or gapQ as follows.

For autoP or autoQ the center F has a spoke, and every
occupied junction at F has its other support outside ABPFQ.
Select any of F's I-contacts H. For autoQ do the same at Q,
giving V. The two sites are distinct and low to all other
measured letters besides their respective centers. For autoP
instead take V at PU, U the next center outside the word.
All are distinct from the sites at AB and BP.

In particular this use of 1431's autoQ does not require F,Q
consecutive in C. In clockwise full-pair coordinates,
a=BP, b=FQ, l(x)=sqrt(1−x²/4), L=l(a−b),
```
 B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
 X=(a/2,−l(a)), Y=(a/2,−L+l(b)).
```
Y is an auxiliary circle intersection, not used as a site.
By HF=1 and HQ<1 the horizontal component of H−F is below
−b/2, so H is reached from Y counterclockwise about F.
Similarly V in autoQ is reached clockwise about Q. Both
chords from Y lie in [0,2]. In autoP the site V is reached
clockwise about P from X. These are precisely the rotations
and low lists of gapQ and gapP, by the auxiliary-intersection
proof in 1404. Whether there are other centers between F and
Q is immaterial.

## Three fresh interval certificates

**Wide front and flip (96 and 92).** The checker requires
`broad`: either three disjoint diameters inducing just those
three, or four disjoint diameters inducing at most seven.
In the first case all three direction gaps modulo π are at
least 2 acos(1/D), hence D≤sec(π/6). In the second case
D<1.143 by the direction bound of
[1414](../n19-h9-four-second-pairs-eight-center-excluded-1414/theorem.md).
Thus **p<3341/10000** suffices in both cases.

Use the single-mark, three-junction front and flip charts of 1404
in counterclockwise order, with this widened clip replacing that
of 1431. X,Y are the sites at BP,FQ. In front the extra center
A precedes B and W is at AB, with AF optionally marked. In flip
the extra center U follows P and W is at PU, with UQ optionally
marked. The variables are a=BP, b=FQ, u=p/(ab), w=XW in [0,1]
by Ptolemy and the low distances. The formulas, signs and low
entries through recovery of A or U are unchanged; in particular
QX<FX and BY<PY use the single-mark pattern, not the tighter
clip. Write J for the counterclockwise quarter-turn.

Require an additional center E outside these five letters:
```
       front:   O=Q, R=P, OE=D,
       flip:    O=B, R=F, OE=D.
```
In each case OR=D; the mask check verifies g=ER is low. The
two circle placements, with x=g/D, are exactly
```
       E = R − (x²/2)(R−O) ± x l(x) J(R−O).
```
Append g and the three low distances from E to W,X,Y, which
do not list E as a support. For each other distance from E
to a measured hull letter outside O,R, allow any high status:
if its squared interval meets [1,D²], omit the distance;
if strictly above D² reject; if strictly below one append it
as low. Thus no further unmarked hull distances are presumed.
The two site arrays in this step start with B,W,P,F,X,Y,Q,A
in front and P,W,B,F,X,Y,Q,U in flip. Where the denominator
cannot be verified positive the test permits further primary
subdivision instead of rejecting.

**Wide mirror (12).** Use end-mirror's full pair, order, marks
and junctions, but delete the clip on p altogether. Specifically
F=T, AF=1, and E precedes Q with AE=D, all E distances to
B,P,F,Q low. The sites are X at BP, Z at AB and H at EQ.
Rotate from the auxiliary Y clockwise about Q to H, then
recover E by turning Q counterclockwise about H. Recover A by
turning B counterclockwise about Z. The signs, strict comparisons
and entries are exactly those of 1404 mirror; in particular HP<HB
uses HF<1. No spoke at T is used.

## Reproduction

Python 3.10+, GCC C++20 and assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
python3 masks.py --ledger > ledger.txt
```
The optional ledger gives profile, G, three vacancies, M, test
and witnesses. Read each edge field in pairs of digits. The
receipt prints the 208 open assignments and totals, then the
three new interval searches only. To audit the inherited
certificates rerun the linked local searches; no previously
computed list of surviving labels is an input here.

As in 1431 use closed outward intervals in units of 2^(−34),
128-bit products and integer-corrected roots. Low entries must
meet [1/128,1]; an optional unit entry may be omitted or
replaced by a duplicate when permitted. Disjoint squared
intervals and the stated strict inequalities give directed
edges. A walk with seven edges is impossible in seven ordered
low ranks. Primary entries also use the factor-two rule: for
strictly increasing lengths with 4^k times the smaller square
less than the larger square, the ranks differ by at least k+1.

Bisect all four primary intervals simultaneously. Each starts
at [0,1], except YH in [0,2] in mirror. At depth j≥7, try the
first additional center through depth j+2 and, upon reaching
it, the last center through depth 14 for both diameter lifts
or 17 in mirror. Each center chord starts in [1/128,1].
Reaching an extension depth without exclusion permits further
primary subdivision, never rejection on its own.

| Test | Primary depth cap | Primary leaves | Open leaves |
|---|---:|---:|---:|
| Wide flip | 16 | 1,464,016 | 0 |
| Wide front | 16 | 1,299,526 | 0 |
| Wide mirror | 17 | 7,839,301 | 0 |

Thus the three new certificates exclude 200 assignments in
addition to the transferred exclusions and vacancy test.
This is a full-support reduction only, not a solution of the
eight-center case or the nineteen-point problem.
