# Five equal areas in a square: a sharp interior-face bound

Count internal length once, so in the open unit square Q the objective is
L = ½∑ᵢP(Eᵢ;Q) with five areas 1/5. Write

    z = 1 − √3 + π/3,    C = √z,    M = 2 + 2C/√5 = 2.502112930427… .

**Finite-network theorem.** Take the [finite network class](../four-equal-areas-minimum-perimeter-1453/connected.md) with five labels: a finite embedded network of simple piecewise smooth arcs, interior triple junctions, arbitrary bends, distinct degree-one tips on open sides and no other contacts with the square boundary; closed curves are allowed. A face is a connected open complementary region in Q. Adjacent faces across an edge have distinct labels. An individual label may occupy arbitrarily many faces, with total area 1/5. If any face disjoint from the walls even in closure has area at least 1/10, then **L ≥ M**. This bound is attained. No symmetry, pressure or circular-arc hypothesis is made.

**Reduction, not the full conjecture.** If any measurable five-way partition has L strictly below M, there is a finite network with exact fifths and L strictly below M in which **every off-wall face has area less than 1/10**. If all five labels of such a finite counterexample are connected, its interface must be a single tree with five wall tips. The remaining trees and disconnected cases are not all excluded here. In particular, approximation is not being used to assert preservation of an off-wall component of a given measurable partition.

## 1. Prior candidate and the convex body behind it

This is the constant in Zhao Hui Du's [OEIS A307237](https://github.com/oeis/oeisdata/blob/main/seq/A307/A307237.seq), whose geometric interpretation is recorded conditionally. In the OEIS expression the factor (1+√3)π−6 equals 3(1+√3)z, and 2π−3+(π−3)√3 equals 3(2+√3)z. The square-root form above follows immediately.

