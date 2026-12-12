# Rank 18: complete literal witness closure of fixed one-center packs 9–24

## Theorem

For each of the **14,525 fixed types** in packs 9–24, every six-mark decoration has an eight-edge acyclic matching. These are exactly the 128 logical blocks 72–199, with original one-center ordinal interval [8,171,22,698), excluding the two previously settled fan3 expansions at ordinals 12,033 and 16,861, original exact-one IDs 28,100 and 39,662. The type has order-22 cubic seed with two sterile triangles, one surviving expanded square and one chosen core center adjacent to that square. Its order-18 core is simple, cubic, cyclically four-edge connected and square-containing; the chosen vertices are independent. Marks are single subdivisions of six of the 21 eligible seed links. The result does not address any other pack, center geometry, square count, or general rank 18.

The previously verified twelve pack intervals are disjoint from this original ordinal interval. Taking their union yields a fixed 28-pack theorem on **25,411 distinct types**, 37,719,414 literal classifications and **1,844,790** separately checked direct forests. Neither the earlier twelve-pack witnesses nor the two fan3 cases were rerun. The remaining 90,750 one-center types outside these 28 packs are still open in this lane.

## Proof scaffold, geometry and witness verification

* The [core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and [expansion orbit catalogue](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) determine representative identities. Before any witness tests, the freezer requires the previously reviewed projection summary and full preflight and receipt-table hashes; it verifies every frozen row archive and core archive, matches the 128 standalone projected receipts byte-for-byte to slices of their eight-block parent streams, and compares canonical IDs, all pre-counts, and fixed limits. The 384 slice inputs have exact SHA-256 entries in the new small preflight. Exactly the two listed previously solved fan3 rows are absent. The fresh worker checks center-orbit minimality by exact automorphisms, projected core cut class, there is only one surviving square, exactly one adjacent center, and that the second-center geometry is not fan3.
* All 14,525 literal seed graphs are reconstructed, including 673 whose literal post-pentagon predicate admits no mask. The checker independently identifies both triangles, contracts to the original core, and derives the exact 21 sterile-free links. It enumerates literal rings of lengths 4, 5 and 6 by least-edge deletion and checks chordlessness, distinct exterior vertices and exterior connectivity before transferring. The pinned [square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) deletes the inside and the sole eligible opposite-spoke pair constraint gives 11,011 post-square masks per type. The [pentagon rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), with its triangle-containing applicability documented at [5fbe206](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md), forbids pairs of inside edges and inside side i paired with any spoke i, i+1, or i+3. The literal conflict DP recomputes every row, followed by an independent direct literal gate check for all 23,542,633 enumerated six-sets.
* A literal clean hexagon applies either [the old six-port chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) or [the pure-four rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md), with old first. After mapping back to original core edge IDs, each actual verdict agrees with the exact pinned per-row class counts and folded verdict, and all 128 whole-block verdict and manifest folds match. The actual local criteria and explicit direct witnesses prove the theorem, not any assumed collision resistance of the folds. Two fixed active types per logical block are separately audited by minimum-root cycle enumeration and actual raw-mask filtering on all 54,264 six-sets at that type. This gives 256 fixture audits, not a raw scan of the 788,184,600 ambient marks.
* Each direct case yields eight actual edges in the 28-vertex subdivided graph. A fresh, separate adjacency reconstruction checks the eight edges exist, all sixteen endpoints are distinct, and induced-edge count equals sixteen minus the number of induced components, hence a forest. Independent literal-edge-list DSU also checks the first witness of each direct type and direct indices divisible by 4,093, counting overlaps once. The checker enforces exact per-row and block ceilings and exits on any unresolved case, overrun or assertion. All witnesses succeeded; there was zero exact fallback.

| Pack | Types | Active | Literal geometry | Old hex | Pure hex | Fresh direct | Direct types | DSU |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 9 | 908 | 865 | 1,230,371 | 1,154,455 | 22,856 | 53,060 | 766 | 775 |
| 10 | 908 | 855 | 1,113,070 | 1,015,452 | 29,019 | 68,599 | 784 | 798 |
| 11 | 908 | 861 | 1,310,395 | 1,197,294 | 33,296 | 79,805 | 783 | 799 |
| 12 | 908 | 869 | 1,271,633 | 1,178,675 | 27,074 | 65,884 | 779 | 791 |
| 13 | 907 | 865 | 1,468,402 | 1,380,843 | 28,742 | 58,817 | 772 | 782 |
| 14 | 908 | 864 | 1,289,340 | 1,184,396 | 32,359 | 72,585 | 775 | 789 |
| 15 | 908 | 871 | 1,578,143 | 1,456,709 | 37,582 | 83,852 | 792 | 808 |
| 16 | 907 | 846 | 1,591,730 | 1,482,370 | 39,014 | 70,346 | 776 | 788 |
| 17 | 908 | 872 | 1,418,245 | 1,329,946 | 28,237 | 60,062 | 781 | 791 |
| 18 | 907 | 880 | 1,534,549 | 1,427,203 | 28,121 | 79,225 | 778 | 794 |
| 19 | 908 | 852 | 1,401,050 | 1,305,688 | 28,734 | 66,628 | 748 | 760 |
| 20 | 908 | 865 | 1,780,894 | 1,648,578 | 33,819 | 98,497 | 785 | 805 |
| 21 | 908 | 886 | 1,707,082 | 1,587,672 | 39,415 | 79,995 | 821 | 835 |
| 22 | 908 | 866 | 1,168,432 | 1,091,240 | 23,085 | 54,107 | 779 | 787 |
| 23 | 908 | 885 | 2,226,359 | 2,125,315 | 34,009 | 67,035 | 827 | 839 |
| 24 | 908 | 850 | 1,452,938 | 1,347,625 | 30,398 | 74,915 | 768 | 781 |
| New total | 14,525 | 13,852 | 23,542,633 | 21,913,461 | 495,760 | **1,133,412** | 12,514 | 12,722 |
| Prior twelve + new sixteen | 25,411 | 24,082 | 37,719,414 | 35,067,708 | 806,916 | **1,844,790** | 21,637 | 21,965 |

Exact new raw audit count 13,891,584; exact largest logical-block loads are 114 rows/active, 11 core records, 447,511 classifications, 17,813 direct and 3,567 direct at one type. The exact per-type frozen budgets are stronger. The new 128 blocks include 646 distinct cores and 766 block-core incidences. 1,133,465 greedy attempts made 28,282,908 candidate steps and found every witness without using the exhaustive fallback.

## Replay

P is the directory of the separately verified packs 9–24 projected proof and replay artifacts. Use fresh output directories.

    python3 freeze_packs9_24_witness.py "$P/packs9-24-preflight-final.txt" "$P/packs9-24-final.txt" "$P/packs9-24-receipts-SHA.txt" "$P/inputs-frozen" "$P/counted-final" inputs-regenerated > preflight-replay.txt
    cmp preflight-replay.txt packs9-24-witness-preflight.txt
    g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_onecenter_packs9_24.cpp -o verify_witness_packs9_24
    python3 run_witness_packs9_24.py ./verify_witness_packs9_24 packs9-24-witness-preflight.txt inputs-regenerated receipts-replay packs9-24-witness-receipts-SHA.txt > replay.txt
    cmp replay.txt packs9-24-witness-final.txt
    diff -r receipts-replay receipts-final

One worker at a time, 180 MiB virtual address space, 40 CPU seconds and 50 wall seconds per block. Final replay took about 4.14 seconds here, excluding compile and preflight. No literal archive of witnesses is necessary: the deterministic worker regenerates and freshly verifies every witness, and the expected hashes bind all 128 exact receipts. The optional build script records the table-and-envelope-only change from the previously independently run packs 1–8 literal verifier.

| Stable file | SHA-256 |
|---|---|
| freeze_packs9_24_witness.py | b48c0b41cf3bbcda00f967b4ebb877274457cfaac795daea79be4ca606af774d |
| packs9-24-witness-preflight.txt | 834d698642a1a774cc7c354972503114f947f50f623dd6a34ea96e416899c4d3 |
| verify_o22_t2_squarecore_exactone_k1_onecenter_packs9_24.cpp | 16de7b38ddcec8aa0bcf7079b2accc7ba3d9f9e416e666bf5884346b365321fe |
| run_witness_packs9_24.py | 0cebd143c62268087386dd2b161abfc064165fbf90f2ba3421499cc494330251 |
| packs9-24-witness-receipts-SHA.txt | f4433de99d34c7905a3426aa246e61f5eb2b2a166adff95936831c994db4ffa1 |
| packs9-24-witness-final.txt | c27a04a8ea241c7c2057323315e35f1a1ddffed4f3f4e6531a74bb8252ad4b05 |
## Independent replay

The root regenerated the exact earlier input bytes, compiled a fresh C++20 verifier and executed the full guarded sequential run in 4.121 seconds. Every individual receipt and the aggregate matched exactly. The shipped runner checks every receipt SHA in the compact manifest; no reference receipt directory is required.
