# Relative asymptotics for the parity oscillator of two long cycles

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For independent uniformly random k-subsets of an n-element set, write c=n−k and let κ(1) be the signed overlap parity expectation. The normalized two-cycle parity oscillator from Desai's formula differs from κ(1) by a relative error at most 40(c+1)/n when c≤n/32. For all c=o(n), its sign and logarithmic decay follow from the hypergeometric Jacobi-root representation, even when κ(1) is exponentially small.

Primary: [Desai, arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448). The **absolute** critical and supercritical thresholds of Question 17.4 were already established by [TrueTuring on December 6](https://the-omega-institute.github.io/trureturing-mdbook/Problems/desai-q17-4-near-full-oscillation.html), which is explicitly credited. This is a stronger relative estimate only in the sublinear-deficit regime, not a new solution of the absolute threshold or other scaling regimes.

Two independent audits passed. Run `node checker.js` and `node independent-checker.js` for exact rational diagnostics. Classical hypergeometric real-zero factorization and Jacobi recurrence credited; no absolute priority or external peer acceptance claim.