The [Diophante D447 commentary](http://www.diophante.fr/images/stories/diophante/rubriques_D4/D447-Ce_qui_parat_vident_nest_pas_optimal-solution.pdf), p. 4, credits Eduard Baumann for the exact formulas. [Claudio Baiocchi](http://www.diophante.fr/images/stories/d447cb.pdf) derives the symmetric one-parameter family and searches it numerically. [Cox and Flikkema](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf), §3.2, Fig. 1 and Table 1, discuss earlier conjectures of Tomonaga and Bleicher and report the numerical square candidate (their unit-cell normalization gives √5(4+M), approximately 14.539). We claim neither the configuration nor priority.

Let B be the unit disk, S=[−1/2,1/2]², and

    W = {x : x + S ⊆ B} = {x : (|x₁|+1/2)²+(|x₂|+1/2)² ≤ 1}.

The first-quadrant arc is part of a unit circle, with central angle π/6. Its endpoints are (b,0),(0,b), where b=(√3−1)/2. Integrating the graph √(1−(x+1/2)²)−1/2 from 0 to b gives z/4. Hence |W|=z and P(W)=2π/3.

Center the scaled body ρW, ρ=1/√(5z), in the unit square. Its four axial extreme points are strictly inside (ρb<1/2). Join each by a shortest segment to the corresponding wall. The central area is 1/5 and the four exterior pieces have equal area by rotation. The length is 2+ρ(2π/3−4b)=M.

We will use the following estimate for any Jordan region F with rectifiable boundary, area A and horizontal and vertical spans w,h:

    P(F) − w − h ≥ 2C√A.                                      (1)

Indeed let K be its closed convex hull. The spans are unchanged, |K|≥A, and P(K)≤P(F) by the perimeter projection formula (variation of each projection around a closed curve is at least twice its span). For a unit outer normal n, the support function satisfies
h_W(n)≤1−(|n₁|+|n₂|)/2 by W+S⊆B. On ∂K the integrals of |n₁| and |n₂| are 2h and 2w. Thus

    P(K) − w − h ≥ ∫_{∂K} h_W(n) ds ≥ 2√(|W| |K|),

by the classical [planar Wulff inequality](https://doi.org/10.1186/s13660-017-1305-3), equivalently Minkowski's first inequality. This proves (1). The proof exploits the wall savings rather than bounding the central perimeter by that of a circle.

## 2. Two wall-contact observations

Write r(a)=√(πa), p=r(.2), with terminating decimals denoting exact rationals. The [square relative isoperimetric inequality](https://www.numdam.org/item/CRMATH_2021__359_9_1191_0/) gives P≥min(1,r(a),r(1−a)) for area a. Here P denotes relative perimeter unless explicitly applied in the plane. An off-wall face costs at least 2r(a) by planar isoperimetry. A face touching only one wall costs at least √2 r(a) by reflecting in that wall. Touching a wall in this class entails contact along an interval.

**Opposite walls.** A connected face of area a≤.2 touching opposite walls costs at least 1. For instance, if it spans left to right, every vertical slice in the open square meets it. If almost none are full up to null sets, then almost every slice crosses its internal boundary, so the integral of |n₂| over that boundary is at least 1 by slicing. If full slices have positive measure, almost every horizontal slice meets the face too. In each direction the full slices have measure at most a, so both integrals of |nᵢ| are at least 1−a. Their Euclidean norm, at most P, is then ≥√2(1−a)>1.

**Nesting.** Suppose two distinct faces touch the same adjacent pair of walls and no others. In the quadrant based at their common corner, one of the faces H satisfies

    P(H) ≥ r(|H|) + r(|G|),                                   (2)

where G is the other. To see this, choose from each face a simple crosscut joining interior points of its two wall traces, with interior in the open face. Such paths exist by connecting short inward segments using open-set path connectivity and erasing loops. The cuts are disjoint. Their endpoint order by distance from the corner agrees on the two rays: opposite orders would force an intersection by Jordan separation. Call the face with the farther endpoints H. The nearer crosscut lies in the bounded corner region cut off by H's crosscut, so all of G lies there by connectivity. This argument needs no restriction on additional wall intervals.

Extend H by zero to the open quadrant; no perimeter is gained on the far walls since H does not meet them. In the quadrant minus the relative closure of H take the component J containing G. It is bounded by the crosscut argument. In the finite network all its interior boundary arcs border H, since faces other than H are joined across any intervening arc not on H. Filling J therefore gives
P(H)=P(J)+P(H∪J) in the quadrant, counting sets modulo null sets. The quadrant perimeter bound r(area), obtained by two reflections and planar isoperimetry, proves (2).

## 3. An interior face of area at least .1 must have area greater than .184

Assume L≤M<2.503, and suppose F is such an interior face, of area .2−d with 0≤d≤.1. The four other labels and the remaining faces of F's label make five collections of areas .2,.2,.2,.2,d. Because adjacent labels differ, relative perimeters of faces of a label add. The basic estimate is

    2L ≥ 4p + 2r(.2−d) + r(d) =: Q(d).

For .016≤d≤.1, concavity and the endpoints give

    Q(d) > 4.852,      Q(d) + (√2−1)r(d) > 5.006.             (3)

The first bound leaves less than .154 beyond the basic estimates, so every face in those five collections has perimeter ≤p+.154<1. In particular none touches opposite sides.

For a collection of area a∈{.2,d}, let b be its largest face area. If b≤a/2 then ∑r(area)≥√2 r(a) by √x≥x/√(a/2) for x≤a/2. If b>a/2 but that largest face touches at most one wall, the collection costs at least √2 r(b)+r(a−b)≥√2 r(a), by concavity on [a/2,a]. Either case adds at least (√2−1)r(d), impossible by (3).

The five largest faces must therefore each touch an adjacent pair of walls. Two have the same pair. By (2), the outer face adds at least r(d/2) beyond the basic estimates, since the inner largest face has area greater than d/2. This too contradicts (3). Hence d<.016.

## 4. Repair that keeps F off the walls

Keep F and a largest face for each other label as five cores. Write eᵢ for the satellite area (area outside its core) of each other label, and e=∑eᵢ. We claim e<.035. In fact 2r(.2−d)+r(d)≥2p by concavity on [0,.016], so the other four labels together have less than 5.006−6p excess over 4p. A largest face of area ≤.1 would already cost excess (√2−1)p for its collection, too much. Thus eᵢ<.1, and each excess is at least

    j(eᵢ)=r(.2−eᵢ)+r(eᵢ)−p.

This function is increasing and concave on [0,.1] with j(0)=0. If e≥.035, reduce entries to total .035 and apply concavity to obtain total excess ≥j(.035)>5.006−6p, impossible.

Group all satellites by edge adjacency, regardless of label. Assign each group to a non-F core with which it shares greatest positive interface length, if any. Otherwise it borders only F among the cores and we assign it to F. A bordering core always exists by connectivity of the face adjacency graph. Each non-F core touches a wall: an off-wall one costs at least 2r(.165), whereas its entire label costs at most p+5.006−6p. A group touching a wall must border some non-F core. Indeed follow the boundary circle from one of its intervals until leaving the group; successive intervals meet at a tip where the two adjacent faces share an edge. One must eventually leave the group, and the new face must be a core meeting the wall. Thus the repaired central chamber stays off the walls.

The repaired chambers are connected via shared edges. Delete vanished interfaces and suppress bends, retaining the permitted network type. Denote its length by L', and central area by A. Each area is between .165 and .251, A≥.2−d, and the total of deficits below .2 among the four exterior chambers is at most e. We have the savings bound

    L ≥ L' + S(d),     S(d)=r(d)/4.                            (4)

Indeed no satellite of F's label shares any edge with F itself or with another satellite of that label. Its interfaces with other satellites all vanish. Of all interfaces from each group to non-F cores, at least a quarter vanish, hence at least a quarter of the total perimeter of satellites of F's label is saved. This gives (4) by square isoperimetry. Two useful consequences for 0≤d≤.016 are

    2r(A) + 2S(d) ≥ 2p,          2C√A + S(d) ≥ 2C√.2,          (5)

both following by concavity in d after substituting A=.2−d, and checking the endpoints.

## 5. Only a four-spoke wheel survives the repair

Let q=r(.165). Every repaired chamber costs ≥q. Two off-wall chambers would imply 2L'≥7q>5.006. Hence the central chamber is the only one. The interface graph has a cycle because this chamber is off the walls.

In fact the interface is connected. For each graph component considered alone, let fᵢ be the number of faces it cuts out in the square. Then ∑(fᵢ−1)=4 by planar Euler after adding the square boundary: a component with b wall tips and cycle rank g contributes g+max(b−1,0). Each of its faces is a union of repaired chambers up to boundaries, so both it and its complement have area at least .165. Here each component cuts the square: an acyclic one has at least two wall tips and a cyclic one encloses a face. Thus each face costs ≥q, and one face of a cyclic component costs ≥2q since it is off the walls. With at least two components we would again have 2L'≥7q.

The connected graph has cycle rank one: its bounded complementary faces in the plane are exactly its off-wall faces in the square. Therefore it has four wall tips, and the four exterior chambers each have one wall interval. If two or more intervals contain no corner, reflection and (4)–(5) imply 2L≥2p+(2+2√2)q>5.006. If exactly one has no corner, another has two corners, so its internal boundary connects opposite sides and costs at least 1. This gives 2L≥2p+1+(2+√2)q>5.006. Thus each wall interval contains one corner and there is one tip per side.

At k vertices of the simple cycle surrounding the central chamber, trees branch out to the wall. Each has at least one tip, so k≤4; k≥1 by connectivity. A single attachment is impossible: the initial outgoing stem then has the same exterior face on both sides, seen by following around the outside of the cycle. For k=2 or 3 we use the [four-piece corner cap inequality](../four-equal-areas-minimum-perimeter-1453/connected.md), whose constant 2√(tK)=C since 4tK=1−√3+π/3. In particular any four-tip tree with one corner per interval costs at least

    √2 + C(√a₁ + √a₂),

where the two opposite terminal corner areas Bᵢ permit any .11≤aᵢ≤min(.25,Bᵢ,1−Bᵢ).

* If k=2, merge the center across its longer cycle arc with the adjoining chamber, saving at least r(A). The two cycle arcs face distinct neighbors: the two branches extend to the wall and separate their intervening sectors. Removing one arc leaves a four-tip tree, with each chamber and complement of area at least .165. Hence L≥√2+2C√.165+r(.184)>2.503.
* If k=3, the three branches have respectively two, one and one tips. Let T be the terminal corner cut off by the two-tip branch; let D be the chamber between the two single branches; and let c be the length of the cycle arc bordering D. T has no central edge and shares no edge with D: its only internal boundaries are the two terminal arms. These descriptions follow by following the four wall intervals in cyclic order; the single branches are unbranched paths, and the double branch has one fork. Therefore
  L'≥P(T)+P(D)+P(center)−c.
  The first two perimeters sum to at least p+q: the combined area deficit is ≤.035, and concavity of r makes concentrating the deficit on one chamber worst. Merge the center into D, deleting the arc of length c. This leaves a four-tip tree with terminal corners T and the enlarged D. The latter has area at least .165+.184 and complement at least 3·.165. Thus
  L'≥c+√2+C(√.165+1/2).
  Adding and using (4)–(5) gives
  2L≥3p+q+√2+C(√.165+1/2)>5.006.
* If k=4, the four branches are disjoint simple paths from the cycle to the four distinct walls. Their total length is at least 2−w−h for the central spans w,h. With (1), (4) and (5) this gives
  L≥2+2C√A+S(d)≥M.

This proves the finite-network theorem.

## 6. Remaining scope

If all labels in a strict finite counterexample are connected, the theorem rules out any off-wall chamber. Thus the graph is a forest. Three or more trees would give 2L≥7p by the same component count. Two trees give face counts (3,3) or (2,4). A three-face tree separates groups of sizes (1,1,3) or (1,2,2), hence costs at least (2p+1)/2 by relative isoperimetry. For (2,4) the two-face cut costs at least p. The four-face tree costs at least (3+√2)p/2: if some interval contains no corner, reflect its face in that wall; otherwise each interval contains one corner and the double-area face costs at least √2 p by two reflections in its adjacent sides. Both totals exceed M. Thus only a single five-tip tree remains in the connected-label case.

Finally the [exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md) works with five positive targets. A strict measurable improvement would give a finite one by approximation in measure and relative perimeter, so the finite restrictions on counterexamples stated at the outset suffice for an infimum reduction. They do not decide the unrestricted five-piece minimum.
