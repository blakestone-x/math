# Four second-length hull pairs: eight centers cannot support all ten sites at sixteen spokes

**Theorem.** In the nineteen-point, exactly-nine-distance
counterexample sector of Erdős–Pach #132, suppose there are nine
strict hull vertices, exactly four hull pairs of second-largest
length, sixteen spokes and eight centers. At least one of the ten
remaining sites is unsupported.

This excludes only the indicated full-support row. It does not
assert existence or nonexistence in the rows with unsupported sites.

## What remains to check

Suppose all ten remaining sites are supported. Use the
[75-label reduction](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md)
and its receipt. Normalize the second-largest length to one.
Write D for the diameter and p=D²−1; we have **0<p<1/6**.
A mark is a unit hull pair, a spoke a unit hull-to-inner pair.
There are seven low lengths (strictly below one), all in [1/128,1)
by the rich factor-two bound. All inner pairs are low.

The hull labels are cyclic modulo nine. Vertex T=8 has no spokes,
so **every distance from T to an inner site is low**. The centers
are cyclic modulo eight. Each has a positive short arc on the
boundary of the intersection of their closed unit disks. Six
junctions of consecutive centers are occupied; each such site has
exactly the indicated two spokes. No assumption is made on the
positions of the remaining four sites.

The mask checker reads each of the 75 open rows once, allowing
either orientation by reflection. The first four fields in the
receipt are the old profile, diameter pairs, vacant junction pairs
and marks. Read each edge list two digits at a time. There follow
the test, its word of hull labels and the indicated extra junctions.
All patterns below specify **all** diameters and marks within their
selected word; other pairs in the word are low. Extra junctions use
only their stated two supports, and the checker ensures any new
support differs from the selected labels. No two selected junctions
are the same.

Let J be counterclockwise quarter-turn, l(r)=sqrt(1−r²/4), and put
```
 move(O,V,r,ε) = V−(r²/2)(V−O)+ε r l(r) J(V−O)
```
on the unit circle about O. The sign is +1 for counterclockwise,
−1 for clockwise. On one short arc this gives the new junction by
rotating the old one about the center. At a junction it gives the
new center by rotating the old one about the junction, since the
outward normals turn in the traversal sense through an angle less
than π. Arc order, not absence of intermediate single sites, is
what determines these signs.

## Full pairs and two inherited charts (35 rows)

For these and the next three patterns take B,P,F,Q clockwise,
BF=PQ=D and BQ=PF=1.

* **joint, 24.** The word BPFQAU has consecutive centers A,B,P,U
  and the additional mark is absent, AF or UQ. The occupied
  junctions are AB,BP,PU and the printed continuation on A or U.
  This is the joint chart of
  [1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md),
  with A,U in place of S,C. It measures no junction at F or Q,
  and hence uses no spoke at either. The optional reflection
  interchanges the two possible mark locations and the two
  continuation sides, both allowed there.
* **wing, 11.** The word BPFQVS has clockwise hull order
  B,P,V,F,Q,S. There is an extra diameter BV and SP may be marked.
  The occupied junctions are FQ,QS and the printed continuation
  on S. This is precisely the wing chart of 1374 with V in place
  of A. In particular T is B or P, and that chart does not
  use a junction at BP.

These applications use the local tests of 1374, not its assumption
on the total number of marks or occupied junctions. The only
measured unit contacts are those just specified; all other
distances from a selected inner site to selected hull sites are
low even at a sterile corner.

## The auxiliary intersection when one corner is sterile

The next words are BPFQA with A,B,P consecutive centers in that
clockwise order, X and Z occupied at BP and AB respectively. AF
may be marked, with no further high pairs in the word besides the
full pair. Put a=BP, b=FQ. In the full-pair coordinates of
[1391](../n19-h9-four-second-pair-nine-center-complete-1391/theorem.md),
```
 L=l(a−b),       p=ab,           R=l(a)+l(b)−L,
 B=(0,0),        P=(a,0),       F=((a+b)/2,−L),   Q=((a−b)/2,−L),
 X=(a/2,−l(a)),  Y=(a/2,−L+l(b)).
```
Here **Y is only a geometric intersection of two unit circles**.
It need not be on the intersection boundary, and it is not used
as a site. Indeed, even when F or Q is sterile the following
parametrization remains valid:

