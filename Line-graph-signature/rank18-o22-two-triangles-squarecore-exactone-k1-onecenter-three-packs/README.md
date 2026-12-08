# Rank 18: witness closure of three more fixed one-center packs

## Claim

Every six-mark decoration on each of **2,721 fixed types** in projected packs **0, 32 and 96** has an eight-edge acyclic matching. These are the original one-center ordinal intervals [0,907), [29,054,29,961), and [87,162,88,069). They are the 24 logical blocks 0–7, 256–263, and 768–775, not an interval filling their gaps. Their unmarked cubic seeds have order 22, exactly two sterile triangles and exactly one surviving expanded square, with exactly one chosen center among the outer neighbors of that square in their order-18 cores. The core is simple, cubic, cyclically four-edge-connected and has at least one square. The two distinguished vertices, expanded into triangles, are independent. None of these types belongs to the fan3 subcase.

This run did not execute prior pack 64, any unprojected pack, or any fan3 fixture. Combined with the separate verified pack-64 proof, the four originally projected packs now have actual witness closure on **3,628 distinct types**, including 3,408 active types: 4,364,973 literal geometry decisions and 261,622 direct forests. Neither this combined fixed sample nor the new three-pack theorem settles the remaining 112,533 retained one-center types, other center strata, other square counts, or rank 18 overall.

## Proof and exact checks

