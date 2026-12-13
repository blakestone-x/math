# Exact second-distance optimization at fixed diameter endpoints

**Problem.** Fix a set A of at least two distinct planar sites,
of diameter D, each incident to some pair at D. Fix 0<M<D.
For an integer f≥0 add f distinct sites, none in A, keeping A
as the exact set of diameter endpoints and requiring M to be
the **actual** second largest distinct distance. How many
unordered pairs can have length M?

The answer below uses the contacts of a single disk intersection.
It permits arbitrary diameter graphs realizable by the fixed A,
including cycles, and no regularity of the new sites. It generalizes
the fixed second-chord calculation for [a deleted regular polygon](../regular-diameter-forests-triple-deletion-second-rank-2250/theorem.md);
the proof here is independent. We make no claim about lower ranks,
or about maximizing over the choice of A.

## 1. Formula and feasibility

If any original pair has length strictly between M and D,
there is no configuration. Otherwise put
```
 e = number of M-pairs within A,
 K = intersection of the closed disks of radius M at the sites of A.
```
Every new site must belong to K, and all new sites must have
mutual distances ≤M. These conditions suffice provided M is
attained. No point of A lies in K, by a diameter mate.

For f=0 the answer is e if e>0, otherwise infeasible.
For f>0 an empty K gives no configuration. A nonempty K with
no interior is a singleton, since the midpoint of any two
distinct points of K is strictly inside every disk. In the
singleton case only f=1 works and the answer is e plus the
number of disks tight there, which is positive.

Suppose K has interior. A **corner** is a point in K at
distance M from at least two sites of A. Let T be the number
of corners. Form the graph on these corners joining pairs at
distance ≥M. Write c for its number of edges of length exactly
M, and v for its number of edges of greater length.

**Theorem.** This graph is a matching. Every f≥1 is feasible
and the sharp maximum number of M-pairs is
```
                e + f + min(T+c+v, f+min(⌊f/2⌋,c)).             (1)
```
For f=0 with e>0 the formula also holds. The parameter T is
the number of sites of A after removing every strict inner
mate from each diameter fan, as specified next. Equivalently
one can compute the corners directly by intersecting pairs
of M-circles and testing the remaining disk inequalities.

## 2. Visible sites and absence of multiple corners

The disk at a diameter mate with radius D strictly exposes
each site in A, even among A∪K: use its tangent at that site.
Thus for |A|≥3 the sites form a strict convex polygon. Two
diameters on disjoint endpoints cross, since if they were
opposite sides the sum of the diagonals would exceed 2D by
the strict triangle inequalities at their crossing.

At a site U, directions to its diameter mates fit in a short
arc of width at most π/3: their pairwise minor angles are at
most π/3 by the diameter bound, so unwrap about any of them.
Use the two extremes of this order, or just the sole mate
when there is one. A strict inner mate P is a leaf. Indeed
let L,N bracket it in this fan. Neither is a second mate of
P by the strict chord comparison to LN. In cyclic order
U,L,P,N (up to reversal), a disjoint second spoke from P
would have to cross both UL and UN, placing its other
endpoint in two disjoint arcs N to U and U to L. The order
here follows from strict convexity, viewing the other
vertices from U.

For any radius s with M≤s<D let K_s be the analogous
intersection. It has interior, and no point of K_s has
three tight sites. To see this, the vectors from a putative
point X to all tight sites lie in one open semicircle:
their dot products with an inward displacement to an interior
point are positive. Take three tight sites L,P,N in that
order with angles α,β on either side of XP. Both LP and PN
are strictly shorter than LN≤D, so they are ≤M≤s and hence
α,β≤π/3. Let U be a diameter mate of P. Then 0<XU≤s.
Since UP≥UL,UN, the direction opposite XU lies between
the two half-gap boundaries −α/2 and β/2 about XP.
Indeed the nearest-direction inequalities on the circle
against L and N cut out precisely this angular interval,
since α+β<π. Each of XL and XN is therefore within π/2
of that opposite direction. Both UL and UN exceed s by
the cosine law, forcing both to equal D. But L,P,N
cannot be three common points of the two circles centered
at X,U. This proves the assertion.

The tight part of each circle at K_s, when nonempty,
is one positive arc. Other equal disks clip it by short
arcs (angular width less than π), so the intersection is
connected. At a point of contact with another circle, the
two circles meet transversely: external tangency would rule
out interior and the centers are distinct. All other
constraints are strict there by the preceding paragraph.
Hence even such a point borders a positive arc having just
one tight site in its interior. Each positive arc has two
ends since there is at least one other disk; it contributes
two corner incidences and every corner has exactly two.
Thus the number of positive arcs equals the corner count.

For a fixed center, the set of radii in [M,D) at which that
arc exists is relatively open, by moving a point with only
that tight center radially from it. It is relatively closed
by taking a convergent subsequence of contact points at any
limiting radius in the interval, using positivity just proved.
So the visible centers are independent of s.

