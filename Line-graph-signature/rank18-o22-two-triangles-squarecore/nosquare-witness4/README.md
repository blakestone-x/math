# No-surviving-square: all four fixed pilot packs witnessed

Every six-mark decoration on each of the **1,157 types** in the fixed adaptive no-surviving-square packs **0, 77, 155 and 233** admits an eight-edge acyclic matching. These packs are 18 logical blocks, the original ordinal intervals [0,384), [24,213,24,523), [47,562,47,910) and [71,274,71,389). The type is an order-22 cubic seed with two sterile triangles, arising from independent centers in a square-containing cubic cyclically four-edge-connected order-18 core, but with **zero surviving squares after expansion**. The chosen centers hit every original core square. No square gate applies. This covers only these four fixed packs, not every zero-surviving-square type, the one-triangle lane or general rank 18.

The new proof reconstructs **1,156** actual seed types, **1,148** with positive pentagon-admitted counts. **6,472,698** new literal classifications agree exactly with the projected run, of which 6,137,947 old clean-hex and 60,843 pure-four are discharged by transfers. All **273,908 direct masks** on 1,134 types have freshly verified acyclic matchings. Ordinal/global ID 0 was independently checked earlier: its exact authenticated prior 54-mask result has 46 transferred and eight already witnessed. It is omitted physically from all new block inputs, no verdict or witness fold is synthesized for it, and its prior evidence is counted only once to restore the original pilot scope of 1,157 types, 1,149 active, 6,472,752 total classifications across current and legacy results, and 273,916 direct verified overall. Other prior no-square fixture IDs, including the five additional old witness cases, are outside the four intervals and not added here.

## Exact proof checks

