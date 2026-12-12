# Full occupation at six centers excludes the strict two-star alternative

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose the strict
hull has nine vertices and exactly six centers give sixteen
spokes at the second length, normalized to one. With D the
diameter and m the minimum, necessarily
```
                      D²−1 ≤ m²+sqrt(3)m.
```
There is **no restriction here on the number of unit hull
pairs**. The matching alternative of
[1418](../n19-h9-six-center-matching-or-two-stars-1418/theorem.md)
is necessary. In particular, by
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md),
exactly four unit hull pairs are impossible in this row.

## Two fans and the minimum budget

Suppose the strict reverse inequality holds. Use 1418,
which imposes no count of unit hull pairs. The entire active
diameter graph is two disjoint stars. Each hub is a center
and has two leaves that are centers. The other active vertices
are additional leaves. Here a center is a strict hull vertex
with a unit pair (spoke) to one of the other ten sites I.
All six junctions of the intersection of the centers' unit
disks are occupied by sites in I, each with precisely its
two indicated contacts. The other four sites in I are singles
with one contact. Pairs within I are below one. We have
m<.315 and D≤1+m.

Call the hubs P,Q and their respective leaf sets A,B.
In cyclic order on active vertices, up to reflection, they
occur as
```
                         P, Q, A, B
```
where each set denotes a block. Indeed for every a in A and
b in B the segments Pa and Qb cross. With the list starting
at P, all a must lie strictly between Q and each b, in the
same sense for all b (opposite senses give disjoint intervals).
The end leaves of each block are exactly its two centers:
the diameter fan bound in 1418 forbids any center strictly
intermediate. Write f=|A|−1, g=|B|−1, so f,g≥1 and f+g≤5.

Recall the strict ledger in 1418. Among active vertices all
minimum pairs M are hull sides with a common unique diameter
partner. Hence they join successive leaves in one block;
|M|≤f+g. Each active vertex has at most one mixed minimum
(a minimum to a site outside the active set), always to I.
At most |M|−1 active vertices lack one. Thus there are at least
```
                f+g+4−(|M|−1) = 5+(f+g−|M|)
```
active vertices with mixed minima.

A mixed minimum from a leaf a in A must go to a single on
P's arc. In fact 1418's support test permits only P or a
fellow leaf as a supporting center. In the latter case the
segment from a to that leaf has length greater than 2−D.
But it does not cross any diameter Qb, and the two diagonals
of the resulting convex quadrilateral have lengths at most
one since they go between stars. This contradicts strict
diagonal sum. The same argument holds for B. Leaves in one
block cannot share a mixed neighbor by the common-partner
test in 1418, and the singles of the two hubs are distinct.

Consequently at most four leaves have mixed minima. At least
one hub does, and at most one of the f+g successive leaf
gaps is not minimum. If just one hub has a mixed minimum,
**every** such gap is minimum.

## Eight fan angles

Put λ=asin(m/(2D)). A minimum step on a radius-D fan spans
angle 2λ. Each fan lies in an angle less than π/3: the hull
angle is less than π and its end leaves are at most one apart.
For a hub whose end leaves are x apart, its occupied flank
junction is on the internal bisector at distance
```
        w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4) ≥ m
```
from it. By 1418, w is strictly increasing and a mixed minimum
at the hub forces w(x)=m.

Choose the hub with a mixed minimum as P, reflecting the
active order as necessary. Its angle is no larger than Q's
by monotonicity. If both hubs have mixed minima their
angles agree, and at least one block has all its steps minimum.
If just P has one, both blocks have all steps minimum. Thus
the two angles have the form 2kλ, 2hλ with
```
           1 ≤ k ≤ h ≤ 4,      k=h or k+h≤5.
```
These are the eight cases in the checker.

## The four parameters

