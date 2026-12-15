# Six actual common-minimum selectors with original omitted leaves

Let an original planar set of n=25 or 26 distinct sites have largest and second-largest distinct distances D>1 and one. A realized distance is rare if it occurs on at most n original unordered pairs. Suppose the diameter graph consists of one original tree apart from isolates, and its extreme-mate retained path has eight sites P₀,…,P₇. Retention suppresses only original true leaves strictly intermediate in their fan. Suppose at least one original true leaf is so omitted. Every internal retained pivot has an actual diameter-isolate unit from its two extreme original mates; at least one such selector's displacement from its pivot equals the original minimum m.

**Theorem.** The original set has two different rare distances. There is no restriction on the number of original omitted leaves or on actual unit pairs of isolates. Together with the bare-path result [3232][3232], this excludes every original connected retained-eight failure with six actual selectors in the common-minimum branch. It does not decide the cases with fewer actual selectors or unrestricted retained order eight.

## 1. Retained geometry and the strict scale cutoff

Suppose a failure. By [3218][3218] every actual selected displacement equals m, all their spans agree, the original palette has twelve distances, and at least one pin is present. A pin is a diameter-isolate without an original unit partner anywhere. By the local [3217][3217] chart with the exact scale transfer in 3218, m>1/10. The geometric part of [3103, §1][3103] gives D<1.143 and m<2/13.

All six true full retained turns are the same θ by the common mate span. The equal-turn rotation algebra of [3232, §1][3232] applies to the eight actual retained outer vertices: their true extreme edge directions are the ones used in that algebra, even if an intermediate edge has been omitted in the description. After choosing a phase and orientation,

    P_j=(−1)^j R exp(ijθ),    D=2R cos(θ/2).

By the near intersection formula the six actual selectors are

    Y_j=(−1)^j X exp(ijθ),    X=√(1−R²sin²θ)−R cosθ,    m=R−X.

The ordinary exchanged wrap is disjoint from these full original turns and contributes at least 2ψ, where ψ=acos(1/D). With ρ²=1−1/D, we have 2ψ≥2√2ρ and ρ>.28 because D−1>√3m/2>√3/20. Consequently 6θ+2ψ≤π implies θ<.392. The genuine selected span ℓ=2D sin(θ/2) is strictly below 1.143·.392<.45. If c₀=√(1−ℓ²/4), then c₀>.974. The near intersection identity D²=1+m²+2mc₀ implies D−1≥mc₀>.0974.

For a true original switch between adjacent atomic turns α,β the square of its active corner chord is

    F(α,β)²=D²[1−8sin(α/2)sin(β/2)cos((α+β)/2)].

It decreases strictly in each turn on the physical range (0,π/3), as in [2265, §3][2265]. The scale bounds give

    8sin(θ/4)sin(θ/2)cos(3θ/4) < θ²,
    D²−1 > 2·.0974+.0974² > 1.143²·.392² > D²θ².

Thus F(θ/2,θ)>1. All comparisons use original path turns and actual corner chords; none assigns a retained three-step chord to a switch that was changed by an omitted spoke.

## 2. Incidences of original marked switches

In the original lifted diameter word of [1960, §§1–2][1960], the six consecutive runs of single steps at the retained pivots alternate which coordinate advances. A fan stays in one of these runs; the deletion of strictly intermediate true spokes only replaces the consecutive atoms of that run by its full turn. Thus the five original switches compare the last atom of one retained fan with the first atom of the next retained fan. A switch advances each coordinate once across three actual consecutive diameter cells. They form a three-edge path on four original vertices; their corner chord is a nondiameter, since closing the three-edge path with a diameter would form a cycle. Thus the actual corner length is at most one. The ordinary jump has the same extreme diameter edges as the retained word and supplies only the original ordinary wrap slots when unoccupied.

Call a fan affected if it contains an omitted true leaf. Every affected run contains at least two strictly positive atoms summing to θ, and an untouched fan has one atom θ. At least one of the original switches touches an affected fan because there are six consecutive retained fans, including a neighboring fan at either terminal position. Such a corner has length strictly greater than F(θ,θ) and at most one. Thus no untouched-to-untouched original switch is unit.

For a unit-marked switch incident to an affected fan, that fan's end atom entering the switch must exceed θ/2. Otherwise the other atom is at most θ and monotonicity gives length at least F(θ/2,θ)>1. Since the first and last atoms of an affected fan sum to at most θ, each affected fan is incident to at most one actual marked switch.