* If HF=1 and HQ<1, then H=move(F,Y,d,+1).
* If HQ=1 and HF<1, then H=move(Q,Y,d,−1).

In both cases d=YH belongs to (0,2]. For the first claim the unit
vector H−F has horizontal component less than −b/2 by expanding
HQ². This is exactly the open short arc from (−b/2,l(b)) to
(−b/2,−l(b)) through (−1,0), traversed counterclockwise. For the
second use the reflected arc with horizontal component greater
than b/2, traversed clockwise. These are disk inequalities, not a
claim of cyclic adjacency involving a sterile vertex.

**gapP, 12.** Here Q=T. The printed junctions are FE and PU,
giving H and a further site on P. Since E is outside the word,
HF=1 and HQ<1. The first parametrization gives the exact H used
in the gapP test of 1391 even if E follows rather than precedes F.
That test does not reconstruct E or use any other fact about its
position. Its final point is move(P,X,r,−1) since U follows P.
The seven low distances from that point to B,F,Q,X,H,Z,A are
available as before. This proves applicability of the unchanged
gapP certificate, including its p bound.

## Reconstructing the center at H (14 rows)

**leg, 10.** H is the printed junction EF with E immediately
preceding F in clockwise center order. AE may be D or low; all
other distances from E to the word are low.

**mirror, 4.** F=T, AF is **marked**, and H is the printed
junction EQ, with E immediately preceding Q in clockwise center
order. AE=D; all other distances from E to the word are low.

Use the primary variables a,b,h=XZ,d=YH. To audit the two
extensions put
```
 t_x=(2a−b)/(4(L+l(a))),     t_y=(2b−a)/(4(L+l(b))),
 c=l(a)l(h)−ah/4,            s=(l(a)h+a l(h))/2,
 C=l(b)l(d)−bd/4,            S=(l(b)d+b l(d))/2,
 Z=move(B,X,h,+1)=X+h(c,s),
 H=Y+d(σC,−S),   σ=−1 in leg and +1 in mirror.
```
Use the seven common low entries BP,FQ,FX,XZ,PZ,FZ,QZ as in 1391:
```
 FX²=b²(1/4+t_x²),           PZ²=1−2ahc,
 FZ²=FX²+h²+bh(−c+2t_x s),  QZ²=FX²+h²+bh(c+2t_x s).
```
The strict comparisons FX<FQ, FZ<QZ, XZ<QZ hold since
|t_x|≤1/(2 sqrt(3)), t_x≥−1/(4 sqrt(3)), c≥1/2 and 0≤s≤1.
For K=F in leg or Q in mirror, let K' be the other corner.
The additional five low entries are
```
 HK'²=1−2bdC,                  y=PY²=a²(1/4+t_y²),
 HB²=y+d²+ad( σC+2t_y S),     HP²=y+d²+ad(−σC+2t_y S),
 HX²=R²+d²−2dRS,              HZ²=(σdC−hc)²+(R−dS−hs)².
```
Only the five distances from H are tested, not y itself. Since
HK'<1, C>0. Use HB<HP for leg and HP<HB for mirror.

For r=AB and r'=EK reconstruct
```
 A=move(Z,B,r,+1),            E=move(H,K,r',+1).
```
In **both** cases E precedes K in center order. In particular
the negative sign of the move from Y to H in mirror is unrelated
to this positive sign for recovering E. Append the distances
from A to B,P,F,Q,X,H, respecting the stated AF exception. From
E append the six low distances to B,P,F,Q,X,Z. Ignore AE in leg;
in mirror require AE²=1+ab using the stored squares of BP,FQ.