Label just the centers 0,...,5 counterclockwise in the order
P,Q, two end leaves of A, two end leaves of B. Put
P₀=(0,0), P₁=(q,0). Write X_i for the occupied junction of
centers i and i+1, indices modulo six. Use z=sin λ. The
triangle P₀ X₂ P₂ has sides m,1,D, with angle kλ at P₀.
Hence
```
       R=1+4z(z−cos(kλ))=1/D²,        m=2zD,
       p₀=D²−1=4z(cos(kλ)−z)D².
```
The leaf rays at P₀ lie above the horizontal, at acute angles
from the positive horizontal: the leaves are within one of
P₁ but D>1 from P₀. The analogous rays at P₁ make acute
angles above the negative horizontal. Let α₀,α₁ denote the
smaller angles on the respective sides, and set s_i=sin(α_i/2).
Write vectors as complex numbers, F(x,y)=(−x,y), and set
```
 u=(sqrt(1−z²),z),          p[j]=u^j,
 a_i=(1−2s_i²,2s_i sqrt(1−s_i²)),
 e_i=a_i p[j],             b_i=e_i p[j]     (j=k for i=0, h for i=1).
```
Thus a,e,b are the smaller-angle, bisector and larger-angle
unit vectors in first-quadrant coordinates. By cyclic order,
```
 P₂=D a₀,          P₃=D b₀,
 P₅=P₁+D F(a₁),    P₄=P₁+D F(b₁).
```
The flank lengths are 2D sin(kλ), 2D sin(hλ), each at most
one. Using w in rationalized form for the second flank gives
```
 X₂=m e₀,    X₄=P₁+w F(e₁),
 w=p₀/(D cos(hλ)+sqrt(1−D² sin²(hλ))).
```
For the remaining junctions, with U=P_i, T=P_(i+1), d=|T−U|,
and J counterclockwise quarter-turn, use
```
             X_i=(U+T)/2 + sqrt(1−d²/4) J(T−U)/d.
```
Indeed the positive arcs occur in cyclic center order (1418);
at the junction the outward normals X_i−U, X_i−T make a
positive counterclockwise turn less than π, selecting this
sign. In particular X₀=(q/2,sqrt(1−q²/4)).

## A rank upper-envelope certificate

Write the seven low lengths below one as d₀=m<...<d₆,
and put d₇=1. Each low length occurs at least twenty times,
so d_(j+1)≤2d_j as in
[1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
Otherwise pairs of length at most d_j, with equality of sites
allowed, define an equivalence relation by triangle inequality;
pairs at d_j are diameters in their classes, at most nineteen
in total by the planar diameter theorem. Thus m≥1/128.

Form a list of intervals [a,b] enclosing squares of actual
low lengths. Start U₀ at the computed upper endpoint of m².
For j=1,...,6 put
```
 U_j=min({1,4U_(j−1)} ∪ {b : [a,b] listed and a>U_(j−1)}).
```
Inductively d_j²≤U_j: the factor four follows from the ratio
bound, and any listed square above U_(j−1) has rank at least
j. Reject if 4U₆<1 or any listed lower endpoint exceeds U₆.
No distinctness among list entries is assumed.

Use all 15 junction pairs and 24 nonincident junction-center
pairs, necessarily low. Among the centers the four diameters
are 02,03,14,15. The eleven other pairs may be unit, so only
list them when their squared interval is strictly below one.
All 50 tested squares must lie in [m²,1], including those
not listed.

## Exact replay

Start at depth zero with z in [1/512,.158], q in [1/128,1],
and s₀,s₁ in [0,.708]. Decimal upper endpoints are rounded
down to the dyadic mesh, safe since z<.1575 and s_i<sqrt(1/2).
Clip R to [1/2,1], D to [1,1.316], m to [1/128,.316]
(with the same downward convention and strict slack). Use
the larger flank bound, first-quadrant unit component bounds,
q,w,d in [m,1], and normalized perpendicular components in
[−1,1]. The code uses the enclosing lower bound when clipping
against m or m². Empty intersections reject.

The checker uses integer endpoints in units of 2^(−34),
signed 128-bit products, outward arithmetic and exact integer
correction of square-root seeds. Roots are bounded on the
nonnegative part; an entirely negative radicand cannot occur
in an actual solution. All divisors have asserted positive
lower bounds. Bisect all four coordinates simultaneously with
closed children, stopping on exclusion or at depth eight.
With GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
There are 1,159,553 terminal boxes and zero unresolved. Thus
the strict alternative is impossible.
