# Complete simultaneous large-tuning TVD phase theorem

**Result.** Resolves the actual-estimator regime left open immediately after Theorem 2.2 of [Ghoshal–Goswami–Chatterjee, arXiv:2612.47023v1](https://arxiv.org/html/2612.47023v1): λ_n/√n→∞ and λ_n/n→0 jointly, rather than taking a fixed normalized tuning constant to infinity after the sample-size limit.

For a fixed finite piecewise constant signal with positive block lengths and iid centered finite-variance errors, we prove:

- Unnormalized dual error at each true change is tight, giving an O_p(1/n) approximation of the true-block oracle on compact interiors.
- Equal nonzero jump signs: oracle exactly isotonic (or antitonic) with high probability, and actual pointwise Brownian slope fluctuations.
- Whole constant signal: sample mean with high probability.
- Unequal signs: exact block-length shrinkage bias plus Gaussian n^(-1/2) fluctuation, uniformly on compact interiors.
- Joint fixed finite collections of interior points.

Credits: source deterministic oracle restriction/error (Lemmas 3.8, 3.10), its midpoint-crossing argument, and standard GCM and Brownian tools. No fixed-c theorem, exact change-location recovery, boundary asymptotics, growing number of blocks, or λ comparable to n claim.

Two independent analytic reviews passed. No numerical or formal-verification claim. [Compiled proof](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md).