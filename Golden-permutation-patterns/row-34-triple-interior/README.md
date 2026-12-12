# Row-34 frontier replay and simultaneous three-letter replacements

Pin the same seven historical inputs and incumbent \(13{,}184{,}901{,}083\) as [batch 757](https://github.com/blakestone-x/math/blob/b2258793ac55ac5c58e16052f2faecbf390675ea/notes/Fathom-proof-batch-2026-12-09-757utc.md). A least binary mask realizing a novel standardized pattern cannot be replaced by a smaller mask, and removing the inserted maximum 34 proves that pattern already belongs to the old rotation.

The [three-replacement generator](triple.cpp) chooses three present donors and three absent receivers and matches them in positional order. Their mutual value order must agree. No unchanged selected letter may lie strictly between either matched pair, in either value or position. These conditions preserve all comparisons in the standardized pattern. The highest changed label must be a donor, ensuring the mask decreases if 34 stays, while a swap removing 34 certifies a pattern of the parent. These simultaneous replacements supply additional exact Boolean cubes of discarded masks. The legacy one- and two-replacement cubes remain available. Redundant cubes are removed only by containment, and an inclusion-exclusion attempt hitting its visit budget falls back to a smaller exactly counted family. Per-layer caps are valid even when budget fallback makes one family weaker than another.

1. The [60-address paired replay](pair-frontier.out) reruns the 30 smallest historical survivor caps and all the surviving addresses on the selected circles given in the driver, taking the union. It rules out 33 in that set and raises the historical ledger from 733 to 766 strict exclusions.
2. The previously surviving cut 24, slot 33 is below the incumbent at budget 22 million using either the [paired check](pair-single-22m.out) or the [three-replacement check](triple-single-22m.out). The latter lowers its upper score further to \(13{,}164{,}039{,}503\), strictly below the incumbent. The original 2.2-million triple budget is not sufficient to prove this exclusion, because fallback counts fewer cubes. The two stronger methods prove the same single new exclusion and must not be double-counted.

Thus the union with the historical exclusions rules out **767 of 1,122** addresses, leaving **355**. No overall winner or new fully excluded circle is claimed.

Replay with Python and C++20:
- `python3 replay.py /path/to/Golden-permutation-patterns --frontier --cpp /pinned/row-34-paired-interior/paired.cpp`
- `python3 replay.py /path/to/Golden-permutation-patterns --address 24 33 --budget 22000000`
- For the independent paired bound on that same address use the second command with `--cpp /pinned/row-34-paired-interior/paired.cpp`.
