# Regular even diameter polygons with the next polygon chord at second rank

Let the exact diameter endpoints of a set of n distinct planar
sites form a regular even k-gon, k≥4. Suppose the longest chord
of the polygon below its diameter is the **second-largest distinct
distance of the entire set**. If that distance occurs on more
than n unordered pairs, then a third-largest distance exists and
occurs on at most n pairs.

Thus two distances are rare in this family: the diameter itself
occurs k/2 times. No restriction on the number or arrangement of
the other sites is assumed, subject to the two stated hypotheses.
This is one case of the [Erdős–Pach question](https://www.erdosproblems.com/132);
the situation with an intervening distance above the specified
polygon chord is separate.

## Setup

Write A for the polygon and call its vertices active; the other
sites are inactive. Normalize the second-largest length to one.
The center is the origin, and we put

    θ=π/k,    c=cos θ,    R=1/(2c).

The active circumradius is R, diameter 2R, and the longest
subdiameter chord 2Rc=1 occurs k times. Every inactive site is
in K, the intersection of the closed unit disks at A.

For a noncentral point the farthest active vertices have directions
closest to its opposite ray. Thus K has k junctions (boundary points
touching two circles), on the rays opposite angular gap midpoints,
equivalently the gap midpoint rays since k is even. Their radius r
satisfies

    r²+2Rrc+R²=r²+r+R²=1.

All K points have radius at most r, with equality exactly at the
junctions, by the farthest-vertex rule. We have

    R/2 < r < 1/2 = Rc:

at R/2 the defining quadratic's left side is
5R²/4+R/2≤5/8+1/(2√2)<1, and at 1/2 it exceeds one.
In particular K is strictly inside the active polygon, and no
inactive pair has length one. If j junctions, s other boundary
sites (singles), and t interior sites are used, the unit count
is k+2j+s. Hence

    t<j≤k,                  n=k+j+s+t.                        (1)

## Useful lengths

Put y=2r. An inactive pair has length at most y, with equality
only for two opposite junctions. Other junction-to-junction lengths
are at most 2rc. Let L be a junction's greatest subunit distance
to A: the angular separation is π−3θ and there are exactly two
such contacts. Write T=2R cos(2θ) for the greatest subunit
active chord (take T=0 when k=4). Then

    L²=1−4r sin²θ,                L>T,
    (2rc)²−L²=2(2c²−1)(1−2r) ≥ 0,                            (2)
    L>2r cos(2θ).

The formula follows by subtracting from the unit contact at
separation π−θ. For the first inequality, L²>1−2 sin²θ=cos(2θ)
and T²=cos²(2θ)/c²≤cos(2θ). The identity uses r²+r+R²=1.
The last inequality follows from 2r<1 and cos(2θ)∈[0,1).
In particular the third length d₃ exists since j≥1, and d₃≥L.

## Singles

For a single X take its supporting center at (R,0), reflecting
if needed so X=(−w cos ψ,w sin ψ) with 0≤ψ<θ. Then

    w=√(1−R² sin²ψ)−R cos ψ.

Its largest subunit distance d(ψ) to A comes from an adjacent
center (at angle −2θ), with just one such contact except for two
when ψ=0. In particular

    d(ψ)²=1−4Rw sin θ sin(θ−ψ),        d(ψ)≥d(0)=:M,

strictly if ψ>0. Indeed w′/w=R sin ψ/(w+R cos ψ)≤tan ψ,
strict for ψ>0; thus w sin(θ−ψ) decreases since
tan ψ<cot(θ−ψ). We have

    M²=1−4R(1−R) sin²θ,         M>max(L,R,2rc).

Here R(1−R)<1−R≤r gives M>L, and
M²−R²=(1−R)(1+R−4R sin²θ)>0 since θ≤π/4.
Also M≥c>2rc.

We need that M≠y. For k=4 we have
M²=2−√2>4−2√3=y² (use √3>1.73 and √2<1.42).
For k≥6, c>3/4 and

    y²−M²=4(1/2−r)−2(1−c)tan²θ > 0,

since (1/2−r)(3/2+r)=tan²θ/4 and r<1/2.

**Excluding mixed ties with an inactive neighbor.**
Every Y in K satisfies |X−Y|<d(ψ). To see this, the maximum
distance from X over K must occur at a junction. A maximizing
point is on the boundary; in an open unit arc a local maximum
on its circle would have distance at least one (X is not the
center), whereas diam(K)<1. The farthest junction is at angle
−θ, possibly tied, by angular order. Denote that junction by J.
The desired strict margin is

    d(ψ)²−|X−J|² =
       R²−r²+2w[(R cos(2θ)−rc)cos ψ+(R sin(2θ)−r sin θ)sin ψ].

The sine coefficient is (1−r) sin θ>0. If the cosine coefficient
is negative, use w cos ψ≤1−R from |X−(R,0)|=1, obtaining
the lower bound

    R²−r²+2(1−R)(R cos(2θ)−rc)=2(1−c)(R²−r²)>0,

by the quadratic for r. If the coefficient is nonnegative the
margin is already positive.

## Counting the third length

A pair within K involving an interior site X cannot realize
d₃: the other endpoint lies strictly inside the active polygon,
so the distance from X to it is strictly less than the largest
active distance from X, which itself is below one. The preceding
single-site comparison rules out pairs within K involving a
single as well. Thus the only inactive pairs at d₃ are between
junctions. Active pairs are excluded by (2). For mixed pairs a
noncentral interior site contributes at most two by circle
intersection; the origin can contribute only if d₃=R.

* Suppose s>0. Then d₃≥M>max(R,L,2rc). Only opposite junctions
  can contribute an inactive pair at d₃. If d₃=M there are no
  such pairs since M≠y. Each single contributes one mixed pair
  at most, plus at most one extra when ψ=0; at most k singles
  can have ψ=0 since there is just one per support ray.
  Thus the count is at most s+k+2t≤n by (1). If d₃>M no
  single gets an extra pair, so the count is at most
  s+2t+j/2≤n, again by (1).
* Suppose s=0 and two opposite junctions are occupied.
  Then d₃≥y>max(R,L), so the count is at most j/2+2t≤n.
* Otherwise s=0 and j≤k/2. First take k≥6. Then
  L²>cos(2θ)≥1/2>R². If d₃>L, only interior mixed pairs and
  junction pairs can contribute. Among junctions, any chord at
  least L must span either opposite rays or one angular step
  short of opposite, by (2). The latter chords number at most j,
  by degree two. Thus the count is at most j+2t≤n. If d₃=L,
  the same step-short chords are strictly longer by (2), so
  no junction chord contributes. The count is at most
  2(j+t)≤n since j+t≤k.
* For k=4 in this last case, j≤2 and t≤1. If t=0, the count
  is at most 2j+1≤n (allowing the single possible junction pair).
  If t=1, its greatest active distance is at least R>L:
  here L²=2−√3<1/2. Every selected junction chord has length
  at most 2rc=L. Thus only the four possible pairs of this
  interior site with A can contribute, also sufficient.

This includes arbitrary additional sites preserving the two initial
rank hypotheses; the argument does not extend those hypotheses to
nonregular or odd diameter polygons.
