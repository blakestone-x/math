# One-pin and two-selector restrictions for connected common-minimum eight-paths

Let S have n=25 or 26 distinct planar sites, with its two greatest distinct distances normalized to D>1 and one. A distance is rare if it occurs on at most n unordered pairs. Suppose the original diameter graph is one tree apart from isolates, and suppressing only true leaves strictly intermediate in original diameter fans retains the extreme-mate path P₀,…,P₇. An actual selector is a diameter-isolate unit from the two original extreme mates of a retained pivot. A pin has neither a diameter nor a unit partner. A cut is an actual unit pair of diameter-isolates. Write m for the minimum, σ=D−1, and b,i,u for the counts of selected pivots, pins, and suppressed original true leaves. Suppose some actual selecting displacement equals m.

**Theorem.** In a failure to realize two rare distances, all selecting displacements equal m and have a common mate span ℓ.

1. If i=1, then ℓ²≥Dσ, with arbitrary actual cuts allowed.
2. If b=2, then there is no cut, i=1, and 0≤u≤1. In particular ℓ²≥Dσ.

This does not decide equality in the first restriction, the remaining uncut two-selector configurations, or all connected retained-eight failures.

## 1. Common data and blocked pivots

By [3218][3218] with its public high-band and [2946][2946] transfers, in this setting every selector has displacement m and the same span ℓ, and a failure requires i≥1 and b≥2. Set w=√(D²−1/4)−√3/2 and c=√(1−ℓ²/4). The near-intersection identity gives σ<m<w<2σ/√3 and D²=1+m²+2mc. The geometric part of [3103, §1][3103] gives D<1.143, m<2/13, and adjacent retained mate spans have product at least Dσ. In particular 2m<D and D+2m<√3.

If UY=m is a mixed minimum and T is any original diameter mate of U, then TY≤1. The angle from UY to UT has cosine at least (D²+m²−1)/(2Dm)=(m+c)/D=√(D²−ℓ²/4)/D, so it is at most half the common selected full turn. A pivot with a mixed minimum therefore has mate span at most ℓ. At equality the ray to Y is the unique bisector and both extreme mates are unit from Y, making this an actual selection. In particular an unselected pivot of span at least ℓ is blocked, meaning it has no mixed minimum.

## 2. One pin and a strict short span

Suppose i=1 and ℓ²<Dσ. The two conclusions above forbid mixed minima at adjacent internal pivots. Pair the six internal pivots consecutively to get at least B=3 blocked nonleaf active sites.

Let P be the sole pin. All other isolates are supported by original unit partners, possibly through cuts. Mixed minima to supported isolates form a matching by [2797, parts 1–2][2797], using the actual six-edge subpath. The supported minimum partner of a true leaf lies on its original parent's unit circle by the same result. Minimum active-active edges join true siblings by [2787 A][2787] and are consecutive in their fan.

Apply the supported-successor calculation of [3218, §§1–3][3218] only to the supported isolates. Their convex order and the missing sides concern those supported sites. All isolates, including P, remain in every original unit disk. The shared unit-circle arc still belongs to their intersection; the proof of a missing supported side uses the lower distance bound to the actual intermediate leaves. Neither needs the unsupported site to be absent. The angular gap certificate in 3218 uses b and u≤b, which remain valid with a pin. Successive supported-matched leaves within any original sibling run therefore charge different missing minimum sides of the supported hull, including across different runs and pivot circles.

By [2809][2809] each active site has at most one mixed minimum even counting the pin. The pin meets at most two actives at m. If two, they are true leaves in distinct fans with adjacent diameter parents, because m<w and 2m<D. Hence in a true-leaf run of F leaves with J supported matches and K∈{0,1} pin matches, the count F−1+J+K, less its max(J−1,0) charged sides, is at most F, plus one only if both J and K are positive. Let e count the runs of this latter kind and C be the number of supported minimum neighbors of P. Each nonleaf active pays at most one mixed minimum, apart from the B blocked pivots which pay none. There is no pin-pin pair. The supported convex hull side upper bound gives

    μ(m) ≤ n−1+C+e−B.                                   (1)

The supported sites number at least eleven because u+i≤b≤6. They are strictly exposed by their original unit partners, and [2249, §2][2249] shows their minimum chords are hull sides, using D+m<√3.

If the pin has at most one active minimum neighbor, e≤1 and C≤3. The latter is the [2249, §2][2249] normal-cell argument: since D+2m<√3, the chosen support normals of its supported minimum neighbors fit a common arc of width less than 120 degrees. Each normal strictly prefers its own contact ray, whose separation from each other contact ray is at least 60 degrees. Four such rays would require crossing two whole intervening normal cells, each at least 60 degrees wide.

If the pin has two active minimum neighbors, e≤2 and C≤2, by the local acute-semicircle argument from [2836, §2][2836] and [2843, §4][2843]. Indeed D≥1+mc and ℓ²<Dσ give

    m−σ ≤ m(1−c) = mℓ²/[4(1+c)] < mDσ/[4(1+c)] < m²/2.

