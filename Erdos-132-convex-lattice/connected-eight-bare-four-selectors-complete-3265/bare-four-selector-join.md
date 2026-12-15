# All bare connected eight-paths with four actual selecting pivots at orders 25 and 26

**Theorem.** Let an original planar set have n=25 or 26 distinct sites and suppose its original diameter graph is one bare eight-vertex path apart from isolates. If exactly four original internal pivots have actual selectors, the set has two distinct rare distances, each occurring on at most n original unordered pairs. This holds for any number of original pins and with either cut status. It makes no claim for suppressed original leaves (the original path here is bare), another selector count, another retained order, a different number of original vertices, or unrestricted Erdős–Pach #132.

Normalize the greatest and second-greatest distinct original realized distances to D>1 and one. An actual selector is an original isolate unit from both true diameter mates of the pivot. If any actual selecting displacement exceeds the original minimum m, [3226][3226] gives the theorem in the presence of a cut and [3228][3228] gives it with no cut. (The original no-cut roster in the 3226 corollary would in fact already force six actual selectors in that nonminimum branch.) This case split does not assume that all selectors initially have minimum displacement. Otherwise all four actual selecting displacements equal m since nothing can be smaller than m. In a failure, the original [3218][3218] transfer also gives the common-minimum scope and all four true selected turns equal by the strict near-span formula. Denote that angle by θ. Thus every earlier theorem requiring at least one minimum displacement, or all four minimum displacements, has precisely its stated hypothesis.

Partition the two remaining true turns by their order relative to θ:

| Actual unselected turn comparison | Complete antecedent, both original cut statuses unless split |
|---|---|
| Both equal θ | [3247][3247] |
| Both strictly larger | [3248][3248] |
| One equal and the other strictly larger | [3249][3249] |
| One equal and the other strictly smaller | [3251][3251], theorem item 1 |
| Both strictly smaller, unequal to each other | [3252][3252], main theorem |
| Both strictly smaller, equal to each other | [3261 complete equal-smaller join][3261-join] |
| Strict mixed, an original cut exists | [3264 actual-cut positional join][3264-join] |
| Strict mixed, no original cut | [3262 original mixed-position table][3262-pos] and [3263 positional join][3263-join] leave exactly the adjacent smaller-terminal role; the [current analytic theorem](theorem.md) excludes it. |

The six comparisons before strict mixed exhaust the two turns whenever they do not straddle θ; the last two rows split that remaining case by a real original cut. The no-cut table uses only original actual selectors and true unit pairs: no retained phantom support, pin count exclusion, or omitted original leaf is introduced in the join. Thus the stated original bare four-selector class is complete.

[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3226]: https://github.com/blakestone-x/math/blob/fd4d3e2229b5661b16af97ae4a07f771adb3bce5/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-cut-3226/theorem.md
[3228]: https://github.com/blakestone-x/math/blob/0a887a1c58af9cec8fd09229eb8fde22a58a8583/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-no-cut-3228/theorem.md
[3247]: https://github.com/blakestone-x/math/blob/7904857d07c600d4a42b83ba91221ac728098e7f/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-equal-turn-3247/theorem.md
[3248]: https://github.com/blakestone-x/math/blob/f7d5f57e0a56498b5da583ab1a93d51c948e7b90/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-both-larger-3248/theorem.md
[3249]: https://github.com/blakestone-x/math/blob/2270b6111d8f274ea279656f1e4dc707a93bee91/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-one-equal-one-larger-3249/theorem.md
[3251]: https://github.com/blakestone-x/math/blob/a52a5ba14720b489b0c50749363a44c1908a71a5/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-three-smaller-rosters-3251/theorem.md
[3252]: https://github.com/blakestone-x/math/blob/5b96fa2c96ec215804581f992f302561e0d6a336/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-distinct-smaller-wrap-3252/theorem.md
[3261-join]: https://github.com/blakestone-x/math/blob/16a0ddffba76bf5ccdf366f024c00c921fa6d622/Erdos-132-convex-lattice/connected-eight-equal-smaller-complete-3261/scope-join.md
[3262-pos]: https://github.com/blakestone-x/math/blob/027c7794d5accd3802065e31f1f4c6870a5759d5/Erdos-132-convex-lattice/connected-eight-mixed-larger-terminal-3262/mixed-positions.md
[3263-join]: https://github.com/blakestone-x/math/blob/7eb4b86d5b29fcfb749029271b63741f49a1bcf4/Erdos-132-convex-lattice/connected-eight-interior-mixed-both-roles-3263/scope-join.md
[3264-join]: https://github.com/blakestone-x/math/blob/fc11454c9feffd4db3fab69692d231e3d3109916/Erdos-132-convex-lattice/connected-eight-actual-cut-mixed-complete-3264/cut-join.md
