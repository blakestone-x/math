# Complete k=0 exactly-one-surviving-square stratum at rank 18

## Theorem and scope

Start with a simple cyclically-four-edge-connected cubic order-18 core J of girth exactly four. Expand two independent centers to sterile triangles to obtain an ordinary-order-22 seed K. A sterile triangle has no subdivision on its links or spokes. Require exactly one surviving square in K, and require **neither pair of opposite square spokes to have both links eligible** (the k=0 condition). Mark six distinct eligible links and subdivide each once. **Every resulting graph has an eight-edge acyclic matching:** the sixteen endpoints of the matching induce a forest.

This exhausts the 8,412 k=0 types of the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The 262,484 k=1/2 types with exactly one surviving square, other triangle counts, other ranks and orders, and unrestricted rank 18 are outside this theorem. The expanded seed has exactly two triangles and hence does not have girth four.

## Geometry and certificate

The [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) exhausts the eligible cores by exact adjacency equality. Expansion isomorphisms are precisely the core isomorphisms preserving the unordered distinguished pair, since the only two triangles contract to those centers and each exterior link fixes its port. The pinned minimum pair of each automorphism orbit therefore orders the unmarked types. All placements of six marks on each representative are covered, not just a mark quotient.

An expanded square cannot meet a designated triangle: contraction would shorten the square below core girth four. Thus the surviving square is a core square avoiding the two centers. Its four exterior neighbors are distinct: a repeat at adjacent positions makes a triangle touching the square, and a repeat at opposite positions makes a forbidden five-vertex 3-cut shore. The four spokes cannot feed two disjoint exterior components, each requiring at least three spokes. Expansion preserves this clean geometry. The spoke at an exterior center is ineligible. With two opposite pairs, k=0 requires one center in each pair, exactly the outside neighbors of two adjacent square vertices. The [square transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges an interior mark or opposite marked spokes. Delete its four interiors; both opposite-spoke restrictions are then already satisfied and choose(17,6)=12,376 survive per type.

Use the [clean pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) only on clean induced pentagons of the expansion. Its internal pair and internal/spoke exclusions define a conflict graph on eligible links. Choosing the next link in increasing index order and removing its conflict neighbors generates the exact independent six-sets. A clean expanded hexagon cannot use triangle edges: a one-link visit gives a repeated exterior neighbor and two links leave a chord. It is precisely an induced core hexagon avoiding the centers, with connected exterior and every repeated exterior core neighbor split by expansion at a center. This permits the prior projected classification. The [old hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) requires the exact listed internal mask and a subset of actual marked spokes. If it does not apply, use the [pure four-plus mark rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) on the same clean geometry. No extra square-plus-triangles transfer is assumed.

The literal witness stage independently constructs the two actual triangles and checks exact core contraction, eligible set, square vertex set, actual adjacent sterile ports and the resulting empty square conflict graph. It enumerates actual expanded rings by deleting each least-index edge and finding higher-index closing paths. Rebuild the actual square/pentagon gates, enumerate every actual post-pentagon mask, run the hexagon gates on those actual rings, translate the masks back to core indices, and require each exact type's counts and mask/decision fold to match its immutable count receipt. The symbolic square/pentagon reductions already prove zero rows; those need no expanded witness check. At the first and midpoint active type in every block, a different minimum-vertex ring enumeration, literal cut deletion and direct raw-mask gate checks supplement the proof.

For every directly admitted mask, independently reconstruct all links of the subdivided graph afresh. Check that eight selected edges really exist, that their sixteen endpoints are distinct, and that **all edges induced by those endpoints** number exactly sixteen minus the number of induced components. This certifies a forest. Additional literal-edge union-find repeats the check at every first directly active type and separated predetermined witness indices. A missing witness, cap or disagreement aborts rather than standing as a counterexample or successful case.

| Stage | Placements |
| --- | ---: |
| Raw cardinality, not scanned | 456,468,768 |
| After square gate | 104,106,912 |
| After clean pentagons, literal geometry replayed | 4,865,372 |
| Old clean hexagon discharges | 4,773,708 |
| Pure clean hexagon discharges after old chart | 34,380 |
| Direct eight-edge acyclic matching witnesses freshly verified | **57,284** |

The complete proof includes 8,412 types, 6,921 actual expansions, 4,704 directly active types, 4,704 extra DSU audits, 3,472,896 literal raw-mask checks on 64 fixed audit types, 57,291 greedy trials, and 1,436,426 examined edges. No fallback or exact node occurred. Each placement is a proven transfer or a verified induced-forest matching.

## Exact replay

The frozen 32 disjoint intervals are [floor(j*8412/32),floor((j+1)*8412/32)). The 4 earlier witness receipts (0,8,16,24) are used read-only, and the remaining 28 are run sequentially. The hash-bound complete count aggregate pins all individual count receipt hashes. Original type ordinals are strictly increasing, and the driver also checks the exact ordinal partition for gaps, duplicates and overlaps. It accepts only validated row/block budgets and complete coverage. Per block: maxima 231 actual expansions, 257,602 actual post-pentagon verdict checks, 2,679 direct witnesses, 487 direct per type, 108,528 literal mask audits, four million symbolic calls, and two million exact search nodes. Exact per-row pre-hex caps never exceed 12,376. One worker, 180 MiB virtual memory / 40 CPU / 50 wall seconds. Final replay 1.176 seconds excluding compilation; all receipts byte-identical to the first completed run.

Inputs: complete cores.txt, SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084; sibling exactone-k0-hex-full-final.txt, SHA-256 8ba6c7d4648166f5e72acfcec57a3d8ecd74c6e2fe807bf1c1df4335a157a8cf. The sibling count pilot, complete count and witness pilot generate respectively frozen-four-count, remaining-count and frozen-four-witness. The driver verifies individual count receipt SHAs against the complete count aggregate and earlier witness receipt SHAs directly.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k0_witness_rest.cpp -o verify_o22_t2_squarecore_exactone_k0_witness_rest
(ulimit -Sv 184320; python3 run_exactone_k0_witness_rest.py cores.txt exactone-k0-hex-full-final.txt frozen-four-count remaining-count frozen-four-witness fresh-empty-dir ./verify_o22_t2_squarecore_exactone_k0_witness_rest > exactone-k0-witness-full-final.txt)
sha256sum exactone-k0-witness-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exactone_k0_witness_rest.cpp | 7e7104ffb807ada1cb48e2e68e2a508906593e2760a011b0e538b2cf2ff7dc20 |
| run_exactone_k0_witness_rest.py | 79d9ff6c64b9b2e7b534f861b061bbf4148cb1f773e03c225c376339c2a02577 |
| exactone-k0-witness-full-final.txt | f1da8f2f5b74c7c35b1e8d43947bf8d7589b1130a6a7d36c9fd530b3ac7fe0c4 |
| Frozen witness block 0 | 4ddb5398eda972874d7f59da389149623745f3c87363b5f9622e8f26cc3445e4 |
| Frozen witness block 8 | 540034a715692da200ba354f2a2e1288ff6e18369c7c24b3387970123cdbc4c2 |
| Frozen witness block 16 | f041df22b09e7d0a04a745eaa5963f7b74367f12ce90fb5af086168ec31001db |
| Frozen witness block 24 | b39ecf12d52c85052818790de341382eb0975c51a8de921d5f2655f6a0102f6e |

The frozen-four checker SHA is 5b4a9871cd3ba473ba614c90ae3280c81f7f57f676be497e3578f7f97c401e98, runner c9a567c8a825506c66b56ebbb828812a5021f4c7f88e8048e147950076f078ab and aggregate 887548d953ba25f1c8757c25053bf295292450fc931ed7d5ac8fb9f3a6ff6892. The combined receipt includes exact witness and geometry folds and stdout SHA for every block; large streamed receipts are regenerable.
