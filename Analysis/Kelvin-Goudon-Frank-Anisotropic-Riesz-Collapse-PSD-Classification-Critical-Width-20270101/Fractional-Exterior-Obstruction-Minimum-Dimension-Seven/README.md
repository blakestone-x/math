# Fractional exterior obstructions for anisotropic Riesz equilibria, dimensions seven and nine

Explicit even angular polynomials with strict positivity in both physical and Fourier space give stationary unit-ball Barenblatt profiles that nevertheless violate the exterior equilibrium inequality:

- N=7, fractional order s=3/4, repulsion exponent N−2s=11/2, probe radius 21/20.
- N=9, s=3/4, repulsion exponent 15/2, probe radius 11/10.

The normalized exterior gaps have exact rational upper bounds below −1/100000 and −1/10000, respectively. The dimension-seven case is in the smallest dimension not covered by the previously established sufficient range in 1/2<s<1. Both failures persist on open fractional-order intervals and angular coefficient neighborhoods.

This resolves particular fractional cases of Goudon's numerical-only obstruction (§7.5); He (Dec 28, 2026) already proved an exterior obstruction at N=11, repulsion exponent 8 (fractional order 3/2), and is explicitly credited. This does not claim the first high-exponent counterexample, the first possible repulsion exponent, or the actual non-Barenblatt minimizing measure.

- [Manuscript](paper.tex)
- [Verification](VERIFICATION.md)
- [Dimension-seven exact checker](dimension-seven-checker.py) / [output](dimension-seven-output.txt)
- [Dimension-nine exact checker](dimension-nine-checker.py) / [output](dimension-nine-output.txt)
- [Independent exact reconstruction](independent-checker.py) / [output](independent-output.txt)
- [Goudon primary source](https://arxiv.org/abs/2612.50968)
- [He primary prior](https://worldresearchstate.com/research/papers/WRS-P013606/v/1/paper.pdf)

Run each checker with Python 3. No external dependencies or numerical optimizer are required.

## All higher dimensions by a transverse Poisson lift

[Read structural lift](Transverse-Poisson-Lift-All-Higher-Dimensions/README.md): Transverse Poisson lift: any strict fractional Barenblatt exterior failure with base m−2s>1 gives one in EVERY higher dimension at the same s, with smooth strictly positive physical/Fourier angular factors and rational polynomial option. Hence every N≥7 fails sufficiency on one common open s-interval around 3/4; fixed shape/smoothing works on compact subinterval per N. Exact normalized marginal, distributional positive continuous Fourier convolution, monotone elongated support and angular smoothing; prior He endpoint, Goudon numerical and N7 rational certificate credited. Dual independent math and exact fidelity PASS; no claim all s or arbitrary support.
