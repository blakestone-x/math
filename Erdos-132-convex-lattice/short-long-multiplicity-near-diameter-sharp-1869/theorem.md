# A sharp two-scale multiplicity bound for a small top gap

For n distinct sites in the Euclidean plane normalize the second
largest distinct distance to 1. Write D>1 for the diameter, m
for the minimum positive distance and p=D²−1. Let N,M count
unordered pairs of length 1,m respectively. A site is **long** if
it occurs in a pair of length D or 1; write H for the long sites
and h for their number.

**Theorem.** Fix 0<c<1. Uniformly over configurations with p≤cm,
```
      M ≤ 3n−2h + O_c(√n),             4N+3M ≤ 9n + O_c(√n).
```
Consequently, in this class,
```
      sup min(N,M) = 9n/7 + O_c(√n)          (n→∞).
```
In particular the limit divided by n exists and equals 9/7.
This is a restricted version of [Clemen, Dumitrescu and Liu,
Problem 1.6](https://doi.org/10.1007/s10474-025-01562-y).
No unrestricted optimum or two-rare-distances assertion is claimed.

## Long sites and near supports

The sites in H split into two sets A,B. Sites in A meet a
diameter, and those in B do not. Each set separately is in strictly
convex position. For A use a disk of radius D centered at a diameter
partner, and for B a unit disk centered at a unit partner: the
relevant disk contains the whole respective set, and its tangent
exposes the given site alone.

For each X in H choose one such partner Y, write ℓ=|X−Y| and
let v_X=(X−Y)/ℓ be its outward unit normal. Every site T satisfies
```
    2ℓ v_X·(T−X) ≤ D²−ℓ²−|T−X|² ≤ p .
```
Hence the whole convex hull lies in v_X·(T−X)≤p/2. In particular
every unit direction w from X along a shortest edge obeys
v_X·w≤c/2. Set α=arcsin(c/2)<π/6, and fix β>0 with
```
                        2α+β < π/3.
```

Pairwise disjoint open disks of radius m/2 centered at the sites
lie inside one disk of radius D+m/2. Thus m√n≤2D+m<4, since
m≤1 and D²≤1+cm≤2. In particular D=1+O(n^(-1/2)).
All subsequent arguments are for sufficiently large n with c
fixed; bounded sizes may be absorbed in the error.

## Localization of normal spread

Tile by half-open squares of side L=Rm, R=√n/100. For two long
sites X,X′ in the same tile, with chosen partners Y,Y′,
```
     |v_X−v_X′| ≤ |Y−Y′| + √2 L + 2(D−1)
                ≤ D + √2 L + 2(D−1) < 2 sin(π/5)
```
for n large, as L<.04. Thus the angular diameter is at most
2π/5 and all normals there fit in an arc of at most this width.
Indeed unwrap the angles within ±2π/5 of one of them; the
extremes then differ by less than π and the pairwise bound applies.
A tile is bad if the shortest covering arc has width >β; an empty
list or singleton never makes a bad tile.

**Only O_c(1) tiles are bad, for every translation of the grid.**
Fix a net of directions of circular mesh less than β/4, and for
each direction choose in advance a site Z maximizing its projection.
In a bad tile choose the two extreme normals v,w, based at X,X′,
separated by θ in (β,2π/5]. Pick a net direction ν in the
middle third of this arc. Then ν=λv+μw for positive coefficients
whose ratio and reciprocal are bounded by 1/sin(β/3): they are
the sines of the two complementary subangles divided by sin θ.
For its chosen Z set Δ=Z−X. We have
```
        ν·Δ≥0,      v·Δ≤p/2,       w·Δ≤p/2+√2 L.
```
Since p≤cm≤L for R≥1, both v·Δ and w·Δ are O_c(L) in
absolute value, by the positive combination. The determinant
has magnitude sin θ≥sin β, so |Δ|=O_c(L). Hence this tile meets
a disk of radius O_c(L) around one of the fixed, boundedly many Z.
This proves the assertion without any smoothness of the hull.

Each tile contains O(R) long sites, not just O(R²). In either
strictly convex layer the subset in a tile is itself in strictly
convex position. A polygon of diameter ≤√2 L has perimeter at
most π√2 L: its boundary projects with total variation twice
the width and integration over angles from 0 to π gives twice
the perimeter. All sides have length ≥m. Subsets with fewer than
three vertices satisfy the O(R) bound directly. Thus only
O_c(√n) long sites lie in bad tiles.

## Orienting shortest edges

Distinct shortest edges from a site have directions at least π/3
apart, by the minimum separation. In particular there are at most
3n shortest edges. A uniform random translation modulo the tile
side cuts any one such edge with probability at most
(|Δx|+|Δy|)/L≤√2/R. Fix a translation cutting O(n/R) such
edges, and for now discard those edges.

In each tile orient all remaining edges toward increasing projection
in one generic unit direction d (avoid the finitely many ties).
Every site then has outdegree at most three, since its outgoing
directions lie in an open semicircle. In a good tile we can ensure
that **each long site has outdegree at most one**. If there are any
long sites, unwrap their normals in an interval of width ≤β and take
d just past the upper end, at angle α+ε beyond it, where ε>0 is
generic and 2α+β+ε<π/3. Relative to any such normal, d has angle
γ in [α+ε,α+β+ε]. An outgoing direction has angle in
(γ−π/2,γ+π/2), measured from that normal. Its cosine is at most
c/2=sin α. Since γ>α and γ<π/3, only the interval
```
                     [π/2−α, γ+π/2)
```
is available, of width at most 2α+β+ε<π/3. The choice **outside**
the normal arc eliminates the other possible wedge.

Summing outdegrees and restoring cut edges gives
M≤h+3(n−h)+O_c(√n), as claimed. On H the largest two distances
and their counts are unchanged. Applying
[Vesztergombi's second-distance bound](https://doi.org/10.1016/0012-365X(87)90027-6)
to H gives N≤3h/2 (see also [Clemen et al., §2.2](https://arxiv.org/pdf/2505.04283v5)).
Multiplying these last two estimates by 3 and 4 respectively
eliminates h.

## Lower bound and scope

Use the [even two-ring construction with a lattice patch](../simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md)
for all large n. With θ=π divided by the number of outer vertices
and r its inner radius, the exact formulas there give
```
     p=tan²θ,          m²=p/[2(r+3/2)].
```
Thus p/m→0, so this construction is admissible for each fixed
c>0 eventually. Its lower bound is 9n/7−O(√n), while
7 min(N,M)≤4N+3M gives the upper bound.

The argument does not require all sites to be long. It does use
the fixed angular margin 2 arcsin(c/2)<π/3. At c=1 even a
single prescribed normal need not admit a direction satisfying
the same strict wedge-width estimate. This is a limitation of the
estimate, not a counterexample to a stronger theorem.
