# Complete exactly-three expanded-square stratum at rank 18

## Theorem and scope

Let J be a simple cyclically-four-edge-connected cubic order-18 core of girth exactly four. Expand two independent vertices into triangles, attaching their three old incident edges bijectively to the triangle ports. The ordinary order of the seed K is 22. Suppose it has exactly three squares after expansion. Subdivide six distinct eligible links once apiece, where internal triangle links and their spokes are ineligible. **Every resulting graph has an eight-edge acyclic matching** (the sixteen matched endpoints induce a forest).

This covers all 57,448 exactly-three-square types of the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The other 565,049 census types, other core girths, ordinary orders, or triangle counts are outside scope. This is not unrestricted rank 18. The expanded seed has exactly two triangles and therefore does not have girth four.

## Proof and certificate

The [pinned order-18 catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) exhausts all 5,646 eligible cores by exact adjacency equality. Expansion has exactly the two designated triangles; seed isomorphisms are precisely the isomorphisms of core and unordered distinguished center pair, with the port map forced. A core square survives exactly when it avoids both centers: a square meeting an expanded triangle would shorten to a cycle below core girth four. The census orders the exact automorphism pair representatives. Every marking on each fixed representative is covered, not just a sample or a marking quotient.

The surviving squares meet all hypotheses of the [square port rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md). They are induced; a repeated adjacent exterior neighbor would force a triangle meeting the square, and an opposite repeated neighbor would give a five-vertex nontrivial 3-cut. The only such cuts of the expansion are its designated triangle sides, and four spokes cannot support two exterior components. The [pentagon comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) applies only to clean induced pentagons; its internal/internal and internal/spoke conditions become exact conflict pairs. The square rule deletes all square interiors from the eligibility domain and bans opposite marked spokes. Exact inclusion/exclusion recursively counts independent six-sets on the remaining links, excluding a link or selecting it and removing its neighbors. It uses a binomial count at a conflict-free leaf.

For projected hexagon geometry, one triangle edge on a cycle exposes the same exterior triangle vertex at both ends, and a two-edge path leaves a chord. Therefore a clean induced hexagon comes from a core cycle avoiding the centers. Its exterior connectivity is preserved when contracting exterior triangles, and a repeated core exterior neighbor is allowed only if it is a chosen center, since its expansion splits the ports. Apply the [old clean hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md), matching exact internal marks and a subset of the marked spokes, before the [pure four-plus mark rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). The earlier count-only certificate enumerates each post-pentagon six-set once in increasing link order, binding every row and prior pilot with its count and mask-verdict fold. All four local comparisons transfer an eight-edge matching under their checked hypotheses.

The witness pass independently builds literal expanded graphs for all 44,096 post-pentagon-active rows. It checks the exact contraction, both triangles and markable links, enumerates actual cycles by least-edge closing paths, and rebuilds the square/pentagon conflict graph. Every literal post-pentagon mask is checked against actual gates, and the row counts and mask/decision fold must reproduce the projected manifest. The 13,352 zero post-pentagon rows were already proved by the symbolic reductions and need no witnesses. At two fixed active types per block, a second cycle enumerator, literal cut deletion, and direct raw-mask decisions also check all gates. For an admitted mask, independently reconstruct all edges after subdivision, check eight real distinct edges with sixteen distinct endpoints, and count **all** edges induced by these endpoints. They form a forest exactly when the induced edge count is sixteen minus the number of induced components. A separate literal-edge DSU checks the first witness on each directly active type and separated fixed witness indices. A cap, inconsistent row/geometry, or missing witness aborts.

| Stage | Placements |
| --- | ---: |
| Raw cardinality, not scanned | 3,117,358,272 |
| After squares | 6,460,054 |
| After clean pentagons, independently replayed on expanded graphs | 3,018,216 |
| Old clean hex discharges | 1,608,724 |
| Pure clean hex discharges after old chart | 307,970 |
| Direct acyclic matching witnesses freshly checked | **1,101,522** |

Thus each case is a proved transfer or a directly verified matching. There are 32,779 types with direct checks, 33,028 additional DSU audits, 3,472,896 raw mask checks confined to 64 prescribed audit types, 1,101,654 greedy calls and 31,482,302 examined edges. No exact fallback or fallback node occurred.

## Pinned replay

Partition by the 32 disjoint half-open intervals with endpoints floor(j*57448/32). Blocks 0, 8, 16, 24 are the [separately frozen four receipts](witness-four.md). All other 28 run one by one. The driver hashes the prior complete manifest and block bounds, confirms every interval's exact row SHA and counts, rejects duplicate or overlapping/gapped intervals and output receipt collisions, and requires all 32 valid receipts before its aggregate check. Per block, the exact limits never exceed 1,480 actual expansions, 147,534 post-pentagon and 51,473 direct cases (462 per type), 108,528 literal masks, four million DP calls and two million fallback nodes. Resource caps: 130,000 KiB address space, 45 CPU and 55 wall seconds per process. Observed remainder wall time 4.645 seconds after compilation.

Inputs: complete core output cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084; [count-only](hex-count.md) exactthree-hex-manifest-final.txt SHA-256 5f5f90703a63b6fb7955d53e4c4f6ee5e2cb0cd69e0729dcb56a55f52929c270; exactthree-block-bounds-final.txt SHA-256 9f7865c227b82a7b3ad06bb495a1e4d10bc46805a30db8c1a22d3fd4ce255cc9.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactthree_witness4.cpp -o verify_o22_t2_squarecore_exactthree_witness4
bash run_exactthree_witness4.sh cores.txt exactthree-hex-manifest-final.txt
mkdir frozen-four
for j in 0 8 16 24; do cp "exactthree-witness-block-$j-final.txt" frozen-four/; done
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactthree_witness_rest.cpp -o verify_o22_t2_squarecore_exactthree_witness_rest
python3 run_exactthree_witness_rest.py cores.txt exactthree-hex-manifest-final.txt exactthree-block-bounds-final.txt frozen-four fresh-empty-output ./verify_o22_t2_squarecore_exactthree_witness_rest > exactthree-witness-full-final.txt
sha256sum exactthree-witness-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exactthree_witness4.cpp | 47b78d5d267b36fbf95b0fb340726d72021253f27da79f0fa01e705b34943a7f |
| run_exactthree_witness4.sh | 314343a4ee0e6a5f7621a3d6d33c06ff6580ad2ddcdffb3debf249cb74f5ad58 |
| Frozen receipt block 0 | 92dd294ce27dcb71acf6c0b664eec0ecf182b039093ba702475fb8eeace99d6c |
| Frozen receipt block 8 | b82e73c60f7a402ec393ad0a2d47c0e0c686de274ce96f38ca666de6a0f5fbcc |
| Frozen receipt block 16 | ee06571cbaa63167a34d026504f2346717d3adc038d166d077e25d0c44a8b66c |
| Frozen receipt block 24 | cf3732a2657f004c51c6c03be5c77bf76114c348a70d2ec82b68eedf3570b7fe |
| verify_o22_t2_squarecore_exactthree_witness_rest.cpp | d67fc1d0611a98f87966196b2de22f450cfd475becf852c5660856e70d407425 |
| run_exactthree_witness_rest.py | 9cfc85ee5c80610e9a7c5f2069a3975f45cc085378346cb170f8378b1b8fd4bc |
| exactthree-witness-full-final.txt | 39170d30d48d47aa4e3645b8276592210fcdda0ec1d775b9b32fd6f56dba5a84 |

The aggregate includes each of the 32 receipt hashes and both its actual verdict fold and exact witness fold. Full row streams and fresh individual receipts can be regenerated rather than committed.
