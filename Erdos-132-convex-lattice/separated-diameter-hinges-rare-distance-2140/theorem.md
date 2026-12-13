# Rare lengths for arbitrarily many separated three-edge diameter paths

Let n distinct planar sites have h≥4 nontrivial components in their
whole diameter graph. Suppose z≥2 of those components are paths
on four vertices (hinges), and the others are single edges (regular
components). Any number of isolated sites is allowed. Suppose the
hinges are **separated**: in the cyclic order of components at least
one regular component intervenes between each hinge and the next,
including across the seam. Thus 2z≤h. To obtain the order choose
one diameter per component and sort its line direction modulo π;
the block description in [S §1](../sharp-separated-diameter-hinges-2122/theorem.md)
makes the order independent of those choices, up to reversal.

**Theorem.** At least two distinct distances occur on at most n
unordered pairs each. More precisely, if the second and third
largest distinct distances both occur more than n times, then the
**minimum** distance occurs at most n times.

The conditional assertion is nonvacuous: [S §5](../sharp-separated-diameter-hinges-2122/theorem.md)
applies the [path-forest examples](../top-three-path-forest-obstructions-2100/theorem.md)
to give simultaneous strict excess for every odd h≥5 and
2≤z≤floor(h/2). Consequently one cannot settle all these cases by
choosing two lengths from the top three. Neither adjacent hinges nor
general diameter forests are covered by this theorem.

## 1. Scale and simultaneous local savings

Normalize the three largest distinct distances as D>1>d; write
μ for unordered multiplicities, m for the minimum, and

    σ=D−1,     p=D²−1,     δ=1−d²,     w=√(D²−1/4)−√3/2.

