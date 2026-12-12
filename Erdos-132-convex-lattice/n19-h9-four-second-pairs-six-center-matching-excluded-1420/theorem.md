# Four marks at six centers rule out the diameter matching

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices, six spoke centers, sixteen spokes
and exactly four pairs of hull vertices at the second length.
Then the matching alternative of
[1418](../n19-h9-six-center-matching-or-two-stars-1418/theorem.md)
is impossible. In particular the strict diameter gap and the
two stars of that theorem are necessary. This does not exclude
the stars.

Normalize the second length to one. Write D for the diameter,
p=D²−1, and call the seven lengths below one low. Every length
other than D has at least twenty pairs. Label the six centers C
in cyclic order 0 through 5. The three other hull vertices V
are noncenters. The ten sites off the strict hull are supported
on the six positive short arcs of the intersection K of the
closed unit disks centered at C. The six junctions are all
occupied; each has exactly the two indicated spokes. All pairs
among the ten sites are low. These are the occupancy facts of
1418; a spoke is a unit pair from a hull vertex to a site off
the strict hull. A mark is a unit pair of hull vertices.

Suppose every diameter-active vertex has exactly one diameter
partner in C. Then the graph induced on C is the matching
03,14,25 by crossing. Any two of its unoriented line directions
have smaller angle at least
```
                     δ = 2 acos(1/D).
```
Indeed the sum of the diameter vectors oriented to that angle
is also a sum of two vectors between different matched pairs,
each of length at most one. Packing three directions modulo π
gives D≤2/√3, in particular D(D−1)<1.

## The noncenters are all inactive

Each point of K is at distance **strictly** less than one
from every T in V. The arc endpoints are strictly inside T's
disk because T has no spokes. On the circle of a center P the
directions u inside T's disk satisfy
`u·(T−P)>|T−P|²/2`, a single open short arc. Thus the entire
short arc between the endpoints stays inside. Convexity gives
the assertion throughout K.

Suppose T has a diameter partner U, and let W be U's unique
diameter partner in C. On WU take Z with WZ=1. Then Z is in K.
Indeed every center Q other than W has UQ≤1; if WQ≤1 use
convexity, and if WQ=D, interpolation gives
```
                 ZQ²=(D−1)²+UQ²/D < 1.
```
Now TZ≥TU−UZ=1, contradicting the strict containment. This is
the unit-projection argument of
[1395](../n19-h8-three-second-pair-seven-center-excluded-1395/theorem.md)
with no vacant junction.

Consequently all three noncenters belong to K. No pair of them
is marked by strict containment, and each has at most one mark
to C: two contacts require a junction already occupied by a
different site. Thus **at least one mark lies within C**.

## A six-center packing bound

We show that **p<33/100**. The issue at the packing endpoint
is that K would be strictly inside the convex hull of C, with
no room for even one additional strict hull vertex.

Let A,B be any two consecutive centers and write their six
cyclic labels as A,B,U,F,Q,W, so AF,BQ,UW are diameters.
The directed angle γ from AF to BQ in the traversal sense
satisfies
```
                        δ ≤ γ ≤ π−2δ.
```
Indeed in counterclockwise orientation the three directed
segments AF,BQ,UW have pairwise positive cross products in
that order, by crossing with alternating endpoints. Their
directions therefore occur in this order between AF and its
reverse, with each of the three successive gaps at least δ.

Using points as vectors put
```
 r=(A−F+B−Q)/2,     d=(A−F−B+Q)/2,      q=(A−B+F−Q)/2.
```
Then r is the displacement from the midpoint of FQ to the
midpoint of AB; r and d are orthogonal. We have
```
 |r|=D cos(γ/2) ≥ D sin δ = 2 sqrt(p)/D,
 |d|=D sin(γ/2) ≥ sqrt(p).
```
Also A−Q=r+q and B−F=r−q have norms at most one, so
`|r|²+|q|²≤1`.