Let u≥1 count original omitted leaves, f the number of affected fans, and M the number of actual marked switches. Count incidences between these marked switches and affected fans. Every marked switch contributes at least one incidence, and each affected fan contributes at most one. Thus M≤(incidences)≤f≤u. If M=u, equality holds throughout: each affected fan has exactly one original omitted leaf and participates in exactly one marked switch, and each marked switch touches exactly one affected fan. In particular the marked neighbor of each affected fan is untouched. These restrictions are derived by incidence counting; the independent interval cover does not assume them for an unsaturated roster.

## 3. Original cut and no-cut ledgers

If there is an original cut, the sole original ordinary jump is occupied, and the five original switch slots are precisely the available active unit slots by [1960, §2][1960]. Write e for the original active unit count and k_A for unused active slots, so e=5−k_A. The full original [2946, §1][2946] cut ledger, with g≥1 cut components, i≥1 pins, total missing slots k≥k_A, and j_E≤6 actual qualifying double supports, gives g+i+u+k≤j_E≤6. Hence e≥i+u>u, contradicting M≤u. This excludes every cut case with an omitted leaf analytically.

If there is no cut, the original [2946, §1][2946] count gives e+J≥9+u+i, where J counts original double-supported isolates and J≤8. Thus e≥u+i+1. There are at most two ordinary active wrapping marks, and the switch bound gives e≤2+M≤u+2. Because i≥1, we obtain i=1, J=8, e=u+2, equality M=u, and both actual wraps unit. Apply the saturated incidence restrictions of §2.

The same-row active wraps on the retained P8 are P₀P₆ and P₁P₇ (as in [3232, §1][3232]) and both have length 2R sin3θ. Thus R=1/(2sin3θ). Although the no-cut ledger also forces both ordinary junctions actually present, the checker below does not measure either.

## 4. A single parameter and a finite original-fan roster

Use x=cos(θ/2), s=sin(θ/2), c=cosθ, w=sinθ, and g=sin3θ. The physical range lies inside [965/1000,991/1000], by the same half-angle bounds as [3232, §2][3232]: θ≥ρ>.28 from an original adjacent Ptolemy pair with equal full turns, and θ<π/6. Now R=1/(2g) and D=2Rx. At an affected fan, let p be the end atom entering its only marked switch. Its other participant is its actual untouched neighbor, which supplies the full angle θ. Thus F(p,θ)=1, equivalently

    sin(p+θ/2)=a:=s+(D²−1)/(4D²s).

Since 0<p<θ and 3θ/2<π/2, the cosine h=√(1−a²) of p+θ/2 is positive and uniquely determined. In particular

    cos p=h x+a s,      sin p=a x−h s.

The marked switch determines which end atom is p. The previous and next true mate rays at a retained pivot both have the common orientation sign (−1)^j relative to the adjacent alternating diameter directions, so their fan increases in the same positive angle sense. If the marked untouched neighbor is the preceding fan, the hidden leaf is rotated by p from the previous extreme ray, and if the marked untouched neighbor is the following fan, it is rotated by θ−p. Thus the unique original omitted leaf at P_j is

    O_j=P_j+ exp(i p_j)(P_(j−1)−P_j),     p_j∈{p,θ−p}

with the indicated choice. This formula reconstructs an original hidden point; it does not use a replaced active corner or an artificial ordinary support point.

The neutral board records each of the six internal pivots as untouched, affected with a preceding mark, or affected with a following mark. It retains exactly the nonempty affected boards in which every affected pivot points to an in-range untouched neighbor. This enumerates 59 boards and covers every saturation in §2. A board need not in fact be geometrically feasible. The [checker](verify.py) measures eight original retained active points, all hidden true leaves of the board, and the six actual selectors. Each hidden original leaf has exactly one diameter partner, its own pivot. Both the D and unit upper bounds and the minimum lower bound refer to original pairs in this measured subset.

The one-dimensional interval scan uses a dyadic grid of spacing 2^−44, outward rounding, and two closed children at every split. An enclosing denominator that cannot yet be divided safely leaves the board for refinement. A tested board can be rejected by the true scale, by a measured distance incompatible with an original diameter, unit or minimum bound, or by at least thirteen pairwise disjoint measured squared-distance intervals. The rank test uses only original measured pairs and does not include either ordinary junction. All 59 original-fan possibilities close; the scan uses 45 intervals at maximum depth 7. Its board diagnostics are 422 geometry rejections and 129 disjoint-rank rejections, besides whole-box exclusions.

Run `python3 -IB verify.py | cmp - replay.txt`. Exact public pins are in [antecedents.tsv](antecedents.tsv); the scan does not rerun the public high-band chart or the separate bare case.

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3232]: https://github.com/blakestone-x/math/blob/57fda3d3b30a917cc941e69a8c4bef0d6fb1cd3e/Erdos-132-convex-lattice/connected-eight-bare-six-selectors-3232/theorem.md
