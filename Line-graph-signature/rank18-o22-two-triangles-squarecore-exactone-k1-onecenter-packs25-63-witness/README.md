# Rank 18: complete witnessed closure of fixed one-center packs 25–63 except 32

## Theorem and boundary

Every six-mark decoration on each of the **34,490 fixed types** in the 38 packs 25–63 **excluding pack 32** admits an acyclic matching of size eight. The original one-center ordinal intervals are [22,698,29,054) and [29,961,58,108); their logical blocks are 200–255 and 264–511. Fixed original intervals are used even after deleting the 13 previously closed fan3 types. The seed is cubic of order 22 with two sterile triangles, exactly one surviving expanded square and exactly one of its distinguished core centers among the square's exterior neighbors. The two centers are independent in the simple cubic, square-containing and cyclically four-edge-connected order-18 core. The six marks subdivide six of the seed's 21 eligible links.

Only these 304 newly tested blocks are claimed. No pack 32 or other earlier pack was rerun; no unprojected pack, fan3 expansion, other center geometry or wider rank-18 theorem was attempted. The previous 28 fixed packs are disjoint by the exact original ordinal partition. The resulting **66-pack union covers 59,901 distinct types, 95,016,131 literal geometry classifications, and 4,856,050 direct acyclic matchings**. The remaining 56,260 retained non-fan3 one-center types lie outside this union.

## Proof and exact safeguards

