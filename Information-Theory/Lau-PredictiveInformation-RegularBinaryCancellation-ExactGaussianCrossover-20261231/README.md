# Exact Gaussian crossover of predictive information at input cancellation

[Manuscript PDF](paper.pdf) · [Proof source](paper.md) · [Numerical replay](Diagnostics/replay.py) · [Replay output](Diagnostics/replay.log)

For a stationary binary hidden-phase device with an output-determined permutation update, assume regular interior cancellation of the two output laws. As the observation length L increases and the squared probability difference vanishes in proportion to 1/L, the finite-window predictive information converges to an explicit function of one parameter. This gives the exact coefficient of the inverse-square observation length, not just its order.

The source is Hon Wai Lau, [arXiv:2612.47184v1](https://arxiv.org/abs/2612.47184), Appendix E.3 and F.4, which establishes the inverse-square order and illustrates numerical data collapse. This proof uses an exact stationary conditional-entropy identity for permutation updates and a conditional likelihood martingale CLT; the Gaussian mutual-information/I-MMSE tools are classical.

For a target of 0.9 bit, the universal rescaled Gaussian threshold is approximately 19.70231231549. In binary outputs with cancellation probability 1/2 and slope difference one, J=4, so the needed per-side window length is asymptotic to 4.92557807887 times the inverse square of the output-law difference.

The diagnostic evaluates the universal threshold and the exact finite-record binomial law in the deterministic alternation example. The theorem does not cover general noninvertible, multi-state or support-changing marginal hidden-state processes.
