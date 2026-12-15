# Four actual common-minimum selectors on an equal-turn bare eight-path

Let a planar set of n=25 or 26 distinct original sites have greatest and second-greatest distinct distances D>1 and one. A distance is rare if it occurs on at most n original unordered pairs. Suppose the diameter graph is a single bare eight-vertex path P₀,…,P₇ apart from isolates. Four internal pivots are actually selected, meaning an original diameter-isolate is at unit distance from both diameter mates of each such pivot. Suppose at least one actual selecting displacement equals the original minimum m, and all six actual full turns of the bare path are equal, including the turns at both unselected pivots.

**Theorem.** The original set has two distinct rare distances. Original cuts (unit pairs of diameter-isolates) are allowed. This does not cover unequal unselected turns, omitted original leaves, or the full four-selector or retained-eight cases.

## 1. The actual unit roster and common angle

Suppose a failure. By [3218][3218], the original palette has twelve distances, every actual selecting displacement equals m, and there is at least one original pin, meaning a diameter-isolate without any original unit partner. The local chart of [3217][3217] and the original scale transfer in 3218 give m>1/10. The geometric part of [3103, §1][3103] yields D<1.143 and m<2/13.

Let θ be the common full turn. The equal-turn geometry of [3232, §§1–2][3232] applies to the bare original P8 independently of how many original selecting sites are present. The alternating diameter directions turn through θ at each pivot. The step-two rotation gives equal row radii and opposite phase, so that in a suitable frame

    P_j=(−1)^j R exp(ijθ),    D=2R cos(θ/2).

The original active candidate marks of [2265, §§1–2][2265] are five literal switches of length 2R cos(3θ/2) and both same-row wraps of length 2R sin3θ.

With no original cut, [2946, §1][2946] gives μ(1)=e+(n−8−i)+J, where e counts the actual active marks, i≥1 counts pins, and J≤4+2=6 counts double-supported isolates. Thus e≥3+i≥4, which cannot consist only of wrap marks. If a cut exists, the original ledger instead gives g+i+k≤j_E≤4, with g≥1 and k the missing active and cut-arm mark count. Hence k≤2. The sole ordinary gap is occupied, and [1960, §2][1960] gives e=5−k_A≥3, where k_A≤k and the active slots are the five literal switches. In either case at least one literal switch is actually marked; equal lengths make all five unit.

Both nondiameter wraps are equal. If they were unit, the rotating-row algebra of [2265, §3][2265] would give a regular 9-gon with one missing vertex as the active set, excluded with arbitrary original isolates by [2224][2224]. Thus each wrap is strictly below unit. Since the wrap/switch ratio is 2sin(3θ/2), and θ<π/6 by the original wrap and full turn sum, we have θ<π/9. The saturated switch equation gives R=1/[2cos(3θ/2)].

## 2. Exact intervals on measured original distance types

Set x=cos(θ/2), s=√(1−x²), c=2x²−1 and w=2xs, so 2R x=D and

    R=1/[2x(4x²−3)],    X=√(1−R²w²)−Rc,    m=R−X.

For each actual selected pivot j its original selector is Y_j=(−1)^j X exp(ijθ) by the near unit-circle intersection. No formula for an unselected site is asserted to give an actual site. As in [3232, §2][3232], the original Ptolemy pair inequality gives θ≥ρ>.28 with ρ²=1−1/D, using m>.1 and the actual selector relation. Together with θ<π/6 this puts x in (.965,.991) by the same strict cosine comparisons.

For each of the fifteen masks of four selected indices among 1,…,6, the measured points are the eight original actives and its four actual selectors. No ordinary junction is measured or needed. In these coordinates, a pair whose endpoint types have radii r₁,r₂∈{R,X} and whose index gap is d has squared distance

    r₁²+r₂²−2r₁r₂(−1)^d cos(dθ).

The [checker](verify.py) therefore groups its measured intervals by the ordered endpoint types and unsigned index gap. Each entry of an actual group encloses one common true squared length, so taking their interval intersection is sound. An empty group intersection excludes the board; there is no inference that two different types must give different true lengths. There is also no use of an unselected Y label in a measured group.

For the true active-active type A_d with gap d, the distance is 2R sin(dθ/2) when d is even and 2R cos(dθ/2) when d is odd (the cosine is positive at d≤7 since θ<π/9). In particular,

    A₂<A₇,     A₄<A₅,     A₆<A₃,

because in each pair the sine argument plus the cosine argument is 9θ/2<π/2. These strict comparisons hold on every physical parameter, even for a box that extends beyond θ=π/9. All six type labels are realized by original active pairs irrespective of the selector mask.

## 3. Strict rank graph and exact replay

The verifier forms a strict-order graph on the actual type groups. It adds all arrows for strict outward interval separation and the three proved active arrows. A directed cycle is impossible for actual distances; a chain with at least thirteen vertices gives at least thirteen strictly increasing original realized lengths, also impossible in a failure. The depth-first traversal tracks its current path to detect cycles and stores sub-threshold completed scores. On an acyclic graph each stored score is the length of the longest starting chain; a score at least thirteen can return immediately. Thus any reported rejection by the graph certifies either a cycle or a chain of the required length. The script also uses the independent interval test for thirteen disjoint measured groups and actual pair tests for the minimum and nondiameter unit ceiling.

All boxes use outward arithmetic on grid 2^−44; the initial interval encloses the physical x and both children at a split include their common endpoint. A nonpositive enclosing denominator leaves the board for refinement, not rejection. Any pruning is based on a necessary property of an actual selected mask and its original distances.

All fifteen selected masks close in 57 intervals at maximum depth 8. The rejection diagnostics are [0,165,50] (geometry, interval rank count, strict rank graph). Run `python3 -IB verify.py | cmp - replay.txt` for the exact final stream. Public proofs are listed at immutable commits in [antecedents.tsv](antecedents.tsv); the larger antecedent charts are not rerun here.

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3232]: https://github.com/blakestone-x/math/blob/57fda3d3b30a917cc941e69a8c4bef0d6fb1cd3e/Erdos-132-convex-lattice/connected-eight-bare-six-selectors-3232/theorem.md
