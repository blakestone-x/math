# Hard-clipped Gaussian recurrent networks: sharp quadratic equilibrium onset

**Status:** complete scoped theorem; dual independent internal mathematical hard-pass audits. Not externally peer-reviewed or fully Lean-formalized. Priority provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

For Gaussian recurrent networks with the hard-clipped sigmoid, the expected nonzero-equilibrium count has an exact variational exponential rate, equal to \(-\kappa(\sigma)\) for \(\sigma\le1\) and positive for every \(\sigma>1\). As \(\epsilon=\sigma-1\downarrow0\), that rate is \(\epsilon^2/3+o(\epsilon^2)\), confirming Touboul's explicitly heuristic coefficient in arXiv:2612.43803v1 §5. The theorem also establishes the plateau-inclusive fixed-cutoff variational formula, the actual all-nonzero count, and the logarithmic localization of nearly optimizing measures. The source Gaussian determinant theorem and matrix bounds are essential prior. No quenched count, training, dynamics, or unrestricted nonsmooth activation claim.

Build with two passes of pdfLaTeX. Six pages visually checked; no warnings or overfull boxes on second pass.
