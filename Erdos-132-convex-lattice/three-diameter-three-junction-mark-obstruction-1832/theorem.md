# Three disjoint diameters with three contacts forbid both crossed marks

**Local theorem.** In a finite planar configuration of diameter D>1,
suppose every smaller distance is at most one and all distances
below one (called low) belong to a common list
```
              0 < λ₁ < ⋯ < λ₇ < λ₈=1,     λᵢ₊₁ ≤ 2λᵢ .
```
Take six sites B,P,K,F,Q,O in cyclic order inducing exactly the
three diameter pairs BF,PQ,KO. Assume BP,FQ,PK are low and
there are ten further sites with all mutual distances low,
each at distance at most one from each of the six. Three of
these sites X,Y,W must have exactly the following unit contacts
among the six:
```
                       X: BP,   Y: FQ,   W: PK.
```
Then **BQ and PF are both low**. This excludes even a single
unit mark on either of those two pairs. No other contact or
mark data are required, nor a lower bound on the minimum in
terms of D−1.

The theorem has no hypothesis on hull size or on the other
diameters of the configuration. The ten sites need not be
nonvertices. For instance in a nineteen-point application
with ten mutually low nonvertices, one of X,Y,W might instead
be a further hull vertex low to those ten and at most one
from each of the six; we then still have at least seven
unmeasured sites with the required low distances.

## Coordinates

Orient counterclockwise by reflection as needed. Suppose
first BQ=1. Use mode 0 (full) if PF=1 and mode 1 (half)
otherwise. If only PF=1, exchange B,P and F,Q, and reflect
again, giving mode 2 (front). Thus throughout BQ=1, and the
ordered six, with the X and Y contacts unchanged, are
```
     full, half    B P K F Q O     W: PK
     front         B P O F Q K     W: KB.
```
We adapt the rotation chart of
[1819](../n19-h9-five-centers-weak-gap-four-doubles-excluded-1819/theorem.md)
without its fourth contact, its extra mark restrictions or
its 8/25 clip.

The diameter endpoints are strictly extreme. Each of the
three projective direction gaps between successive diameters
is at least 2 acos(1/D): orient a pair at the smaller line
angle θ and bound the norm 2D cos(θ/2) of their sum by
two cross distances. Thus 0<p=D²−1≤1/3.
The intersection of the six closed unit disks has interior
(the midpoint of two of the ten sites is strict) and all
six contribute positive arcs, by joining an interior point
to each diameter mate which violates just the chosen disk.
These arcs are short and connected by the other disks'
short-arc cuts. They follow cyclic endpoint order since
each radius outwards from its disk center exposes that
center in the negative direction among the six. At each
specified junction the successive outward normals turn
counterclockwise by less than π. Hence it is the left
intersection for its ordered pair, and two successive
junctions on one disk follow that disk's short arc.

Let J be positive quarter-turn, l(x)=√(1−x²/4),
T(v,x)=(1−x²/2)v+x l(x)Jv (rotation through signed unit
chord x). Set
```
      a=BP, b=FQ, u=p/(ab), w=XW .
```
Ptolemy on BPFQ gives 0<u≤1. In full, reflection in the
perpendicular bisector of BP exchanges F,Q by the
interchanged distances and their common side of BP, so
the trapezoid is cyclic and u=1. Use
```
   Q=(0,0), B=(1,0), i=(a−ub)/2, j=(b−ua)/2,
   g=√(1−i²), k=√(1−j²), P=(1−ai,ag), F=(bj,bk),
   t=(a/2+i)/(l(a)+g), M=(1+t²)/4,
   X=((ub)² M/2, (ub/2)(l(a)+at/2)).
```
Indeed subtract squared distances for P,F, and use
X=(B+P)/2+l(a)J(P−B)/a. Rationalizing gives
g−l(a)=(ub/2)t, whence QX²=(ub)²M and the displayed X.
Exchange a,b in that formula and reflect across abscissa
1/2 for Y. Use
```
           PF² = 1−2ab(gk−ij−u),
           XY² = 1−2 X·(Y−B).
```

Put U=P,V=B,ε=1 normally and U=B,V=P,ε=−1 in front.
For r=UK we have
```
      W=U+T(X−U,εw),        K=W+T(U−W,εr).
```
Indeed W follows X on the U arc and K follows U among the
supports at W, both reversed in front. Expanding the chords
gives VW²=1−2aw(l(a)l(w)−aw/4). Finally
```
              O=K+D T(W−K,z),         −1≤z≤1
```
since OW²=(D−1)²+D z²<1.

