# Variable ellipsoid direct one-step entropy contraction and modified log-Sobolev

**Status:** complete scoped positive entropy transfer answering Andrieu–Power arXiv:2612.42881v1 §6 divergence question; two independent hard mathematical audits. No full Lean formalization or external peer review. Priority provisional.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md) · [Weighted Poincaré companion](../README.md)

For an invariant Markov kernel with local ellipsoid minorization, a noninvariant smoothing kernel S whose marginal dominates π, and a weighted diffusion entropy inequality, explicit local derivative and conditional entropy estimates imply genuine one-step function entropy contraction, Ent_π(Pf)≤(1−ρ)Ent_π f. For reversible Metropolis kernels this controls density evolution and implies a modified log-Sobolev inequality. The marginal comparison π≤BπS is automatic under the stated relative metric and target-gradient conditions, with explicit constants. Source §6 divergence question and §7 two-stage Gibbs/Cramér–Rao score prior, Bobkov–Tetali MLSI and variable covariance/smoothing antecedents credited. No ordinary chain log-Sobolev claim, no absolute spectral gap for nonreversible transitions or unrestricted Gaussian bounded-step positive result.

Six pages visually checked. SHA-256 source ee08fbc045ac407eaa29811bcef6d85e05422adff83b58f9783661092e59592d; PDF4cfdf8c4d79a44fa7ace74bdab32a0e6803d88afa84fc728e392e8239943517a.

**Finite formal core:** [two-regime entropy–Fisher bound and noninvariant finite-kernel entropy chain in Lean](Lean/EntropyTransfer/README.md), eleven declarations; continuum and full transfer remain prose.
