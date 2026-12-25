# Roos's weighted Bernoulli permutation diagonals: exact ultrasmall-defect crossover

**Status:** two independent internal mathematical audits passed, with separate exact/high-precision perturbation tests. Not externally peer-reviewed or Lean-verified. Priority provisional.

For arbitrary independent Bernoulli probability matrices with a uniform random permutation diagonal and bounded mean, the complete limit law is Poisson plus macroscopic independent Bernoulli variables. When the mean-minus-variance defect tends to zero, the total variation from the mean-matched Poisson law has two asymptotically additive terms: the signed second-difference norm times the actual defect and the truncated-exponential baseline. This includes continuously tiny defects smaller than any inverse polynomial and the exact zero-defect case. The earlier convergence criterion, signed second correction and baseline are credited to earlier literature (including Roos 2024).

- [Paper PDF](proof.pdf) · [LaTeX](proof.tex) · [Exact clarified v2](v2-clarified.tex) · [Exact audited v1](v1-audited.tex)
- [Cold audit 1](audit-predual.md) · [Cold audit 2](audit-taranenko.md)
- [Roos 2024](https://arxiv.org/abs/2409.01845v1)

The v2 change only clarifies n≥2 and the degree-n truncation convention. Typesetting source adds layout settings. The binary-board classification and Stark special case are not counted as independent new resolutions.
