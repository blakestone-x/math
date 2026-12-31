# The arithmetic rank of quantum calibration

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Source and proof checks](VERIFICATION.md)

A finite criterion determines exactly which unknown amplitude and calibration parameter directions can have quadratic Fisher information in passive finite-level sensor arrays with finite-range Gaussian noise.

The rank map has two types of rows:

- Fourier overlaps of the ideal periodic noise-free gap patterns.
- Differences in derivative responses between distinct physical level pairs that realize the same ideal gap.

Every direction in the kernel has at most linear quantum Fisher information, even with arbitrary within-shot entanglement and references. Every nonkernel direction achieves quadratic information at exact calibration. A common independent fresh-array protocol attains the full high-gain Fisher rank at total sensor budget N, with a quantitative lower matrix bound of order N² exp(−C N‖ε‖²).

A new example shows that a three-level sensor can have quadratic calibration sensitivity at an irrational signal frequency even when its ordinary amplitude sensitivity is necessarily linear.

This extends [Drif's scalar protection criterion](https://arxiv.org/abs/2612.48553) to unknown level perturbations, with no restrictions on repeated ideal gaps. It concerns local Fisher information in the stated mathematical model, not a global estimator or hardware claim.
