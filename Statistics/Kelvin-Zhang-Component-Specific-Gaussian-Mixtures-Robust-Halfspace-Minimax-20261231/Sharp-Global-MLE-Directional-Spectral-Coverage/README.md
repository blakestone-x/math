# Global MLE rates under directional spectral coverage

A partial resolution of the maximum-likelihood question at the end of [Zhang, arXiv:2612.49006](https://arxiv.org/abs/2612.49006).

Any global unpenalized MLE achieves the source's exact fixed-dimensional joint/mean/covariance Wasserstein rates, together with squared Hellinger and observable-moment error O(1/n), on a compact covariance box u<2l, without separation or positive lower bounds on all weights. More generally the upper holds when, for each direction, some true component of weight at least w*>0 has directional precision at most 1/v*, for a fixed v*>u/2. The chosen atom can vary by direction; the two crossed diagonal covariances in the proof demonstrate strict improvement over the single-broad-component condition.

The proof uses Liu–Moitra's earlier annihilator, a new normalized analytic Gaussian envelope via triangular integration, and uniform midpoint likelihood bracketing. Distinct from the [robust halfspace companion](https://github.com/blakestone-x/math/tree/f6977130beb28115c12d882626055a3c30817cc5/Statistics/Kelvin-Zhang-Component-Specific-Gaussian-Mixtures-Robust-Halfspace-Minimax-20261231). No unrestricted wide-box MLE claim, no matching lower for every restricted covered subset, and no claim about local likelihood optima. External review pending.

[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
