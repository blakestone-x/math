# Verification record

## Independent analytic reviews

Two separate nonauthor reviewers independently reconstructed the local cluster theorem (including the label occurrence comparison, uncovered rectangle count and constants, arbitrary weak-tie limits, and product fiber transfer), the effective-dimension coordinate-merge corollary, the abstract weighted forest comparison, weighted degree and strict/equality variants, the hybrid cluster–forest condition, and the direct whole-product pair-weight formula. Full pass on all stated scopes.

Important scope distinctions confirmed:
- All simplex product dimensions are at least two for the stated equality characterization.
- For nonstrict arbitrary forest tests the comparison holds, but no full equality characterization is claimed. Strict forest or weighted-row conditions give the stated strict compatible-pair result.
- Hybrid transfer uses one common random label assignment, not unrelated per-cluster couplings.
- Exact multiplication of pair overlaps in the direct product test uses normalized product volume. General product probability-density minima do not factor; the abstract measure criterion instead uses their actual pair minimum integrals.

## Independent exact diagnostic for the local estimate

Run `node check_local.js`. One independent reviewer ran the supplied unchanged deterministic BigInt-rational inclusion–exclusion checker: 294 finite probability-vector families in dimensions 3 through 9 (42 each), 72,248 exact inclusion–exclusion terms, 43 singleton equality cases, 251 nonsingleton strict cases, and zero failures of the explicit gap inequality. The code independently computes both the exact normalized translate-union volume and exact expected exponential-coupling count by inclusion–exclusion and compares to the proved lower bound on the difference.

The mathematical proof does not rely on these tests. The forest, hybrid and direct-product conclusions are finite analytic inequalities and no separate numeric certificate is asserted.

## Primary sources and prior scope

- [Angel–Spinka, Pairwise optimal coupling of multiple random variables, arXiv:1903.00632](https://arxiv.org/abs/1903.00632): exponential coupling and pair agreement.
- [D. Goel, product triangles and simplex volume illumination](https://github.com/david44hello/paper_illumination_volume_bound_simplices/tree/v1), Zenodo 25725086, Hexagon:2612.12948v1, dated 28 December 2026: direct public primary TeX verifies the earlier five projection conditions, coordinate merge volume comparison, pair agreement and bounded-degree condition, and product slice argument. The unrestricted product of simplices is left open. The new local arbitrary-support condition and pair-weight forest/hybrid tests are separate.
- [D. Goel, random pairing and pair overlaps](https://github.com/david44hello/paper_pair_overlaps_random_illumination/tree/v1), Zenodo 25725111, Hexagon:2612.12968v1, dated 28 December 2026: direct primary TeX explicitly uses the same pair-minimum density inequality and independent product partitions, establishing a different matching existence theorem and product-density comparison. The new ratio-based sufficient condition concerns a given arbitrary compatible-label assignment, including label classes containing more than two targets. It does not claim the earlier density inequality or matching theorem as new.

Focused rolling-90-day and older searches, the current canonical default-branch and archive queries, and direct primary comparisons found no equivalent local common-mass threshold or ratio-based forest/hybrid condition among the inspected results. This is a bounded search, not an absolute priority assertion. No external peer review or proof-assistant formalization is asserted.

Two independent nonauthor reviewers passed the exact 24,184-byte integrated TeX (broad and stitching). The coordinator independently replayed the BigInt checker (matching all counts), inspected the primary Goel TeX source files via the repository tags, compiled the eight-page manuscript and reviewed the rendered pages.
