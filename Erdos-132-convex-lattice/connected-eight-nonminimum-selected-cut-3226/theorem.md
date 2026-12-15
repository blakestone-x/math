# An occupied wrap excludes the nonminimum-selector connected eight-path

Let S have n=25 or 26 distinct planar sites, with its largest and second-largest distinct distances normalized to D>1 and one. A distance is rare if it occurs on at most n unordered pairs. Suppose the original diameter graph consists of one tree apart from isolates, and suppressing only true leaves strictly intermediate in original diameter fans retains the eight-vertex path P₀,…,P₇. An actual selector is an original diameter-isolate unit from the two extreme diameter mates of a retained internal pivot. A pin is a diameter-isolate without an original unit partner; a cut is an actual unit pair of diameter-isolates. Denote the original minimum by m and D−1 by σ.

**Theorem.** Suppose one actual selected displacement is strictly above m. If there is a cut, the original set has two distinct rare distances.

**Corollary.** A failure in this nonminimum-selector branch has no cut and has all six retained internal pivots actually selected. It has exactly five pins. If the original path is bare, then exactly six active unit marks and all eight possible actual double-support isolates occur. Otherwise exactly one original true leaf is omitted in the retained description, all seven original active unit marks occur, and all eight possible actual double-support isolates occur. These no-cut rosters are necessary conditions, not assertions of existence.

## 1. The original selector and unit rosters

By the published local-band transfer in [3218, §0][3218], every actual selected displacement in a failure in this original setting satisfies q>5/54>1/13. The local band applies to the full original selected eight-path, since every selector's two tight original diameter mates are precisely its retained neighbors. The order-free geometric theorem of [2946][2946] then gives q=m or q≥√2 m, with

    σ < q < w < 2σ/√3,    w=√(D²−1/4)−√3/2.

For the actual q>m, this gives m≤q/√2<√(2/3)σ<σ. Thus every actual selector is in the nonminimum branch. The strict half-path pin theorem of [2956][2956] forces i≥5 pins at retained order eight.

Let b≤6 count actual selected pivots and u original omitted true leaves. In the presence of a cut, the full original unit ledger of [2946, §1][2946] gives

    1≤μ(1)−n=j_E+1−g−i−u−k,      j_E≤b≤6,

where g≥1 counts original cut-graph components, k≥0 is the total missing active and cut-arm mark count, and j_E counts original double-supported isolates not incident to any cut. The original selected seam geometry identifies these E-doubles with a subset of the actual internal selectors in this cut ledger: an ordinary double with no cut partner cannot occupy the sole occupied gap, by the opposite-side argument in 2946 §1. Thus saturation gives

    i=5, u=0, b=j_E=6, g=1, k=0.

In particular every one of the six actual selectors is an E-site and so is not incident to any cut. There are N=n−13≤13 original supported isolates.

## 2. The occupied wrap gives short minimum edges

By [1960, §§1–2][1960], the single original edge-bearing component has one ordinary jump per rolling half-period, and a cut occupies that original wrap. Apply only the local insertion in [2718, §1][2718], [2870, §1][2870] and [3220, §3][3220], with the endpoint swap at the wrap. One real cut lies in the paired facing open gaps. In its cyclic order the oriented cut direction is strictly between the two facing diameter directions. Exchanges of heads between it and either diameter give two distances at most one because each new pair contains a cut endpoint. Each inserted angle is therefore at least γ=acos((3−D²)/(2D)). The two component hypotheses of the published global ceiling theorems are not used. These two angles occupy the original wrap and are disjoint from the six full retained-path turns.

Write ρ²=1−1/D. The three disjoint pairs of adjacent retained turns contribute at least 6ρ by original Ptolemy pair products, as in [2870, §1][2870]. As sin(γ/2)=ρ√(D+3)/2≥ρ, the cubic arcsine lower bound gives 2γ≥4ρ(1+ρ²/6). Hence

    π ≥ 10ρ+(2/3)ρ³.

At ρ=5/16 the right side is 19325/6144>22/7. Monotonicity gives ρ<5/16 and σ<25/231. With the branch bound m<√(2/3)σ<5σ/6 we obtain

    D+6m < 1+6σ < 127/77 < √3,     9m < 9·125/1386 < 1.           (1)

## 3. Pin contacts and two different missing minimum sides

