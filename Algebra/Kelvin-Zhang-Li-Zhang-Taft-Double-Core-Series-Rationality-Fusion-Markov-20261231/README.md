# Exact tensor-core series of the Taft Drinfeld double

For every finite module and every representation ideal in the Taft-double setting, the paper computes the exact core dimension of all tensor powers from finite fusion data, string shifts and normalized band-size thresholds.

- The leading constants are explicit finite reversible-chain constants, possibly depending on parity. Band-dominated growth has polynomial exponent zero; string-only growth has exponent 1, 1/2, or 0 according to the shift mean and variance.
- Every core generating series is algebraic.
- It is rational exactly when the surviving string syzygy shifts do not include both a positive and a negative integer. In biased mixed-sign cases the proof isolates the smaller opposite-drift contribution by subtracting rational terms and uses an exponential tilt and local central limit theorem. This remains decisive even if bands dominate the leading rate.
- The results transfer to the small quantum and precise small quasi-quantum groups in the source's odd-order, characteristic-zero scope.

**Prior:** Zhang–Li–Zhang [arXiv:2612.43197v1](https://arxiv.org/html/2612.43197v1) already establishes the tensor rules, representation ideals and gamma invariants used here. Chirvasitu–Hudson–Upadhyay established related Omega-algebraic series results for finite groups, and Meng (arXiv:2603.11592v2) gives related abelian p-group syzygy asymptotics and formal residue computations. These established results and methods are explicitly credited; no absolute historical priority is asserted.

See paper.tex, checker.py, checker.out and VERIFICATION.md.
