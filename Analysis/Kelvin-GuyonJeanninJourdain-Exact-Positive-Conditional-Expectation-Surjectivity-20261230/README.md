# Exact support criterion for positive conditional-expectation surjectivity

Theorem 1 answers the precise sufficiency question in Remark 7 of [Guyon–Jeannin–Jourdain, arXiv:2508.02416v3](https://arxiv.org/html/2508.02416v3), revised December 29, 2026. A positive integrable random variable (f(X)) has a nonnegative conditional-expectation representation for every choice of (f) if and only if each positive-measure set (A) of (X)-values contains the entire conditional support of (X) for a positive-measure set of (Y)-values, in the sense that the conditional probability of (A) is exactly one.

The proof is an elementary dominated-positive-lift construction with no rate assumptions. It works without regular conditional distributions through the corresponding zero-mass rectangle condition and extends to positive (L^1) maps bounded below on the positive cone. It also gives minimum-norm lifts, but does not assert a simultaneous linear selection under the support criterion alone.

Theorem 2 differentiates individual norm-attaining lifts from contractive linear right inverses: the latter exist precisely when the source's stronger Dirac-fiber condition holds. A two-atom circle example illustrates the distinction.

Prior credit: the source provides the necessary condition, the closed-unit-ball equivalence, the normalized Dirac-fiber section (Proposition 1), its measure-equivalence formulation (Remark 3), and examples of positive representation without Dirac fibers (Theorem 2.2). The related signed box-average iterative inversion for a specific coupling, [Left to Solve PR 34191](https://github.com/lefttosolve2/open-math-agents/pull/34191), is distinct. We do not claim novelty over abstract Banach lattice methods, nor do we claim that the weaker essential-supremum/open-ball condition suffices, that arbitrary signed bounded sections are classified, or that the static theorem proves any dynamic financial-calibration conclusion.

The paper contains complete analytic proofs rather than numerical evidence. [Compiled proof](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md). No external referee acceptance or formal proof-assistant certification is claimed.
