# An exact distinct-enumeration theorem for opposite-sign two-row grids

For any fixed number of columns and arbitrary blank cells, if all occupied cells in one row increase and all occupied cells in the other decrease, the generating function of **distinct permutations** is D-finite. The [proof](theorem.md) bounds the spread of legal heights, encodes the unique greedy gridding at each selected height, and counts each permutation exactly at its lowest feasible height. It also gives exact counts by height profile.

This is a constructive rational-diagonal expression, not an elementary formula or algebraicity claim, and it does not settle other sign patterns. Run `node check.js` for small literal weak-cut, greedy, diameter, and inclusion-exclusion replays on four templates (including blanks and reversed signs).
