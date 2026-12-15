# Six actual common-minimum selectors on a bare connected eight-path

Let an original planar set S of n=25 or 26 distinct sites have greatest and second-greatest distances D>1 and one. A distance is rare if it occurs on at most n original unordered pairs. Suppose the original diameter graph consists of a single bare eight-vertex path P₀,…,P₇ apart from isolates. Suppose every internal pivot has an actual diameter-isolate unit from its two diameter neighbors, and at least one's actual selecting displacement equals the original minimum m.

**Theorem.** The original set has two different rare distances. Arbitrary original unit pairs of diameter-isolates (cuts) are allowed. This is the bare six-selector case only, not a conclusion for a tree with omitted leaves, a smaller number of actual selectors, or general retained order eight.

## 1. Unit marks and the two original rosters

Suppose a failure. By [3218][3218] the original palette has twelve distances, each selecting displacement equals m and has the same mate span, and at least one original pin (diameter-isolate with no unit partner) is present. The public [3217][3217] local band extends that transfer to m>1/10 for the actual selected eight-path. The geometric part of [3103, §1][3103] gives m<2/13 and D<1.143.

All six actual retained full turns equal θ by common mate span. As in [3222, §2][3222], the rotation by 2θ maps P_j to P_(j+2). The two rows have negative relative phase: the positive choice would put the original disjoint diameter segments P₀P₁ and P₂P₃ in sectors [0,θ] and [2θ,3θ], disjoint apart from the origin, which neither segment contains. This contradicts proper crossing of disjoint diameters. The same-row mate chords P₀P₂ and P₁P₃ have equal span and equal central step 2θ, so the row radii agree. Thus with a suitable origin and orientation,

    P_j = (−1)^j R exp(ijθ),     D=2R cos(θ/2).

In particular the five literal three-step switches all have the same length 2R cos(3θ/2), and the two same-row closing legs (wraps P₀P₆ and P₁P₇) both have length 2R sin(3θ).

If there is no cut, let i be the number of original pins, e the active unit count and J the number of originally twice-supported isolates. By the original [2946, §1][2946] count, μ(1)=e+(n−8−i)+J and J≤6+2=8. Since μ(1)≥n+1 and i≥1, e≥2. The [2265, §§1–2][2265] geometry makes the switches and two wraps precisely the available unit slots of this original bare path. Thus either all five switches are unit or both wraps are unit. If both happen then the even rotating-row algebra of [2265, §3][2265] makes the active set a regular 9-gon with one missing vertex, excluded with arbitrary isolates by [2224][2224].

If there is an original cut, the same original unit ledger gives g+i+k≤j_E≤6, where g≥1 counts cut components, k counts unused active and cut-arm slots, and j_E counts double-support isolates not incident to a cut. Since i≥1, we have k≤4. There is one ordinary jump and it is occupied. The original [1960, §2][1960] active slots are then exactly the five literal switches, and their unused count k_A is ≤k. At least one switch is marked, so all five are unit. The wrap marks cannot occur in this occupied jump; even without that restriction, equality of both wrap lengths to unit along with unit switches would give the excluded regular 9-gon.

The two remaining rosters are therefore K=1, all switches unit and both wraps strictly below unit (this allows cuts), and K=2, both wraps unit and no switch unit (this requires no cut). In K=2, e=2 in the original no-cut identity, so i=1 and J=8. Both ordinary junctions are then actual original sites. Their support pairs {P₀,P₇} and {P₆,P₁} are the ordinary gaps in the active cyclic order (not the wraps); see [2265, §§1–2][2265] or [3222, §1][3222]. In K=1 no ordinary junction needs to be an actual site for the proof below.

## 2. Exact scalar chart

The total of the six positive full turns is less than π due to the original ordinary wrap, hence θ<π/6. Adjacent Ptolemy pairs from [3103, §1][3103] give θ≥ρ=√(1−1/D). The actual q=m selector satisfies σ=D−1>√3m/2>√3/20, so ρ>.28. This follows by comparing √3/20 with 49/576, since 1−1/(1+49/576)=.28². Therefore x=cos(θ/2) lies strictly between .965 and .991. For the lower endpoint, cos(π/12)>1−(11/42)²/2>.965. For the upper endpoint, cos(.14)≤1−.14²/2+.14⁴/24<.991.

Put s=√(1−x²), c=2x²−1, w=2xs, c₃=x(4x²−3), g₃=(4c²−1)w. These are sin(θ/2), cos θ, sin θ, cos(3θ/2) and sin(3θ), respectively. In K=1 set R=1/(2c₃), and in K=2 set R=1/(2g₃). These follow from the corresponding original unit marks. The actual selected mate span is 2R sin θ. The near unit-circle intersection formula gives all six actual selectors as

    Y_j=(−1)^j X exp(ijθ),    X=√(1−R²w²)−Rc,    m=R−X,    1≤j≤6.

The far intersection is farther than unit from the original pivot by [2265, §2][2265], so it cannot be the actual isolate. No positivity test on the scalar X is required for the near formula.

The exact [checker](verify.py) encloses these coordinates over a closed dyadic cover of x, using the grid 2^−44 and outward-rounded products, quotients and square roots. Both children contain their split point. A nonpositive interval denominator is not used to certify a rejection. The true ordinary support pairs are distinct original nondiameters and have chord at most one, so both abstract unit-circle intersections exist at an actual input. In K=1 the checker computes them but **does not** use either as a measured point. In K=2 it measures one sign at each of the two actual ordinary sites and tests all four combinations. The fourteen always measured sites are the eight original active points and six actual selectors.

One rejection in K=1 uses an explicitly ordered list of eleven measured squared-distance intervals. In the checker indices 0,…,7 denote the P sites and 8,…,13 denote Y₁,…,Y₆. Its last interval is the genuine wrap P₀P₆, whose physical length is strictly below one. If all successive intervals are strictly separated in the displayed order, these are eleven distinct positive original lengths below unit. The realized original lengths 1 and D then make at least thirteen, even without measuring an abstract ordinary point. This avoids asserting any interval separation of the wrap from unit near the excluded regular endpoint. The other rejection tests use the actual minimum and nondiameter unit ceiling, or find at least thirteen pairwise disjoint measured squared-distance intervals by increasing right endpoint. Every real input preserved by the stated roster lies in the initial interval and keeps its genuine board until an exclusion.

Both finite trees close without an open leaf. K=1 visits 49 intervals to depth 8, and K=2 visits 45 to depth 7. Reproduce the reported streams with

```sh
{ python3 -IB verify.py 1; python3 -IB verify.py 2; } | cmp - replay.txt
```

The earlier high-band cover is a public antecedent, not rerun by this scalar verifier. Exact public inputs are listed in [antecedents.tsv](antecedents.tsv).

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3222]: https://github.com/blakestone-x/math/blob/3dbdbbaa704314958735c8ad4082d48f8119034d/Erdos-132-convex-lattice/connected-eight-two-bare-rosters-3222/theorem.md
