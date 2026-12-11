# Nineteen points, nine distances, twelve hull vertices: unique-diameter step five

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine positive distances and twelve strict hull vertices cannot have a unique diameter whose shorter cyclic hull step is five.

This is the one-step-five sector only. The previously closed steps3/4 have their own packet; balanced step6 remains outside this theorem. The earlier eight-distance h12 result is not used.

## Fresh population-free unique-diameter capacity

Let AB be the unique diameter of length D, and let d be the second-largest distance. In a counterexample every nondiameter length occurs on at least20 pairs. Every diameter endpoint is a strict hull vertex, by strict convexity of squared distance. Thus the seven nonextreme sites are diameter-inactive.

All other seventeen sites are diameter-inactive, so every such site's radius-d disk contains the entire configuration. Any nonextreme lies strictly inside that disk: its representation as a nontrivial convex combination of distinct strict hull vertices and strict convexity of a disk prevent equality on the boundary. Consequently the only possible d-neighbors of a nonextreme are A,B, and no d-pair joins two nonextremes.

No nonextreme can be a common d-neighbor of A,B. Put their midpoint at the origin, with A,B horizontal. Every inactive point P satisfies both distance bounds to A,B, and adding the two squared inequalities gives

    |P|² <= R² = d²-D²/4.

If R² is negative no inactive point exists; if R=0 the seventeen distinct inactive sites cannot all lie in this disk. Hence R>0. The two possible common d-neighbors of A,B are exactly(0,R),(0,-R). Either, if present, uniquely maximizes or minimizes the vertical coordinate in the entire configuration: all inactive sites lie in the radius-R midpoint disk, and A,B have height0. Such a site is a strict hull vertex. Therefore each of the seven nonextremes has at most one d-neighbor.

This is a population-independent geometric lemma, applied here with seven nonextremes. It does not transplant a five-nonextreme or six-nonextreme bound. There are at most7 off-hull d-pairs, with no double counting, so at least20−7=13 d-pairs lie on the twelve hull vertices.

## Complete diameter census and full d-masks

The size-generic rank-nine cap descent, strict diagonal-sum and ordered-anchor SSS framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. Numerical populations and previous hull enumerations are not inherited.

A diameter cap has span at most10, and at span10 its two near-full span9 subchords would be additional diameters. Uniqueness makes both cap spans at most9. On twelve hull vertices the shorter diameter step is therefore3,4,5 or6. Python and separately implemented JavaScript recover precisely these four possibilities, with140,343,636,767 full second-distance masks of size at least13 respectively. Only the636 step-five masks enter the present rank proof.

Each mask is the entire hull d-edge set, not merely a maximal set. A d-edge disjoint from the diameter must cross it. Noncrossing disjoint d-edges require the diameter as a diagonal. Proper span8 subchords of diameter caps are d, while a proper span9 subchord would contradict unique D. Inactive-inactive d-edges cross D and have diameter-free caps of span at most9; at span9 their two near-full span8 subchords are d. These are the pinned generic necessary conditions used by both generators.

## Exact rank propagation and explicit circle dependency

All66 hull-pair variables are generated from n=12. The unique D is rank9, the complete chosen d-mask rank8, and every other upper bound7. Missing global ranks on the hull are allowed. Strict quadrilateral sums are propagated in all ten top-four-gap chambers along with ordered-anchor SSS identifications. Strict inequalities survive a small order-preserving perturbation into an open chamber, keeping equal ranks equal, so chamber walls lose no actual configuration.

The circle routine detects cyclic strict quadrilaterals from equal diagonals and an equal opposite-side pair, and merges blocks only across three distinct hull vertices. It rejects a block of at least10 vertices using the nineteen-point exactly-nine counterexample circle cap9 at `c0c62c26449a55f7cdfccd157c848d67cd617e17`, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`. No general nine-distance circle restriction is asserted.

Grouped propagation maintains mask intersection and union bounds, filters unsupported masks, and retains both branches of every split. A surviving singleton remains unresolved. The636 masks require3430 grouped visits and yield692 residual chamber rows, comprising158 distinct full masks. All158 are checked across all ten chambers in two fixed-mask traversal orders.

Each initial traversal has a2000-visit budget per chamber and uses350780 total visits. It leaves exactly ten full masks unresolved: indices101,102,103,51,81,83,86,88,96,98 in the verifier's sorted terminal-mask enumeration. These cutoff rows are preserved in both initial ledgers and are not treated as contradictions. Exactly those ten masks are replayed at20000 visits per chamber in each order. Both complete retry traversals close all100 retried chambers in249242 visits. No full rank word survives and no final cutoff remains.

Thus all1580 terminal chambers are covered in each traversal, with600022 visits including the explicitly completed retries. The alternate order is a robustness check rather than a separately implemented rank solver.

## Portable replay and scope

Run `python3 verify.py`, using standard-library Python and Node.js. It regenerates the complete four-step census and independent counts, generates all636 selected full masks, replays the grouped search, reconstructs the exact158-mask terminal union, replays both initial traversals and verifies their exact ten-mask unresolved sets, then replays the complete retries. Every output is compared byte-for-byte to its frozen receipt. A512MB Node heap limit is used, inputs travel through stdin and temporary files are cleaned.

The source adaptation is exactly the n12/66-variable port documented in the preceding steps3/4 packet, with seven nonextremes and threshold13. `coverage-audit.md` records the prior-work check at batch1042. No eight-distance h12 result, cover-six restriction, or h13 terminal closure is used.

This is an exact classical computational proof, not Lean formalization. `scope-index.md` combines it with the pinned steps3/4 result to force any remaining unique diameter to the balanced step6 case. It does not exclude that balanced case.
