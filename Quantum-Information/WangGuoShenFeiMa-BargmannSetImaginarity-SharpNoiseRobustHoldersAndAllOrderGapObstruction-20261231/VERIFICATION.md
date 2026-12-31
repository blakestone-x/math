# Proof and priority scope

The theorem is a deterministic quantitative estimate for full finite tuples of density operators, with a known normalized real combination having simple spectrum and minimum eigenvalue gap g>0. It covers every Schatten p distance, states the unnormalized trace-norm convention, and does not assert monotonicity under arbitrary resource operations or sample complexity. The error uses imaginary trace words of length at most d²; no minimal-order claim.

## Actual sources and prior-art comparison

- Wang–Guo arXiv:2612.22054v1, conclusion p5 specifically requests quantitative finite-order Bargmann/imaginarity relations, finite measurement precision. Supplement Lemma13 and Theorem2 give qualitative cycle criterion and d²-word projector test. Proposition7 already uses the oriented i-cycle and closed-walk cancellation; the manuscript explicitly credits it as the antecedent of the sharpness family, here analyzed in a variable small-amplitude regime with all-order bounds and a sharp distance lower bound.
- Wang–Guo Propositions13,14,15 give full-rank all-order non-realifiability examples in precisely the three stated incomplete regimes. They are credited as inputs to the new generic perturbation counterexample, not claimed as new qualitative examples.
- Shen–Fei–Ma arXiv:2612.46435v1 (Dec 29), actual Theorems1–2 establish the exact qualitative order 3d−3 (generic and all finite-order regimes, d≥3); conclusion explicitly leaves noise-robust witnesses open. Their Pauli constructions are credited, and the paper distinguishes d² quantitative length from the known lower qualitative length.
- Guo–Pan–Wang–Du arXiv:2608.28985v1 §VII Eq26 max-distance measure, following Miyazaki–Matsumoto, and higher-dimension quantitative discussion, credited.
- Current and historical exact searches; own/Kelvin, WRS/AIRR direct registry/source screening: no matching conditioned sharp noise exponent or generic all-order gap-free impossibility found. AIRR ARR-2026-48HAMEBM8F9EXBMS (Dec24) concerns qualitative word lengths, and ARR-2026-7605QKWKSX9A1AM8 (Dec27) prescribed-purity triple extremum stability, distinct. This is a scoped prior search, not an exhaustive historical-priority guarantee.

## Mathematical audit

Three independent cold reconstructions (combinatorics, geometry, prior-art) and a separate root mathematical reconstruction passed the complete frozen proof. Checks included real-density midpoint exactness in Schatten norm, word-telescoping lower certificate, Lagrange coefficient norm, maximum-weight forest bottleneck products including parallel-edge two-cycles, sharp small-amplitude cycle/Pauli examples, uniform all-order Taylor estimate, antiunitary diagonal approximation and phase obstruction, source full-rank perturbation and Lipschitz simultaneous-real distance including all-order trace-word tail control.

PDF compiled twice; all five pages visually inspected, no undefined references or overfull boxes. Internal mathematical review, not external peer review or Lean certification.
