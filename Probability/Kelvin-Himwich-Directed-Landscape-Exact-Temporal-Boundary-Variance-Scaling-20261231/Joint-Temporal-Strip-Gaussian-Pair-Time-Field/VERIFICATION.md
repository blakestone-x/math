# Verification

Status: analytic proofs independently reconstructed. Same-strip CLT reviewed by three independent mathematical reviewers, overlapping-strip CLT by two; all passed. No numerical simulation or formal verification was used. External review and priority assessment remain pending.

## Main independent checks

- The local response field approximation is in scaled (L^2) on the actual strip probability space, not merely equality in law; the exact density-square companion proves the strong signed density, covariance-scale localization, and cutoff removal used here.
- For fixed local fields, spatial mixing is applied to ordered finite intervals, grouping all preceding blocks into one compact interval; no infinite-union mixing assumption. The gap (log N) dominates the number of blocks under exponential-cubic mixing. Discarded gaps have (o(N)) total length, hence negligible normalized variance by integrable covariance.
- Independent-block fourth moments use the crude Jensen bound (O(b_N^4)), with block length (b_N=N^{1/5}), so the total normalized fourth moment is (O(b_N^3/N)	o0). Cross covariance kernels are integrable and translation continuity gives variance limits for arbitrary compact (L^2) vector weights; scalar and zero-variance branches checked.
- Temporal factorization is a full-strip sigma-field identity (Himwich–Parekh v2 Definitions 1.3, 1.7, 1.8 and Lemma 1.9), not merely independence of selected two-time values. Exact overlap covariance follows conditional independence of the exclusive parts given the common strip and tower property. Polarization of the exact variance theorem gives the desired coefficient.
- Common rescaled landscape for overlapping strips: local fields are jointly stationary with fixed square supports over a finite temporal span; normalization factors (ell_j^{1/3}) in spatial averaging checked. No independent copies of overlapping strips used. Compact approximation transfers through Cramér–Wold and limiting second moments.
- Pair-time white-noise representation integral exactly equals ((9/2)|Icap J|^{4/3}), including zero overlap. Adjacent interaction covariance with individual values vanishes and its variance is strictly positive for nonzero response.

Source version and prior checks: [Himwich v1](https://arxiv.org/abs/2612.49129v1) states sharp exponent rather than a Gaussian law; [Himwich–Parekh v2](https://arxiv.org/html/2404.16801v2) proves spatial mixing (Theorem 3.4 and Corollary 3.5) and noise factorization. Fresh exact-topic searches and older literature revealed no same joint limiting law; external priority remains provisional. The independent-block CLT is classical, and the novel contribution is the conditional response-field application and overlap covariance.

No arbitrary interval-index process tightness, raw passage CLT, or universal nonvanishing product claim.
