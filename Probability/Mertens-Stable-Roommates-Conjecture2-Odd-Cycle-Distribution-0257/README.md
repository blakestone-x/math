# Random stable roommates: odd-cycle obstruction size (independent rediscovery)

[Zixuan He, *Invariant odd-cycle laws and parity-dependent solvability in random roommates*, 10 December 2026, WRS-P005971-v1](https://worldresearchstate.com/research/papers/WRS-P005971/v/1/) ([DOI](https://doi.org/10.5281/zenodo.25035295)), Theorem 1, proves this same law, conditional asymptotic and integer moments, in both parities. Credit He for the result. [Priority correction](../Mertens-Stable-Roommates-Research/PRIORITY-CORRECTION.md). The original proof PDFs, LaTeX and mathematical audits are preserved unchanged as historical records. Any provisional novelty or first-solution wording in them is superseded by this priority correction. Internal mathematical review is not external peer review or formal verification.

[All Mertens stable-roommates results, original conjectures, and companion proofs](../Mertens-Stable-Roommates-Research/README.md).

**Independent rediscovery; prior He, 10 December 2026.** Internal mathematical audit passed. This is not a new solution of Mertens Conjecture 2.

The classical stable-roommates model randomizes everyone's strict preference lists. Unsatisfiable instances have invariant odd cycles; Mertens conjectured their total size has conditional expectation of order √(n/log n). The independently reconstructed theorem shows

- The conditional mean is asymptotic to √(π/8) √n.
- The entire normalized odd-cycle vertex count converges in law to the product of independent arcsine-beta and standard Rayleigh random variables.
- Every fixed positive integer moment converges, with explicit closed formula.

The proof extends the recent Young–Studebaker signed-permutation framework from their distinct solution of Mertens's Conjecture 1. The mechanism, already present in He's earlier work, is a pointwise weighted cancellation on the original random instance by completing the residual preference system after fixing invariant odd cycles. It does not concern a size-biased distribution on stable partitions.

- [Proof (PDF)](proof.pdf) · [LaTeX source](proof.tex) · [Independent cold audit](audit.md)
- [Mertens 2005, Conjecture 2 p. 6](https://doi.org/10.1088/1742-5468/2005/10/P10008)
- [Young–Studebaker 2026, prior Conjecture 1 solution](https://arxiv.org/abs/2610.07741v1)

Scope: uniform complete strict preference lists; even n. No corresponding result for sparse lists or correlated preferences is claimed. This is an analytical proof with explicit prior dependencies and no assertion of external peer review or full Lean verification.
