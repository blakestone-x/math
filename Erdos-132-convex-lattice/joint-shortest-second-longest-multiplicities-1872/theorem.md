# Joint multiplicities of the shortest and second-largest distances

For an n-point set in the Euclidean plane write M and N for the
numbers of **unordered** pairs at the shortest positive and the
second-largest distinct distance, respectively. We consider n
large enough for these two lengths to exist and be distinct.

**Theorem.** Uniformly over all such sets,
```
                    4N + 3M ≤ 9n + O(√n).
```
Consequently
```
               sup min(N,M) = 9n/7 + O(√n),
```
where the supremum is over planar n-point sets. In particular
the limit after division by n exists and is 9/7, answering
[Clemen, Dumitrescu and Liu, Problem 1.6](https://doi.org/10.1007/s10474-025-01562-y).
This concerns **two prescribed ranks** and does not settle the
Erdős–Pach assertion about the existence of two rare ranks.

Normalize the second-largest length to 1. Write D>1 for the
diameter, m for the minimum separation, and p=D²−1. Use the
partition into A (diameter endpoints), B (unit endpoints outside
A), and U (the rest). Put H=A∪B, a=|A|, b=|B|, h=a+b. All
sites outside A are within one of every site. The two longest
lengths and their multiplicities are unchanged on H, so
[Vesztergombi's bound](https://doi.org/10.1016/0012-365X(87)90027-6)
gives N≤3h/2; see also [Clemen et al., §2.2](https://arxiv.org/pdf/2505.04283v5).
Define the available deficit
```
                         F=3h−2N ≥ 0.
```
Our target is
```
                    M ≤ 3n−2h + 2F/3 + O(√n).              (1)
```
Each of A and B separately is in strictly convex position: a
diameter partner's D-disk exposes an endpoint in A, while a
unit partner's unit disk exposes a site in B among all sites
outside A.

## 1. Separated layers

If m<D−1 then no shortest edge joins A to its complement,
by comparison with a diameter mate. We use Brass's bound that
among k sites with v strict hull vertices a shortest distance
occurs at most 3k−2v+4 times (as recorded by
[Pach, p. 10](https://math.nyu.edu/~pach/publications/chap1.pdf)
and Brass–Moser–Pach, *Research Problems in Discrete Geometry*,
§5.7). Use this separately on A and on its complement, which
have respectively a and at least b strict hull vertices.
The counts are zero in a layer not realizing m, and sets of
size at most two or collinear sets satisfy the needed bound
directly. This gives M≤3n−2h+8. The separation argument is also
used for rare distances in [Davis, Middle separation](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/middle-separation/).

Henceforth m≥D−1. Then D≤1+m≤2 and disjoint m/2-disks
give m√n≤2D+m≤5, so m→0, D→1 and p≤3m uniformly. We may
take n sufficiently large throughout, in particular D<√2.

## 2. Localizing the long directions

This is the narrow-tile method for near supports, with **all**
long partners retained. For every X in H and every partner P
at length ℓ in {1,D}, take the unit normal v=(X−P)/ℓ.
For any site T,
```
               2ℓ v·(T−X) ≤ D²−ℓ²−|T−X|² ≤ p.             (2)
```
Tile by half-open squares of side W=Rm, with R=√n/100.
Directions of shortest edges incident at a site have angular
separation at least π/3, so M≤3n. By averaging a translation
of this grid we can discard O(n/R)=O(√n) shortest edges and
have every remaining one inside a tile: the cut probability
of an edge is at most √2/R.

Fix β=.01 radians. Within each tile all the chosen normals
lie in an arc of width ≤2π/5. Indeed any two have difference
of norm at most D+√2 W+2(D−1)<2 sin(π/5) for n sufficiently
large, by comparing their sites and partners, since W≤.05.
Unwrap within ±2π/5 of one of the normals; the extreme
directions differ by less than π, giving the asserted arc.

Call a tile bad if this covering width exceeds β. There are
O(1) bad tiles. For clarity, fix a circular net of directions
of mesh <β/4, choosing one site maximizing projection in each
net direction in advance. In a bad tile take extreme normals
v,w at X,Y, angle θ in (β,2π/5], and choose a net direction
ν in the middle third of their arc. It is a positive combination
of v,w with coefficient ratio bounded above and below by
absolute constants: the coefficients are the sines of the two
complementary subangles divided by sin θ. For the chosen
maximizer Z put Δ=Z−X. By (2),
```
             ν·Δ≥0,       v·Δ≤p/2,       w·Δ≤p/2+√2 W.
```
Both projections are thus O(W) in absolute value, since p≤3m
and R≥1. The determinant has magnitude ≥sin β, so |Δ|=O(W).
Only boundedly many tiles can meet these boundedly many disks
of radius O(W).

Every tile contains O(R) sites of H. Indeed in each of the two
strictly convex layers separately the subset in the tile is
strictly convex, with perimeter ≤π√2 W and sides ≥m; subsets
of size below three are immediate. The perimeter bound follows
by integrating total variation of projections over angles
from 0 to π, using twice the width in every direction. Hence
only O(√n) long sites are in bad tiles. In any tile a generic
linear functional orients the shortest edges toward increasing
values with outdegree at most three everywhere (open semicircle).
We may therefore charge three per U site in bad tiles at only
O(√n) further cost for **all** their long sites.

## 3. Good-tile directions

In each good tile with long sites, let the arc of their normals
have width ≤β. Orient shortest edges by increasing projection
in a generic direction just beyond the upper end of that arc,
with tilt chosen below. If there are no long sites use any
generic direction. Outdegree is always at most three.

The following elementary observation will be used twice.
If relative to a normal the projection direction has angle γ,
and possible edge directions have cosine at most sin α with
respect to that normal, then for 0≤α<γ and α+γ<π/3 at most one
such edge can be outgoing. Indeed the open outgoing semicircle
(γ−π/2,γ+π/2) leaves only [π/2−α,γ+π/2) after the cosine
restriction. Its width is <π/3.

If p<m/2 choose a tilt between .30 and .31 radians beyond
the upper end, so .30<γ≤.32. Equation (2) along an m-edge
gives the required cosine bound with α=arcsin(1/4)<.26.
Every long site has outdegree ≤1, proving (1) in this case.

For the rest of the proof assume
```
                       m/2 ≤ p ≤ (D+1)m.
```
Choose the tilt between .01 and .02 so 0<γ≤.03. Each site of
B has at most one outgoing edge to a site in B∪U: use a unit
partner P and the fact that every such target is within one of
P, giving the cosine condition with α=0. Also, **every**
shortest edge from A to B∪U is directed toward A. Indeed for
i∈A, diameter mate P and T outside A with |T−i|=m,
```
          ((i−P)/D)·((T−i)/m) ≤ −(p+m²)/(2Dm) ≤ −1/(4D).
```
Tilting by ≤.03 preserves the sign. Thus after charging at
most b+3(n−h) for outgoing edges inside B∪U and from U to A,
we need only bound the number C of remaining **undirected**
shortest edges within A and between A and B, in good tiles.
It suffices that
```
                           C ≤ a + 2F/3.                    (3)
```
For a≤2 the edges incident with A are bounded in number by
six per site, so the O(√n) error already suffices. If b≤1,
within A use the same α=0 observation with diameter partners;
edges from the possible single B site contribute at most six.
This also settles the all-active case. We now take a≥3,b≥2.

## 4. A common-partner rule

For sites within 2m of each other in a good tile, **any**
choices of long partners P,Q are at mutual distance at most
```
                  2m + β + 2(D−1) < 1/8
```
for large n, by the normal bound.

If i,j in A in this tile are at distance ≤2m, they have
identical sets of diameter mates. Otherwise take an exclusive
mate P of i (interchange if necessary), and any mate Q of j.
Then
```
  2(i−j)·(Q−P) = |i−P|²−|j−P|² + |j−Q|²−|i−Q|² ≥ p,
```
forcing |P−Q|≥p/(4m)≥1/8. Two distinct sites cannot share two
diameter mates: the two intersections of D-circles with centers
at separation ≤D would be at separation ≥√3 D. Hence these i,j
are leaves with one common mate.

If i∈A, X∈B contribute a shortest edge in a good tile, every
unit neighbor Q of X is a diameter mate of i. Otherwise with
any diameter mate P of i the same identity gives
```
     2(i−X)·(Q−P) = |i−P|²−|X−P|² + |X−Q|²−|i−Q|² ≥ p,
```
again impossible. In particular X has no unit neighbor outside
A. If it occurs on two such edges, both active ends lie within
2m in that tile and are leaves of the same mate. These statements
concern only the good-tile edges counted in C, and the partner
sets themselves are global.

## 5. Charging the exceptional shortest edges

Let L and l be as in the [leaf charge](leaf-charge.md): L sums
the excess over one leaf at each pivot having leaves, and l
counts B sites with just one unit neighbor, which must be in A
to count. That lemma, proved here separately on H, gives
```
                            2L+l ≤ F.                        (4)
```
We prove C≤a+4L/3+2l/3.

**Nonleaves.** For an active nonleaf i, no active-active edge
in C meets i. Let d be the number of its mixed edges counted in
C. Then d≤3 by the open semicircle toward any diameter partner
and the π/3 separation. If one mixed neighbor X has two unit
neighbors P,Q, both are diameter mates of i. For the two
distinct normals v=(i−P)/D and w=(i−Q)/D we have
```
             ((i−X)/m)·v = ((i−X)/m)·w = (p+m²)/(2Dm)>0.
```
Thus (i−X)/m bisects their short angle, which is ≤β. For any
other mixed neighbor Y, |Y−P|≤1 gives
((i−Y)/m)·v ≥ (p+m²)/(2Dm). The directions from X,Y to i
would differ by at most β<π/3, impossible. So if d≥2 all d
neighbors are funded singles. No such single is used at another
nonleaf or leaf by the common-partner rule. Charge one to i
and the excess max(0,d−1)≤2d/3 to these singles when d≥2.

**Leaf groups.** Fix a pivot P with k≥1 leaves. Let l′ be the
number of distinct B sites used on their mixed edges in C; each
is a funded single at P. These groups do not reuse one another's
singles or those paid for at nonleaves. The active-active edges
in this group number at most k−1: the leaves are on a D-circle
at P on an arc of width ≤π/3, so at most one later leaf can be
at the given shortest distance.

The mixed edges are between radii D and 1 around P, with
fixed unsigned angular offset φ determined by m. Their count
is at most
```
                         min(2k,2l′,k+l′−1).
```
Indeed degrees are at most two. Also φ→0 uniformly since
2D(1−cos φ)=m²−(D−1)². Unwrap the leaf arc and extend it by
φ at each end; for large n its width is <π and it contains all
the used unit sites in a single consistent lift. For φ>0 each
edge changes angle by ±φ. A simple cycle would have to continue
in the same direction at each step (reversal returns to the
previous vertex on the same radius), impossible on this interval.
For φ=0 it is a matching. This proves the forest bound including
the case l′=0.

After paying one per leaf, the total excess in this group is at
most
```
                 min(2k,2l′,k+l′−1) − 1
                       ≤ 4(k−1)/3 + 2l′/3.
```
For l′≤k−1 use 2l′, for l′=k use k+l′−1, and for l′≥k+1
use 2k. Summing the charges and using (4) gives (3), proving
(1) in the remaining regime.

## Conclusion

Substitution of F=3h−2N into (1) yields 4N+3M≤9n+O(√n).
Since 7 min(N,M)≤4N+3M this proves the upper bound. The
[even rings and triangular patch](../simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md)
give the matching 9n/7−O(√n) lower bound for every n≥10,000.
Both the weighted estimate and the limit concern only the
specified two multiplicities. No assertion about equality at
individual finite orders is needed.
