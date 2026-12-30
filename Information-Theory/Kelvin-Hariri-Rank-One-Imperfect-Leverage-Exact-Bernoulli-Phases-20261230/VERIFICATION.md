# Verification and scope

## Mathematical review

- Two independent analytic reviews reconstructed the finite exponential-grid rank-one connectivity lower bound and exact rare coefficient, including the graph rank with isolated vertices, arbitrary pointwise randomized decoders, and weighted cofactor Jensen.
- Two independent analytic reviews of the small-budget uniform and near-certainty tree phases checked strict cofactor injectivity, the Hessian perturbation, compactness and the reliability derivative argument, guaranteed nonzero pivot cross, and the small-slack square formula.
- The deterministic nonzero-support decoder proof for the stronger all-slack exact low-budget phase was independently checked in two reviews. The unrestricted-support 2×2 extension and explicit small-slack overestimate endpoint intervals received two independent mathematical checks.

## Finite diagnostics

The retained exact Python diagnostic for the rare coefficient covers 16 host shapes and 5,140 spanning trees, 192 exact cofactor Jensen cases, and 682 masks with 135,726 finite-grid records. The separate exact reliability-phase diagnostic covers 2,702,351 integer-grid allocations (denominator 40), 43 connected small hosts, 135 trees and 592 derivative checks. These are diagnostics, not substitutes for the general analytic proofs. Counts refer to unique reported runs; repeated replays are not added.

## Priority and boundary

Source metadata was directly rechecked December 30, 2026: [Hariri arXiv:2612.47139](https://arxiv.org/abs/2612.47139) was v1 (December 29). The Section 17 imperfect rank-one question and Theorem 32 proof are direct antecedents. Earlier exact-score rank-one rate is source prior. The classical [Cohen 1986](https://doi.org/10.1017/S0305004100064239) reliability paper asks optimal allocation below certainty (p. 328) and gives a tree-only counterexample (p. 325). Hoeffding 1956 Corollary 2.1 already yields extremizers with zero/one/equal interior probabilities; the C4 evaluation is explicitly a special case. Candès–Recht and Strang give earlier rank-one connectivity/reconstruction context.

A rolling 90-day and older literature search did not locate the stated imperfect-information coefficient or precise general endpoint-phase theorem. The direct [LeftToSolve exact arXiv identifier search](https://lefttosolve.com/search?q=2612.47139) returned no matching catalogue entry on December 30, 2026. Indexed related registry searches yielded no match; this is not exhaustive external priority clearance. The canonical research repository main was read at 9324d3c4e382d4af7d2f67b0f88344389b8d685a at final staging, with no indexed match for the exact source identifier or title keywords. Independent expert review remains welcome.

No result is asserted about the intermediate small-slack supplied-overestimate square range, arbitrary dimensions jointly diverging, adaptive sampling, higher rank, or the broader additive-leverage single-log problem.

Independent root replay of both staged exact Python checkers matched all reported counts and PASS. Root staged rare checker SHA-256 fbd3f2f6a6f4aeaf5cad90e4179430669fc7cf80916f43f618c8300a554751af; phase checker SHA-256 47be1b8af81fb02c6ab14a09825181fb05693420ddb94342e3ec7250a7bdb78a. Run with Python 3 standard library. The final seven-page PDF was compiled twice, rendered, and visually inspected without overfull or undefined-reference warnings.