1. Canonical orbits are anchored at the [core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and [expansion orbits](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The literal freezer authenticates the previously replayed count preflight, total, and all 22 count receipt SHAs. It binds each original row and core slice and each exact projected receipt (byte-identical to a slice of its parent pack receipt); all 54 new input files are frozen before proof work. It preserves the earlier ordinal-0 proof source binding and asserts ID0 never occurs in a newly computed input. The actual verifier rejects ID0 defensively as well.
2. The checker reconstructs 1,156 actual seeds, including eight post-pentagon zero types. It independently verifies the minimum chosen pair under exact core automorphisms, the chosen pair intersects every core square, and exhaustive literal four-cycle enumeration finds no surviving square. Literal triangles are rediscovered; their contraction recovers the exact core and its 21 eligible nonsterile links. Before pentagon, all binomial(21,6) = 54,264 masks are admissible, with no square conflicts. The literal clean-pentagon count agrees with the original pinned row including zero-mark rows. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), with its triangle-containing application [5fbe206](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md), forbids two interior marks or an interior side i with spokes i, i+1 or i+3. Exact conflict DP recounts the entire literal allowed set, and every enumerated projected-admitted mask separately passes a direct literal gate predicate.
3. Actual pentagons and hexagons are found with a least-edge path search, and each candidate is checked for chordlessness, distinct exterior neighbors and connected exterior. Apply [old clean hex](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) before [pure-four hex](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). The actual verdicts are mapped to original core edge IDs, and exact per-row and block counts and folds agree with the prior projections. Commitments audit the replay; the proof relies on literal geometry and verified matchings, not collision resistance of the folds. An independent minimum-vertex ring oracle and raw filtering for all 54,264 six-sets checks two fixed active types per block (first and midpoint), producing 36 fixed audits and 1,953,504 raw mask checks. No entire raw stratum was scanned.
4. Every remaining direct mask produces eight disjoint edges of the actual 28-vertex graph. An independent fresh adjacency reconstruction checks all eight edges and 16 distinct endpoints and that the induced edges, counting every edge, equal 16 minus the number of induced components. Therefore they form an acyclic matching. A separate literal edge-list DSU verifies the first witness per direct type and periodic direct indices (multiples of 4,093), counting overlaps once: 1,192 DSU checks. No fallback or unresolved mask occurred; exact per-row, per-block, memory and runtime caps would fail closed.

| Pack | New types | Active | Literal masks | Old | Pure | Direct newly witnessed |
|---|---:|---:|---:|---:|---:|---:|
| 0 excluding legacy ordinal 0 | 383 | 382 | 1,109,261 | 1,025,270 | 15,508 | 68,483 |
| 77 | 310 | 310 | 1,929,412 | 1,845,118 | 20,076 | 64,218 |
| 155 | 348 | 341 | 1,478,790 | 1,345,104 | 21,825 | 111,861 |
| 233 | 115 | 115 | 1,955,235 | 1,922,455 | 3,434 | 29,346 |
| New | 1,156 | 1,148 | 6,472,698 | 6,137,947 | 60,843 | **273,908** |
| Prior ordinal 0 | 1 | 1 | 54 | 46 | 0 | 8 prior |
| Exact pilot union | 1,157 | 1,149 | 6,472,752 | 6,137,993 | 60,843 | **273,916** combined |

The new literal subset contains 52 distinct cores and 66 logical core incidences. Exact maximal logical workloads are 96 types/active, 397,973 actual masks, 47,461 direct and 3,941 direct/type. Prior immutable row caps are tighter. The aggregate witnessed 273,908 direct cases in 273,922 greedy attempts; no exact fallback.

## Replay

First run the [projected pilot replay](../../../notes/Fathom-proof-batch-2026-12-08-320utc.md) to reconstruct its input and count directories. P points to that previously verified no-square projected pilot, whose actual worker archives are in inputs-computed-frozen/ (not original row0-containing input drafts). These files are small; the full verifier is 31,783 bytes.

    python3 freeze_nosquare_witness4.py "$P/nosquare-hex4-preflight-final.txt" "$P/nosquare-hex4-final.txt" "$P/nosquare-hex4-receipts-SHA.txt" "$P/inputs-computed-frozen" "$P/counted-final" inputs-regenerated > preflight-replay.txt
    cmp preflight-replay.txt nosquare-witness4-preflight.txt
    g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_nosquare_witness4.cpp -o verify_nosquare_witness4
    python3 run_nosquare_witness4.py ./verify_nosquare_witness4 nosquare-witness4-preflight.txt inputs-regenerated receipts-replay nosquare-witness4-receipts-SHA.txt > replay.txt
    cmp replay.txt nosquare-witness4-final.txt
    diff -r receipts-replay receipts-final

Only one worker at a time, ≤180 MiB address space, 40 CPU seconds and 50 wall seconds per block. Final local replay took 1.017 seconds excluding build/preflight. Every witness regenerates deterministically; the receipt hash list is sufficient for compact audit.

| Stable file | SHA-256 |
|---|---|
| freeze_nosquare_witness4.py | 444f40bf7f0fb4b89091d5931084f90c367085cd9820714a1d6715a2f33ff1a8 |
| nosquare-witness4-preflight.txt | d435f6389e9af1fe84acfe8820a89b65c4f1f7ef6846a5e68b1467165c6a06b7 |
| verify_o22_t2_squarecore_nosquare_witness4.cpp | 479f32b446feb2647667a1db03a160c5e108c37187f50207a5ab4f4a777c7409 |
| run_nosquare_witness4.py | 3c7ef74f8620d9b1e0feb9219a163bb3afa25c864b5a778e8cd2cef26342ef33 |
| nosquare-witness4-receipts-SHA.txt | 1e9466cdc4f0ee9293103ac30eea7705d70b030c4535ddc72d23acf8747ac283 |
| nosquare-witness4-final.txt | a457772b560de84e7870164e24fa197a78b34bd20b221796ff8e10c43596cccb |
The independent root replay rebuilt the executable in a fresh directory, re-extracted all 54 input files, and reproduced all 18 receipts plus the aggregate byte-for-byte. The optional last `diff` command compares a locally retained reference receipt directory; the runner itself checks all 18 published SHA-256 entries.
