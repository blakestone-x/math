# Exact Gaussian cutoff profiles for symmetric exclusion on unequal blocks

For a fixed number of macroscopic blocks of unequal sizes, consider symmetric exclusion whose jump kernel is a mixture of within-block averaging and complete-graph averaging. At time (log k/2+c)/p, with k the growing minority particle count and p the mixing weight, this work identifies both the total variation and χ² cutoff profiles of the block counts for every limiting particle density, including sparse densities. The Gaussian shift amplitude is explicit in the initial allocation and block proportions; worst-case profiles are obtained by a finite capacity-constrained convex maximization.

The same profiles describe the **full configuration law** from every deterministic start precisely when the microscopic separation quantity R_N(c) = (N/k) exp(−2(1−p)t_N) tends to zero, where necessity is established for the simultaneous χ² claim. Across every fixed c this is equivalent to log k−p log N→∞. For k=N^{α+o(1)}, a fixed p<α suffices. The mechanism is an exact harmonic decomposition, hypergeometric-to-Hermite limit, and squared-marginal estimates proving microscopic likelihood control in L².

The primary source is Qiqi Chen, [arXiv:2612.48357v1](https://arxiv.org/abs/2612.48357), which establishes cutoff locations and windows under a heat-kernel bound. We use its harmonic inclusion projection inequality. Earlier balanced count-TV profiles by Olesker–Taylor–Schmid and Goenka–Prodromidis, and repeated-card profiles by Shen, are explicitly credited; the claimed contribution concerns arbitrary unequal macroscopic block proportions, arbitrary growing minority densities, full configuration and exact χ² profiles, and the sharp separation criterion.

This result does not classify profiles when slow and fast contributions coexist or provide a separately necessary threshold for total variation alone. It is an internally audited analytic theorem, not externally refereed, and the finite integer checker verifies algebraic identities only, not the asymptotic proof.

[Paper](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](verify.js)