If P is strict interior in a fan, its disk is never tight.
Indeed an s-disk containing both fan extremes contains the
open short D-arc between them strictly: it clips the D-circle
by an arc of width less than π since s<D. Apply this with the
s-disk about any point of K_s. Conversely, if P is extreme
at a mate U, let E be the unit vector from U toward P and
F a perpendicular unit vector pointing toward the remaining
fan. With a sole mate choose either perpendicular. At
```
                      X=U+ε(E+F)
```
for small ε>0, XP is strictly greater than the distances
to the other mates of U: at each angular offset
0<γ≤π/3 the dot factor cos γ+sin γ exceeds one. It is
also greater than the distances to all remaining sites
by continuity at U. Since XP²=D²−2Dε+2ε², such a radius
lies in [M,D) for ε sufficiently small. Hence P is visible
throughout the interval. This proves the stated description
of T, including the two-site case.

## 3. Opposite caps

Give the polygon of A a cyclic orientation. Each side has
an open exterior half-plane; call its intersection with K
an open cap, and use the closed half-plane for the closed
cap. When A has only two sites take the segment as two
oriented sides, with opposite exterior half-planes. We use
the following facts.

* Any point of K outside the convex hull of A is in exactly
  one open cap. Indeed adding the point leaves every original
  site strictly exposed. In polygon order the new vertex
  inserts between two successive old ones; it lies beyond
  that side and on the inner side of all others. A point of
  K on a side line must be strictly between its ends:
  an extension beyond an end would contradict exposure.
  The segment case is immediate.
* K has an interior point in the relative interior of the
  hull of A. For example project an interior point onto
  the hull; distances to the centers do not increase by
  the projection inequality. Perturb within the hull if
  necessary. Thus an open cap when nonempty has a genuine
  base chord on the side line through the interior of K.
  Every point of this chord is strictly within M of **all**
  of K, by strict convexity applied to the two ends of the
  original polygon side in any M-disk centered in K.

Consider X,Y in K with XY≥M. Both are outside the hull:
a nontrivial convex combination of sites of A is strictly
within M of all of K. Both are strictly exposed in the
finite set A∪{X,Y}, by the linear functional along their
difference: the opposite M-disk bounds A, strictly in
this projection except possibly at the endpoint itself.
Their segment crosses every diameter, by strict diagonal
sum (the two alternative diagonals are at most M apiece).
Thus they occupy distinct caps. These arguments work also
for the segment A, where the crossing gives one point on
each side of its line.

For a fixed first cap there is at most one possible opposite
cap. In cyclic order starting after the first gap, the second
gap divides A into two nonempty consecutive lists, and every
diameter joins the two lists. If two different divisions
worked, write A in three consecutive nonempty blocks L,P,N,
with the two divisions on either side of P. A site of P
could have no mate: under the first division it would need
a mate in L, under the second in N. This is impossible.

Write the joint cyclic order
```
                      X, A₁,…,A_u, Y, B₁,…,B_w .
```
Every tight site of X belongs to {A_u,B₁}. In fact an
M-segment from X to any tight site crosses every disjoint
diameter: otherwise the exchange diagonals would have sum
greater than M+D while one is at most M and the other at
most D. A tight site A_i before A_u would skip the diameter
from A_u into the B list, contradicting that crossing.
Reflect for B_i, and interchange X,Y for the other claim.
In particular if X is a corner, its two supports are exactly
the ends of Y's gap. There is at most one such corner in
the cap of X: the two intersections of those support
circles are on opposite sides of Y's side line, and X
must be on its inner side (for a segment take the prescribed
side of the line).

**Maximization in one cap.** Fix Y and maximize distance
from it over the closed cap containing X. A maximizer at
distance ≥M cannot be on its base by strictness there.
It cannot be interior to K. Nor can it be smooth with only
one tight site P: a local maximum on an open M-arc centered
at P has the maximizing point opposite Y on that circle
(Y≠P), putting P on the segment to Y. This is impossible
since K is convex and excludes A. Thus the unique possible
corner just identified is the unique maximizer.

Now maximize on the opposite cap while fixing this corner.
Consequently every K-pair at least M apart has a uniquely
associated pair of opposite corners at least as far apart,
**strictly farther unless both original points were those
corners**. Conversely such corner pairs have the indicated
caps. The uniqueness of the opposite gap and of the qualified
corner within each cap shows that the graph of corner pairs
at least M apart is a matching. The pairs of open caps used
by distinct matching edges are disjoint. In particular, no
points from different matched cap pairs can reach M from
one another.

## 4. Upper bound

For any feasible configuration call an M-pair of new sites
a cut. The preceding result assigns it to one matched cap
pair. If the matching edge is an equality, that cut must
be the two corners themselves. At an edge of strict excess
the corners cannot both be selected.

