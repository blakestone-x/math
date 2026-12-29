# Sharp edge-length volume bounds for simplex prisms

**Status:** internally audited proof, not externally refereed; priority provisional.

[Manuscript (PDF)](manuscript.pdf) · [Readable proof](manuscript.md) · [LaTeX source](manuscript.tex)

For any genuine convex combinatorial simplex prism with total edge length L, in dimension three the unique maximizer is the equal-edge right triangular prism. In every dimension d≥4 the sharp supremum is the volume of a regular d-simplex of edge-sum L, approached by collapsing frusta and never attained by a genuine simplex prism. No parallelism assumption is necessary. Further three-dimensional results include sharp bounds for parallel-base quadrilateral-sided prismoids and arbitrary convex pyramids, plus a strict planar-belt bipyramid bound.

This does not resolve the unrestricted Melzak conjecture or its unrestricted higher-dimensional analogue. The classical regular-simplex inequality and ordinary translated-prism precedent are explicitly credited.

## Reproduction

Run `python verify-scalars.py` and `node verify-prism-volume.js`. The exact output is retained in verification.txt and prism-verification.json. The finite checks supplement the analytic proof; they are not the proof. The PDF is produced with `python render_pdf.py manuscript.md manuscript.pdf` (ReportLab, Matplotlib and fonts); the standalone LaTeX source was generated using Pandoc, not compiled in this environment.

## Independent checks

Two independent internal reviews reconstructed the higher-dimensional signed-volume, projection, nuclear-norm and scalar arguments. One independently verified 800 exact geometric cases in dimensions 4–7; the other supplied the uniform coefficient inequality. Separate independent reviews checked the triangular-prism proof, parallel-base and pyramid equality cases. All scopes and limitations are stated in the manuscript. No external acceptance or definitive priority is asserted.
