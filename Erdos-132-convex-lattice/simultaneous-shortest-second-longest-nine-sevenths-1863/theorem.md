# Simultaneously frequent shortest and second-largest planar distances

Write μ(X,d) for the number of unordered pairs at distance d in a
finite planar set X. Write Δ, Δ₂, Δ₃ for its three largest **distinct**
distances in descending order, and δ for the smallest positive distance.

**Theorem.** For every integer n ≥ 10,000 there is a set of n distinct
points in the Euclidean plane with

    min{μ(X,Δ₂), μ(X,δ)} ≥ 9n/7 − (3/7)√(12n/7) − 18.

Thus even the liminf of the extremal ratio in
[Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5)
is at least 9/7. The problem asks for the exact limsup; the theorem
does not determine it.

We use their Proposition 1.5 construction (two rings followed by
a triangular lattice, §2.3), which they credit to the work of
[Vesztergombi, 1987](https://doi.org/10.1016/0012-365X(87)90027-6)
and [1996](https://doi.org/10.1016/0012-365X(95)00202-8) as inspiration.
The bound stated after their proposition is 9/8 in the limit.
The key here is to use an **even** number of outer vertices.
In this parity the shortest distance in the two rings is not the
inner side used in their count: each inner vertex has **two** shortest
pairs to the outer ring. We set the lattice mesh to that shorter
length and rebalance the sizes. This is a comparison with the stated
bound, not a priority claim.

## Two rings

Let m≥6 be even. Set

    θ=π/m,     c=cos θ,    R=1/(2c),    r=√(1−tan²θ/4)−1/2.

Take m outer vertices at radius R and angles 2jθ, and m inner
vertices at radius r and angles (2j+1)θ for 0≤j<m, about the
same origin. Since c²≥3/4 we have

    .45 < r < 1/2 < R ≤ 1/√3.

The two regular rings are disjoint and each has m distinct points.
The diameter is 2R, attained on the m/2 outer antipodal pairs.
The next outer length 2Rc=1 occurs m times. Inner distances are
all smaller than one. The largest mixed distance is one, since
the greatest angular separation is π−θ and

    R²+r²+2Rrc=R²+r²+r=1.

There are two such pairs per inner vertex. The least mixed distance
δ occurs at angle θ, again twice per inner vertex, and satisfies

    δ²=1−2r=(1−c²)/(2c²(r+3/2)) < (2/3)(1−c²).

This is smaller than even the squared inner side
4r²(1−c²)>.81(1−c²). Thus the two-ring multiplicities at
one and δ are exactly 3m and 2m.

In fact Δ₃=2r occurs only on the m/2 inner antipodal pairs.
For the next outer level cos(2θ)/c < 2r, multiply by c and
square the positive quantities after moving c to the left:

    (5c²−1)−(2c²+c−1)² = (1−c)(4c³+8c²−2) > 0.

The next mixed level has square
1−2Rr(c−cos(3θ))=1−4r(1−c²), strictly below 4r² since

    4r²+4r(1−c²)−1
      = 2−(1−c²)/c²−4rc²
      > (1−c²)(2−1/c²)>0.

## A finite patch

Write L=√(12n/7) and choose m to be a nearest even integer to
(3n−L)/7. Put q=n−2m. For n≥10,000 we have m>n/3, q≥1 and

    q ≤ n/7 + 2L/7 + 2,      √(12q) ≤ L+4.

The second inequality follows by squaring. On the triangular lattice
of basis vectors δ(1,0) and δ(1/2,√3/2), take the largest complete
hexagon of graph radius k around zero containing at most q sites.
Append enough sites from the next shell, in cyclic order starting
at any corner, to obtain q sites in all. The squared lengths in
units of δ² are i²+ij+j² for integer displacements (i,j), so the
lattice minimum is δ and the six unit steps give all its contacts.

For clarity, shell h≥1 is the hexagon max(|i|,|j|,|i+j|)=h. It has
6h sites. A noncorner has two neighbors in the previous shell and
a corner one, by the six steps ±(1,0), ±(0,1), ±(1,−1).
Thus the complete hexagon has Q=1+3k(k+1) sites and
3Q−6k−3 contacts: shell h contributes 6h along the shell and
12h−6 to the preceding one. On appending part of the next shell,
each added point gives at least three contacts counting its predecessor,
except for a loss of at most one at each of at most six corners
and one more at the starting point. Hence the patch contributes at least

    3q−6k−10 ≥ 3q−√(12q)−10

contacts at δ.

The patch lies within radius (k+1)δ ≤ (√n+1)π/m < 1/10,
using δ<sin θ and n≥10,000. In particular δ<1/10.
Every distance from the patch to the rings lies strictly between
.35 and .68, and every internal patch distance is below .2.
Thus the three highest levels and their multiplicities are unchanged;
no new distance is below δ.

## Counts

For the union X, the preceding calculations give

    μ(X,Δ₂) = 3m ≥ 9n/7 − 3L/7 − 3,
    μ(X,δ) ≥ 2m + 3q − √(12q) − 10
           = 3n − 4m − √(12q) − 10
           ≥ 9n/7 − 3L/7 − 18.

Both Δ and Δ₃ have multiplicity m/2. In particular this construction
is not a counterexample to the two-rare-distances question of
Erdős and Pach. Its purpose is to constrain arguments using only
the multiplicities of Δ₂ and δ.