1. Core and pair representatives are the previously certified [35adaa4 core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and [a245722 expansion catalogue](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The freezing script requires hash-pinned original plan and projected summary files, then SHA-checks the three original packed pre-row, core, and projected output streams. It matches each logical slice to the existing per-block SHA from that earlier stage, and also verifies exact block boundaries, row correspondence, and core selection. The old pack-64 **row bytes only** are checked in the freezing pass, to assert that the union of all four sets of original IDs is disjoint; no verifier is run for those rows. All 72 new input objects (three per block) are fixed before any witness computation. The new literal checker also verifies that each center pair is minimum in its exact automorphism orbit and independently disallows fan3 at the one-center detection.
2. Rebuild every literal order-22 seed, including the 175 post-pentagon zero types, rediscover both triangles, contract them back, and recover the exact 21 eligible links. For every literal ring of length 4, 5 or 6, use least-edge deletion followed by an actual simple path search, and test inducedness, distinct outside neighbors, and exterior connectivity. Use only the pinned [square gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [clean-pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), with the triangle-containing pentagon application anchored at [5fbe206](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md). Four square links are deleted and just one opposite-spoke conflict remains among 17 eligible links. The square count is binomial(17,6) minus binomial(15,4) equals 11,011 per type. The clean pentagon forbids two inside marks or the pairing of inside side i with spoke i, i+1, or i+3. Binary independent-set recursion on the fixed-weight link-conflict graph enumerates every retained six-set, with an independent literal check of both gates on all 2,940,185 enumerated sets. The two fixed active types first and at floor(active/2) per block are audited by an independent cycle routine and every one of their 54,264 raw masks; 48 audits total, not a 147,652,344-mask raw global scan.
3. The actual hexagon chart checks existing [old clean-hex](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md), then [pure-four clean-hex](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) transfers, testing geometry on the literal expanded seed. The result maps actual eligible edges back to core IDs. All 2,721 rows agree with pinned projected old/pure/direct counts and per-row folds, and all 24 whole-block folds match. The transfers and direct witness checks give the proof; folds help audit the independent replay and are not assumed collision-free.
4. Where no transfer discharges a mask, generate eight edges, reconstruct an independent adjacency from the literal seed and its six subdivisions, and verify the edges exist and have 16 distinct endpoints. Count all induced edges and components on those endpoints to confirm that edges equals 16 minus components, proving acyclicity. An independent literal edge-list DSU tests the first direct witness at each type and indices divisible by 4,093, counting overlaps once. Every cap overrun, missing witness, or mismatch fails closed. The deterministic run needed 192,400 greedy passes for the 192,386 direct cases, without exact-search fallback.

| Pack | Types | Active | Literal post-pentagon | Old hex | Pure hex | Fresh direct | Direct types | DSU audits | Raw audits |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 907 | 839 | 791,588 | 722,775 | 22,503 | 46,310 | 722 | 728 | 868,224 |
| 32 | 907 | 852 | 1,055,615 | 961,678 | 25,970 | 67,967 | 770 | 782 | 868,224 |
| 96 | 907 | 855 | 1,092,982 | 980,725 | 34,148 | 78,109 | 779 | 793 | 868,224 |
| New total | 2,721 | 2,546 | 2,940,185 | 2,665,178 | 82,621 | 192,386 | 2,271 | 2,303 | 2,604,672 |
| Four-pack union (includes prior 64) | 3,628 | 3,408 | 4,364,973 | 3,987,221 | 116,130 | 261,622 | 3,044 | 3,089 | 3,472,896 |

Actual largest logical-block load was 194,255 projections (less than the fixed ceiling 347,018), 18,709 direct, 3,354 direct at one type, 114 rows and 13 core records. The per-type freezes are strictly exact, not merely these ceilings.

## Reproduction

The earlier packed projection artifacts are the only regeneration prerequisites. No earlier witness checker needs to be executed. Run these from the proof bundle; PLAN and PROJECTED_SUMMARY identify the pinned original planning and projected-count receipts, and PACKED_OUTPUT is the previous projected checked-output directory. Alternatively use the already extracted inputs-frozen directory. For clean directory names:

    python3 freeze_three_packs.py PLAN PROJECTED_SUMMARY PACKED_OUTPUT inputs-regenerated > inputs-replay.txt
    cmp inputs-replay.txt three-packs-frozen-final.txt
    g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_onecenter_three_packs.cpp -o verify_three_packs
    python3 run_three_packs.py ./verify_three_packs three-packs-frozen-final.txt inputs-regenerated receipts-replay three-packs-witness-SHA.txt > replay.txt
    cmp replay.txt three-packs-final.txt

One worker at a time; resource limits are 180 MiB address space, 40 CPU seconds, and 50 wall seconds per logical block. Complete final witness processing was about 0.76 seconds in this environment, excluding build. The C++ source is self-contained; its short build-provenance script shows the only changes from the prior validated literal pack-64 checker: the fixed 24-row table and matching envelope sizes.

| Artifact | SHA-256 |
|---|---|
| freeze_three_packs.py | ff417aa93d22bd90682caba36cb6fcbb4e2e34d4306c09d7e384bf5cb13b1255 |
| three-packs-frozen-final.txt | fa04caccc7086c86fb3c57547f55538d7dc691d739a2f8aa9e48fc1ac5667e1b |
| verify_o22_t2_squarecore_exactone_k1_onecenter_three_packs.cpp | 5533caf00cbd7ff426bb6db4702d91a403f8dbf78813b636a728c373f03ec5a7 |
| run_three_packs.py | 42e30ad9cb828cb3d15ce6dbc547c4959de1e3884a61244d1fe984f2a302c117 |
| three-packs-witness-SHA.txt | 8abccf36d96dac23d678129fdf7701d20325d99e11108987b79545011a2be857 |
| three-packs-final.txt | 977fe0d3c18a2a370dab90c00661b336db151067777c8511aa27b9a8c5def4be |

This compact package keeps the source, freeze/runner, complete pre-input hash manifest, expected output SHA manifest, and aggregate. The runner checks the freshly generated per-block receipt hashes; a separate reference receipt directory is not required. The extracted input and per-block receipt bytes can be regenerated from the earlier projection under those exact hashes.
## Independent replay

The pinned earlier count run reproduced every frozen input byte. A fresh C++20 build reran all 24 blocks in 0.714 s and reproduced every individual receipt and the aggregate exactly. The pinned projected count package and proof of pack 64 are in sibling directories.
