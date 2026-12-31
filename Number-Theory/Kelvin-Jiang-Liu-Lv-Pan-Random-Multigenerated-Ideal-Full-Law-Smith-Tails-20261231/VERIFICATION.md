# Verification record
December 31, 2026. Full independently internally audited base theorem (root, cold, stitch) and lower Smith hierarchy (root and cold), with exact finite checker replays. External peer review/priority pending, no formal proof-assistant certificate.

## Audit receipts
- kelvin-audit-jiang-liu-lv-pan-multigenerated-ideal-full-law-smith-defects-root-independent-20261231.md: root complete analytic PASS and actual replays of both checkers.
- kelvin-audit-jiang-liu-lv-pan-multigenerated-ideal-full-law-all-smith-defect-exact-tail-moment-hierarchy-cold-independent-20261231.md: independent cold proof PASS, both base and lower hierarchy.
- kelvin-audit-jiang-liu-lv-pan-random-multigenerated-ideals-all-orders-full-law-norm-tail-local-conductor-independent-0741-20261231.md: independent stitch base proof PASS.

## Exact reproduction
```sh
node local-index-checker.js
node smith-layer-checker.js
node independent-checker.js
```
Author and root actual V8 runs passed:
- Nonmaximal quadratic order Z[2i], 1,384,784 finite tuples, 21 exact local probability bins. t=2 modulus 2^k R through k=5, t=3 through k=3. Index by maximal minor valuation, tested bins exponent below k. Formula verified exactly against integer counts.
- Smith layer and critical-cost checker: 436,908 exact layer cases, 2,488,890 critical cost tests, 132,558 equalities exclusively at the full residue degree. Ordered compositions d=2..8, valuation vectors with entries 0..2, t=2..4, r=1..d−1.
- Independent additive-span reconstruction: 69,904 t=2 tuples, ten exact index bins, root actual replay PASS.

Finite diagnostics corroborate analytic proofs. They do not establish asymptotic tails by themselves.

## Prior and canonical overlap
Source Jiang–Liu–Lv–Pan arXiv:2612.48441v1 principal simple HNF. Exact canonical main 9f6f0b46fd0f1096b70150f2b8b68fb4c9a8326c and direct immutable prior manuscript [principal Smith-defect hierarchy](https://github.com/blakestone-x/math/tree/9f6f0b46fd0f1096b70150f2b8b68fb4c9a8326c/Number-Theory/JiangLiuLvPan-PrincipalIdealSmithDefects-AllOrders-ExactJointLaw-TailMomentHierarchy-20261231) inspected. Prior t=1 lower quotient defects and Galois logarithmic factors credited explicitly; this packet is t≥2, whole ideal and index, different moment thresholds, pure-power lower tails. Classical Ferraguti–Micheli maximal-order coprimality Theorem3.7, Murty–Van Order counting, Galkin/Stöhr and Bandpey order zeta conductor decomposition credited. Rolling90 and older targeted searches found related classical results, not this exact full general t≥2 law and tail hierarchy; registry coverage incomplete and priority provisional. Refresh source/overlap gate before release. No conditional/primitive next theorem in this packet.

