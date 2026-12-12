# A sharp gap after a rich planar distance

Let a set of `N` distinct planar points have minimum distance δ. Call a
distance λ **rich** if more than N unordered pairs have that length.

**Theorem.** Every rich λ has a next larger distance L, and
```
 L² ≤ max{(2+√3)λ², 4λ²−δ²}.
```
This bound is attained for every prescribed δ/λ in (0,1], allowing
N to vary. In particular the best factor for a rich *shortest*
distance is √(2+√3), and the factor for any rich distance is
strictly below two. The theorem controls a jump **above** a rich
distance; it does not bound that jump away from zero.

## Proof

Use the [classical planar diameter bound, Theorem 2](https://www.renyi.hu/~pach/publications/beginnings020713.pdf#page=4):
an m-point planar set has at most m diametral pairs. Indeed, for a
noncollinear set the unordered pair of supporting vertices in
opposite directions is constant between successive edge normals
modulo π. There are at most m such intervals, and each diametral
pair occurs on an open interval: no other point can tie either
endpoint in projection along their line, since that would make a
longer distance to the opposite endpoint. A collinear set has at
most one diametral pair. In particular a rich λ is not the diameter.

Scale λ to one, scaling δ and L accordingly. Suppose
```
 L² > 2+√3   and   L² > 4−δ².
```
In the graph of unit pairs, repeatedly delete a vertex of degree
zero or one. The number of edges minus the number of vertices
remains positive, so some connected component of the remaining
graph has more edges than vertices. Fix such a component H. Its
minimum degree is at least two; all unit edges between its vertices
are retained.

Call a unit path A–B–C **straight** if AC>1. For the two successive
unit vectors e=B−A, f=C−B, straightness gives
```
 |e+f|² ≥ L² > 2+√3,    |e−f|² = 4−|e+f|² < δ².
```
Thus the turn from e to f is less than 30°, or equivalently the
angle ABC exceeds 150°. Every other pair of distinct unit rays at
a vertex makes an angle at most 60°, by the unit chord formula.

**Existence.** H has two vertices at distance greater than one by
the diameter bound. Among all such pairs choose one minimizing
their graph distance in H and take a shortest path from x to z.
If it has at least three edges, write y,p,z for its last three
vertices. Then xy,xp≤1 by minimality, and yp=pz=1. Thus angle
xpy is at most 90°. Angle xpz exceeds 150°: if it did not, then
`xz² ≤ xp²+1+√3 xp ≤ 2+√3`. Consequently angle ypz exceeds 60°,
so yz>1, contradicting minimality. The path therefore has two
edges and is straight.

**Extension at an endpoint.** If A–B–C is straight and D is any
neighbor of A other than B, then D–A–B is straight. Otherwise
`b=BD≤1`; also `b≥δ`. Put q=D−A and w=e−q=B−D. We have
`|w|=b` and `e·w=b²/2`. Hence
```
 DC² = |w+f|² = 1+2b²+2(f−e)·w > 1,
```
since `|f−e|<δ≤b`. On the other hand w makes an angle at
least 60° with e (its cosine is b/2), and f makes an angle
strictly less than 30° with e. Thus the angle between w and f
exceeds 30°, giving
```
 DC² < 1+b²+√3 b ≤ 2+√3 < L².
```
This falls in the forbidden gap. In particular the extension
argument works even when BD is very short.

**Propagation.** Mark a directed edge A→B if A–B–C is straight
for some C. By existence there is a mark. Given a mark A→B, take
any neighbor D of A other than B, which exists by minimum degree.
Extension marks D→A and also B→A (reverse the straight path
D–A–B). Hence every mark has its reverse marked. Since D was
arbitrary, every edge incident to A is marked in both directions.
Connectedness propagates this to all edges of H.

Now every pair of unit rays at A makes an angle greater than 150°:
apply extension to the mark on either outgoing ray and use the
other neighbor as D. No three rays can do so, since one of three
cyclic angular gaps is at most 120°. Therefore H has maximum
degree two and at most as many edges as vertices, a contradiction.

## Sharpness

Still take λ=1. Set δ₀=√(2−√3), the point where the two bounds
coincide.

* For `0<δ≤δ₀`, let `s=δ/2`, `c=√(1−s²)`. Use the rhombus
  `(0,0), (c,s), (2c,0), (c,−s)` and its reflection in x=−1/2.
  Each rhombus has four unit sides and diagonals δ and 2c. The
  two closest tips form a unit bridge; every other cross pair
  has horizontal separation at least 1+c>2c. Thus nine unit pairs
  on eight sites give the next distance `2c=√(4−δ²)`.
* For `δ₀≤δ≤1`, take the six points
  `(0,0), (1,0), (−√3/2,±1/2), (1+√3/2,±1/2)`.
  They are two equilateral triangles joined by a unit bridge.
  The seven unit pairs are followed by four pairs of squared
  distance `2+√3`; all other distances are larger. Three copies
  translated horizontally by 0,10,20 and an extra pair at
  `(30,0),(30+δ,0)` have all intergroup distances above two.
  This gives at least 21 unit pairs on 20 sites, minimum δ and
  next squared distance `2+√3`. At δ=1 just one six-point
  group already suffices.

These examples certify the one-step bound only, not that many
consecutive rich gaps can simultaneously be extremal.

## Consecutive rich ranks

If the first k−1 distances are rich, let λ₁=δ, λ₂,…,λₖ be the
increasing distances. For k≥2,
```
 λₖ²/δ² ≤ ((5+3√3)4^(k−2)+1)/3.
```
Indeed the increasing map `x ↦ max{(2+√3)x,4x−1}` bounds the
successive squared ratios to δ². It sends 1 to 2+√3, after
which the second branch always attains the maximum on this
upper-bound sequence. Iterating gives the formula.

For example, in a hypothetical nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132, all eight nondiameter lengths
are rich. Thus the seventh length R satisfies `R<59δ`, since
`3072√3<5322` by squaring. This tightens the crude `R≤64δ`
but does not exclude that sector or settle the conjecture.

Run `python3 verify.py | diff -u replay.txt -` for exact checks
of the sharp examples and rank arithmetic. The proof itself is
geometric, not a finite search. No priority claim is made.
