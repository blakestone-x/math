# The exact second-distance maximum for a regular odd diameter cycle

**Proposition.** Let k≥5 be odd. Consider planar sets whose
diameter-active sites are precisely the vertices of a regular k-gon.
For N sites and h strict hull vertices, put L=N−h. Then the exact
maximum possible multiplicity of the second-largest distance is

    k + L + min(L,k)       if h=k,
    h−k + L + min(L,k)     if h>k.

Both formulas are attained for every allowed integer pair N≥h≥k.
The regular k=7 case at N=14 has maxima 21 for h=7 and 13 for h=8,
on different sets. A count above N for the second-largest distance
is not a counterexample to Erdős #132: other distances can be rare.

## No additional strict hull vertex

Normalize the regular ring to radius one, call its vertices A_i,
and put x=π/(2k), u=cos x, v=cos(2x). The diameter is D=2u and
the ring's next distance is d₀=2cos(3x)>1 (including k=5).
The set's second-largest distance d satisfies d≥d₀. At most k ring
pairs have length d: the count is k for d=d₀ and zero for d>d₀.

No pair of nonstrict sites has length d. Indeed, a nonstrict site
cannot be a farthest point from another site, by strict convexity
of squared distance. All distances from any nonstrict site are
below D, so a pair of nonstrict sites at d would violate that fact.
The same argument shows each nonstrict site's d-neighbors must
be among the active A_i. At the origin all outer distances are one.
At any other nonstrict site, its farthest outer vertices lie on
the exposed face of the regular polygon opposite the site's radial
direction. There are at most two, and if there are two, the site
lies along one of the k rays through an A_i (the antipodes of the
outward normals of the regular polygon's edges, since k is odd).
On such a ray the common farthest distance squared is
1+2vr+r², strictly increasing in radius r≥0. Thus at most k
nonstrict sites have two d-neighbors, and there are no triple
contacts. The nonstrict contribution is at most L+min(L,k).

For equality take d=d₀. On each A_i ray the unique double site
has radius R=sqrt(d²−1+v²)−v, with 0<R<1 since
1<d<D and 1+2v+1=D². It is strictly inside the regular polygon
because it lies on the open segment from the origin to A_i.
All distances between double sites are at most DR<d by
d²−D²R²=(1−R)(1+(1+2v)R)>0. Choose min(L,k) of these sites.
If L>k, retain all k and add L−k further sites on a short
one-sided radius-d arc near one double site as in
[1436](../alternating-odd-diameter-cycle-sharp-multiplicity-1436/theorem.md):
stay on one tight circle and move strictly inside the other
disk. The circles intersect transversely, and strict slack
at all other sites, in the interior of the hull, and between
the new sites is preserved by choosing the arc sufficiently
small. Each additional site contributes exactly one pair at d.
No new diameter edge occurs. This realizes the stated maximum.

## At least one additional strict hull vertex

All pivot angles are equal. Any strict hull vertex besides the
regular ring occupies a gap opposite some minimizing pivot,
so the single-gap form of [1436](../alternating-odd-diameter-cycle-sharp-multiplicity-1436/theorem.md)
bounds m(d) by h−k+L+min(L,k). For attainment, take the
construction in 1436, now allowing some of the k cap-cluster
sizes to be zero, with total h−k>0. Each nonempty cluster retains
the same strict exposure and contributes one pair at d per point.
At least one is nonempty, so d=1+ρ is present even when L=0.
Omitting the other clusters cannot spoil any inequality, and
all additional interior sites remain strictly inside the original
regular polygon. This gives every h>k, including k<h<2k.

## Attribution

At h=k and L=k the regular-polygon double-contact construction
is classical: see K. Vesztergombi, [*On large distances in planar sets*](https://doi.org/10.1016/0012-365X(87)90027-6),
Discrete Mathematics 67 (1987), 191–198, pp. 197–198 and Figure 7.
A [source note on those pages](https://erdosproblems.ai/wiki/library/distance_problems/vesztergombi_1987_large_distances_planar_sets/construction_pp197_198)
identifies the construction. The coordinates above provide the
distance checks for the odd-k version. No novelty claim is made
for the classical case or for the exact comparison without a
more comprehensive literature review.

Run `python3 verify.py` for numerical illustrations only.
The proof is analytic.
