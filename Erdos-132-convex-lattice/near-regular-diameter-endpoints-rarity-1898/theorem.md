# Rarity is stable near regular diameter polygons, with arbitrarily many extra sites

Let k≥4 be fixed and let A* consist of the vertices of a regular
k-gon with its **second-largest chord** normalized to one. Put
A* at the origin, and label its vertices cyclically.

**Theorem.** There is an ε_k>0 with the following property. Let
n distinct planar sites have second-largest distinct distance one.
Suppose their set A of **all** diameter endpoints has size k, and
after relabeling and a Euclidean isometry,

    max_i |A_i−A*_i| < ε_k.

Then besides the diameter there is another length occurring on at
most n unordered pairs. In fact, if the second-largest length is
not rare (occurs on more than n pairs), the third-largest is rare

* always for even k and for k=5;
* for every k if even one of the original unit polygon chords
  drops below one;
* except possibly in a specified odd case below, in which we
  exhibit a rare distance but do not specify its rank.

There is no bound on n or proximity requirement on the remaining
sites. The same ε_k works for all n; no radius uniform in k or
explicit numeric size is claimed. This is a relative neighborhood
after the indicated normalization, not an assertion that arbitrary
perturbations preserve the number of diameter endpoints. The
regular cases used for comparison are
[the odd polygon](../regular-odd-diameter-endpoints-rare-distance-1887/theorem.md)
and [the even polygon](../regular-even-unit-polygon-third-rare-1892/theorem.md).

## Uniform bookkeeping

All uses of "nearby" below mean after decreasing a positive
neighborhood of the single regular template for this k. We only
require finitely many such decreases depending on k. We explain
why none depends on a chosen population of extra sites.

Write R for the template's circumradius and θ=π/k. Template
diameters are strictly above one and so remain diameters, since
one is the second-largest distance. All other polygon pairs
are separated from this rank of diameters by a strict margin.
The k template unit chords may stay unit or drop; all smaller
polygon chords remain strictly below one. The diameter count is
thus k or k/2, in particular at most n. Denote by h the number
of dropped chords, so the active unit count is k−h.

Let K be the intersection of the closed unit disks about A.
It contains all inactive sites (those outside A). The template
intersection K* has the origin in its interior and k junctions,
one for each cyclically consecutive pair of centers, with just
those two contacts and a transverse intersection. It lies
strictly inside the active polygon: its maximum radius r is
strictly below 1/2, while the polygon apothem is at least 1/2.
In particular diam(K*)<1.

These properties persist. The indicated junctions continue
uniquely by the two-circle formulas and their strict remaining
disk inequalities. There can be no others: any putative extra
intersection along a sequence tending to the template would
converge along a subsequence to a template tie, impossible
by uniqueness nearby. This compactness argument applies
because points of K are uniformly bounded and all disk
constraints are closed. Likewise K stays strictly inside the
active polygon (the finitely many oriented side inequalities
are strict on the compact K*) and has diameter strictly below
one. Write j,s,t for the numbers of selected junctions,
nonjunction boundary sites (singles) and interior sites.
There are no unit pairs inside K. Hence if the unit count
is rich we have

    k−h+2j+s > n=k+j+s+t,    so j>h+t,   j≤k.             (1)

In particular j>0. There is a subunit distance at a junction
to another active vertex, so the third length d₃ exists.

## Which template inequalities persist

For a point X on the circle at A_i in K, set

    F_i(X)=max_{l≠i} |X−A_l|.

This is continuous even if X tends to a junction. For a single
it is the largest subunit active distance. For a junction use
instead the greatest distance to the k−2 centers *other than*
its two supports. In the template the latter maximum has one
common value L<1 and is attained twice; every smaller active
chord than one has length at most T<L (set T=0 if absent).
Let M be the minimum template value of F_i over its closed
arc. The regular calculations give M>max(L,R). At each endpoint
of the arc F_i=1, uniquely realized by the other support.

More precisely, the following are strict template separations.
They are recorded to distinguish the ones that can be used
uniformly from the ties that need counting.

* For odd k, use §§1–3 of the odd polygon proof with
  L=z₃, M=d(0), T=x. We have diam(K*)=y<L. If k=5,
  R>L. If k≥7 then L>y>max(T,z₅,R); the distances from
  any junction to A* are one, L, or at most z₅. Here y
  is the longest junction chord.
* For even k, use (2) and the singles comparison in the even
  polygon proof, with its L,M,T. We have y=2r>max(R,L),
  y≠M; M>2r cos θ. A pair of junctions has length y only
  at opposite indices. The next junction level 2r cos θ
  exceeds L for k≥6, and equals L for k=4. All further
  junction chords have length strictly below L. We have
  L>R for k≥6 and R>L for k=4. For every X on a closed
  support arc and Y in K* we have |X−Y|<F_i(X):
  the even single-site comparison proves it on the open
  arc, and at the endpoints it follows from diam(K*)<1.

For odd k the last pointwise inequality also holds, since
diam(K*)<L<M. In both cases it persists for *all* X on
the corresponding arc and Y in K. Indeed otherwise take
converging subsequences at the template as above, with i
fixed, contradicting the strict comparison there.

