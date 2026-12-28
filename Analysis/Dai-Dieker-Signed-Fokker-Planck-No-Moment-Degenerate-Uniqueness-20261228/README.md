# Signed Fokker–Planck and basic-adjoint uniqueness without moments, even degenerate

For globally Lipschitz drift and globally Lipschitz C¹ diffusion coefficient (the first proof uses a uniformly continuous derivative; the companion removes uniform continuity) (rank may vanish, coefficients may grow linearly), every vague-continuous finite signed weak compact-test evolution with uniformly bounded total variation equals the Markov semigroup evolution, without any spatial moment. Finite signed stationary compact-BAR solutions are exactly finite signed invariant measures, with invariant Jordan parts. No stationary probability assumption is needed. The proof uses two-scale smoothing, inverse-distance synchronous coupling, derivative decay and compact cutoff duality.

[Original Dai–Dieker 2011](https://doi.org/10.1007/s11134-011-9236-z) Open Problem 2 concerned the piecewise OU model. The elliptic stationary case is already a consequence of Bogachev–Röckner–Shaposhnikov (2010/2011), Theorem 3; classical smooth duality and Jordan argument credited. Distinct proposed scope is degenerate/variable diffusion with finite signed no-moment evolution. No first original elliptic solution claim, reflected boundary theorem, merely Lipschitz diffusion derivative claim or unbounded TV.

[Proof](Proof.md) · [Independent cold audit](Audit-Analysis.md) · [Second audit](Audit-Director.md). Internal mathematical reviews, historical priority provisional.

## Stronger coefficient scope and generator core

[Companion](LocalC1-Feller-Core.md) drops uniform continuity of the diffusion derivative: continuous derivative and global Lipschitz suffice. It also identifies C_c∞ as a graph core of the Feller generator. Ethier–Kurtz Ch. 8 §2 Thm. 2.5 already gives generator closure for possibly degenerate C² covariance with bounded second derivatives and globally Lipschitz drift, including constant noise; no first claim in that prior scope. The present C¹ diffusion matrix, possibly non-C² covariance, and signed no-moment evolution are the proposed extension. [Cold review](LocalC1-Audit-Science.md) · [director review](LocalC1-Audit-Director.md).
