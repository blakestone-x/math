# Verification

Two independent analytic audits passed all B geometry, coplanar diagonal cases, rational deficit, 19 incidence orbit cancellation, and graph closure. Shared geometry/support is independently certified in A. The preceding seven-vertex theorem and ten-type graph reduction at immutable commit e2b04ed7a88ec0ca1d532f1cdcc3e2acbb31d14f are explicit dependencies.

Final exact B checker SHA-256 `8c9cf3d10aa5a8531e161b6bae2a093e28103c3219bf5343d94fa132d8b1db88`. Author unified and two independent all40 replays passed; 1,336,546 nodes, 163,513 impossible leaves, 504,780 accepted leaves, zero failures. Every binary tree identity holds and cap/budget unchanged. Attached `replay.json` contains the exact independent final outputs (null highest indicates entirely pruned).

Run `node bare.js` for the A/B bare tangent deficits. Then:
```sh
for i in $(seq 0 10); do
  for chart in false true small; do node checker.js "$i" "$chart"; done
done
for i in $(seq 11 17); do node checker.js "$i" false; done
```
No third-party dependencies. Exact graph relabeling checks validate the two B skeleton embeddings and both remaining C-only skeletons. No external referee acceptance, proof-assistant verification or global optimum claim.

Exact byte SHA-256 hashes:
- checker.js: `8c9cf3d10aa5a8531e161b6bae2a093e28103c3219bf5343d94fa132d8b1db88`
- bare.js: `9081a9cb5c5f44fe4871ce16d7f47a19fde866d2f28299caa2954e7f4346ecc6`
- replay.json: `a94195e6647b0a4b774700d27df8cde73be84be9ca4a44b662519d563c5bea10`