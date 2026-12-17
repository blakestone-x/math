# Independent audit and reproduction

**PASS (internal mathematical audit).** Exact audited theorem SHA-256: `ccba5293dd82c9dfbf86f29a01024bd043f30b14913125beab8fc3a1d10d9465`.

The independent review checked the pinned lower-support hypotheses, BV slice and variance constants, persistence of the product of the Hessian constant and the support upper bound under iteration, the primitive quotient lattice, randomized lift bound, shear and holonomy estimates, finite-cover degree, and the direction and normal factor of the BV area comparison. The upper bound comes directly from pulling back a competitor on the two-dimensional quotient; the lower bound does not claim that minimizers lift to minimizers.

Run `node check.js` to replay the outward rational evaluation of all nine chart quantities, the support cutoff and tensorization guards, and the strict final midpoint margin. The independently reproduced lower margin exceeds (1.50504\times10^{-7}) in the normalized scores, after allowing the proof's score errors; the theorem uses the weaker margin (1.4\times10^{-7}).

Context: [Corneli et al., *Double Bubbles in the Three-Torus*, §3](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf) discusses concavity in a paper centered on the cubic torus. This calculation does not resolve the cubic case. The sources pinned in the theorem supply the two-dimensional profile and its local chart. A December 17, 2026 literature pass did not establish a priority claim. Internal audit is neither external peer review nor formal verification.
