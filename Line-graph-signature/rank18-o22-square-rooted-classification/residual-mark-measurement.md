# Rank 18: local marking workload on the exact order-22 girth-four catalogue

**Result.** This is a marking census only. Across the complete structural catalogue of 2,504 surviving girth-four seed types, there are **153,500,894** six-edge masks after the proved square and clean-pentagon transfers. A fixed stride-distributed sample of 48 seeds has **188,688** masks after the clean-hexagon transfers. The hexagon figure applies only to that sample, and no matching search was performed.

## Proved filters and checked geometry

The input is the exact unrooted structural catalogue, with digest bound below. It contains 2,853 squares, 7,389 pentagons, and 11,096 hexagons. The program explicitly recomputes each cycle's internal edges and its spokes, and checks whether it is induced, has distinct exterior endpoints, and has connected exterior. The filters are all supported by prior local transfer proofs.

* The [square theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) rules out any internal square mark and any pair of marked opposite spokes. All squares in the catalogue meet its clean four-port hypotheses. Marked square links are removed from the allowed set; the two pairs of opposite spokes are conflict edges.
* For each clean pentagon, use the [pair transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), already used for clean pentagons in the [ordinary-order-20 girth-four proof](https://github.com/blakestone-x/math/blob/34b171f493b32af20ca5dc1423530048d7c853e9/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-four.md). Two internal marks conflict, as does an internal edge and the spoke at its start, end, or opposite position \(i+3\). The local proof depends only on the clean port geometry; no transfer is assumed on a pentagon with duplicated exterior neighbors. The checker finds that all 7,389 are clean. Geometrically, a chord would give a triangle. A repeated outside neighbor would give a triangle or a square meeting the pentagon. The exterior has at most five spokes, so it cannot split into components each needing three cut edges.
* For clean induced hexagons use the [171 six-port rules](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and the [four-through-six internal mark rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). These are local induced-six-cycle statements with distinct exterior endpoints and connected exterior. The earlier 18 listed dihedral rule representatives are expanded to their exact 171 labeled rules. Match only the exact internal mark mask, while allowing any certified subset of the marked spokes, because omitted spoke units may remain outside. The checker independently tests clean-port geometry before applying a rule, and finds 9,879 clean hexagons overall. It does not apply the rule at a hexagon that fails the explicit geometry check.

## Exact counts and sample scope

For square and pentagon filtering, count the independent sets of size six in the conflict graph on eligible seed links. At nonisolated \(v\), omit \(v\), or choose \(v\) and delete all its conflict neighbors. These cases are exhaustive and disjoint. In an edgeless remainder the answer is the corresponding binomial coefficient. Memoize by allowed-mask and remaining weight within each seed/stage. This counts the global after-square and after-pentagon workloads without iterating billions of raw masks.

| Global stage on all 2,504 seed types | Masks |
| --- | ---: |
| Raw \(\binom{33}{6}\) per seed | 2,773,350,272 |
| After square filters | 1,011,920,865 |
| After clean-pentagon filters | **153,500,894** |

All 2,504 types have at least one remaining mask at both stages. The maximum post-pentagon count on a single type is 440,220. The exact count uses 1,482,561 charged DP states under a cap of two million.

For hexagons, take precisely type indices \(\lfloor2504i/48\rfloor\) for \(i=0,\ldots,47\) in the unrooted deterministic input. Generate the square/pentagon-admitted masks in increasing edge-choice recursion and test the exact clean-hexagon lookup. Check the total enumerated per sampled seed against its separate DP count. Independently run literal fixed-weight enumeration for the first and last sampled types (2,215,136 raw masks total) and confirm both their post-pentagon and post-hexagon counts. The sample has:

| Fixed 48-type sample only | Masks |
| --- | ---: |
| After square filters | 19,505,152 |
| After clean-pentagon filters | 2,897,121 |
| After clean-hexagon filters | **188,688** |

This removes about 93.5% of the sample's post-pentagon masks. All 48 sampled types have an admitted mask after hexagon filtering. These are fixed samples, not a global clean-hexagon count or an estimate assumed in any theorem.

## Digest-bound replay

Input SHA-256 for the exact regenerated `square-unrooted-final.txt`: **ea91c4147b857f50d9c58fab39cd50f196f32bd877d7a81bdf99bab4e5eed3de**. No large listing needs to be published; regenerate from the [structural certificate](README.md).

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic measure_square_residual_marks.cpp -o measure_square_residual_marks
(ulimit -v 100000; ulimit -t 20; timeout 25 ./measure_square_residual_marks square-unrooted-final.txt > square-mark-final.txt)
sha256sum measure_square_residual_marks.cpp square-mark-final.txt
~~~

Source SHA-256 **3b05cfaf4ad9477b3bd7d6259eb59bc62eb99f6a87bb4712b71474132ac9b6b9**. Output SHA-256 **e8e8a7f6b5836698bff90921676523f190920773c607f30f6b4f755b2b91602b**. The checker caps the hexagon sample at four million candidate masks and has a 20-second internal deadline. There is no cube or matching code.
