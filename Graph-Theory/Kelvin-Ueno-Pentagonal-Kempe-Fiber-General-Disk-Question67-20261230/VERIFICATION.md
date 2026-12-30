# Verification

Two independent nonauthor analytic reconstructions passed the exact theorem (root and independent cold worker). Both checked the sign pattern, complementary color-pair component disjointness, impossible alternating boundary paths (including chords and paths touching boundary), unchanged priority predicate under each exchange, class restriction and the rotated linear equations. These internal reviews are not external peer review.

## Exact diagnostics

Run `python checker.py`. This deterministic script recursively inserts vertices in specified triangular faces of a boundary fan or center wheel, then takes all subsets of chords/interior edges while retaining the pentagon, removing duplicate labeled fixtures. Graphs have at most eight vertices. It tests every proper coloring with one of the four displayed words, verifies properness of the exchange, sign reversal, the same branch on return and exact involution, and the signed total for each graph.

Actual execution: 4,636 distinct fixtures; 213,620 valid coloring checks; 164,904 first branch and 48,716 second branch; all pass. SHA256 2e0625f5a568445dd5d03aa03dd18eced1af245dd456ce1ac9d63875cb9aed0f. An independent nonauthor replay passed. These are not all disk graphs of the given order and not explicit global Kempe-class enumerations; the graph-independent class preservation follows from a single Kempe exchange.

## Scope and prior

Primary Ueno [arXiv:2612.46238v1](https://arxiv.org/html/2612.46238v1), Definition 2.1 general disk graph, Definitions 2.2/6.1, Theorem 6.2, Equations 6.1–6.3, and Question 6.7 explicitly asks whether relation holds without triangulation. It uses the same four boundary patterns and counts for near-triangulations. Dvořák–Lidický, Coloring count cones of planar graphs (JGT 100 (2022),84–100; [arXiv:1907.04066](https://arxiv.org/abs/1907.04066)), Observation 4, gives the total-count near-triangulation/near-cubic signature method. The new proposed step is direct per-class involution without triangulation. Planar alternating arc/noncrossing Kempe arguments are classical. Rolling-90-day and older searches and the graph-conjecture registry did not identify an identical Q6.7 resolution; priority remains provisional. Current canonical read-only head 639c9a23ccac86ca216293af323b0115b27b507c and exact source-ID query, archive/index/coordination checked; no duplicate found.

No nonnegative cone claim, no Gap Conjecture or quantitative sector-purity claim, no general coloring existence claim. The proof applies to each existing class and is vacuous if none exists.

PDF compiled twice by pdfLaTeX and rendered for visual inspection, three pages.
