# Uniform fixed-cardinality binary projective Gram profile

For a uniformly sampled prescribed-size subset of the nonzero binary m-vectors (m≥3), the nonsingularity probability is exactly zero when the smaller of the subset and its complement has fewer than m points. If that smaller size is m+r, its asymptotic probability is the infinite odd-factor product times the even-factor tail beginning after floor(r/2), with uniform absolute error O(m^4 2^{-m}).

This answers the fixed-cardinality asymptotic question asked in Section 6 of [Ishizuka, arXiv:2612.50304v1](https://arxiv.org/html/2612.50304v1). The earlier symmetric matrix count, subspace mass formula, independent rectangular limit and unconstrained-cardinality aggregate count are credited; none is claimed as new. The proof uses finite-field character estimates, orthogonal complement duality and an exchangeable pairing argument.

- `paper.tex`: theorem and complete analytic proof.
- `checker.js`: supplementary exact small-dimensional diagnostics (Node.js).
- `checker-output.txt`: original diagnostic output.
- `VERIFICATION.md`: audit scope and run information.

No claim is made about applications, exact finite-cardinality counts, all rank probabilities, or extension beyond the binary subset model.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
