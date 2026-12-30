# Polynomial stability of adaptive entropy recovery for finite Thoma spectra

**Result:** for every fixed (r), (r+1) adaptive entropy observations recover any Thoma spectral measure having at most (r) distinct nonzero positions, with (W_1) error at most (Cdelta^c), where (c>0) and (delta) is an adversarial absolute error bound. One deterministic Borel query rule works independently of the noise level.

In particular, the three-query regime on (Omega_2) now has a positive-power upper bound. The optimal exponent is **not** determined. This is an analytic/real-algebraic existence theorem, not a practical or efficient numerical recovery algorithm.

## Original question and contribution

Guang-zhen Ren, [Recovery of Thoma parameters from cycle values and Schur functors, arXiv:2612.46390v1](https://arxiv.org/abs/2612.46390), 29 December 2026, Theorem 1.11, establishes the necessary and sufficient number of queries and uniform consistency. His closing question in Section 7 explicitly asks for the optimal worst-case error of three adaptive entropy queries with unknown integer multiplicities. The new result strengthens the qualitative consistency theorem by supplying a power law at the minimum query count, without asserting sharpness.

The key mechanism combines the source's pressure transform and variation-diminishing count with a compact semialgebraic model for the dual price. A uniform quantitative inverse then bounds lengths of nearly indistinguishable query sets. A multiscale reciprocal-multiplicity gap avoids paying for enormous integer labels at the finest noise scale. Summable bad-set bounds give one Borel final query valid at every noise level.

## Files and verification

- `manuscript.tex`: complete standalone proof, source dependencies and limitations.
- `VERIFICATION.md`: two internal independent analytic audits and prior-art check.

Build the LaTeX manuscript by running `pdflatex manuscript.tex` twice. No numerical experiments or formal Lean proof are claimed. Both internal audits passed; external review and priority remain provisional.


[Compiled manuscript](manuscript.pdf).