1. The [core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and [expansion-orbit catalogue](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) fix the type IDs. The freezer authenticates the independently replayed projected count summary, preflight and all receipt SHA values. For each block it checks original rows and core archive subsets against the immutable packed plan, and the per-block projected receipt against a byte-identical slice of its whole packed output. The 912 exact block inputs, three for each block, are frozen before any witness run; all IDs remain in their original intervals and the exact 13 preclosed fan3 IDs are absent. The independent literal checker checks cubic connectedness, triangle-free core and cut class, exact automorphism-minimum pair, exactly one surviving square, single neighboring center, and not-fan3 geometry.
2. It reconstructs all 34,490 literal order-22 seeds, including 1,780 zero post-pentagon rows; reidentifies the two actual triangles, contracts both back to the core and verifies the 21 eligible links. Least-edge-deletion path search finds every literal 4-, 5- and 6-cycle; chords, repeated outside vertices and exterior connectivity are tested in the actual graphs. Use only the existing [square](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [clean-pentagon transfers](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md); the triangle-containing pentagon application is documented at [5fbe206](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md). The square deletes four inside links and preserves exactly one eligible opposite-spoke conflict, leaving 11,011 square-admitted choices. The pentagon bars either two inside links or an inside side i with any of spokes i, i+1, i+3. Exact fixed-weight conflict DP recounts everything; for every retained mask an independent literal gate verifies both checks. Two fixed active fixtures, positions 0 and floor(active/2), per block repeat ring and raw mark verification through an independent minimum-root cycle routine and all 54,264 raw masks. The 608 audits encompass 32,992,512 raw marks, not a full scan of the 1,871,565,360 ambient raw marks.
3. Exactly 57,296,717 retained masks receive their literal clean-hex verdict using [old six-port](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) first, then [pure-four](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). Both require actual geometry and markability. The latter is tried only after the first misses. The distinct remaining masks must be explicitly witnessed. Exact per-row old/pure/direct counts and verdict folds match the projected run after mapping literal edge IDs back. All 304 manifest and geometric verdict folds match. Correctness relies on the transfer hypotheses and actual witness verification, not collision resistance of the audit folds.
4. For every direct mark the checker constructs the 28-vertex subdivided graph and finds eight edges. A fresh adjacency rebuild verifies the edges exist, all 16 endpoints are distinct, and every induced edge is counted, with induced edges = 16 minus the number of components; therefore the endpoints induce a forest. The independent literal edge-list DSU audits the first direct witness per type and indices divisible by 4,093 within each logical block (no double counting). Checks have exact row, block, audit, node and runtime caps and fail closed on any mismatch or unresolved mask. All direct cases were resolved without exact fallback.

| Scope | Types | Active | Literal masks | Old | Pure | Direct verified | Direct types | DSU |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| New 38 packs | 34,490 | 32,710 | 57,296,717 | 52,981,864 | 1,303,593 | **3,011,260** | 29,766 | 30,345 |
| Disjoint union with prior 28 packs | 59,901 | 56,792 | 95,016,131 | 88,049,572 | 2,110,509 | **4,856,050** | 51,403 | 52,310 |

The 304 jobs have maxima 114 rows / 114 active rows / 496,219 literal projections / 38,863 direct / 11,011 direct per type / 17 core records. All smaller exact row/block limits are validated. The new scope includes 1,617 distinct ordinary cores and 1,904 logical-block core incidences. Direct matching took 3,011,382 greedy attempts and 75,436,825 candidate steps, zero exact nodes.

## Replay and reviewed section boundaries

Use P for the separate count-only packs 25–63 except 32 bundle. The entire reference can be kept in sub-40 KB files. In review-sections/, concatenate preflight-A, B, C to restore packs25-63-witness-preflight.txt, and similarly concatenate aggregate-A, B, C to restore packs25-63-witness-final.txt. A is packs 25–38 excluding 32, B is packs 39–51, C is 52–63. Use the single receipt SHA file as-is, then concatenate verifier parts 00,01,02,03,04 to restore the C++ file. Every section is byte-preserving, reviewed via its SHA, and at most 34,060 bytes. Ordered receipts from all 304 jobs can be regenerated deterministically without publishing a literal witness archive.

    python3 freeze_packs25_63_witness.py "$P/packs25-63-preflight-final.txt" "$P/packs25-63-final.txt" "$P/packs25-63-receipts-SHA.txt" "$P/inputs-frozen" "$P/counted-final" inputs-regenerated > preflight-replay.txt
    cmp preflight-replay.txt packs25-63-witness-preflight.txt
    g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_onecenter_packs25_63.cpp -o verify_witness_packs25_63
    python3 run_witness_packs25_63.py ./verify_witness_packs25_63 packs25-63-witness-preflight.txt inputs-regenerated receipts-replay packs25-63-witness-receipts-SHA.txt > replay.txt
    cmp replay.txt packs25-63-witness-final.txt
    diff -r receipts-replay receipts-final

One worker at a time under 180 MiB address space, 40 CPU seconds, 50 wall seconds per logical block. The final local replay took 10.89 seconds, excluding build and byte-freeze. The optional build script verifies that the new C++ source differs from the independently replayed 9–24 literal worker only in the fixed block table and matching scope limits.

| Stable file | SHA-256 |
|---|---|
| freeze_packs25_63_witness.py | 050cc90d09a4b50ed19a7f906f9ca437a1da4141c1329345adf67e70caf7be8f |
| packs25-63-witness-preflight.txt | 1ab4c9c2bf1e27dd6aefa937c7a4525aa3c3b13e7dd783f7f6b9877aa04d8152 |
| verify_o22_t2_squarecore_exactone_k1_onecenter_packs25_63.cpp | c20457575a6763dbb45f26889642376097119b4d3e589a68405cd7433db815e1 |
| run_witness_packs25_63.py | 7699b87f294d04dee0f56e83b61ec6c5c47a44838b1a5dc6a86f977c581ff59f |
| packs25-63-witness-receipts-SHA.txt | 90c1d0e2349d74f53a928f33d66ffcf6aa3112501207613b7dfcb762fa58831e |
| packs25-63-witness-final.txt | e98c96fc57d2d927bad30ad48d37712ac3567e8d495d76c538dab892c11ddf5b |
| review-sections/REVIEW-SECTIONS-SHA.txt | 38b363386a43d018834cb0dd04482b887051476458e78bb2f383700df43ac960 |
## Independent replay

A fresh independent build and exact input extraction reproduced every one of the 304 pinned receipts and the aggregate in 11.646 seconds of guarded replay. The compact sections each matched the corresponding root replay bytes on reassembly. No reference receipt directory is required: the runner itself verifies expected receipt hashes.
