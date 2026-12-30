# Verification record

All final source-bound unified runs passed. Root replay sequence contains 42 executable jobs (local.js contains 14 separate charts and bare.js contains two bare cases), no failures. Exact totals: small-spoke 1,994,261 nodes / 130,377 cuts / 866,770 accepts; anchored 384,671 nodes / 17,556 cuts / 172,791 strict accepts / 1,992 local-Hessian leaves; local Hessian 63,076 nodes / 31,545 accepted leaves; bare 3,101 + 1,593 nodes. Repeated audits are not counted again.

Independent internal analytic and computational audits checked both global branches, all geometry and altitude constraints, stationary support height, exact graph reflections and 30 incidence identities, exact anchor/linear cancellation, polynomial order and strict Taylor radius, directed dyadic rounding and singular chart coverage, corrected special-spoke centered cutoff, exact budget and equality uniqueness. Early failed development LP fits and an invalid special centered cut were superseded and are not used or counted. The final corrected checker replay is bound to SHA256 05164d31ea6eb8d09032e404c7a3ae91113492cfc7e9037023dffea26737f079.

This is a computer-assisted proof, not Lean formalization or external peer acceptance. All prior graph exclusions are dependencies by immutable revision as listed in paper.tex.

## Immutable dependency coverage

Two nonauthor reviewers separately checked that the previous graph certificates cover every actual seven-vertex nonsimplicial hull, without requiring it to be a limit of a strict T5. Arbitrary facet triangulations introduce zero-angle diagonals; the flip enumeration forces the one- or two-quad forms. Same-index opposite-pole quadrilaterals would share three distinct noncollinear sphere points, hence one supporting plane, an impossibility for two distinct actual facets. The weighted-centroid stationary support proof excludes boundary-origin strict T5 maximizers, not merely by a continuity argument. The other graph exclusions have a strict uniform margin and transfer to boundary-origin cases under the sphere projectivity. The previous exact T1–3/low-edge and graph-flip programs and all eight double-quad cases were independently replayed at the immutable dependency revision. The one-quad and T4 source hashes match their prior independently replayed all-branch versions.

The exact dependency proof blobs, at revision `0ab86a16e401842ada306e420dfc19c473f1a808`, are:

- `Kelvin-Seven-Vertex-Inscribed-Area-Exclusions-20261228/proof.md`: `3bd98b1de37e3d7c67c0135527f698d565d544d7`
- `Kelvin-Adjacent-Face-Height-Coupling-T4-Gap-20261229/proof.md`: `2fda1d1107d8657d70a57c04b2f758509b76a868`
- `Kelvin-Freeman-T5-Reciprocal-Polygon-Reduction-20261230/manuscript.tex`: `0eb4017e8b853d2e5dcf72d9ff176ef87ede4cbc`
- `Double-Quad-Hyperbolic-Cycle-Certificate/manuscript.tex`: `d09df26ca3a79d0ac1ca3b1415e49c96e398dfd2`
- `One-Quad-Conditional-Height-Certificate/paper.tex`: `11afb0019b6fbf43591d5e01a9e8e1b34be0399c`
- `Strict-T4-Mixed-Edge-Face-Certificate/paper.tex`: `a0ca74fabf2e20f867596842509d207bf9bb5164`
- `Single-Point-Increment-Localization/manuscript.tex`: `b470ce03ff272ca5f6cadf26040b7188e6407ff6`

The independently replayed source SHA-256 digests are `ae6eef87bffc0edbd412296822bb5cb6011228aa3185a54c4a8af71d2b399008` (anchored), `f0234ea1ac3c886cd4dbac97aadf41ba3d7574fa0a1d204376836cebab65899e` (local), `05164d31ea6eb8d09032e404c7a3ae91113492cfc7e9037023dffea26737f079` (small), `28bfd57e593645e9056eea4d9477ac4d4143dce875c1ad246d7d9fd438b8c824` (bare). The root replay records each individual result and verifies complete binary tree accounting. A second full independent replay independently reproduced the identical totals; other separate replay receipts also match. Node v24.24.0 was used for the independent executions. The final TeX compiled twice, without overfull boxes; every page was rendered and visually inspected. No proof-assistant or external referee claim.