For each supported isolate Z choose one actual unit partner R_Z, possibly a cut partner. Its unit normal N_Z=Z−R_Z satisfies

    N_Z·(Z−W) ≥ |Z−W|²/2 > 0

for any other original isolate W by containment in the unit disk of R_Z. Thus it strictly exposes Z among original isolates, and for two supported sites Z,Z′, the normal chord is at most D+|Z−Z′|. In any component of the pin-only minimum contact graph on the five pins, two supported neighbors of that component are within 6m: use the two endpoint contacts and a simple path of at most four pin–pin edges. Therefore their normal chords are strictly below √3 by (1), and the corresponding normal directions have pairwise smaller separation strictly below 120 degrees. They all lie in a common arc shorter than 120 degrees: unwrap around any one such normal, giving spread below 240 degrees, and apply the pairwise bound to the two unwrapped extremes. The empty set of supported contacts needs no such choice. By [2948, Theorem A][2948], the total number of isolate minimum pairs incident to the five pins is at most 15 (each pin–pin edge counted once).

Fix an actual cut XY. Its line strictly separates the two endpoints of every diameter and every disjoint unit pair by [1960, §1][1960]. The unit edges from each of the six actual E-selectors to its two retained diameter mates are disjoint from XY. Both of its mates are on the side opposite its pivot, because of their diameter edges. The selector must therefore be on the same side of the cut as its own pivot. The actual bare P8 alternates sides, so among its six internal pivots three are on each side. Hence, in addition to the supported endpoints X and Y, there are at least three different supported selectors strictly on each side.

All supported isolates are strictly exposed by their normals and give a supported convex polygon. The two hull chains between X and Y run on their respective opposite sides of the cut line. Each has at least four sides because it contains at least three interior supported vertices; hence each has at most N−4≤9 sides. If either chain were made entirely of minimum sides, its length would be at most 9m<1=XY, impossible. The two chains have disjoint sides, so at least two supported hull sides are not minima. Since D+m<√3, the supported minimum chords are hull sides by [2948, Theorem B proof][2948] (or [2956, §4][2956]). Thus there are at most N−2 supported-supported minima.

There is no mixed minimum because m<σ: an isolate at distance m from an active site would lie at distance at least D−m>1 from its diameter mate. Original active-active minima must be true siblings by [2787 A][2787], of which the bare path has none. Consequently

    μ(m) ≤ N−2+15 = n.

The diameter of the original forest is already rare. This is the asserted cut exclusion.

## 4. Surviving no-cut rosters and the regular bare exception

With no cut, put e for original active unit edges and J for original twice-supported isolates. The original [2946, §1][2946] ledger gives b≥u+i and e+J≥9+u+i, with e≤7 and J≤b+2. If b=5, then i=5, u=0 and e+J≥14, with J≤7. Thus e=7 in a bare original path. All five literal three-step unit switches and both original same-row closing legs occur. The even rotating-row algebra of [2265, §3][2265] makes the active endpoints a regular 9-gon with one vertex removed. The universal [2224][2224] theorem excludes such a failure with all its actual isolates, independently of the minimum or the selector branch. The same applies whenever u=0 and e=7 below.

It follows that b=6. With u=0, i=6 would force e+J≥15 and hence e=7, impossible. So i=5 and the only possibility is e=6,J=8, comprising all six actual selecting isolates and both actual ordinary junctions. With u=1, i=5 and e+J≥15 force e=7,J=8. The original switch marks in this latter roster are not inferred to be the literal three-step chords of the retained path. Larger u is inconsistent with b≥u+i.

## Reproduction

Run `node verify.js | cmp - replay.txt` for the exact rational guards and integer roster bookkeeping. The proof is analytical; the verifier does not replay the public high-interval native bands used in 3218. Exact public source pins are in [antecedents.tsv](antecedents.tsv).

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2718]: https://github.com/blakestone-x/math/blob/a41603d00c45b98761376a92a9e11f37ec85265f/Erdos-132-convex-lattice/two-nonstar-both-cuts-analytic-seam-2718/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2948]: https://github.com/blakestone-x/math/blob/e613c212c5d0cda4c2af345c7e331d8106933d95/Erdos-132-convex-lattice/component-oriented-pin-contacts-2948/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3220]: https://github.com/blakestone-x/math/blob/9f5776ae28e5958ea1cfb1b77ecad9bb90661a41/Erdos-132-convex-lattice/connected-eight-common-minimum-one-pin-two-selectors-3220/theorem.md