If p≥33/100 these imply
```
 |r|² ≥ 132/133 > .992,     |q| < .09,     |d| > .57.
```
In particular A−B=d+q and F−Q=q−d both have norm above .48.
For the outward unit normal n of the hexagon on AB we have
n·r>0 since F,Q are on the inner side. By orthogonality
the component of r along AB has absolute value at most
`|r| |q|/|A−B|`. Hence
```
       (n·r)² > .992 (1−(.09/.48)²) > .95.
```
But every point of K is in both unit disks about F,Q and
thus has squared distance at most `1−|F−Q|²/4<.95` to their
midpoint. All of K lies strictly on the inner side of AB.
Applying this to all six sides gives the claimed contradiction,
since V is in K. This proves the packing bound independently
of the four-mark count.

## One boundary in the cyclic mark list

No side of C is marked. For instance a mark 01 together with
diameter 25 would require two diameter diagonals by strict
diagonal sum, contrary to the induced matching. Thus the marks
inside C belong to the six pairs
`e_i={i,i+2}` modulo six. Between one and four of them occur.
Choose a marked e_i with e_(i−1) unmarked, necessarily possible
on this cycle. Put
```
   A=i+1,   B=i,   P=i−1,   F=i+3,   Q=i+2,   T=i−2.
```
The cyclic order up to reflection is A,B,P,T,F,Q. Among
A,B,P,F,Q exactly BF and PQ are diameters. BQ is marked,
AP is low, and only AF and PF can additionally be marked.
The junctions AB,BP,FQ,PT are all occupied. In particular the
last junction has T outside the five-letter word; all its
distances to the other measured sites except P are low.

* If PF is low, these are exactly the hypotheses of the
  [1367 single-leg certificate](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
  with optional AF mark and continuation PT. That local test
  uses only the indicated center order and junctions, not the
  total number of centers or of singles.
* If PF is marked, use the **opposed** chart of
  [1391](../n19-h9-four-second-pair-nine-center-complete-1391/theorem.md),
  widening its diameter bound as detailed below. It too permits
  the AF mark and the PT continuation.

Both alternatives fail. In particular no mark was discarded to
obtain a prescribed local pattern.

## Widened opposed certificate

The accompanying C++ checker is the opposed part of
[1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md)
with only the primary clip changed from `250ab≤43` to
`100ab≤33`. No four-direction packing assumption is made.
To audit the transfer, take a=BP, b=FQ, l(v)=sqrt(1−v²/4),
L=l(a−b). In the clockwise chart
```
 B=(0,0),  P=(a,0),  F=((a+b)/2,−L),  Q=((a−b)/2,−L),
 X=(a/2,−l(a)),       Y=(a/2,−L+l(b)).
```
The equalities BF=PQ=D and BQ=PF=1 give p=ab as in 1391,
so the wider clip is justified above. X,Y are the occupied
junctions BP,FQ. Z at AB is reached by rotating X about B
counterclockwise with chord h=XZ. The ten low entries
```
             BP FQ FX PY XY XZ PZ FZ QZ YZ
```
and the strict edges FX<FQ, PY<BP, FZ<QZ, XZ<QZ are unchanged.
In particular their proofs in 1391 require a,b,h≤1, not a
smaller clip on ab. With chord AB recover A by rotating B
about Z counterclockwise. Add its distances to B,P,F,Q,X,Y,
omitting AF if its interval permits a mark. For the required
continuation rotate X clockwise on P's circle; the checker
allows all four continuation choices from 1391. Add the seven
low distances to the previous eight sites other than the
rotation center.

The arithmetic uses closed bisections with outward integer
intervals in units of 2^(−34) and integer-corrected roots.
The rich factor-two bound gives the same [1/128,1] low range
and primary rank-gap tests as in 1391, with at most seven low
levels. The three primary variables start in [0,1]. At primary
depth j≥6 the center and final chord extensions are tried to
depths j+2 and twelve; an extension reaching its depth permits
further subdivision, not acceptance. At primary depth at most
fifteen there are 70,841 terminal boxes, zero unresolved.

Use GCC C++20 with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u receipt.txt -
```
The single-leg interval search is inherited, not included in
this count.
