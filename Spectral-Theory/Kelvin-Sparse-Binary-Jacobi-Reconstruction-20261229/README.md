# Recovering sparse binary Jacobi potentials from one spectrum

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

A binary word defines a tridiagonal matrix with that word on its diagonal and unit adjacent off-diagonals. The characteristic polynomial generally does not distinguish all words up to reversal. We prove a deterministic sufficient condition for one-spectrum reconstruction based on gaps and their actual adjacent-pair sums, requiring only limited noncollision conditions with arbitrary pair sums.

Consequently, for length n and weight k=o(n^{1/4}), k≥1, the number of distinct characteristic polynomials is asymptotic to (1/2) binomial(n,k), uniformly along such sequences. The theorem's qualified words reconstruct up to reversal even among arbitrary integer diagonal competitors with the same unit off-diagonals; the first two spectral moments force those competitors to be binary. The normalized formal logarithm of an interaction partition function has connected support, and the first two nonzero residual coefficients identify the hidden gap path.

This is a sparse-sector asymptotic, not the unrestricted dense counting asymptotic or complete classification of all coincidences. The September 2026 MathOverflow question and answer, and Jandhyala's October 10 classification/census and transfer mechanisms, are explicitly credited. Two independent analytic audits and exact combinatorial tests passed; no external acceptance, definitive priority, or Lean certificate for our result.

## Companion: sparse complex diagonals and one-spectrum support minimality

[Companion paper (PDF)](Complex-Sparse-Reconstruction.pdf) · [LaTeX](Complex-Sparse-Reconstruction.tex)

Three independently audited extensions allow unknown nonzero complex amplitudes, not just binary ones:

- For arbitrary nonzero complex amplitudes, sufficiently separated indexed subset gap sums imply reconstruction up to reversal among **every** competitor with at most the same support size.
- With a minimum-gap budget on both target and competitors, dissociated amplitude lists and distinct-pair product lists give reconstruction even with arbitrarily tied gap lengths. This uses direct Laurent partition subtraction, with induced adjacency determined by common amplitude labels. The amplitude multiset and actual support count are recovered rather than given.
- For Zariski-generic complex amplitudes, target gaps at least ceil(k/2)+8 suffice for uniqueness against **all** complex competitors with at most k nonzeros, with no competitor gap restriction. A central Laurent obstruction and proper algebraic exceptional sets exclude unspaced competitors. For uniform supports with k=o(n^{1/3}), the target minimum-gap condition holds with probability tending to one. This certifies support minimality but excludes no denser competitors. Generic amplitude, target spacing, and support-limit hypotheses matter; the theorem is not unrestricted one-spectrum uniqueness.

Two independent proof audits (including recovery from ties, finite-difference obstruction, the proper-image closure step and all support budgets) and exact signed/complex examples passed. Jandhyala's earlier binary collision results remain credited; the companion complements rather than replaces the binary paper.
