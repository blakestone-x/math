# General bounded integer matrix-grid laws: unique finite-defect completion

**Status:** Complete proof in the stated matrix-grid and stationary scopes. Successive proof packets, including removal of coding and full-lattice assumptions, each passed independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md) · [Moran and scalar companions](../README.md)

In arbitrary fixed dimension, consider uniformly bounded invertible integer matrix bases with summable inverse-product norms, a finite family of uniform finite digit laws each with at least two digits, and local Fourier mask zeros on the corresponding dual lattice grids. Every orthogonal exponential family of finite codimension d has a unique completion by exactly d exponentials. No a priori injective coding, full-lattice digit differences or spectrality assumption is needed.

For stationary expanding integer matrix laws with global real Fourier zeros all integral, the conclusion follows without a priori overlap or lattice restrictions. Coding is inferred **conditional on the existence of a finite-defect family**; there is no universal spectrality claim. The mechanism combines integer-residue tail projections, atomless torus-factor rigidity and the mask phase-annihilator grid condition. Unbounded matrices and arbitrary non-grid zero sets are outside scope.

Deng–Dong–Li JFA 2019 complete-spectrum tree structure for integral Fourier-zero laws and earlier and recent adjacent tree/spectrality and nonvanishing results are credited, as are our immutable consecutive-digit and scalar-grid companions. Historical/24-month/90-day equivalent-term, exact primary, own repo and live WRS checks on December 29, 2026 found no overlapping cofinite completion theorem. Priority provisional.

Compile twice with pdfLaTeX. Source SHA-256 024f6cdd6e273a2770a8b07cdf5120fdb3d6e614d0a38918fd84c8350850dde3; PDF SHA-256 d7c80de01b574b53cd4059eee883a580c69959a09389eda0a99ac7cdd7406b4d; seven pages individually visually inspected.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/CoherentBranches/README.md). Literal integer-matrix coherent branches, eventual integer representatives and finite complex mask-annihilator grid containment. 30 declarations checked in two clean runs. Compactness selection, Hilbert tails, coding and complete finite-defect theorem remain prose.
