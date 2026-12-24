# Sharp moment threshold and logarithmic tails of the recursive-tree degree covariance mixture

**Status:** candidate research, two independent internal mathematical audits passed for the additional theorem. Not peer-reviewed or Lean-formalized; research priority provisional.

For every nonzero Gaussian projection, fixed absolute moment finite iff q<2κ where κ≈3.53767 solves 2^κ=1+3κ; exact logarithmic tail exponent −2κ, not exact regular variation or finite-n moment convergence. Both population and deterministic count normalization. Dependency: audited degree covariance mixture; second reviewer authored base but independently audited threshold.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [Corroboration from independent scalar/identity co-derivation](CORROBORATION.md), not counted as a fresh audit.
- [Degree covariance prerequisite](https://github.com/blakestone-x/math/tree/d17224a0866d9b6b1b4f5af393132f4ffc18137b/Probability/Bjornberg-Mailler-Root-Doubling-Discrete-Event-Degree-Covariance-Mixture-20261224)

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.
