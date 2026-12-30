# Which lattice stencils recover smooth Gaussian local maxima?

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

## Main result

For smooth Gaussian fields with a full nonsingular joint height/gradient/Hessian law, discrete local maxima on a fixed lattice stencil have an exact Hessian-polytope height intensity in all dimensions. In d ≥ 2, **every fixed finite stencil** strictly overcounts continuum local maxima at each height.

The exact repair, for symmetric stencils containing coordinate axes and with vanishing physical radius, is to include **every primitive integer direction eventually**. This condition is necessary and sufficient even for total peak intensity of one such field, and also sufficient for total variation convergence of local peak height laws, expected spatial marked counts and eventual one-to-one pathwise recovery of Morse maxima under the stated no-tie/critical-point conditions. Integer multiples need not be included.

Classical Kac–Rice and Voronoi formulas are explicitly credited: the new connection is that the discrete rescaled gradient polytope becomes the metric lattice Voronoi cell, with volume equal to the Hessian determinant. Necessity uses a missing primitive direction and a robust open region of Hessian/gradient values that passes every other lattice comparison.

## Prior and scope

Primary: Dan Cheng and John Ginos, [arXiv:2610.27687v1](https://arxiv.org/abs/2610.27687v1), §6, which names multidimensional extension. Their one-dimensional exact/infill laws are prior. Lin–Schwartzman–Davenport [arXiv:2501.13239](https://arxiv.org/abs/2501.13239) finite lattice inference and Taylor–Worsley–Gosselin (Biometrika 94, 2007) high-threshold bounds and spurious diagonal-ridge observation are credited. No first observation of spurious peaks, no normalized-height ordering, no rough-field multidimensional claim, no irregular grid claim.

The proof was independently cold-audited twice. No Lean or external peer-review claim. Direct prior screening found no matching exact theorem, priority provisional.
