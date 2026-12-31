# Failure of nonlinear mean ergodic convergence in a pinched negatively curved Hilbert manifold

**Complete counterexample to the unrestricted Hadamard-space extension of Baillon's nonlinear mean ergodic theorem.** A single strongly continuous semigroup of nonexpansive self-maps on a complete smooth Hilbert manifold with sectional curvature uniformly between two strictly negative constants has common fixed points. One orbit itself Delta-converges, but both its time-one discrete and continuous integral Karcher means have two different Delta-cluster points.

The source is [Khatibzadeh–Pouladi, arXiv:2005.08251v1, p. 3 and Theorems 1.2, 3.5](https://arxiv.org/pdf/2005.08251). Their stated theorems assume (Q4); the counterexample answers the unrestricted question, not their conditional theorems. The 2026 asymptotically nonexpansive extension still assumes (Q4). Earlier weak-midpoint failures (Kell and Lytchak–Petrunin), Anakkamatee–Dhompongsa's Property (N) theorem, and classical Hilbert maximal monotone evolution are credited.

The proof constructs a concave time-changed Gaussian-translate trajectory, extends its negative velocity graph to a bounded-range full-domain maximal monotone operator, and lifts the resulting contraction semigroup to a warped Hilbert manifold. Long and short prefix subsequences have different rescaled limiting laws. An exact fourth-order expansion separates their weak limits. A local-preserving smooth warp change produces strict negative pinching.

- [Proof PDF](manuscript.pdf), [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Optional numerical expansion diagnostic](diagnostic.py), [output](diagnostic.txt) (not used as proof).

No finite-dimensional, constant-curvature, or smoothness-of-semigroup-maps claim is made.

- [Lean monotone-extension core](Lean/MonotoneExtension)