Fix a matched cap pair with at least one cut. Let m count
the sites participating in its cuts. If either of its two
qualifying corners is among the f new sites, it participates:
fix the opposite end of a cut and apply the unique
maximization above. Unless the corresponding end is already
this corner the distance would exceed M, which is forbidden.
No other corner can participate here.

There are at most m−1 cuts in the pair. The participants
are strictly exposed among the new sites by the M-disks
about their cut partners. Their two groups form consecutive
blocks in convex order, separated by the side line of one
cap (the other group is strictly on the opposite side).
Disjoint cuts cross by the diagonal-sum argument since
all new-site distances are at most M. Hence their cells
in the two forward block orders form a chain in the product
order, allowing shared endpoints. The sum of indices
strictly increases along the chain, proving the claim;
for m=2 it is immediate.

There are at most four tight incidences to A among
participants. Each group uses only the two facing sites
of A, and a given facing site is used at most once by
that group. Indeed include A when taking cyclic order:
participating sites are still strictly exposed, because
their cut-partner disks also contain A. For a facing site
at the start of the opposite gap, suppose two participants
in forward order X₁,X₂ from the first gap are tight there.
A cut from X₁ to the opposite gap and the tight segment
from X₂ to that facing site would be disjoint but not
crossing. This is impossible as all six distances on
their four ends are at most M. Reverse for the other end.
This counts the two groups separately even in the segment
case.

Beyond one pair per new site, the m participants therefore
contribute at most (m−1)+4−m=3. They also contribute at
most m, except possibly at an equality edge: at a strict
edge at most one participant is a corner, so there are
at most m+1 tight incidences. An equality edge uses two
participants, with excess three. All sites not on cuts
can add at most one apiece beyond their baseline unit,
and only a corner can do so.

Thus the excess over e+f is at most f+min(⌊f/2⌋,c).
It is also at most T+c+v: each matching edge with cuts
uses up the two qualifying corner opportunities (neither
can be credited separately) and contributes at most three;
all remaining corners contribute at most one apiece.
This proves the upper bound in (1).

## 5. Simultaneous attainment

For an equality edge select its two corners; they give
three units of excess for two sites. For a strict edge
select one of its corners X. On the opposite closed cap,
the boundary of K from one base endpoint to the other
runs through its corner Y with XY>M. Indeed the line
crosses the interior of the strictly convex body, cutting
its boundary into two arcs, one in each half-plane. Both
base endpoints are strictly within M of X. On each side
of Y along this cap boundary choose by continuity a
point at distance M from X. They are distinct, belong
to the open cap and each has just one tight site in A:
a corner at that distance could only be Y. They are
strictly within M of each other since points in one cap
cannot attain M together. These three selected points
give one unit of excess apiece in this order: the corner
gets two active contacts, and each subsequent point gets
one active contact and the cut to X.

Each unmatched corner contributes one unit of excess.
All these prescriptions coexist. Any unintended pair
of length ≥M would have to be in the very same matched
cap pair. An unmatched corner cannot belong to such a
contact even if located in one of these caps, by the
support rule and the uniqueness of the qualifying corner.
Thus all unlisted new-site distances are strictly below M.

Take the equality pairs first, one pair at a time, then
all other prescribed sites in the indicated local orders.
For f≤2c each completed pair earns one additional unit
over the ordinary excess f, including a possible lone
first corner at the end of the prefix. From f=2c through
```
               2c+3v+(T−2c−2v)=T+v
```
every further selection adds one to the excess. This
attains (1) up to saturation.

For all larger f take additional distinct boundary points
of K with a unique tight site. If any matching edge exists,
a base endpoint of one of its closed caps is strictly
within M of the whole compact K, hence so is a neighborhood
of it. Infinitely many boundary points there are not corners.
If there is no matching edge, no two points of K reach M.
Thus arbitrarily many such single contacts can be added
without any unlisted cut. Every new pair counted or not
has length at most M<D, and every nonempty prefix has
an M-pair. This completes the proof. □

## 6. Examples and checks

For two active sites and M<D<2M, there are two corners
separated by √(4M²−D²). The matching edge is strict if
D<√3 M, equal at D=√3 M, absent for D>√3 M. At D=2M
the body is a singleton. For a regular odd polygon of
order at least five with its second chord prescribed,
all active centers are visible. The corners are aligned
on a smaller concentric circle of radius r (outer radius
one) with 1+r²+2r cos(π/H)=M². Thus rD<M since
M²−r²D²=(1−r)(1+r+2r cos(π/H))>0, so c=v=0.
For the deletion class of 2250 the two opposite corners
of each triple give the only matching edges, all strict,
as proved there.

The diagnostic checks the three segment regimes, a
triangle with small disk intersection, two disjoint
three-edge stars (each with a hidden leaf), and a rectangle
with an equality edge and a strict edge simultaneously.
It verifies actual coordinates at successive orders in
that mixed example and checks the discrete maximization
on a finite grid. Run python3 verify.py with SymPy and
compare replay.txt. These finite tests are not used as a
proof of (1).
