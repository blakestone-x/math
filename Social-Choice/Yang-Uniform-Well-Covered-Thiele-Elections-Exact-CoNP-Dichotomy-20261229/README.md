# Uniform greedy exactness in approval elections: a complete Thiele-rule complexity dichotomy

[Five-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Finite corroboration checker](check_reduction.py) · [Verification](VERIFICATION.md).

For every fixed polynomial-time computable normalized nonnegative rational Thiele weight sequence, recognizing whether greedy approval selection is optimal at every committee size is trivial for constant weights and coNP-complete for every nonconstant rule. Hardness holds even when the greedy choice is unique in every round, there can be only one bad committee size, and ballot size is at most one greater than the rule's initial constant run of weights. That ballot-size restriction is tight.

This answers [Yang arXiv:2612.42236v1](https://arxiv.org/abs/2612.42236), §8 uniform well-coveredness question for the stated rule classes. Yang's earlier fixed-size dichotomy and representation lemma are prior. The new reduction localizes all possible greedy failure to one size via a signed quadratic objective and realizes it by ordinary approval ballots for either sign of the first weight deviation. AI-assisted, two independent mathematical hard audits, prior priority provisional. No parameterized fixed-size novelty claim.

[Lean-verified finite signed-quadratic and ballot-realization core](lean/README.md): 18 actual declarations and separate importer; full greedy and complexity reduction remain prose.
