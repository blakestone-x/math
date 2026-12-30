# Sharp consecutive parallelotope-moment ratios for \(p>2\)

The sharp ratio of successive Gram-volume means for arbitrary probability distributions is attained on the lines of an orthonormal basis when \(p>2\). In real, complex and quaternionic dimension \(d\), let \(A_j=\mathbb E[w_j^p]\), with \(w_j\) the Gram volume of \(j\) independently drawn unit vectors, and \(C_j=(d)_j/d^j\). We prove
\[
 (A_{j+1}/C_{j+1})^{1/(j+1)}\le (A_j/C_j)^{1/j},
\]
with exact nonzero equality only for uniform projective mass on an orthonormal basis. This gives the optimal successive ratio, completing the positive-exponent comparison posed in [Brazitikos–Liakopoulos (2025), Section 4](https://arxiv.org/abs/2511.18602v1).

The method pads an arbitrary target into an isotropic reference measure. Entropy contraction under deletion of a squared-volume reference tuple, followed by a Gram inequality and a cancellation of the added density, proves the sharp bound without target isotropy.

[Manuscript (PDF)](manuscript.pdf) · [TeX source](manuscript.tex)

The [companion paper](https://github.com/blakestone-x/math/tree/ee7ac7bc90013798868b24c56a5e05f7ba4f7249/Geometry/BrazitikosCarberyMcIntyre-ParallelotopeMoments-ExactAllRealExponentPhase-MixedAF-RealComplexQuaternion-20261230) treats the sharp spherical comparison below \(p=2\), individual extrema, inverse-moment finiteness threshold, and logarithmic endpoint. Together they determine the sharp consecutive ratios across all positive powers. The stronger Newton log-concavity question for \(p>2\) is not asserted.

The finite-index vector Maclaurin inequality has already been established in [He, WRS-P008587-v1](https://worldresearchstate.com/research/papers/WRS-P008587/v/1/); the present paper treats independent sampling from arbitrary probability measures with a different dimension-sensitive normalization. Classical determinant inequalities and the entropy contraction of [Cryan–Guo–Mousa](https://arxiv.org/abs/1903.06081) are credited.

- [Finite entropy foundations in Lean](Lean/FiniteEntropy/README.md)