## Low ranks and extension cells

Use squared low slots
```
       BP FQ QX FX BY PY PF XY QW VW FW XW YW
```
(duplicate BP for the PF slot in full), then r and the
distances from K to V,F,X,Y,Q; then those from O to
U,W,V,F,X,Y,Q. The slots KV,KF,KQ and OU,OV,OF,OQ
may be unit: skip them or duplicate BP whenever their
intervals permit one. In the code VW is called BW; K
is called C locally. Each extension starts from the prior
stage, not a prior trial's optional slots.

Require lows to meet [1/16384,1] in squared form since
λ₁≥1/128. Arcs from a strictly lower interval to a higher
one require increasing ranks, and a squared ratio strictly
above 4^h requires an increase of at least h+1. Reject a
chain forcing eight ranks. The primary and O stages test
bounds, strict walks and rank jumps; the intermediate K
stage need only check new bounds and strict walks.

At the terminal O stage greedily select disjoint measured
low intervals in increasing order by earliest upper endpoint,
requiring strict separation. Eight are impossible. Skip the
cell test below six or if the first lower bound is nonpositive.
In a fixed realization the selected intervals stand for
distinct *actual measured values*. Call them known. Each
unmeasured site needs low distances to X,W,Y and low or
unit distances to the six letters. All seven sites must fit.
The following adapts the missing-rank method of
[1470](../n19-h9-six-centers-path-at-most-two-junctions-1470/theorem.md)
and adds a common-envelope test.

* With seven known lows, choose each ordered pair of their
  squared values s,t as distances squared from X,W. For
  anchors A,B taken as X,W, put d=AB and v=(B−A)/d. Try
  both signs in
  ```
       h=(d²+s−t)/(2d),     Z=A+hv ± √(s−h²) Jv .
  ```
  Require the remaining distances to overlap allowed
  intervals. In a fixed realization each choice determines
  at most one site; counting both signs at zero is harmless.
* With six known lows, there is one missing squared low value.
  Use each cyclic reading A,B,C of X,W,Y. If at least two
  anchor distances are known use a known pair A,B and the
  preceding formula, giving the first reading priority (in
  the other two require the third distance missing). With
  only the squared distance s at C known, take
  ```
      h=(C−(A+B)/2)·v,     Z=C−hv ± √(s−h²) Jv
  ```
  by the perpendicular bisector of AB, requiring both base
  distances missing. Any distance squared missing by this
  prescription or failing all known choices (including one
  for letters) must contain the same missing value. Require
  their intervals to have a common point in [1/16384,1].
  If all three are missing, allow one circumcenter without
  testing it; three distinct collinear anchors allow none.
* For six known lows, process the surviving noncircumcenter
  choices as coordinate boxes. Merge into an existing box
  only if the smallest axis-parallel rectangle containing
  both has squared diagonal strictly below 1/16384. Store
  this enlarged rectangle; otherwise keep a new box. Every
  represented site is still covered. Each individual formula
  choice accounts for at most one site even before merging
  (its position uses only known values), and every merged
  envelope holds at most one by minimum separation. Thus
  the number of boxes plus one bounds the actual population
  above until it reaches seven, when testing can stop.
  In particular the test never equates positions merely
  because their intervals overlap.

Both cell tests skip if a needed anchor separation has lower
bound below 1/256. Negative radicand upper bounds discard a
choice. Coordinates of possible further sites may be clipped
to [−2,2], since Q is the origin and each is in its disk.

## Exhaustion

Run with GCC C++20 and assertions:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
```
Closed intervals use units 2⁻³⁴, signed 128-bit products and
integer-corrected square-root seeds. Bisect all primary
parameters a,b,u,w in [0,1] at each depth, through depth 19
from zero (in full retain u=1). From depth i≥7 bisect r
in [1/128,1] through i+2 halvings and, at terminal r boxes,
z in [−1,1] through twelve halvings for i<13 or i+2 otherwise.
Use six-known cells only for i≥13. The extension rejects a
primary box only if all r,z trials close; an open trial
permits primary subdivision. All three primary open counts
are zero.
