# Quadratic direct kernels for vertex-coloring edge-weighting

An improvement of the kernels of Aute–Panolan–Philip ([FSTTCS 2026](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.7); [companion preprint](https://arxiv.org/abs/2609.27719v1)):

* **4k²+2k vertices**, same supplied cover and same alphabet, for both {0,1} and {1,2} (and every one-sign finite rational alphabet).
* **6k²+2k vertices** for arbitrary common finite rational alphabets, including mixed signs.
* **Polynomial bit kernel even when the alphabet is part of the input**, with O(k²) retained integer values and O(k⁸) total bits.

The direct transformation preserves only a common core, rather than original colors of the high cover vertices: their residual neighbors can be replaced by private leaves and their colors chosen greedily. The variable-alphabet result uses classical grid nonvanishing and Frank–Tardos compression.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

[Lean 4: end-to-end finite graph reduction and exact vertex bounds](Lean/AuteKernel/README.md).
