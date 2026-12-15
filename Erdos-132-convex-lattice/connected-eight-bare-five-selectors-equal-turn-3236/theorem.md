# Five actual selectors and six equal turns on a bare eight-path

Let an original planar set of n=25 or 26 distinct sites have two greatest distinct realized distances D>1 and one. Call a distance rare when it occurs on at most n original unordered pairs. Suppose the original diameter graph is a single bare path P₀,…,P₇ apart from its isolates. Exactly five internal pivots are actually selected: an actual selector is an original diameter-isolate unit from the two diameter mates of its pivot. Assume at least one of the five actual selector displacements equals the original minimum m and **all six actual full path turns are equal**, including the turn at the unselected pivot.

**Theorem.** The original set has two different rare distances. Cuts (unit pairs of original diameter-isolates) are allowed. This does not treat an unequal turn at the unselected pivot, any omitted original leaves, or the entire retained eight-path case.

## 1. The original unit roster

Suppose a failure. The public [3218][3218] transfer gives exactly twelve original distances, all five actual displacements equal to m, and i≥1 original pins (diameter-isolates with no unit partner). The local [3217][3217] scale band implies m>1/10. The physical geometric estimates of [3103, §1][3103] give D<1.143 and m<2/13. No actual sixth selector is asserted.

With all six full turns equal θ, the rotation geometry of [3232, §§1–2][3232] applies to the original bare active P8, regardless of the number of actual selected sites. The alternating oriented diameters advance by θ; the two rows have opposite phase and equal radius R by the actual overlapping two-step rotation. Thus

    P_j=(−1)^j R exp(ijθ),       D=2R cos(θ/2).

The active unit candidate slots of [2265, §§1–2][2265] are the five literal three-step switches of common length 2R cos(3θ/2) and the two ordinary same-row wraps of common length 2R sin(3θ). In particular a genuine marked switch forces all five switches unit.

If there is no cut, the original [2946, §1][2946] unit formula μ(1)=e+(n−8−i)+J gives e+J≥9+i, where J≤5+2=7 is the actual double-support count. Therefore e≥2+i≥3, so at least one actual switch is marked. With a cut, the original ledger gives g+i+k≤j_E≤5, where g≥1 and k is the missing-mark count. The single ordinary jump is occupied, so the [1960, §2][1960] active count is e=5−k_A with k_A≤k. Thus e≥g+i≥2, and the active marks here are all switches. Either way all five switches are unit. The two wrap lengths are nondiameter and equal. If they were unit, then the even rotating-row algebra of [2265, §3][2265] would give the original active set as a regular 9-gon minus one site, excluded with arbitrary original isolates by [2224][2224]. Hence both original wraps are strictly below one.

## 2. Exact scalar chart and actual pair list for each missing selector

Set x=cos(θ/2), s=√(1−x²), c=2x²−1 and w=2xs. As in [3232, §2][3232], the genuine adjacent-turn inequality and bounds on m give θ≥√(1−1/D)>.28, and the six full equal turns have total less than π, so θ<π/6. This gives .965<x<.991 by the same elementary cosine bounds. The original switch-unit equation gives

    R=1/[2x(4x²−3)],    X=√(1−R²w²)−Rc,    m=R−X.

For any one of the five actual selected positions j its original site is Y_j=(−1)^j X exp(ijθ) by the near unit-circle intersection. The possible formula at the other index is not used as an actual site. The checker measures eight original active points and only the five actual Y sites for each mask.

For the early rank guard, the squared distance of a pair depends only on its endpoint types (P or Y) and absolute index difference d: if the two endpoint radii in these coordinates are α,β, it is α²+β²−2αβ(−1)^d cos(dθ). For each absent selector the checker independently chooses actual representatives after deleting that index. Its eleven ordered-pair candidates are as follows, with the absent selector index written first:

```
1 P2Y2 Y2Y4 P0Y2 P0P2 Y2Y6 P0Y4 P0P4 Y2Y5 Y2Y3 P0Y6 P0P6
2 P1Y1 Y1Y3 P1Y3 P0P2 Y1Y5 P0Y4 P0P4 Y1Y4 Y3Y4 P0Y6 P0P6
3 P1Y1 Y2Y4 P0Y2 P0P2 Y1Y5 P0Y4 P0P4 Y1Y4 Y1Y2 P0Y6 P0P6
4 P1Y1 Y1Y3 P0Y2 P0P2 Y1Y5 P1Y5 P0P4 Y2Y5 Y1Y2 P0Y6 P0P6
5 P1Y1 Y1Y3 P0Y2 P0P2 Y2Y6 P0Y4 P0P4 Y1Y4 Y1Y2 P0Y6 P0P6
6 P1Y1 Y1Y3 P0Y2 P0P2 Y1Y5 P0Y4 P0P4 Y1Y4 Y1Y2 P7Y1 P0P6
```

No row uses its absent Y label. The last pair P₀P₆ is the actual strict subunit wrap already established above. If the eleven squared-distance intervals in a row are strictly separated in that order, they give eleven distinct positive original lengths below one. The original unit and diameter add two more ranks, contradicting the exact twelve. In particular this near-regular test does not require a numerical separation of the last wrap interval from unit at the excluded equality endpoint.

The other tests reject only incompatible measured pair distances (the actual minimum, diameter, and unit ceiling for nondiameters) or at least thirteen pairwise disjoint measured squared-distance intervals. The cover uses outward interval arithmetic on grid 2^−44; nonpositive enclosing denominators leave the board for more subdivision instead of proving rejection, and both closed children contain the split point. Every actual shape keeps its correct missing mask and represented pairs on the entire path of enclosing boxes.

All six masks close in 55 intervals, at maximum depth 8, with rejection diagnostics [20,18,74] for the ordered low-rank test, geometry and disjoint-rank count respectively. Run `python3 -IB verify.py | cmp - replay.txt` to reproduce. The proof uses the earlier public high-band transfer and does not rerun those native charts. Immutable input text hashes are in [antecedents.tsv](antecedents.tsv).

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3232]: https://github.com/blakestone-x/math/blob/57fda3d3b30a917cc941e69a8c4bef0d6fb1cd3e/Erdos-132-convex-lattice/connected-eight-bare-six-selectors-3232/theorem.md
