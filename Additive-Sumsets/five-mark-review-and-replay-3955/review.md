# Internal review and verification

- The exact leading constant is proved in batch 3954. This packet is a consolidated review manuscript, not a claim of external review or of the exact finite minimum at each order.
- A fresh independent audit checked the even-parameter saturation and first collision, the threshold from the published random-size law, and the strict shape-gap implication. The random upper-edge estimate uses the necessary span and shape gate and, conditional on those weights, Rogers's rank-two mean formula. A separate audit checked the contraction argument and the Haar normalization, including that dependent pairs are not counted.
- The even-construction diagnostic checks 84,132 completed-relation cases, the exact polynomial minors, the modular ranks, and all 13 affine orders.
- The four-page PDF was generated from the attached TeX and visually checked. PDF SHA-256: `465a5418001560e5a1eb30b7126072a60b0c9dd3f7b9f639c890639bae4ba47e`.
- Exact checker files remain pinned to their Git blob IDs. These identifiers check the specific source bytes, not authorship or authenticity. No formal or external refereeing is claimed.

## Complete replay receipt

From a clean staged copy of the pinned source files, `node replay.cjs` ran on Node.js v24.24.0 and exited 0. **All 25 full exact replay jobs passed in 740.1 seconds** on the audit machine. The final generic anchor and strict endpoint interval passed. Separate `--quick` execution passed all six diagnostics; deliberate source tampering was rejected at preflight, before execution.

The tested runner's Git blob ID was `ff21d9ebed88f164f314ce279b806c4bee4b2d1e`; the even-parameter checker's was `459ea6b47ad34e22ce1c0d6da5f362bd5e989a7d`. Runtime will vary.
