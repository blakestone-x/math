# At the closed side-ratio limit: two boundary layers pay the shortest edges

Let S be n distinct planar sites with largest and second-largest
distinct distances D>1 and 1. Suppose the entire diameter graph
consists of at least three disjoint edges and isolated vertices.
Call its a=2f endpoints active. Write them in cyclic order as T_i,
their mates as U_i=T_(i+f), and x_i=|T_i T_(i+1)|, cyclically.
Set p=D²−1 and h=√p.

**Theorem.** Suppose that, for every i,

    0<h≤1/100,    |T_i U_(i+1)|=|T_(i+1) U_i|=1,
    x_i/x_(i+f) ≤ 2.

If the second and third largest distinct distances each occur
on more than n unordered pairs, then the minimum distance occurs
on strictly fewer than n pairs. The third distance always exists
when the second is that frequent. Thus there are two distances
of multiplicity at most n, including the diameter. Arbitrarily
many isolated vertices of the diameter graph are allowed.

The ratio 2 is exactly the limit for containment of the unit-disk
intersection in the closed active polygon. This result removes
the margin 120p from the
[near-limit theorem](../full-cross-matchings-near-side-ratio-limit-1911/theorem.md).
We use its estimates but replace strict shortest-edge separation
by a second boundary layer and a cyclic counting argument.

## Transfer through the tangent case

Use the near-limit proof through its inequality (9) and the
charged-index paragraph, now with B=√2. Here are the details
of the transfer, including the boundary issues.

Write X_i=x_i/h. The same trapezoids give X_(i+f)=1/X_i,
so 1/B≤X_i≤B. As before, K is the intersection of the closed
unit disks at the active set A. Each center contributes a
positive arc, and J_i is the junction at T_i,T_(i+1), whether
or not selected as a site. By (2) of that proof the junction
J_(i+f) sits on the inward normal at side i's midpoint, with
displacement

    b_i=p(2−X_i²)/(4(H+√(1−x_(i+f)²/4))) ∈ [0,.2p),

where H=√(1−(x_i−x_(i+f))²/4). The disks at U_i,U_(i+1)
confine K to the inward side of the parallel through J_(i+f),
meeting that line only there. Hence K lies in the closed polygon,
and can touch a side only at its midpoint, a junction with b_i=0.
No active vertex is in K since it has a diameter mate.

Consequently each point of K is a nontrivial convex combination
of active vertices. Squared distance is strictly convex, so at
a site in K the distance to any point of K is strictly below
the maximum active distance from that site. This gives both
the strict unit bound within K and exclusion of third-length
pairs from an interior site to K. For a single, i.e. a boundary
site with just one active unit contact T, the stricter
[cap argument](../third-distance-support-arc-charge-1903/theorem.md)
also applies. Indeed a point of K in conv(A without T) is still
a nontrivial combination there. A point of K outside that smaller
polygon is in the cap cut by the chord joining T's neighbors
on the unit disk of T's mate. From the mate the rays to the
single and each cap endpoint make acute angles with the ray
to T. On the short cap arc the angular separation from the
single's ray is less than π and maximized only at one or both
endpoints. Thus throughout the cap the distance from the single
is strictly less than the maximum endpoint distance except
possibly at those endpoints, neither of which is in K. This
excludes third-length pairs from singles to K as well.

In the angular comparison to active targets, a boundary viewpoint
on the polygon is a side midpoint. Rays to the endpoints of that
side are **opposite**, not coincident. All other rays fall strictly
between them in polygon order with no repetition by strict
convexity of the active vertex set. Hence within any acute turn
used to locate a third-length contact next to a unit contact,
the same order argument holds. The arc charge for singles itself
does not need polygon containment.

The numerical bounds (4)–(8) of the near-limit proof use only
1/√2≤X_i≤√2, h≤.01 and the stated cross legs, so apply also at
equality. For the positivity of C_il before (8), a nonnegative
projection suffices: C_il≥1/8−.04p>0. The local projection
estimate >.99 in (8) is unchanged. The positive arc witnesses
for K and the radius-d intersection K_d, where d is the third
length, do not require strict polygon containment.

## Extra charges and empty positions

Assume both lengths are rich. Recall the conclusions through
(9). The j selected junctions outnumber the t interior sites.
There are no singles and no two opposite selected junctions, so

    n=a+j+t,       t<j≤a/2,       n>4t.

All t interior sites belong to K_d. Let q of them be junctions
J'_i of K_d, r other sites on its boundary and u sites strictly
inside K_d, so t=q+r+u. Put

    Δ=(1−d²)/p,     z=Δ−1.

There are E active d-pairs. Each is U_i T_(i+2) for a different
charged index i; the charged set C avoids the index set L of
selected J_l. Counting the d-pairs just as in (9), but giving
u sites zero rather than one, yields

    a+j+t < μ(d) ≤ E+2j+2q+r,     E+j+q>a+u.                 (1)

In particular E>0, q>u, and there is a selected J'_i with
i in C or L. By (6),(7) of the near-limit proof,

    z≥.998,
    |2X_(i+1)/X_i−z|≤20p        for i in C,
    X_(l±1)/X_l ≥ z−20p         for l in L.                  (2)

Since q<j, (1) gives E>a−2j. Therefore C meets L+f, because
L and L+f are disjoint. At i=l+f in this intersection the
two comparisons (2) give

    z−20p ≤ 2 X_l/X_(l+1) ≤ 2/(z−20p).

In particular z≤√2+.002.

## Shortest pairs between active sites and unit junctions

