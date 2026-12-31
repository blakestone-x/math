# Square-root uniform continuity and positive-time range closures for discrete Laguerre Markov semigroups

**Status:** rigorous analytic companion, two independent cold reviews passed.

For any β>0 (α=β−1), take the conservative ground-state transformed Laguerre birth–death semigroup P_t on bounded sequences with birth n+β and death n. Let ρ(n,m)=|√(n+1)−√(m+1)|.

## Results
- P_t sends every bounded sequence to a square-root Lipschitz sequence, with an absolute Ct^{-1/2} seminorm bound for 0<t≤1, independent of β.
- The exact norm strong-continuity space is BUC_ρ, and the norm closure of the range of P_t is BUC_ρ at **every** positive time.
- For every 0<s<1, square-root s-Hölder regularity is equivalent to the norm time-increment bound O(t^{s/2}); the direct Lipschitz implication holds at s=1, but not a claimed converse.
- For α=0 in the source strict inverse-factor ranges, all bounded left factors are F_0+Lπ, where π is the quotient map to ℓ∞/BUC_ρ and L is arbitrary bounded into ℓ∞. The canonical matrix has the minimum operator norm, exactly, and is the unique weak-* continuous factor. Right factors are unique if they exist.

The proof uses a branching/negative binomial row representation, binomial shift smoothing, a displacement moment estimate, weighted Parseval holomorphy, and a dyadic telescoping argument. It concerns the **ground-state transformed Markov semigroup** for general α, not the untransformed general-α heat semigroup.

## Attribution and scope
- Alexander Kostenko, [Heat kernels of the discrete Laguerre operators](https://doi.org/10.1007/s11005-021-01372-7), Lett. Math. Phys. 111 (2021), article 32, prior birth–death description, Meixner kernel and conservative semigroup.
- Rodrigo Barberán and Pedro J. Miana, [The discrete Laguerre operator on ℓp: spectra, heat semigroups and factorizations](https://arxiv.org/abs/2612.48219), v1, prior α=0 holomorphy and strict inverse factors.
- K. Esmeral and E. A. Maximenko, [Radial Toeplitz operators on the Fock space and square-root-slowly oscillating sequences](https://arxiv.org/abs/1505.07906), prior square-root BUC algebra in Fock spectral setting.

No claim to the first definition of the square-root BUC algebra, general interpolation theorem or untransformed general-α heat theorem. Literature screening remains provisional.

## File
- `manuscript.tex`: standalone analytic proof, attribution and boundaries.

## Verification
Two independent analytic audits passed the PGF, all-β smoothing, strong continuity, fixed-time range closure, Hölder characterization, and exact factor ambiguity/minimum-norm claims. No proof-assistant or external peer review claimed.

