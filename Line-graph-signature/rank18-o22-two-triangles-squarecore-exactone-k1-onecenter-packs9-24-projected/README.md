# Rank 18 one-center k=1: exact projected counts for fixed packs 9–24

## Statement

Count-only classification of the 16 previously untested packs 9–24, exactly logical blocks 72–199 and original retained-one-center candidate ordinals [8,171,22,698) before deleting fan3. Two known fan3 rows at original ordinals 12,033 and 16,861 (exact-one IDs 28,100 and 39,662) are excluded, preserving all original interval boundaries. The 14,525 remaining types include 13,852 with positive post-pentagon counts. All are order-22 cubic seeds with two sterile triangles, exactly one surviving expanded square, and exactly one center neighboring it in their cyclically four-edge-connected order-18 square-containing cores.

The 23,542,633 retained six-mark projections split into 21,913,461 old legal clean-hex transfers, 495,760 pure-four clean-hex transfers, and **1,133,412 exact still-unsearched direct obligations** (12,514 types). The last number is not a witness theorem. This run performed no literal expanded seed construction or matching search and no work on another pack or center stratum. Twelve earlier disjoint packs already had literal witness closure; under the same table, 90,750 retained one-center types and their 152,682,512 post-pentagon projections remain outside those earlier packs and the present projection. The full rank-18 theorem remains open.

## Why the projection is exact

