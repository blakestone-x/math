# Verification

Two independent nonauthor mathematical reconstructions passed all scopes, including the all-state reachability argument and signed carry/borrow boundary cases. The second independently replayed the unchanged JS checker in V8 with identical output:

```json
{"multipliers":8184,"states":691145,"reachable":284685,"orthogonalFamilies":4096,"finiteInversions":82304,"explicitFamilies":420}
```

The checker compares full-state and reachable-state verdicts for B=2,4,…,256, t=1,…,1023; tests 64 distinct projected finite input words per odd multiplier; checks finite inversions for complete odd multipliers; and verifies both signed explicit families for B=4,8,16 and r=1,…,3. State count includes explicit-family scans. All direct multiplication and projection operations on potentially large integers use BigInt. Tested carry arithmetic is exact within integer range.

This corroborates the analytic all-parameter proofs, not an exhaustive classification by computation alone. Primary source Theorem 4 and Theorem 5 proof were checked directly against arXiv v1. No external peer review or formal kernel verification is claimed.
