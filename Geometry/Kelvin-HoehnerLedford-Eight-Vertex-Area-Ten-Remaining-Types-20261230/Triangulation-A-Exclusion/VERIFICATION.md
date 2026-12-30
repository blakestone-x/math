# Verification

Independent analytic checks cover the nonsimplicial support/subgradient lemma, all geometric cuts and chart boundaries (including inserted diagonals), concave bare tangent construction and exact deficit, incidence orbit cancellation, and the three skeleton embeddings and their planar triangulations. The preceding witness, ten-type classification and seven-vertex maximum are explicit dependencies, not reproved by the local checker.

Exact final mixed checker SHA-256 `9b13d6ed209a3734a4b14ef63256fc1acf97a4ca2bdbfc1db816e416bfb22eb4`. Three actual complete replays (author and two independent) passed all 41 charts; each had 178,855 nodes, 47,414 infeasible leaves, 42,034 cap-accepted leaves. The attached independent replay records every chart, highest bound, and cap; null highest means entirely pruned. All original node limits and rational caps unchanged.

Run `node bare.js` for exact rational bare bounds A and B (deficit upper .006964095752 and .009659010312), then:
```sh
for i in $(seq 0 10); do
  for chart in false true small; do node checker.js "$i" "$chart"; done
done
for i in $(seq 11 18); do node checker.js "$i" false; done
```
No third-party dependencies. The interval proof uses certified outward enclosures; floating optimization is not part of verification. The exact aggregate half-area bound is below 4.061115, contradicting the lower witness. No claim global eight-vertex optimality, external referee acceptance, or proof-assistant verification.

Exact byte hashes of the included executable and output artifacts (SHA-256):

- checker.js: `9b13d6ed209a3734a4b14ef63256fc1acf97a4ca2bdbfc1db816e416bfb22eb4`
- bare.js: `9081a9cb5c5f44fe4871ce16d7f47a19fde866d2f28299caa2954e7f4346ecc6`
- replay.json: `3eab26b87cb762bd83c7911dc7859ece0a06bc48745ab712ef689b8d8b5d6015`

The preceding ten-type certificate is at immutable repository commit `e2b04ed7a88ec0ca1d532f1cdcc3e2acbb31d14f` (linked in manuscript and README).