# Integral core presentations for arithmetical graph critical groups

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification and reproducibility](VERIFICATION.md)

**Internally independently audited theorem.** We give a single integral cokernel presentation for arithmetical graphs with arbitrary chosen unit-edge pendant chains attached to a weighted connected core, including cores with cycles.

At each root, compute the Smith factors of the terminal multiplicity quotient list. Keep all but its two largest factors as local cyclic summands; two explicit integer label vectors g,h determine the remaining core presentation as D_g⁻¹ L_W D_h⁻¹, where L_W is a weighted Laplacian with original edge weights multiplied by the labels of its endpoints. The abstract integral cokernel isomorphism holds without Lorenzini's global chain condition or equal prime minima; it need not be a symmetric or canonical presentation.

Consequences:
- For a simple arithmetical tree with s≥2 branch vertices, a residual integer presentation of size at most 2s−1, independent of terminal and connecting chain lengths.
- An exact two-branch residual group formula with two explicit Smith factors (one for adjacent branches), with primitive normalization or the correct common-gcd-squared adjustment.
- Explicit fixed simple trees admitting arbitrarily many different primary group types despite identical pointwise prime valuations of their primitive vertex labels.

The earlier local chain elimination method and tree results of Lorenzini (1992), the Archer et al. framework and critical-ideal work of Corrales–Valencia are substantial prior art, explicitly credited. The contribution is the precise arbitrary-core integral presentation and its scoped consequences, not a new starlike formula, realization theorem or order extremum.

Independent exact replay (Python 3.12.16/SymPy 1.14.0) passed 1,380 prime-level Smith comparisons across 275 graph/tree fixtures. See:
- [weighted core checker](verify_weighted_core.py)
- [two-branch checker](verify_two_branch.py)
- [all-tree compression checker](verify_all_tree_compression.py)
- [actual executed output](exact-output.txt)

This is an analytic proof with independent exact corroboration, not a fully formalized Lean theorem, external peer review or definitive priority claim.