Write m for the shortest distance. If m<.35h, the proxy and
outer-face proof of the near-limit theorem applies unchanged
starting at (10): both strict inequalities there hold as
1/(2√2)>.35. In its short-chain argument the anchor distance
is strictly below 3h, so the number of sides is still strictly
below 3√2 B=6. This gives μ(m)≤4t<n.

Suppose m≥.35h. Choose the index i after (1). It cannot be
in L since |J_i J'_i|<2p. Thus i is charged, giving

    X_i≥√2/(z+20p),
    m≤|J'_i U_i| ≤ (1+13p)h/(2X_i)<.51h.                   (3)

Indeed the normal displacement of J'_i from the opposite side
midpoint is nonnegative and at most 1.8p by the height formula
of the near-limit proof (numerator p[Δ+(2−1/X_i²)/4] after
rationalization). The last bound uses z+20p≤√2+.004.

Call an index l in L short if |J_l U_l|=m. This is also
|J_l U_(l+1)| by reflection. Write G for this set and g for
its size. For l in G, (3) and m≥h/(2X_l) yield

    X_l ≥ √2/((z+20p)(1+13p))>.99.                         (4)

We claim

    g+u≤a/2.                                               (5)

If C avoids G+f, then E≤a−j−g, whence q>g+u by (1) and
(5) follows. Otherwise choose l in G with l+f in C. By
(2) and X_(l+f+1)≥1/√2,

    X_l ≤ (z+20p)/√2.

Together with (4) this gives z>1.39. Now every k in G
has .99<X_k≤√2/(z−20p)<1.02, while its neighbors have
width X_(k±1)>(1.39−.002)·.99>1.35. Taking reciprocals,
the widths at G+f lie between .98 and 1.02, and their
neighbors have widths below .75. Hence G and G+f together
are an independent set of the cyclic index graph. They are
disjoint, so 2g≤a/2. Since 2u<q+u≤t<a/2, this proves (5)
also in the second case.

## The enlarged exterior layer

Take as exterior all active sites, the j selected J_l, and
the q+r sites on the boundary of K_d. We need two facts:

* Among the first a+j sites the only possible shortest pairs
  are the 2g pairs just counted.
* Every point of S has at most two exterior m-neighbors.

Use boundary proxies as in the near-limit proof for the first
a+j sites, so the errors are at most .2p. For the additional
sites the error can be kept below 2.2p. Indeed a radius-d
arc at T_i is split by its interior radial witness
W=T_i+d(U_i−T_i)/D into subarcs from W to either adjacent
junction. Use U_i as proxy for W, with error D−d<2.01p.
The other endpoint has proxy the appropriate opposite side
midpoint, with error <1.8p as in (3). Thus each subarc has
chord length at most h/√2+3.81p<.75h. Its sagitta is below
.15p by the circular formula (minor arc, d>.999). Project
a site to the chord and use the same interpolation on
the corresponding active half-side. This gives the claimed
2.2p bound.

Assign every proxy its nearer active endpoint as anchor
(either in a tie). The point-to-anchor distance is below
h/√2+2.2p<.73h. Thus any two or three exterior sites with
mutual distances at most 2m have anchors at pairwise distances
below 3h by (3). The near-limit proof puts these proxies on
a common chain: each anchor is at most five sides in either
direction from the first, by projection along a normal turn
below π/2 and the strict 3h bound. Allow one extra side
at **each** end for the proxies. The chain now has at most
twelve sides, whose directions span less than 11·2.2h≤.242.
There are more than twelve sides in all since the total turn
is 2π. Thus forward proxy differences lie in that same sector
and have length at least .99 times the intervening arc length
by projection, since cos(.121)>.99.

For the first a+j sites only, distinct consecutive active
proxies are separated by at least h/√2; distinct midpoint
proxies are separated by boundary length at least h/√2
as well. A vertex and a nonincident midpoint have at least
this much intervening length too. In each case the actual
distance, if m, would be at least .99h/√2−.4p>.51h, impossible.
This leaves only an incident vertex and midpoint, precisely
the possibilities counted by 2g.

If three exterior sites are m-neighbors of one point, their
proxy differences have lengths at least m−4.4p≥.306h.
The error in each difference is at most 4.4p, changing the
direction by at most asin(.044/.306)<.15. Thus in chain order
their two successive actual chord vectors make an angle below
.242+.30<π/3. The middle angle of the triangle is greater
than 2π/3. Yet the three sites are on a common circle of
radius m and have all mutual distances at least m, so each
angle is at least π/6 by the sine rule. This contradiction
proves the second fact.

## Counting

The shortest pairs within the enlarged exterior number
at most 2g+2(q+r) by the two facts. Each remaining exterior
site is outside the convex hull of the u deep sites, since
the latter lie strictly inside K_d. Apply the near-limit
outer-face bound to the deep sites, component by component:
at most 3v−3−w internal edges with outer walk length w
for a component of v≥3, plus at most 2 min(v,w) edges to
the exterior. The cases v=1,2 give at most two and five.
Thus all edges touching deep sites number at most 4u. By (5),

    μ(m) ≤ 2g+2(q+r)+4u = 2(g+u)+2t ≤ a+2t < n.

This finishes the proof. No assumption that all junctions
are occupied, that the active polygon is regular, or that
the number of distinct distances is fixed has been used.
The conclusion concerns full cross legs up to side ratio
two, not all diameter matchings or the general conjecture.

Run `python3 -B verify.py` and compare with `replay.txt` for
rational endpoint checks and a finite diagnostic of the
two alternatives in (5). The proof itself is analytic.