For each of their two true adjacent diameter parents T, PT≥D−m>1−m²/2, hence PT²+m²>1. If W is a supported minimum neighbor of P, the distance TW≤1 makes PW strictly acute to PT. The two mate rays at P are separated by over 60 degrees: their radii are less than one and their endpoints are at distance D>1. At angle at most 60 degrees their squared separation would be at most r²+s²−rs≤1 for r,s∈[0,1]. The intersection of the two acute semicircles available to PW has width less than 120 degrees, so cannot fit three contact rays, whose pairwise separation is at least 60 degrees. The argument allows cut-supported sites because the matching and normal bounds concern the actual original contacts.

Thus C+e≤4 in both cases. Since B≥3, (1) bounds μ(m) by n. This is a second rare distance besides the diameter, a contradiction.

## 3. Excluding a cut with two selectors

Suppose b=2 and there is a cut. From i≥1 and the full original [2946, §1][2946] cut ledger,

    1 ≤ μ(1)−n = j_E+1−g−i−u−k,     j_E≤b=2,

we get i=1, u=0, g=1, k=0, and j_E=2. Here g≥1 counts cut-graph components, k≥0 counts missing active and cut-arm marks, and j_E counts original double-supported isolates not incident to a cut. The rolling word has one ordinary step, occupied by the cut. The switch rule of [1960, §2][1960] gives five active unit marks (eight active sites, one nonstar, zero omissions, one occupied jump). With a bare path and an occupied ordinary step these are precisely all five literal three-step chords. Their strict separately monotone chord formula [2265, §3][2265] makes the six full turns alternate between two values, which may tie. The common selected turn occurs at least three times. At least one pivot with that precise turn is not selected and is blocked by §1. Therefore there are at most seven mixed minima by 2809. There is no active-active minimum by 2787 A, as the two leaves of the bare path do not share a parent.

Independently of b, a cut in the original connected common-minimum P8 setting forces m<1/8. By [1960, §§1–2][1960] the actual cut belongs to paired open gaps at the sole ordinary jump of the original rolling half-period ([1964][1964]). At this exchanged wrap the first and last diameter edges have distinct endpoints. Insert a cut in this actual gap using the local argument of [2718, §1][2718] and [2870, §1][2870], after the endpoint swap. In convex cyclic order A,X,B,R,Y,S, take facing oriented diameters A→R, B→S and actual cut X→Y. Their two successive positive direction turns sum to the ordinary gap: the outer determinant is positive, so their sum in (0,2π) is below π. Exchanging heads between either diameter and the cut uses two lengths at most one because both pairs contain an inactive cut endpoint. Hence each inserted turn is at least γ=acos((3−D²)/(2D)). This is the local single-gap argument, not either source's two-component conclusion. The charged gap is disjoint from all six actual retained turns.

Write ρ²=1−1/D. The six full turns cost at least 6ρ by three disjoint Ptolemy pairs ([3103, §1][3103], [2870, §1][2870]). As sin(γ/2)=ρ√(D+3)/2≥ρ, the cubic arcsine lower bound gives 2γ≥4ρ(1+ρ²/6). It follows that

    π ≥ 10ρ+(2/3)ρ³.

If m≥1/8, then m<2σ/√3 gives σ>√3/16, and hence D>256/231 and ρ>5/16 (since 3·231²>400²). But 10(5/16)+(2/3)(5/16)³=19325/6144>22/7. This proves the strict bound m<1/8 for any such cut branch.

Return to b=2. There are N=n−9≤17 original supported isolates. Both actual cut endpoints belong to their strictly exposed convex hull. If every hull side were minimum, each chain between those endpoints would have at least nine sides, since eight edges of length m<1/8 cannot span distance one. Hence there are at most N−1=n−10 supported-supported minima, as 2249 makes all of them hull sides. The sole pin has at most three supported minimum neighbors by the same normal-cell lemma as §2. With at most seven mixed minima and no active-active minima, μ(m)≤n−10+3+7=n. This contradiction excludes the cut branch with two selectors.

## 4. Two selectors without a cut

With b=2 and no cut, the original [2946, §1][2946] surplus gives u+i≤2. The original unit formula is μ(1)=e₀+(n−8−u−i)+J with e₀≤7, J≤b+2=4, where e₀ counts active unit pairs and J double-supported isolates. If i=2, then u=0 and richness saturates e₀=7, J=4. Thus all five three-step chords and both same-row closing legs are unit on the bare active path. The even rotating-row algebra of [2265, §3][2265] gives the regular 9-gon minus one vertex as the active set. The unrestricted-isolate theorem of [2224][2224] excludes a failure. Hence i=1 and u≤1, and §2 gives ℓ²≥Dσ.

## Reproduction

Run `node verify.js | cmp - replay.txt` for exact scalar comparisons and the finite ledger diagnostics. The proof is analytical; the verifier does not rerun the native bands pinned by 3218. Exact public text pins are in [antecedents.tsv](antecedents.tsv).

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2718]: https://github.com/blakestone-x/math/blob/a41603d00c45b98761376a92a9e11f37ec85265f/Erdos-132-convex-lattice/two-nonstar-both-cuts-analytic-seam-2718/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2836]: https://github.com/blakestone-x/math/blob/ead423236e32d98d5a926ac25b403d71cc562fe0/Erdos-132-convex-lattice/one-pin-two-nonstars-small-span-2836/theorem.md
[2843]: https://github.com/blakestone-x/math/blob/1712cee6927e4166023da12545a10ce53961cae9/Erdos-132-convex-lattice/connected-pin-free-small-span-one-pin-2843/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
