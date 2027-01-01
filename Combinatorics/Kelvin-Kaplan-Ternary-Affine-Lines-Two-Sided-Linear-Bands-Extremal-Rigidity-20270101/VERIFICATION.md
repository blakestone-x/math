# Verification

- Proof: exact reflection-defect counting, strict 3/2 small-difference subgroup lemma, linear defect estimate, and one-point / quotient-class strict extremal repairs. No exhaustive finite maximization is needed.
- Two independent nonauthor mathematical reviews (root and formal worker) passed all three theorems before drafting. Final artifact fidelity checks requested separately.
- Supplementary dependency-free V8/Node diagnostic: node checker.js. Exact recorded output:
```
{"tests":1764,"pairChecks":3997512,"stable":156,"closureChecks":335580,"defectChecks":1763,"repairChecks":1,"axisChecks":400,"noMajorityChecks":152,"dominantRepairChecks":201,"status":"PASS"}
```
Includes all 512 F3² subsets, 1000 seeded F3³ random tests, near-flat fixtures in d=3,4,5 and 400 full-flat axis fixtures (some outside stated bands to check general repair inequalities). These are structural finite tests, not exhaustive extremal enumeration.
- Source status: direct original Kaplan problem, exact Luna–Ganesh–Stevens v1 with m≤27 already proved, forthcoming ambient-4 companion not assumed. Chase high-progression-density structural work and classical strict 3/2 small-difference theorem credited.
- Targeted recent and older literature and public formal proof registries did not reveal equivalent bands; this bounded prior search does not certify absolute priority.
- No Lean formalization is claimed; typesetting verification separate.


## Final exact release gate
Direct WRS full-text registry 14,457 versions, 106,000 pages: exact source tokens 2612+49715 and 1406+3558 zero; Kaplan 44 pages across 17 unrelated titles; Kaplan affine/ternary/ambient variants zero. Related WRS-P002745 and WRS-P006710 full direct proofs concern sunflower-free subspace constructions, not extremal line counts; other ternary hits different topics. Direct current main/category, index, legacy archive, release index, and catalog checked no matching theorem. Bounded searches, not priority certification.

Root and formal final fidelity PASS (typesetting only adjustments), compiled twice five pages, visually inspected, no final overfull/undefined/warnings. Exact Node replay byte-identical, all 3,997,512 pair checks and other counters reproduced.

SHA-256:
```
4734d114f9385becf1ca0fbf67da9f2442d33cb5cb812a325ea2072d2c8b425a  paper.tex
52092e4d05a24b09990980c1d0ff6ab82e789195f33fae8103e8c7f90b471ebe  paper.pdf
8e4e885ad9e433f40e6f2f5619a5da42d0b3c9645c1a7328860b8816e950357d  checker.js
f80914474bcc760971ff8b4d93bfacdd8af9e2ebcad2df3f9c36f96e3c9c520f  checker-output.txt
```