The three ranks exist by the matching transversal in
[2106 §3](../minimum-distance-rarity-supported-forests-2106/theorem.md).
The diameter has h+2z<n pairs. Suppose henceforth μ(1),μ(d)>n.
The [high-deficit theorem](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
for diameter forests with h≥4 nontrivial components gives
μ(1)+μ(d)≤2n when δ≥p and μ(1)>n. We may therefore assume δ<p.

We use [S: the separated-hinge sum](../sharp-separated-diameter-hinges-2122/theorem.md)
and the local calculations of the following proofs:

* [H: one hinge](../low-deficit-diameter-single-hinge-2094/theorem.md);
* [T: forcing a short separation](../two-separated-hinges-small-minimum-2130/theorem.md);
* [R: the radial test](../two-separated-diameter-hinges-rare-distance-2133/theorem.md).

Here the number of hinges is not fixed at two. We record explicitly
why their local comparisons still give

    D<1.045,     p<.093,     1.13σ<w<2σ/√3,
    m≤w,         s+m>√3,     where s=δ/m.                  (1)

In particular d>.95 and m<.052. The scale calculation of T §1 uses
only h≥4 and z≥2. Indeed the h ordinary turns and the two internal
turns per hinge in the projective half-turn give

    π ≥ (2h+√2 z)√p/D ≥ (8+2√2)√p/D.

This gives the first line as in T; w²+√3 w=p.

S gives μ(1)+μ(d)≤2n+z−ℓ, with ℓ≥0 the excess component count
of unit cuts in their occupied strips. Saving one unit at each
of z−1 different hinges in those accounts thus contradicts the
assumed strict excesses. Use the notation P–U–Q–V at one hinge,
J,J′ for the seams on PQ,UV, and x=PQ, y=UV. Its central allowance
besides PV itself at d is 3−[PV≥d]+c, with c the number of its
central singles. This pays at most two inward slots (Q→P, U→V)
and one inner-list tie. The following savings are **relative to
this simultaneous budget**, not deductions from the two-hinge
theorems applied to smaller sets.

* If m>w, no seam is selected by 2106 §1. An inner tie would
  thus use two central singles. The center saves one unless
  PV∈{1,d}, c=0 and both inward slots are used. There is no
  exceptional payment under S §4, which requires both seams.
  In the remaining local case take the spelling with x≤y.
  For PV=d, T §§2–4 force a before-radial single at Q→P and
  save one on the right outer panel. For PV=1, either inward
  slot before its radial direction gives the same local saving
  by T §§2–4, reflecting if needed. Equality at the radial step
  would give a separation σ<m. These tests use m>w, the scale
  bounds just obtained, δ≤p and the immediate hinge and regular
  neighbor orders of S §1. The reference point of T §2 need not
  be selected. If neither slot comes before its radial direction,
  the local conclusion of T §5 applies: the two internal turns
  total more than 7/8 radians and one specified ordinary jump
  incident to this hinge turns more than π/4. This uses both
  actual inward positions, including a possible passing use,
  not just PV=1. There cannot be two such hinges: even with
  independent reflections, the two ordinary jumps are distinct
  by separation. Together the disjoint turns would exceed
  7/4+π/2>π. Thus at least z−1 hinges save, impossible.
* Now m≤w. If s+m≤√3 then
  δ≤√3 m−m²≤√3 w−w²=p−2w² by monotonicity. R §2 therefore
  gives JJ′<d even at virtual seam positions, so no inner-list
  tie by H §4. Again the center saves unless PV∈{1,d}, c=0 and
  both inward slots are used. In that case choose x≤y. R §§3–4
  force a before-radial single C at Q→P and save one on its
  panel. The hypotheses there are precisely this numerical
  inequality, the scale bounds, the lower bound m on actual
  separations, and the local incidences just listed. In particular
  the contradiction at a radial or later use in R §3 does not
  presume the selection of either seam or any pin degree.
  This time every hinge saves, again impossible.

For both arguments use the existing mark routing of S §§2–4.
The panel savings in T §4 and R §4 omit only an unused allowance
of C if another outer position follows, or fit the sole-position
side in one fewer unit with the incoming demands allowed. C keeps
its inward use. Neither the exceptional tie case in S §4 nor a
new outgoing transfer is required. No regular component supplies
the hinge saving: even two hinges sharing such a neighbor use
different jumps and their own distinct panels. The existing
regular two-receipt test remains available. This accounts also
for h=4. This proves (1).

## 2. Pins and the two reserve counts

Use the classes of [2106](../minimum-distance-rarity-supported-forests-2106/theorem.md):

* A consists of all diameter endpoints;
* B consists of the remaining sites with a unit partner anywhere;
* I consists of all other sites, called pins.

Write a,b,i for their sizes; a=2h+2z and n=a+b+i. Partition I into
I₀,I₁,I₂ according as the number of d-partners **in the entire
original set** is zero, one or at least two. Denote the sizes by
i₀,i₁,i₂. Let J_B count sites of B with at least two unit partners,
including inactive unit partners.

We first have

    J_B ≥ i+z+1.                                            (2)

Indeed use S §1, writing a_L instead of its a for the number of
missing outer unit arms at occupied jumps. There are o occupied
jumps, g and e vacant jumps missing respectively one and two unit
legs, u≤z unit diagonals PV, j selected ordinary junctions off the
cut polygon and ε selected seam junctions. Subtracting the equations
of S (2) gives

    j+ε ≥ i+2z−u+1−o+ℓ+g+2e+a_L.

These j+ε sites all have two unit partners. The occupied jumps
contribute at least 2o−a_L further such sites: at each jump there
are two opposite nonempty lists of cut endpoints, each with two
possible outward active unit arms. Each list retaining an arm
gives at least one site with that active partner and a cut partner.
The two lists are disjoint even if a list is a singleton, and
different strips use distinct endpoints. Adding proves (2).

Use a second reserve r defined as follows. Off the surface
δ=p−2m² put r=0. **On** that surface let r count protected hinges
of the original configuration, that is, both J,J′ are selected
and UJ=QJ′=m. Then

    2i₀+i₁ ≤ z−ℓ−2−r.                                     (3)

Delete just I₀ and I₁. This loses no diameter or unit pair, and
at most i₁ pairs at d, even if some had both ends deleted. Thus
the three ranks persist literally and μ(1) remains rich. The
component order, cuts, arms and ℓ are unchanged. In particular
A and B are unchanged, including every active to B minimum pair
of the original set. If r>0, the protected junctions belong to B
and the pivot-to-junction pairs still witness the old minimum,
so the equality δ=p−2m² and at least r protected hinges persist.
Apply the [two-seam lemma](../protected-two-seam-hinge-2139/theorem.md)
on the reduced configuration in this case; if r=0 simply use S,
without requiring preservation of the minimum. With n′=n−i₀−i₁
the reduced sum is at least 2n+2−i₁ and at most 2n′+z−ℓ−r.
This gives (3). We do not apply a pin-degree conclusion on the
reduced set or add any further local savings to this deletion.

## 3. The minimum graph on the original configuration

All remaining arguments, including the reserves spent below, are
on the **original** sites. By 2106 §1 there are no minimum pairs
inside A and at most one minimum neighbor per active site: the
forest has no sibling leaves, D<5/4 and m≤w. In fact

    D−d = σ+δ/(1+d) > m,

since σ/m>√3/2 and δ/m>√3−m. Thus if an active site has a
minimum neighbor, this neighbor is in B and has unit distance
to every diameter mate of the active site. Write E_A≤a for
the number of minimum edges touching A.

We use [2120 §§1–3](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md)
only for local facts. For XY=m with X∈B, Y∈I, the direction XY
has cosine at least k=(s+m)/2>√3/2 with the direction to each
unit support of X. Hence X has at most one neighbor in I at m.
By 2120 §2 every d-partner of Y is a unit support of X. This
uses D<5/4, m≤w, s+m>√3 and at least three nontrivial components;
no assumption on other pin degrees is used. Thus:

* There are at most 2i₁ minimum edges between B and I₁, since
  the two circles about Y and its d-partner of radii m and one
  respectively have at most two intersections.
* Let E₂ count minimum edges between B and I₂. Then E₂≤i₂
  since two distinct unit supports determine at most one site
  in our set: the two circle intersections would be separated
  by at least √(4−D²)>D. These E₂ edges use distinct B sites
  counted by J_B.

**Internal B edges.** In fact every minimum edge XX′ inside
B joins two sites each having only the same single unit support.
Let their support sets be L,L′. If neither contains the other,
choose P∈L∖L′ and T∈L′∖L. Project on XX′ with X at zero.
Since PX′,TX≤d, the coordinates of P,T are respectively at
least k and at most m−k. This gives PT≥2k−m=s>D by (1).

If instead L strictly contains L′ take P∈L∖L′ and T∈L′.
Now ∠PXX′<π/6 and ∠TXX′=acos(m/2), hence

    PT² > 2−√3 m/2−√(1−m²/4) ≥ 1−√3 m/2 > d².

The last inequality follows from δ/m>√3−m. But PT≥1 is
impossible: choose a diameter in a component containing neither
P nor T. Both its endpoints are within one of P,T by component
choice and within one of X by inactivity. Since PX=TX=1 and
1≤PT≤D<5/4, this contradicts the three-disk cap of 2120 §1.
Reflect for strict containment the other way. Equal support
sets with two members have already been excluded by the two
circle intersections. Thus the internal B edges number at most
b−J_B: on each single support circle there are at most two
neighbors per site at a prescribed chord length.

**Internal I edges and deep pins.** The sites in I₁∪I₂ have
d-witnesses covering that whole layer at radius d. By 2106 §2
their internal minimum graph has maximum degree two, since
d>.95, m<.052 and d²+(d−m)²+d(d−m)>D². So there are at most
i₁+i₂ such edges.

All minimum edges incident to I₀ together cost at most 5i₀.
Charge one at their I₀ end, or half at each end for an internal
I₀ edge. Minimum degree in the sense of number of neighbors
at distance m is at most six by angular separation. At degree
six the neighbors are the vertices of a regular hexagon about
the pin, with adjacent pairs again at m. None belongs to A.
If any belongs to B, both its adjacent neighbors must also
belong to B: its unique possible mixed neighbor is already
the central pin. Thus all six would belong to B.

To exclude this and handle the all-I case, suppose all six
vertices are covered by a radius-r₀ disk whose center is a
site and whose boundary contains a given vertex. Here r₀ is
one for a unit support in the all-B case, or d for a d-partner
of a vertex in I₁∪I₂ in the all-I case. This center is at
distance at least r₀−m>.89 from the pin. Its direction from
the pin, reversed, lies within π/6 of the given vertex's ray,
since that vertex is farthest among the six equal-radius
positions. Two opposite vertices with such witnesses would
therefore have witness directions at least 2π/3 apart, forcing
witness separation at least √3(r₀−m)>D. This excludes all B
and allows at most three vertices in I₁∪I₂ in the all-I case.
Thus a degree-six pin has at least three I₀ neighbors and
pays at most 9/2. All lower degrees pay at most five as claimed.
The hexagon witness observation was developed with the independent
forest-referee research worker.

Combining all pair types, we obtain

    μ(m) ≤ E_A+(b−J_B)+2i₁+E₂+(i₁+i₂)+5i₀
         = n+4i₀+2i₁−[(a−E_A)+(J_B−E₂)].                  (4)

## 4. Spending the two reserves without overlap

The two terms in brackets count respectively missing minimum
incidences at active vertices and multiply unit-supported B sites
not paired at m with I₂. No credit is taken twice.

**Off the equality surface δ=p−2m².** Consider each of the
2z pivots (U,Q in the hinge spelling). A pivot without a minimum
neighbor gives one distinct credit in a−E_A. Otherwise its
neighbor must be the selected seam J for U or J′ for Q, since
it is unit from both mates. Such a seam has exactly those two
unit partners by H §1 and S §1. Different pivots give distinct
seams, since their two-element mate sets differ.

For U with UJ=m suppose J has a minimum neighbor Y in I₂.
Then the two d-witnesses of Y must be P,Q, by inheritance and
the seam's exact support set. Put A₀=√(1−x²/4), x=PQ. In
perpendicular-bisector coordinates relative to PQ, J is at
height A₀ and U at A₀+m. Y is on the same bisector at height
±√(d²−x²/4). Only the positive choice is within m of J since
A₀>m, and it is strictly lower than A₀ since d<1. Consequently

    p=2A₀m+m²,     δ=2A₀m−m²=p−2m²,

a contradiction. Thus this seam supplies one credit in J_B−E₂.
Reflect for Q. The bracket in (4) is therefore at least 2z,
which suffices by (3). We have not additionally spent (2).

**On the equality surface.** Every one of the z−r unprotected
hinges has at least one pivot without a minimum neighbor:
otherwise both pivot neighbors would be its protected seams.
Hence a−E_A≥z−r≥2i₀+i₁+2 by (3). Separately (2) and E₂≤i₂
give J_B−E₂≥i₀+i₁+z+1≥2i₀+i₁ by (3). Their sum again suffices
in (4). No credit for an individual selected seam has been added
to the population bound in this case.

This proves μ(m)≤n under the simultaneous excess hypothesis.
As the diameter already occurs fewer than n times, the theorem
follows in all cases. The proof is analytic.
