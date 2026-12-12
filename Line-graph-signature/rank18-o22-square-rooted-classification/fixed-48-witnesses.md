# Rank 18: direct matching certificates for the fixed 48 order-22 girth-four pilot types

**Finite theorem.** For each of the 48 fixed seed types at unrooted catalogue indices \(\lfloor2504i/48\rfloor\), \(i=0,\ldots,47\), every choice of six distinct seed edges, each subdivided once, admits a matching of eight edges whose endpoints induce a forest. The discarded local patterns use earlier proved transfer theorems, and every remaining mark has a directly audited matching. The result concerns precisely these 48 seed types. It does not cover the other 2,456 catalogue types, triangles, or the unrestricted rank-18 bound.

The fixed input is the regenerated unrooted output of the [complete structural classification](https://github.com/blakestone-x/math/blob/87abbedf5362024b93a3964044406013f8e2dc97/Line-graph-signature/rank18-o22-square-rooted-classification/README.md). The per-seed expected workload is the [separately proved mark measurement](https://github.com/blakestone-x/math/blob/67971ac112258d2308502dcfeae8c78e4615bb7f/Line-graph-signature/rank18-o22-square-rooted-classification/residual-mark-measurement.md). Both exact regenerated files are digest-bound and all 48 rows are checked.

## Why the discarded decorations are proved, not skipped

There are \(48\binom{33}{6}=53{,}163{,}264\) raw decorations in scope.

1. The [rank-18 square transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) covers a mark on any internal square edge or a pair of marked opposite square spokes. Its distinct, connected four-port hypotheses are checked. It discharges 33,658,112 decorations.
2. The [clean pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), applied to clean pentagons as in the [order-20 girth-four proof](https://github.com/blakestone-x/math/blob/34b171f493b32af20ca5dc1423530048d7c853e9/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-four.md), discharges decorations with two pentagon edges marked or a marked internal edge and a marked spoke at its start, end or the opposite position \(i+3\). The local proof uses only the checked clean, induced, connected-exterior port hypotheses. It discharges 16,608,031 more.
3. The [171 clean six-port masks](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and the separate [four-through-six internally marked clean-hexagon result](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) apply only to explicitly verified clean induced hexagons. The internal mask must be exact. If a certified pattern uses only a subset of the actually marked spokes, the other spoke units can remain outside. The old table is given priority across cycles: it discharges 2,707,422 of the remaining masks; the four-through-six rule alone accounts for another 1,011.
4. The remaining **188,688** decorations each have a direct eight-edge acyclic matching.

For stages one and two, reduction to independent sets of fixed size under pair exclusions permits exact counting without visiting raw masks. At a conflict vertex, split on taking or omitting it; the edgeless remainder has its binomial count. Enumerate every square/pentagon-admitted six-edge choice once in strictly increasing edge-index recursion. The number of leaves equals this independent DP count, seed by seed. At those leaves the program either records the precise hexagon discharge above or writes the direct witness digest after checking its matching. The priority counts cover all decorations on the chosen types.

## Direct witness and independent checks

Use the matching builder from the [already audited girth-five direct replay](https://github.com/blakestone-x/math/blob/b84d0c3957c7619e683de41640e53d70dde6d119/Line-graph-signature/rank18-o22-girth-five-exact/verify_theta145_frontier_all_masks.cpp). Greedy tries use deterministic edge order permutations. The checker separately reconstructs the subdivided graph from the seed and mask for **every** successful candidate, verifies eight real edges with 16 distinct endpoints, and flood-fills the entire induced graph of those endpoints. Its forest test is \(e=16-\#\mathrm{components}\). At the first direct witness on each type and at the fixed global interval, also rebuild a literal edge list and check every selected-induced adjacency using independent union-find, for 94 such extra checks. The finite exact fallback is capped; none was required.

A separate motif oracle on four dispersed sample positions \(0,15,31,47\) (catalogue indices \(0,782,1617,2451\)) enumerates cycles by deleting their least-numbered edge and enumerating paths using larger-numbered edges. It reconstructs exterior geometry without using the primary vertex-rooted cycle lists, and compares exact motif signatures. It then walks every fixed-weight mask on those four types (4,430,272 masks), tests square/pentagon rules literally, and checks clean-hexagon membership directly rather than through the primary accelerated table. All filter totals and priority partitions agree in all four audits. The digest summarizes deterministic witness selections; it is not a substitute for the exact reconstruction of each witness.

The final replay has 189,536 greedy trials, 4,432,340 candidate steps, no fallback and no exact-search nodes. It prints 48 per-type coverage rows and checks the independent expected counts and aggregate. It is single-threaded. Measured with the frozen inputs, it took 0.368 wall seconds and 0.351 CPU seconds; measured peak child RSS stayed under 9 MiB. Retain the explicit 100,000 KiB limit, 25 CPU/30 wall seconds, 3,000,000 post-pentagon visits, 200,000 witness visits, 4,500,000 literal raw audits, and 2,000,000 fallback nodes.

## Digest-bound replay

Regenerate the exact catalogue through batch 198 and the expected marking output through batch 201.

~~~sh
printf '%s  %s\n' \
  ea91c4147b857f50d9c58fab39cd50f196f32bd877d7a81bdf99bab4e5eed3de square-unrooted-final.txt \
  e8e8a7f6b5836698bff90921676523f190920773c607f30f6b4f755b2b91602b square-mark-final.txt | sha256sum -c -
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_square_g4_pilot_witness_48.cpp -o verify_square_g4_pilot_witness_48
(ulimit -v 100000; ulimit -t 25; timeout 30 ./verify_square_g4_pilot_witness_48 square-unrooted-final.txt square-mark-final.txt > square-g4-48-final.log)
sha256sum verify_square_g4_pilot_witness_48.cpp square-g4-48-final.log
~~~

~~~text
416fc064785c9281aabb223a9fdb6b338c833af17bbf4e03650f139b4ab17da2  verify_square_g4_pilot_witness_48.cpp
99ddb722dad198c854f812e598ea4942f5376e7d28fec5ac4e037704dcf4790b  square-g4-48-final.log
~~~

The compact witness digest is **f6004e02393072d2**.