The [core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and [canonical center-pair expansion catalogue](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) fix the representative labels. The byte comparison is against the immutable packed plan SHA-256 71d46aa9d7968091d2ad93da3af5d46002e9b9cf9ff5de6ceac033b3db319517 and the upstream row and exclusion files. The selector streams the original counting file once, records only this exact ordinal interval, and checks the row and core archive hashes at each logical block and pack. Every worker receives only its pinned core slice (at most 62 records). It checks cubic simplicity, core triangle-free and cut class, exact automorphism-minimal center pair, the sole surviving square and its four distinct exterior vertices, the one-center geometry, and non-fan3 geometry. Each row marks only its 21 eligible, unmodified nonsterile core links.

A clean expanded ring of length 4–6 cannot pass through a sterile triangle: if it uses one internal triangle edge then the third corner repeats as an outside neighbor; two internal triangle edges give a chord. A triangle corner has only one outside link, so it cannot lie on a ring without a triangle edge. Such a ring must project to an induced ring avoiding both centers, with connected outside and no repeated outside vertex other than a chosen center. Different outside incidences at one of those centers split into distinct corners, and expanding or contracting two triangles lying entirely in the exterior preserves its connectivity. Those requirements are also sufficient.

The pinned [square](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [clean-pentagon](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) gates are the same as used previously with sterile triangles elsewhere, documented in [5fbe206](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md). The square deletes four inside links with precisely one eligible opposite-spoke conflict, leaving the exact 11,011 post-square possibilities for each row. The clean pentagon prohibits two inside links or inside side i with any of spokes i, i+1 or i+3. The fixed-size conflict DP is evaluated afresh on every row, then the ordered recursion enumerates each allowed six-set once. Every emitted mask independently rechecks weight, allowed link IDs, and absence of a conflict. No full raw scan of all 788,184,600 raw masks was performed.

The [old clean-hex chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) tests the exact internal mask with permissible subsets of marked eligible spokes, and its accepted cases take precedence over the [pure-four chart](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). The third branch exactly records the complement of those two classes. Every logical receipt contains input and manifest folds, ordered verdict folds per row and per block, and exact class totals. All 128 logical and 16 pack receipts are individually SHA-bound. A fold is a replay commitment, not the correctness argument.

## Results and envelopes

| Pack | Types | Active | Post-pentagon | Old hex | Pure hex | Direct unsearched | Direct-active types |
|---|---:|---:|---:|---:|---:|---:|---:|
| 9 | 908 | 865 | 1,230,371 | 1,154,455 | 22,856 | 53,060 | 766 |
| 10 | 908 | 855 | 1,113,070 | 1,015,452 | 29,019 | 68,599 | 784 |
| 11 | 908 | 861 | 1,310,395 | 1,197,294 | 33,296 | 79,805 | 783 |
| 12 | 908 | 869 | 1,271,633 | 1,178,675 | 27,074 | 65,884 | 779 |
| 13 | 907 | 865 | 1,468,402 | 1,380,843 | 28,742 | 58,817 | 772 |
| 14 | 908 | 864 | 1,289,340 | 1,184,396 | 32,359 | 72,585 | 775 |
| 15 | 908 | 871 | 1,578,143 | 1,456,709 | 37,582 | 83,852 | 792 |
| 16 | 907 | 846 | 1,591,730 | 1,482,370 | 39,014 | 70,346 | 776 |
| 17 | 908 | 872 | 1,418,245 | 1,329,946 | 28,237 | 60,062 | 781 |
| 18 | 907 | 880 | 1,534,549 | 1,427,203 | 28,121 | 79,225 | 778 |
| 19 | 908 | 852 | 1,401,050 | 1,305,688 | 28,734 | 66,628 | 748 |
| 20 | 908 | 865 | 1,780,894 | 1,648,578 | 33,819 | 98,497 | 785 |
| 21 | 908 | 886 | 1,707,082 | 1,587,672 | 39,415 | 79,995 | 821 |
| 22 | 908 | 866 | 1,168,432 | 1,091,240 | 23,085 | 54,107 | 779 |
| 23 | 908 | 885 | 2,226,359 | 2,125,315 | 34,009 | 67,035 | 827 |
| 24 | 908 | 850 | 1,452,938 | 1,347,625 | 30,398 | 74,915 | 768 |
| Total | 14,525 | 13,852 | 23,542,633 | 21,913,461 | 495,760 | 1,133,412 | 12,514 |

Per pack maximum 908 rows, 886 active, 2,226,359 projections, and 62 core records. Per logical block maximum 114 rows/active, 447,511 projections (logical 130), 17,813 direct (logical 123), 11 logical core records and at most 3,567 direct/type. Per type there are at most 11,011 projections; the exact pre-type counts are stronger. Total 660 pack-core incidences and 623,902 fixed-weight DP calls. One possible smallest-direct audit block, not run here, would be logical 75 with 114 types, 107 active, 60,693 projections and 2,196 direct on 86 types, maximum 204 direct/type.

## Replay

Run from the package. CORES, COUNTS, OPPOSITE, DISCOVERY and PLAN are respectively smoothing-child-complete-final.txt, exactone-count-final.txt, exactone-k1-opposite-selector-final.txt, exactone-k1-onecenter-discovery-final.txt, and exactone-k1-onecenter-packed-plan-final.txt, with original paths or trusted supplied copies.

    python3 freeze_packs9_24.py CORES COUNTS OPPOSITE DISCOVERY PLAN regenerated-inputs > preflight-replay.txt
    cmp preflight-replay.txt packs9-24-preflight-final.txt
    g++ -std=c++20 -O3 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k1_onecenter_packs9_24.cpp -o count_packs9_24
    python3 run_packs9_24.py ./count_packs9_24 packs9-24-preflight-final.txt regenerated-inputs regenerated-output packs9-24-receipts-SHA.txt > replay.txt
    cmp replay.txt packs9-24-final.txt
    diff -r regenerated-output counted-final

One worker at a time, with 180 MiB address space, 40 CPU seconds and 50 wall seconds per pack. Final local count replay was 1.48 seconds before build and preflight. The optional provenance builder changes only the fixed plan tables and ceilings in the previously verified count worker.

| Stable file | SHA-256 |
|---|---|
| freeze_packs9_24.py | 0e906bc24f558739a59822ef8bf522cbce1b6896893e238a4e1aef1a09cff12a |
| packs9-24-preflight-final.txt | 2407d9c68511f3956209b9d29412b8efa94e45f8e7e5601f370684775f36f815 |
| count_o22_t2_squarecore_exactone_k1_onecenter_packs9_24.cpp | e96872a71672c08c84d9744d967a0fc332ccf2d1914aab66b9d199997a143f39 |
| run_packs9_24.py | e50e946cea762e478c0c6443e58d3718d2b4f852dec2d9d3c688e1a3e484c9d7 |
| packs9-24-receipts-SHA.txt | 2515373debb123ee4f53553dbfa3d772af1b4bab13d50ebaa46e076bea5524b8 |
| packs9-24-final.txt | 54b52ee25c96e1fd9e5cc2ac771e357cb9fa0e8fc4370b3d343f8d26dc7d2986 |
## Independent replay

The root regenerated the exact input bytes and used a fresh C++20 build. All 144 generated receipts and the aggregate matched byte-for-byte in 1.561 seconds, excluding building. This compact bundle includes the receipt SHA manifest; the runner validates every result against it, without needing a reference receipt directory.
