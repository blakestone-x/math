# Formal central-density anti-concentration for centered unimodal laws

**Status:** five actual Lean theorem source checks, independently replayed with standard axioms only. A new analytic component toward the simplex depth proof, not a full sharp threshold formalization.

For a real probability law with mean zero, variance one, fourth moment at most K≥1, and a density satisfying the exact interval-density and pointwise quasiconcavity hypotheses, the formal theorem derives a positive lower bound on the density throughout a central interval. In particular f(z)≥1/(32768K³) for |z|≤1/(32K). The local density lower bound is concluded, not assumed. The actual tilted exponential sum still needs its probability-law, moments and unimodality hypotheses instantiated.

- [Exact Lean source](FPTAnticoncentration.lean)
- [Author compile receipt](author-receipt.md)
- [Independent actual kernel replay](independent-replay.md)

Pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Use the parent formal project with `lake env lean analytic/FPTAnticoncentration.lean` after getting the pinned dependencies. Author and independent source replays passed on a pinned cache; clean public checkout not yet independently verified.
