# The remaining one-inactive seven-diameter ten-hull types

**Theorem.** A hypothetical 17-point Erdős–Pach #132 counterexample with ten strict hull vertices and seven diameter pairs cannot have exactly one diameter-inactive hull vertex.

This packet excludes the final21 of the84 canonical one-inactive types. It complements the41 exclusions in batch980 and22 exclusions in batch983. The all-active seven-diameter case remains separate; no solution of the full17-point problem is claimed.

| Initial necessary markings per type | Types | Retained masks | Chambers |
|---|---:|---:|---:|
|256|8|1,936|3,872|
|382|11|4,202|8,404|
|848|2|1,696|3,392|
|Total|21|7,834|15,668|

Type IDs in the pinned batch972 census are `5,6,26,29,37,44,51,52,53,54,66,67,68,69,71,72,73,76,77,78,79`.

## Proof and dependencies

Use the [one-inactive active-cycle footprint and marking rules](https://github.com/blakestone-x/math/blob/5425fcba5fb57d8e3f2cba9fb30ab62b9b562872/Erdos-132-convex-lattice/n17-diameter-cover/h10-one-inactive-adjacency-972/theorem.md) and [four-cycle and mandatory-sponsorship filter](https://github.com/blakestone-x/math/blob/57f431f70196cc97cdbaf97e5bf0b79f0510d2fc/Erdos-132-convex-lattice/n17-diameter-cover/h10-one-tree-c4-973/theorem.md). This is the same filter as in batches980 and983. Its argument needs one inactive hull vertex, not eight diameter edges; **no eight-diameter-only cap on the number of hull second-distance markings is imposed.**

The checker reads the pinned84-type census and regenerates every necessary hull second-distance mask for the selected21. Write H for the nine active hull sites and A for the inactive site. Reject a mask W if two hull vertices have two common W-neighbors. From the eligible adjacent active-cycle footprint pairs retain those with no common W-neighbor, obtaining C. Every active site in H outside the W-neighbors of A must receive inner sponsorship. Some k-subset F of C must cover all but at most7−k such sites, for max(0,11−|W|)≤k≤min(7,|C|). Exhausting these choices retains every possible geometric realization.

The unchanged exact rank engine assigns diameter rank8, hull second-distance rank7, and all remaining pairs ranks1 through6. Both chambers for the relative top-three distance gaps are searched. Strict convex-hull inequalities, equal-distance trapezoid/product consistency, and circle constraints prune the rank intervals; branching exhausts every remaining integer choice. `ledger.json.zlib64` (base64-wrapped zlib data) stores every mask and both chamber receipts. The checker verifies that the generated inputs, exact visits, leaves, and completion flags reproduce the ledger. An unfinished search cannot certify exclusion.

## Exact outcome

All15,668 chambers complete, using32,521,566 visits in total; the largest single chamber has72,678 visits, below the90,000 cap. Twenty types have no terminal words. Type79 produces six occurrences of three distinct words. For each, the anchored mixed3-by-3 Gram minors span the full120-dimensional space of homogeneous cubics in the eight squared-length variables modulo1009. Full modular rank implies full rational rank, forcing all squared-length cubes to vanish if every minor vanished, impossible for positive distances. Thus all three words are excluded exactly. `words.json` and `gram.log` give the words and modular pivot receipts.

A pure/native byte-for-byte spot comparison at type37, mask `[[1,6],[2,8],[2,9],[3,8]]`, matched123 visits in each chamber. Whole independent replay is separate from the completed discovery run.

## Replay

Run `python3 verify.py --accelerated` (Python3, Node.js, and C++17), or `python3 verify.py` for pure JavaScript rank propagation. The native hot-loop implementation and pure JavaScript engine are unchanged from batches980/983. Exact modular Gram verification, when needed for terminal words, is performed by `gram-pivot.cpp`.
