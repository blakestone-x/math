# Four prescribed areas in the square: a two-parameter exact minimum

Let the four areas in the open unit square Q be a,b,c,c with

    a ≤ b ≤ 1/4,       a+b ≥ 23/50,       c=(1−a−b)/2.

Each region may be disconnected. For measurable partitions E with these areas, the exact minimum internal length L(E)=½∑ᵢP(Eᵢ;Q) is

    L₀ = √2 + C(√a+√b),         C = √(1+π/3−√3).

The minimum sum of planar perimeters is 4+2L₀. For example the areas 21%, 25%, 27%, 27% lie in this window. The two smaller chambers can be placed at opposite corners with different radii of curvature. The assertion is about the minimum value; it does not classify minimizers outside the window or claim the window is maximal.

The proof uses the [equal-area square argument](../four-equal-areas-minimum-perimeter-1453/theorem.md) for its calibration, elementary network topology, the sharp square isoperimetric profile and the polyhedral approximation step. A weighted perimeter saving for disconnected chambers will allow the prescribed areas to vary. All terminating decimals used as inequality cutoffs are rational numbers.

## 1. Construction

Put θ=π/12 and t=sin θ. For m=a,b, use the [corner construction](../four-equal-areas-minimum-perimeter-1453/candidate.md) scaled about its own corner by 2√m. Place these two constructions at opposite corners. Thus the arc radius and local junction coordinates are

    Rₘ=2√m/C,      (Hₘ,Hₘ)=(tRₘ,tRₘ).

Each corner area is m by scaling. The scale factors are at most one, so the arcs remain within their respective open half-squares on opposite sides of the transverse diagonal, and the two junctions can be joined by the straight segment on the common corner diagonal. The arcs meet this diagonal only at their respective junctions. Reflection in the common diagonal exchanges the two remaining chambers, giving area c each. Each terminal chamber contributes two arms of length Rₘθ each; the connector has length √2(1−Hₐ−Hᵦ). Since 2θ−√2 t=C²/2, the resulting length is L₀.

## 2. Satellite budget and weighted repair

Work first with the [finite trivalent networks](../four-equal-areas-minimum-perimeter-1453/connected.md) of the equal-area proof, allowing any finite number of faces per label. It suffices to consider L≤L₀≤√2+C<1.976. Write mᵢ for each prescribed mass, so 0.21≤mᵢ≤0.27. The relative perimeter of any face of area v is at least √(πv), since v≤0.27<1/π. Summing over faces, the excess satisfies

    ∑_{faces}√v − ∑ᵢ√mᵢ < 0.235.

Indeed the first sum is at most 2L/√π<2.23, while the second exceeds 1.995 by the chord bound for the square root on [0.21,0.27] and the mean mass 1/4.

For each label keep a largest face, the core, of area rᵢ. Let δᵢ=mᵢ−rᵢ be the area in its other faces, called satellites, and δ=∑δᵢ. A label with mass m and satellite fraction y contributes at least 2(√2−1)y√m to the excess. For 0≤y≤1/2, combine all its satellites for a lower bound √m(√(1−y)+√y−1), then use concavity between 0 and 1/2. For y≥1/2 use √v≥v/√(m(1−y)) on every face, and (1−y)^(−1/2)−1≥2(√2−1)y by convexity and the secant from 0 to 1/2. Thus

    δ < 0.235√0.27 / (2(√2−1)) < 0.15.

Apply the [core repair](../four-equal-areas-minimum-perimeter-1453/disconnected.md): group all satellites by edge adjacency and give each whole group the label of a core with which it shares greatest boundary length. The result has four connected chambers and remains a finite network of the allowed kind after suppressing bends. Let L' be its length. The repair deletes all interfaces between satellites and at least one quarter of the satellite-to-core interfaces. This saves at least one quarter of the sum of the relative perimeters of all individual satellite faces, since the former interfaces are charged twice in that sum, and the latter once. Consequently

    L ≥ L' + ∑ᵢ Sᵢ,         Sᵢ = (√π/4)(mᵢ−rᵢ)/√rᵢ,

since each satellite of label i has area at most rᵢ. If there are no satellites this is the identity repair.

In particular, whenever a lower bound on L' contains a term w√(πrᵢ) with w≥1/2, we may pay for its lost area by using Sᵢ once:

    w√(πrᵢ) + Sᵢ = √π[(w−1/4)√rᵢ + mᵢ/(4√rᵢ)]
                  ≥ √(πmᵢ) √(w−1/4).                             (1)

Each repaired chamber i has area at least rᵢ and at most 0.27+δ<1/2. Its relative perimeter is therefore at least √(πrᵢ). Any group of two chambers and its complement have areas at least a+b−δ>0.31; their separating relative perimeter is at least min(1,√(0.31π))>0.98.

