# Verification and scope

## Mathematical audits
Two separate nonauthor cold reviewers independently reconstructed the proof. Both passed:
- absolute irreducibility over an algebraic closure, private-middle-variable affine support rank;
- exact integer selected-level decomposition, count-one blocks and complementary pivot support, not arbitrary refinements;
- proper three-coloring and matching/vertex-cover comparison, nonzero minor on the generic hypersurface;
- connected matching-two cover uniqueness, block hyperplanes, rational coordinate Jacobian and full residue identity valid in all characteristics;
- disconnected two-star exception, thin and degree-three cases, original-field exact upper pencils, parallel-edge and edge-weight reductions.

The rectangular predecessor is separately dual-audited and published; this is a new sparse extension, not a duplicate dense theorem.

## Exact diagnostics
Run with Node.js: `node checker.js`. No dependencies. It enumerates all useful simple bipartite graphs for a=1..3,b=1..4, plus 100 deterministic 4×4 masks; useful means all vertices incident. Every proper three-coloring is checked by exact augmenting-path matching of the derived bilinear support graph.

Expected:
```
{"PASS":true,"graphs":2633,"colorings":403032,"nuTwoGraphs":21,"disconnectedTwo":21,"rankTwoCases":1056,"maxSize":21}
```

Author replay PASS; first cold independent reviewer replayed unchanged exact counts in 8.493s. Second cold independently reconstructed the analytic proof including the residue input. Computation is a finite diagnostic, not the proof.

## Priority and status
At current pin 24d992fa388a0f20352724a22b9ded60ba632aae the research index and relevant canonical category gate returned only prior Lempers companions #1085, #1090, #1091, #1094 and #1095, not an arbitrary sparse classification. The rectangular #1095 explicitly excludes arbitrary sparsity. Direct literature checks of rolling 90 days and older sources include:
- Lempers arXiv:2612.39306v2 (Dec25 2026), characteristic-zero disjoint and weighted matching cubics;
- Xu Hexagon 2612.04673v2 (Dec20), all-field ordinary disjoint-product result;
- Sheshadri ECCC TR26-275 (Oct20), Eq4/Thm1.2 on complex bipartite homomorphism polynomials using reused q² entries, distinct degree and structure;
- Sheshadri arXiv:2611.03554 (Nov2), determinant-boundary and free-cokernel gap, not this exact family;
- Alper–Bogart–Velasco Thm1.2 ordinary codimension>4, square ordinary exact width≥3 as credited;
- Chillara–Mukhopadhyay 2019 ordinary square IMM order dn; Valiant and OpenAI Sep24 ABP transfer.

No identical all-sparse theorem was located. The proof has internal analytical audits, not external peer review or independently compiled formal proof. No claim of settled priority or higher-layer IMM, arbitrary reused variables, general trilinear tensors, or unrestricted multiplicative additivity.
