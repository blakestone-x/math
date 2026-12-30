# Complete strict high-temperature strip for the complex CREM with arbitrary C¹ covariance

**Status:** dual internal independent analytical review passed. External review and priority pending.

[Full proof (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification record](VERIFICATION.md)

The December 29 [Fels–Hartung–Klimovsky paper (arXiv:2612.46367v1)](https://arxiv.org/abs/2612.46367) treats strictly concave profiles with nondegenerate critical points, and explicitly raises changed normalization at degenerate saddles.

We establish the exact fluctuation-law dichotomy throughout the **strict strip 2σ²‖A′‖∞ < 1**, for every nondecreasing continuously differentiable profile with endpoints 0 and 1, with the specified branching moment assumptions. No strict concavity or single/nondegenerate maximum assumption is needed.

- Divergent relative second moment: the exact RMS scale yields a circular Gaussian mixture with random variance given by the early homogeneous positive martingale.
- Bounded relative second moment: a joint early complex martingale plus a terminal Gaussian mixture; exact endpoint coefficient and exhaustive criterion.
- Positive-measure, multiple, and higher-order or arbitrary degenerate maximizers are included via the exact deterministic integral. Where local powers exist, explicit Laplace exponents and constants follow.

The proof credits the source's many-to-two, moment recursion and martingale coupling, as well as earlier homogeneous, weak-profile and multilevel results. It does not establish glassy laws, the boundary of the strict strip, validity outside the stated strip, or the full original phase-diagram conjecture.

Compile with `pdflatex manuscript.tex` twice.