## 3. Excluding the other repaired topologies

Write M=∑ᵢ√mᵢ>1.995 and α=√(1/√2−1/4).

**Off the walls.** If one chamber misses the walls entirely, its relative perimeter is at least 2√(πrᵢ) by planar isoperimetry. Using (1) with w=1 for it and w=1/2 for the rest gives

    L ≥ √π [ M/2 + (√(3/4)−1/2)√0.21 ] > 1.976.

Thus the interface forest and tree counts of the connected proof apply: a cycle would enclose an off-wall chamber; a tree with k wall tips alone partitions the square into k faces, each a union of repaired chambers up to boundaries, and the numbers k−1 sum to three.

**Several trees.** A two-tip tree is a simple cut. If it splits the chambers two against two it costs at least 0.98. If it isolates chamber i it costs at least √(πrᵢ), hence at least √(3πmᵢ/4) after applying (1). The same singleton cannot be charged to a second tree: near an interior point of an edge of the isolating cut, chamber i and another chamber meet. These two chambers must belong to the same face of every other tree considered alone, since that edge misses all other trees and the repaired chambers are connected. In particular i cannot be a singleton face of any other tree.

With three trees they are all two-tip trees. The preceding estimates give L≥3 min(0.98,√(3π·0.21/4))>1.976. With two trees, the other tree besides the simple cut has three tips. Its three faces comprise two singleton chambers and a double group. Half the sum of their relative perimeters bounds the tree length below. The singleton terms thus use w=1/2 in (1) and do not reuse the simple cut's savings. Altogether

    L ≥ min(0.98,√(3π·0.21/4)) + √(π·0.21) + 0.49 > 1.976.

**One tree.** This leaves four wall tips, two trivalent vertices, and one wall interval per chamber. A cornerless interval implies relative perimeter at least √(2πrᵢ) by reflection in the wall. With two or more such intervals apply (1) with w=1/√2 on two of them, and w=1/2 otherwise. Then

    L ≥ √π [ M/2 + 2(α−1/2)√0.21 ] > 1.976.

With just one cornerless interval there must also be a two-corner chamber. Its internal path runs between opposite walls and costs at least one. After (1), assign the highest coefficient α to the smallest mass and zero to a largest mass for the weakest bound:

    L ≥ 1/2 + √π [ α√a + (√b+√c)/2 ] > L₀.                       (2)

Indeed after subtracting L₀ the right-hand expression is a constant plus positive multiples of √a, √b and √c. It is concave on the allowed triangle since c is affine in a,b. At (a,b)=(0.21,0.25),(0.23,0.23),(0.25,0.25) the gaps all exceed 0.0006, so (2) follows throughout by concavity.

## 4. Opposite terminal corners

The repaired tree now has one corner per chamber. The terminal chambers, whose two arms meet at one junction, occupy opposite corners. For such a chamber of label i write B for its two arms' combined length, (x,y) for its junction in local corner coordinates and s=(x+y)/2. We claim

    B−√2 s + Sᵢ ≥ C√mᵢ.                                         (3)

For s≥t use the [unit-field calculation](../four-equal-areas-minimum-perimeter-1453/connected.md) with λ=t/s. That part of the proof uses only that the actual terminal area is at least rᵢ, with no small-s isoperimetry or upper bound on rᵢ: it gives

    B−√2 s ≥ Ks + t rᵢ/s ≥ C√rᵢ,     K=θ/t−1/√2.

But Sᵢ≥(√π/2)(√mᵢ−√rᵢ) and √π/2>C, proving (3). For s<t the terminal relative perimeter is B≥√(πrᵢ). Apply (1) with w=1. Then

    B−√2 s + Sᵢ ≥ √(3πmᵢ/4)−√2 t > C√mᵢ,

since mᵢ≥0.21. This proves (3) in both cases.

Adding (3) at both ends and projecting the connector on the common diagonal gives L≥√2+C(√mᵢ+√mⱼ)≥L₀ for the terminal labels i,j. The two paid savings are distinct.

Finally the [exact-volume density argument](../four-equal-areas-minimum-perimeter-1453/density.md) applies with each target 1/4 replaced by its prescribed mᵢ. The approximation, vanishing transfers at distinct donor density points, local resolution of contacts and signed corrections on a spanning tree require only fixed positive target areas summing to one. Thus the bound passes to arbitrary finite-perimeter partitions; infinite perimeter is immediate. This proves the asserted minimum.

Run `python3 check.py` and compare `replay.txt` for rational certificates of the numerical guards. No optimization or discretization is used to establish the theorem.
