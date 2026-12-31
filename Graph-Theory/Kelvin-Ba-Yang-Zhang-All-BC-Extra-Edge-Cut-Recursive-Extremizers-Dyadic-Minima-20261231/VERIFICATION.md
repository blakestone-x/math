# Verification record

**Scope:** binary recursively matched bijective connection graphs, all feasible component thresholds, recursive edge-isoperimetric equality, at-most-n rounded minimizing orders, exact saturation tie list and sharp global multiplicity.

Three independent internal analytic reviews (root, flagship and cold referee) issued FULL PASS without mathematical correction. Each reconstructed the equality condition for arbitrary perfect matchings, extremizer existence and connectivity, reduction to a smallest-component boundary, strict dyadic chord identity, rounded candidate algorithm, parity-specific saturation ties, sharp valuation-gap bound, and uniqueness of the maximizing threshold. All small dimensions n=1,2,3 checked. No claim that arbitrary BC extremizers are ordinary cube lexicographic shapes.

## Executed exact diagnostics
- Author V8 checker: all 262,143 thresholds in n=1..18, exact suffix minimum and complete minimizing order list, 2,359,296 rounded candidate comparisons; exact maximum multiplicity and unique maximizing threshold verified in all 18 dimensions. PASS.
- Flagship independently replayed unchanged author checker, same terminal counts. Also separately authored Python checker using recursive highest-bit identity for E(r), rather than direct popcount: 16,383 cases, 114,688 candidates and 20,870 optimal orders in n=1..14, PASS.
- These are exact profile computations, not exhaustive graph-cut enumeration. Structural classification is analytic.

## Attribution
Direct primary Zhang–Meng–Yang–Tian, Information Sciences 279 (2014), 374–382, DOI 10.1016/j.ins.2014.03.125, publisher preview explicitly states numerical all-order BC suffix minimum and sharp saturation threshold (abstract lines49–51; introduction lines87–89). **Both are prior**, rederived only for the structural result. Full text unavailable; historical priority for new structural claims remains provisional. Zhang–Liu–Lee–Yang 2025 DOI 10.1016/j.dam.2025.03.019 Theorem 3.1 also confirms saturation. Ba–Yang–Zhang arXiv:2612.47518v1 directly corrects the small-order Li–Yang conjecture; that correction is prior. Classical cube profile and Ellis–Keller–Lifshitz exact equality up to automorphism are credited.

No generalized mixed-radix, cube orbit count, or more-than-two component theorem included. No formal theorem-prover claim or external expert review. The manuscript and checker may be independently reproduced (two pdflatex passes for references; run checker with Node.js).

