# Two sharp noise caps for real-axis sampling of rapidly decreasing entire functions

**Status:** internally independently audited analytical theorem.

For fixed strip and weight parameters and local slow variation ω(t+1)/ω(t)→1, the logarithmic deterministic minimax recovery error in every joint limit of sample count n→∞ and noise ε→0 equals the minimum of the source's noiseless sampling rate and a noise rate λ_c log(1/ε), where λ_c incorporates two distinct obstructions: propagation into the target strip and loss of information in spatial tails. Arbitrary real fixed observation noise weight c is allowed. On the real axis, p=0 and c≥a, the extra local slow-variation hypothesis is not needed.

The matching upper bound uses fixed nonadaptive sample nodes and potentially nonlinear feasible-set recovery. It does not assert linear noise optimality, computational efficiency, or arbitrary weights outside the stated exception. Śliwa (arXiv:2612.45074v1) proves the sharp noiseless rate; classical Fekete, harmonic interpolation and analytic continuation tools are credited.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
