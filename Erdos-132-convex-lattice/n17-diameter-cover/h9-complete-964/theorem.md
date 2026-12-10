# The entire nine-hull case of Erdős–Pach #132 at seventeen points

**Theorem.** Every planar set of 17 distinct points with exactly nine strict convex-hull vertices has at least two distances that occur on at most 17 unordered pairs.

## Earlier reductions

In a counterexample, use the [diameter forest theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/n17-diameter-forest-only.md) and the [nine-hull input in batch 893](https://github.com/blakestone-x/math/blob/fathom/proof-batch-2026-12-10-893utc/notes/Fathom-proof-batch-2026-12-10-893utc.md): every hull vertex is diameter-active and the diameter forest is subcubic with no three-site cover. Thus there are five through eight diameter pairs. Batches [934](https://github.com/blakestone-x/math/blob/ecd76d6afb0716ba829570b91573058bc3308663/notes/Fathom-proof-batch-2026-12-10-934utc.md), [952](https://github.com/blakestone-x/math/blob/ceb53830120a59a93f2999e940e9e7b8e564d15d/notes/Fathom-proof-batch-2026-12-10-952utc.md) and [960](https://github.com/blakestone-x/math/blob/dba7d5d8367cb4ab6b23a14734a88afe17716b49/notes/Fathom-proof-batch-2026-12-10-960utc.md) exclude counts five, six and eight. For seven diameters, [batches 954–955](https://github.com/blakestone-x/math/blob/8a3cfcb424a24b7022a21b2619aba93f697db620/notes/Fathom-proof-batch-2026-12-10-955utc.md) leave five degree-two forests, and exactly five or six doubled contacts to the hull among the eight nonextreme sites. [Batch 962](https://github.com/blakestone-x/math/blob/1158f7484344c5aeaf9483de1020777819f42318/notes/Fathom-proof-batch-2026-12-10-962utc.md) excludes types 6 and 10 of that dihedral list. We now exclude all of types 7, 8 and 9, in both remaining contact counts.

## The three last diameter forests

| Type | Diameter chords in cyclic hull labeling |
|---|---|
| 7 | 03, 04, 15, 16, 26, 27, 38 |
| 8 | 04, 05, 15, 16, 26, 27, 38 |
| 9 | 04, 05, 15, 16, 26, 37, 38 |

For a fixed forest, candidate second-distance hull marks are chords whose disjoint noncrossing comparison with any diameter forces both diagonals to be diameters. Two disjoint noncrossing second-distance chords also require at least one of their diagonals to be a diameter. The pair budget implies that with k=5 or 6 doubles the number of hull second-distance marks is between 10−k and 13−k. This follows from 8+k nonextreme spokes and total second-distance multiplicity between 18 and 21 as in 962.

The chamber-free necessary rank test prunes a mask only when its exact subsearch is both complete and has no full rank label. Reflections in each diameter type preserve the marks; where one mirror is already excluded the whole orbit is excluded. On the remaining orbits, fully enumerate all assignments of the 36 hull chord ranks in both top-three sum chambers, with the two upper ranks fixed. This is the same exact ordinal procedure as 960 and 962. Each final search finishes. In particular long replays handle type 7 mask 99 and type 8 mask 209, whose shorter first attempts had exhausted budgets. Both are empty.

## Type 9: complete projected contact search

The 20 reflection representatives have 40 completed chambers, 223 rank leaves and 134 distinct rank words; eight masks have any rank completion. Their full words project to exact possibilities for the third-distance hull edges. All 13 eligible second-mask/contact-count cases are replayed using these projections. The coupled search has 1,267 mixed inputs, 50 projected hull-mask trials, 541 coupled searches, 46,724 visits and 472 spoke leaves. There is no surviving upper-rank placement, even before the optional affine terminal.

## Types 7 and 8: exact Gram certificates and the final contact replays

Type 7 has 17 reflection representatives and type 8 has 25. Together their full hull enumerations give 90 distinct words. For each postulated realization, let x_i be the used squared-length ranks in increasing order and y_i their strictly positive consecutive gaps (including the positive first rank). The twice-Gram matrix anchored at hull vertex 0 is linear in the y_i. Its mixed 3-by-3 minors must vanish in the plane.

For 88 of the words, the exact certificate either spans all cubic monomials (full modular rank implies full rational rank), or gives a rational linear combination of minors with nonnegative cubic coefficients and at least one positive coefficient in the y_i. Either is impossible at positive gaps. Proposed rational combinations are checked exactly, not by a numerical sign test. This is the same algebraic strategy as 960, but independent inputs and receipts.

Only two words need a mixed check: in type 7 second-mask 95 and in type 8 second-mask 237. In each row the contact replay allows all third-rank projections for that mask, including the one from the outstanding word. Both eligible contact counts are tested separately for both masks. The exact mixed checker has no unresolved terminal in any of these four rows. Thus types 7 and 8 also cannot occur.

Together with the earlier reductions this proves the stated result for all nine-hull 17-point sets. It does not settle other 17-point hull sizes or the unrestricted Erdős–Pach conjecture.

## Replay

The receipt checker verifies the candidate pools, retained orbit coverage, completed rank-chamber logs, exact words, mixed projection inclusion and terminal counters. It does not replace the mathematical reductions. For the independent polynomial checks, run the Gram verifier (SymPy) against the attached selected-minor and positivity certificates. For the mixed checks, replay each listed projected row with its matching driver and the unchanged sibling affine terminal. The rank and mixed commands are given in the receipt metadata or README. A budget report never certifies an exclusion.