For precision about level comparisons, take disjoint small
intervals around the distinct template levels in the
corresponding list, including 1. Only strict order, not
equality within an interval, is preserved. All finitely
specified distances and maxima at junctions stay in their
intervals, distances bounded above at a level stay below
its interval's upper endpoint, and all F_i on their arcs
stay above the lower endpoint at M by the compactness
argument. The farthest active distance of any point is
at least R minus the alignment error: in the template the
mean squared distance to the vertices is R² plus the
point's squared radius. Further, every three active
vertices have circumradius in the interval at R by
noncollinearity and continuity. Thus at a distance above
that interval **any** point can have at most two active
contacts, regardless of how many other sites were added.
In particular this applies near one.

We need an additional count for singles. In the template, for
fixed support i the only possible maximizing centers in F_i
are the two neighbors i±1; both maximize only at the unique
point opposite A*_i on the radial line. This follows by
ordering the angular separations, including the endpoint
case. The same list of candidates applies nearby, by
compactness and strict exclusion of other candidates on
the closed arc. A tie must still be near the radial point,
so its F_i value lies in the interval at M. There is at
most one such tie point per arc: the perpendicular bisector
of the two neighbors intersects the support circle
transversely at the template radial point, so has only
one intersection nearby. No other ties can approach from
outside, by the same limiting argument. Thus at most k
singles can contribute a second pair at d₃ and then only
if d₃ lies in the interval at M. This argument does not
assume that different selected singles have distinct
limits.

No pair in K involving an interior site can contribute at
d₃: from that site the other endpoint, being strictly inside
the active polygon, is strictly closer than the farthest
active vertex, itself at distance below one. The pointwise
F_i comparison excludes pairs in K involving singles too.
Thus only junction chords can contribute within K.

## Counts

**Dropped chords.** If h>0 then d₃ lies in the interval at
one. No junction chords or subunit contacts at junctions can
contribute there. There are at most h active pairs, s single
pairs (ties would be near M), and 2t interior-to-active pairs.
This totals at most n by (1). Henceforth h=0. As j>0,
d₃ is at least the lower endpoint at L and active pairs
cannot contribute.

**Singles present.** If s>0 then d₃ is at least the lower
endpoint at M. Junction-to-active pairs are excluded;
among junction chords only opposite even pairs are possible.
If one of these contributes there are at most j/2 such pairs
and d₃ is near y≠M, so the total is at most j/2+s+2t≤n.
Otherwise it is at most s+k+2t≤n by the tie count and (1).

**No singles, even k.** If two opposite junctions are used,
d₃ is at least the lower endpoint at y, so the count is
at most j/2+2t≤n. Otherwise j≤k/2. For k≥6, if d₃ is in
the L interval, no junction chord lies there, so there
are at most 2(j+t)≤n pairs since j+t≤k. If d₃ is higher,
only interior-to-active pairs and junction chords one angular
step short of opposite can contribute. These chords have
degree at most two, hence the count is at most 2t+j≤n.
For k=4 we have j≤2,t≤1. If t=0 the count is at most
2j+1≤n, allowing even a tie with the possible junction
chord. Here the two remaining active vertices per junction
give the bound two directly. If t=1, d₃ is at least the
lower endpoint at R, above L and all the available junction
chords. The interior site contributes at most four pairs.

**No singles, odd k.** At k=5, if t=0 only junction-to-active
pairs can contribute, at most two per junction: the remaining
third nonsupport distance is strictly smaller in the template
and hence nearby. This gives 2j≤n. If t>0, d₃ is at least
the lower endpoint at R>L. Only interior-to-active pairs
contribute. There are at most k+t such pairs, even if
almost-concentric contacts are degenerate. To see this,
intersect the closed disks of radius d₃ centered at A.
They contain all t sites. If t=1 the assertion is immediate;
otherwise their intersection has interior by the midpoint
of two sites. Each defining circle meets the boundary in
at most one connected arc or point (the other disks cut
out short arcs). The positive arcs cover the boundary,
since finitely many isolated contacts cannot cover an open
boundary interval. With two or more positive arcs, each
one has two ends and their cyclic transitions number at
most the number of such arcs. Each site therefore contributes
at most one contact to positive arcs plus an extra at a
transition, with at most one more per isolated supporting
circle in total. This gives at most t+k contacts. A single
positive arc covering the whole boundary would also give
the bound by counting isolated circles separately. Thus
the third length is rare.

Finally let k≥7 be odd. When j+t≤k, junction chords are
below L and the count at d₃ is at most 2(j+t)≤n.
When j+t>k we have j>k/2 since t<j. The longest-chord
cycle on template junction indices is odd, so some edge
of it has both ends selected. Choose the actual **diameter
of all selected inactive sites**, of length Y. This lies
in the interval at y: a selected long junction chord gives
the lower bound and diam(K*)=y gives the upper by compactness.
By the strict separations neither active pairs nor
junction-to-active pairs can contribute at Y.

An interior site incident with an inactive diameter cannot
also have an active contact at Y, uniformly for sufficiently
small alignment error. Otherwise take a sequence converging
to the template and extract the two inactive endpoints and
the active contact along a subsequence. The inactive diameter
lengths converge to y by the preceding squeeze. Both limiting
endpoints are junctions, since §1 of the odd polygon proof
gives attainment of diam(K*) **only** at junctions. But no
junction has active distance y, a contradiction.

If w of the t interior sites are incident with an inactive
diameter, the planar diameter bound gives at most j+w
inactive pairs at Y. The other t−w sites give at most
2(t−w) active contacts there since Y is above the interval
at R. Altogether

    μ(Y) ≤ j+w+2(t−w) ≤ j+2t ≤ n.

This is the one case where the argument need not give the
third-largest rank. It uses no stability of exact equalities
among the template's longest junction chords.
