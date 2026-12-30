# Nearest-neighbor distances and pair correlation

An affirmative answer to the higher-dimensional question posed by Christian Weiß immediately after Proposition 1.8 of [Monatshefte für Mathematik 199 (2022), 909–927](https://doi.org/10.1007/s00605-022-01742-w).

In any compact metric space with a polynomial covering bound, the uniform error of the scaled radial pair-count function from a continuous limit vanishing at zero is at least one quarter of the reciprocal of the number of distinct scaled nearest-neighbor distances. The theorem applies to arbitrary triangular arrays, repeated points, and every norm on a finite-dimensional flat torus.

This rules out Poissonian pair correlations whenever the number of nearest-neighbor distance types stays bounded along an infinite subsequence. The proof uses elementary packing and a jump in the pair-count function. Existing one-dimensional finite-gap obstructions and known Kronecker sequence results are credited.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)


[Complete indexed metric theorem in Lean](Lean/ExactIndexedMetricObstruction/README.md), including the quantitative bound and actual divergence of nearest-distance types.
