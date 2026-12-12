# Actual witness closure of four fixed exact-one k=0 blocks

In the [pinned two-sterile-triangle square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), expand two independent centers of a simple cyclically-four-edge-connected cubic order-18 core of girth four. This produces ordinary order 22 and two sterile triangles, meaning no unit lies on a triangle link or spoke. Require exactly one surviving expanded square, with both pairs of opposite square spokes each containing an ineligible link (k=0). Choose six distinct eligible links to subdivide once. **Every such marking has an eight-edge acyclic matching on the 1,048 types in fixed blocks 0,8,16,24.** This is just those four disjoint intervals of the 8,412 types in k=0, not the other 7,364 types or any k=1/2 families.

## Geometry, literal replay and matching certification

The [fixed immutable core list](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and the exact center-orbit representatives give the ordinary order 22 types. The surviving square avoids the two triangles: a visit to a triangle would project it to a cycle shorter than core girth four. Its distinct outside neighbors and the two available centers mean k=0 precisely when the centers are outside neighbors of two adjacent consecutive square vertices. The [square transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) deletes all four square interiors; the adjacent forbidden spokes remove both opposite-spoke conflicts. Thus there are choose(17,6)=12,376 post-square placements per type. Then the [clean pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) gives an exact conflict graph. Clean hexagon gates use the pinned [old chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) before the [pure four-plus internal rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). No extra square-plus-triangles transfer is assumed.

The proof uses the earlier geometric projection counts only as an exact receipt. The witness verifier constructs the actual marked geometry on each post-pentagon-active type: actual sterile triangle adjacency and contraction, exact link eligibility, the actual unique clean square and its distinct outside neighbors, and the actual triangle-port incidences at adjacent square positions. It derives actual clean rings by least-edge enumeration and independently verifies that the square-conflict graph on the 17 allowed links is empty. It then computes all clean-pentagon conflicts and enumerates each literal surviving six-set. All row counts and actual mask/hex-verdict folds match the frozen projected receipts in inherited core link order. Zero post-pentagon rows are already discharged by the earlier exact symbolic square/pentagon theorem.

For each remaining case, independently rebuild the fully subdivided graph, verify the eight witness edges exist and have sixteen distinct endpoints, then count all edges induced by those endpoints. This is a forest exactly when the induced count is sixteen minus the induced component count. The first witness per directly active type and predetermined dispersed indices also undergo literal-edge DSU verification. Each block includes two fixed literal audit types (indices 0 and floor(active/2) among the active ones), where an independent minimum-vertex ring DFS, literal cut deletion, and direct raw mask predicates check every gate. A missing witness, cap or inconsistency aborts, never certifies a negative result.

| Block | Types | Actual expansions | Post-pentagon decisions | Old hex | Pure hex | Direct verified |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 262 | 219 | 91,354 | 88,815 | 1,079 | 1,460 |
| 8 | 262 | 217 | 187,333 | 185,122 | 722 | 1,489 |
| 16 | 262 | 216 | 135,559 | 133,277 | 993 | 1,289 |
| 24 | 262 | 209 | 168,943 | 165,718 | 1,091 | 2,134 |
| **Total** | **1,048** | **861** | **583,189** | **572,932** | **3,885** | **6,372** |

Thus the transfers and explicit matches together certify these 1,048 types. There are 568 DSU audits, 434,112 raw mask checks confined to 8 fixed audit types, 6,372 greedy trials and 158,699 examined edges, with zero fallback/exact nodes. Witness digest sequence b0e588044c67ba18, 343f522b24a2b4c6, 58176b7705cfef70, 265cbb7606bdf85d. No wider k=0 case was run; 50,912 other direct obligations remain outside this package. All k=1/2 remain untouched by this witness stage.

## Replay

Input cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, and the sibling frozen projected count directory (four hashes below).

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k0_witness4.cpp -o verify_o22_t2_squarecore_exactone_k0_witness4
bash run_exactone_k0_witness4.sh cores.txt frozen-k0-count-dir fresh-output-dir > exactone-k0-witness4-final.txt
sha256sum exactone-k0-witness4-final.txt
```

One process, 180 MiB, 40 CPU and 50 wall seconds, at most 219 actual expansions / 187,333 post-pentagon checks / 2,134 direct checks per block, 265 maximum direct per type, 108,528 literal audit masks per block and full exact authoritative per-row/per-block counts checked. Observed final replay 0.200 seconds after compilation.

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exactone_k0_witness4.cpp | 5b4a9871cd3ba473ba614c90ae3280c81f7f57f676be497e3578f7f97c401e98 |
| run_exactone_k0_witness4.sh | c9a567c8a825506c66b56ebbb828812a5021f4c7f88e8048e147950076f078ab |
| exactone-k0-witness4-final.txt | 887548d953ba25f1c8757c25053bf295292450fc931ed7d5ac8fb9f3a6ff6892 |
| Block 0 projected input | 00137064aae1e35da6c768765f376e8bb95b55c7065cf90f484f8e5133db8bfa |
| Block 8 projected input | 325d8e4f67c013004e910886d189a6c3610c38414735f2da7e41fd0e77beb330 |
| Block 16 projected input | 53a07fa97e4c148db056d1e0ce3fca09fff213bc95c4f42a5e96850a8effbea0 |
| Block 24 projected input | 849db793fe4993303edae01ccb5bd964a9161fa7453342162f8993aa92719a08 |
| Block 0 witness receipt | 4ddb5398eda972874d7f59da389149623745f3c87363b5f9622e8f26cc3445e4 |
| Block 8 witness receipt | 540034a715692da200ba354f2a2e1288ff6e18369c7c24b3387970123cdbc4c2 |
| Block 16 witness receipt | f041df22b09e7d0a04a745eaa5963f7b74367f12ce90fb5af086168ec31001db |
| Block 24 witness receipt | b39ecf12d52c85052818790de341382eb0975c51a8de921d5f2655f6a0102f6e |