## Single marks with only three junctions (14 rows)

Take B,P,F,Q **counterclockwise**, BF=PQ=D and BQ=1, PF low.
X,Y are actual occupied junctions at BP,FQ. Use the one-mark
calculation of
[1358](../n19-h9-two-second-pair-complete-1358/theorem.md)
with a=BP, b=FQ and 0<u=p/(ab)<1 by Ptolemy. The variables
are a,b,u and w=XW, for the extra occupied junction W below.
For clarity the shared calculation is
```
 i=(a−ub)/2, j=(b−ua)/2, g=sqrt(1−i²), k=sqrt(1−j²),
 Q=(0,0), B=(1,0), P=(1−ai,ag), F=(bj,bk),
 t=(a/2+i)/(l(a)+g), M=(1+t²)/4,
 X=((ub)²M/2,(ub/2)(l(a)+at/2)).
```
Compute Y by exchanging a,b in X and reflecting its horizontal
coordinate about 1/2. In particular QX²=(ub)²M. Use
PF²=1−2ab(gk−ji−u), XY²=1−2 X·(Y−B), and the strict inequalities
QX<FX and BY<PY from the four-corner calculation in 1358.
No further comparisons from that paper are needed.

* **flip, 10.** Word BPFQU with U following P. UQ may be marked.
  W at PU is move(P,X,w,+1). Recover U=move(W,P,PU,+1).
* **front, 4.** Word BPFQA with A preceding B. AF may be marked.
  W at AB is move(B,X,w,−1). Recover A=move(W,B,AB,−1).

Test BP,FQ,QX,FX,BY,PY,PF,XY and QW,FW,XW,YW, plus BW in
flip or PW in front. The last squared length is
`1−2aw(l(a)l(w)−aw/4)` in either case: place B=(0,0), P=(a,0),
X=(a/2,l(a)). W then changes the horizontal coordinate of X
by −w(l(a)l(w)−aw/4) in flip and by the opposite in front.
Append the six distances from the recovered center to B,P,F,Q,X,Y
with the single optional mark noted above. No fourth junction
from 1358 or 1391 is required.

## Exact verification

The new checker uses the outward arithmetic of 1391: endpoints
in units of 2^(−34), signed 128-bit products and integer
correction of square-root seeds. The four primary intervals start
at [0,1] except d in [0,2]; the diameter clip uses p≤1/6.
All additional center chords start at [1/128,1]. Reject low
intervals disjoint from [1/128,1], or required equalities with
disjoint intervals. If an optional mark is possible, its entry
is omitted or replaced by a duplicate BP. Strict comparisons and
strictly disjoint squared intervals give a graph of inequalities.
A chain of eight low lengths is impossible. On primary entries
also propagate the factor-two rule: if two lengths increase
strictly and 4^k times the smaller square is below the larger
square, the zero-based rank increases by at least k+1.

Bisect all primary coordinates together. From depth j≥7 try the
first additional center through depth j+2. On reaching that
secondary depth, try E when applicable. A remaining extension
permits further primary subdivision, not acceptance. The following
limits suffice, with zero open primary leaves:

| Chart | Primary depth | E depth | Primary leaves |
|---|---:|---:|---:|
| leg | 14 | 13 | 1,957,546 |
| mirror | 17 | 17 | 2,296,996 |
| flip | 15 | none | 589,336 |
| front | 15 | none | 540,001 |

Run from this directory with Python 3, GCC C++20 and assertions on:
```sh
python3 masks.py ../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/receipt.txt > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```
For a dependency audit regenerate that input per 1399 and rerun
the unchanged 1374 joint and wing searches and 1391 gapP search
per their manuscripts. In particular check the support lists
for those three tests, the auxiliary-arc argument when T=Q,
and the different rotations for H and E when T=F. These inherited
searches are not counted in the 5,383,879 new primary leaves.
The seven witness counts sum to 75, excluding the stated row.
