# Exact annealed equilibrium complexity for bounded finite-piecewise-affine Gaussian recurrent activations

**Status:** complete scoped theorem; two independent internal hard mathematical audits. Not externally peer-reviewed or fully formalized in Lean. Priority provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

For a bounded continuous activation with finitely many affine pieces, vanishing only at zero, the exact Touboul variational formula extends to every fixed positive cutoff, the maximal shell (an exact finite-n expected count), and the actual all-nonzero count. Unequal one-sided slopes, nonmonotonicity, signed and zero slopes, and maximal plateaus are allowed. A uniform Gaussian conditioned-product entropy tensorization argument handles empirical activity down to order 1/n without exchanging cutoff and dimension limits. This addresses the finite-piecewise-affine subclass of the nonsmooth extension explicitly left open in arXiv:2612.43803v1 §5. The separate hard-clipped companion proves the heuristic quadratic onset coefficient; no universal onset, quenched count, training or stability claim here.

Build with pdfLaTeX twice. Five pages visually checked, no warnings or overfull boxes on second pass.
