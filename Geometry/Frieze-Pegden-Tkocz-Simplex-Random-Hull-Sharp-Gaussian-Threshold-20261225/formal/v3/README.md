# Additional independently replayed Lean v3 simplex proof components

**Status:** 16 actual Lean theorem source checks, standard axioms only. This extends the previously archived 13-theorem partial v2; it does not formalize the full sharp threshold.

V3 maintains the earlier centered-tilt and product-block amplification proofs and adds (i) the exact tilted Laplace lower bound conditional on the local density hypothesis, (ii) the normalized barrier identity, and (iii) its deterministic upper inequality. The actual local-density anti-concentration theorem, normalized exponential-to-uniform simplex probability transport, HLO median sampling bound, and Gaussian hull profile remain outside this file.

- [Exact v3](FPTBarrier.lean)
- [Author compile receipt](author-v3-receipt.md)
- [Independent source kernel replay](independent-v3-replay.md)
- [Director compile stdout](director-replay.log)
- [Earlier v2 package](../README.md)

Use the parent folder's pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. From parent formal directory, after `lake update` and `lake exe cache get`, run `lake env lean v3/FPTBarrier.lean`. The author, independent reviewer and director actually replayed the v3 source against the pinned local dependencies; a clean public checkout has not yet been independently replayed.
