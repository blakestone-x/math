# Nine strict hull vertices require at least three second-length hull pairs

**Theorem.** In any nineteen-point, exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, at least three pairs
among those vertices have the second-largest length. This does not
exclude the nine-hull case or settle the nineteen-point problem.

## Scope and witnesses

By the [one-pair exclusion](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
only exactly two hull pairs at the second length need to be ruled out
here. Normalize that length to 1, write D>1 for the diameter, and call
the seven smaller lengths low. Use these preceding reductions:

* The [endpoint test](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md)
  reduces to three occupancies.
* The [unsupported-site exclusion](../n19-h9-two-second-pair-unsupported-excluded-1337/theorem.md)
  removes the row with nine centers and one unsupported site.
* The [sterile-vertex test](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
  gives three possible labeled diameter graphs for the eight-center row.
* The [full-mark exclusion](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md)
  leaves the following labeled two-mark lists. A mark is a hull pair
  at distance one.

| Centers | Diameters | Meeting marks | Disjoint marks | Total |
|---|---|---:|---:|---:|
| 9 | 04 05 16 27 38 | 7 | 17 | 24 |
| 8 | 04 15 26 37 | 12 | 28 | 40 |
| 8 | 04 15 26 37 38 | 7 | 17 | 24 |
| 8 | 04 15 26 37 48 | 7 | 17 | 24 |

We check all 112 labels directly, including the 26 treated by the
[shared-fork argument](../n19-h9-two-second-pair-shared-fork-excluded-1354/theorem.md).
We restate its one-mark asymmetry below. No classification of the inner
diameter or identification of a pair attaining it is needed.

The cyclically ordered centers are 0 through 8 in the first row and
0 through 7 in the other three. In the first row only the junction
between centers 4 and 5 is unoccupied. In the others all cyclic
junctions, including that between 7 and 0, are occupied. We use the
unit disk boundary geometry of the preceding reductions: each center
contributes a positive arc shorter than a semicircle, in the cyclic
order of the centers, and an occupied junction has exactly its two
indicated unit contacts. Inner pairs are low.

For each label the receipt gives a word ABPFQ and a pair PT. Read
the center cycle in one sense or the other so A,B,P,T are consecutive
and F,Q are consecutive, and A,B,P,F,Q occur in that order. All six
centers are distinct. Within the five-letter word the exact diameters
are BF and PQ, and the only mark is BQ. The junctions
```
            W=J_AB,    X=J_BP,    Z=J_PT,    Y=J_FQ
```
are occupied. The mask script repeats the candidate and full-mark
tests of the linked full-mark exclusion, then verifies these
conditions. It requires no other distances incident with T.

Thus among the nine sites A,B,P,F,Q,W,X,Y,Z we have
```
          BF=PQ=D,
          BQ=AW=BW=BX=PX=PZ=FY=QY=1.
```
The other 26 distances must all be low. We show this is impossible
with the stated order of contacts.

## One-mark asymmetry

Reflect if necessary so A,B,P,F,Q are in counterclockwise order.
Put Q=(0,0), B=(1,0). Define
```
  a=BP,   b=FQ,    p=D²−1,    u=p/(ab).
```
Ptolemy gives D²≤ab+PF<ab+1, so 0<u<1. By convexity P and F lie
above QB. The diameter equations give
```
  i=(a−ub)/2,   j=(b−ua)/2,    g=sqrt(1−i²),   k=sqrt(1−j²),
  P=(1−ai,ag),                 F=(bj,bk).
```
Both i and j are strictly between −1/2 and 1/2. With principal
inverse sines let
```
  δ=asin(a/2)−asin(i),    γ=asin(b/2)−asin(j).
```
Both are strictly between zero and π/3. We have
```
  X=(1−cos δ,sin δ),   Y=(cos γ,sin γ).
```
Indeed BP is at angle acos(i) from BQ, while BX must make angle
acos(a/2) with BP. The sum of the two angles lies between 120 and
240 degrees, impossible since QX<1 and BQ=BX=1. Their difference
gives the stated X. The same argument at Q gives Y.

We need **QX<FX and BY<PY** even when PF is very close to one.
Write α=asin(j). Then
```
 FX²−QX² = b²−2b[sin α(1−cos δ)+cos α sin δ]
          = b[ua−2 sin(δ−α)].
```
At fixed a,u the derivative in b of asin(i)+asin(j) is
(1/k−u/g)/2, strictly positive since
```
 g²−u²k²=(1−u²)(1−((1+u²)a²−2uab)/4)>0.
```
At b=0 the sum is asin(a/2)−asin(ua/2). Consequently
−π/2<δ−α<asin(ua/2), proving QX<FX. Exchanging B with Q,
P with F, X with Y and a with b gives BY<PY.

## Turning on the occupied arcs

Let J denote counterclockwise quarter-turn, l(v)=sqrt(1−v²/4),
w=XW and ξ=2 asin(w/2). On the arc centered at B we travel from
W to X counterclockwise, regardless of any intermediate single
contact. Thus
```
  W = X−(w²/2)(X−B)−w l(w) J(X−B)
    = (1−cos θ,sin θ),      θ=δ+ξ.
```
Since θ<2π/3 and QW=2 sin(θ/2)<1, actually θ<π/3.
It follows that **QX<QW and XW<QW**. Also **YW<XY**. Indeed
for L(v)=(1−cos v,sin v),
```
  1−|Y−L(v)|² = 2 L(v)·(Y−B).
```
Its derivative is 4 sin(γ/2) cos(v+γ/2), positive over
δ≤v≤θ since θ,γ<π/3.

The extensions use r=AB and s=XZ. At W the outward unit normal
W−A turns counterclockwise to W−B through the exterior angle,
strictly less than π since the unit circles meet transversely.
On the arc centered at P, the ray PX turns counterclockwise to
PZ. The chord formulas give
```
    A = B + (r²/2)(W−B) + r l(r) J(W−B),
    Z = X − (s²/2)(X−P) + s l(s) J(X−P).
```
These signs use boundary order, not proximity guesses about the
next site. In particular the two extensions preserve the common
box for the seven sites B,P,F,Q,X,Y,W.

## Exact computation

First use parameters a,b,u,w. To enclose the coordinates of X
without cancellation put
```
  t=(a/2+i)/(l(a)+g),      M=(1+t²)/4.
```
Then g−l(a)=ubt/2, and
```
  QX²=2(1−cos δ)=(ub)²M,     sin δ=(ub/2)(l(a)+at/2).
```
The first identity follows by adding the squared differences
(a/2−i)² and (g−l(a))². Exchange a,b for the analogous formulas
for BY² and γ.

The primary stage tests the thirteen low lengths
```
     BP FQ QX FX BY PY PF XY QW PW FW XW YW.
```
Use squared norms and these identities:
```
 PF² = 1−2ab(gk−ij−u),                QW² = 2 W_x,
 XY² = 1−2X·(Y−B),                   YW² = 1−2W·(Y−B),
 PW² = 1−2aw(l(a)l(w)−aw/4).
```
The first four follow by subtraction and the unit radii. For the
last, (P−B)·(W−B)=a sin(asin(i)+θ)=a sin(asin(a/2)+ξ).
The center stage adds AB, AP, AF, AX, AY, AQ. The last stage
adds ZB, ZW, ZF, ZX, ZY, ZQ, ZA, using the same center interval
to test ZA. In the code Z is named H in the last stage.

By the [factor-two bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
successive distance ratios are at most two since every length below
D has at least twenty occurrences. Thus every tested squared length
is in [1/16384,1]. Reject an interval disjoint from that range.
Also include the five strict comparisons proved above, and all
strictly disjoint squared-interval comparisons. With seven low
lengths, a directed walk of seven strict comparisons is impossible.
The bit test takes the union of predecessor sets, then takes six
more predecessor steps. At the primary stage also propagate lower
bounds on zero-based ranks, initially zero: along each strict
comparison increase by at least one, and by at least h+1 if the
smaller squared upper bound multiplied by 4^h is strictly less
than the larger squared lower bound. A lower bound of seven is
impossible. Early stopping of this propagation only weakens it.

Start the primary parameters independently on [0,1]. Bisect each
coordinate of a surviving box simultaneously, retaining both
closed halves, to at most depth ten. At any surviving box of depth
d≥7, bisect r on [1/128,1] to depth d+2, testing each extension.
For each surviving final r interval, bisect s on [1/128,1] to
depth twelve, again testing every extension. If every continuation
fails, the primary box is excluded. If an extension cannot yet be
excluded, the primary search would subdivide further or count an
open box at its cutoff. There are no open boxes.

The C++20 checker uses outward integer intervals at scale 2^34,
signed 128-bit products, positive denominator intervals and
square-root estimates corrected by exact integer comparison.
The primary leaf counts are 44,659 absolute bounds, 1,428,365
strict walks, 58,793 rank gaps and 69,554 failed extensions.
Of the center intervals, 690 reach the last stage; all last-stage
intervals close by range or strict walk. These counts are visits
with possible boundary overlap, not geometric configurations.

Run Python 3 and GCC C++20 with assertions enabled:
```sh
g++ -std=c++20 -O3 wing.cpp -o wing
(python3 masks.py && ./wing) | diff -u receipt.txt -
```
This excludes the 112 remaining two-mark labels, as required.
