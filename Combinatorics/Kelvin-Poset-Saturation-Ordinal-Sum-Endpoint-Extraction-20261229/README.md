# Endpoint extraction for induced saturation in ordinal sums

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Two canonical saturated-subfamily extraction theorems hold for arbitrary finite host posets when an ordinal-sum factor has an endpoint:

- If the lower poset P has a greatest element, every induced-(Q+P)-saturated family contains a canonical induced-P-saturated subfamily.
- If the upper poset Q has a least element, a separate canonical deletion produces a saturated family for P with a new greatest element adjoined.

Together with [Ivan–Jaffe's Proposition 6, arXiv:2503.12223v4](https://arxiv.org/abs/2503.12223v4), these yield a universal quantitative endpoint-completion bound for ordinal sums in Boolean lattices, and internal-factor bounds. In particular, a factor possessing both a least and greatest element cannot have a larger induced saturation number than an ordinal sum containing it.

The unrestricted uncompleted-factor monotonicity and general boundedness conjectures are **not** solved. Prior both-missing-extrema extraction is credited. Two independent audits passed. Run `node checker.js` for exact finite-host tests.