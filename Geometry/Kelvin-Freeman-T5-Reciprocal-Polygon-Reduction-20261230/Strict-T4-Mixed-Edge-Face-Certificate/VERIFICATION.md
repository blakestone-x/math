# Verification

Four exact BigInt bare caps passed. Final unified checker SHA256 41d9658d4168d69b07b159fa6c74a4c0335fa60d793d97ed7f39857ca6f39e2a; 16 local cases pass, 466,802 nodes, 37,232 impossible leaves, 196,177 score-bounded leaves. Earlier development failures retained in development-checker.js, not counted. Each completed branch is a full binary tree. Source uses outward dyadic arithmetic and exact remainder bounds, not ordinary floating-point optimization. Independent internal geometry, mixed-dual aggregate and arithmetic audits passed. External review and priority remain provisional.

Use `node replay.js`; individual cases `node checker.js GROUP false|true|small`. Groups 0–3 edge regular tan (false), reciprocal cot (true), small tan (small); groups 4–7 triangular face (false). The source is Freeman arXiv:2212.12778v2 Conj1.2. Scope is strict T4, with earlier nonsimplicial and graph exclusions as cited; no full T5 resolution.

Two independent nonauthor reviewers replayed all 16 branches together with identical 466,802-node counts; a third analytic review verified the global mixed cancellation and geometry. All branch failures in earlier variants were investigated and repaired by the small chart and rigorous geometric altitude constraints, with unchanged final local caps. Counts from overlapping old versions are not added. No full conjecture claim.
