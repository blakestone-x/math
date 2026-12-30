# Sharp Sobolev arithmetic centering for fixed-sampling periodic and quasiperiodic CLTs

## Main results

- For a totally irrational translation on an arbitrary finite-dimensional torus, (s>d/2) and (0<H<1), every real zero-mean (H^s) observable has normalized Birkhoff sums (N^{-H}sum_{j<N}f(x+j\alpha)) tending uniformly in phase to zero iff the small-divisor quantity `|k|^{-s} ||k·α||^{-(1-H)}` is bounded over nonzero integer frequencies. The operator norms tend to zero iff this quantity tends to zero at infinity; the two limsups are comparable up to dimension/smoothness/exponent constants. Failure yields a single real observable unbounded at any prescribed phase.
- On the circle the bounded condition is exactly `sup_j q_{j+1}^{1-H}/q_j^s < ∞`; the unit-ball condition uses a vanishing quotient.
- For the specified jointly weak-Feller, uniformly weighted-geometrically-mixing phase-dependent Markov kernels, a discrete future Poisson equation yields a CLT at fixed phase increment. For irrational increments the variance is the Haar phase average; for rational circle increments it is the actual orbit average. Universal replacement of phase means by their Haar mean at root-N scale is characterized by the same arithmetic test with H=1/2. Failure occurs even for a positive-variance OU process plus a continuous phase observable.

## Sources and limits

[Chen–Sun–Xie–Zhang, arXiv:2612.46692v1](https://arxiv.org/abs/2612.46692v1) develops periodic SDE limit theorems and weighted ergodicity; its discrete EM results use commensurate vanishing step and long-time limits. Our fixed-exact-observation theorem is distinct, not a correction to their result or a bound for fixed-lag Euler bias. Classical Fourier norm, geometric sums, continued fractions and martingale CLTs are credited. [Lacey, J. Analyse Math. 61 (1993), 47–59](https://lacey.math.gatech.edu/r.html) concerns closely related modulus/Diophantine-type rotation CLTs; its full text was not obtained for direct endpoint comparison, so exact priority over it is not asserted. [Dick et al.](https://arxiv.org/abs/1608.08687) studies mixed-smoothness Kronecker lattice quadrature, and [Kirk–Lemieux](https://arxiv.org/abs/2612.28416) studies randomized parameter selection for Kronecker sequence quadrature. No claim of a first general discrepancy estimate.

No random-initial-phase distributional theorem, Berry–Esseen rate, unverified quasiperiodic diffusion existence, or Euler approximation comparison is asserted.

The proof is entirely analytic. See the standalone manuscript and verification summary.
