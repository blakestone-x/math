# Good–Turing estimators: exact covariance, sparse phases and confidence interval limits

**Status:** Two independent internal mathematical/source audits of each manuscript passed. Historical priority remains provisional; not peer reviewed or fully formally verified.

The [source-specific theorem](paper.md) addresses the missing dynamic uniform cases and fixed geometric conjecture in Chang–Grabchak–Zhang ([July 2026 v2](https://arxiv.org/abs/2503.14313)). In particular, the proposed Normal interval coverage at gamma=1.5, r=3 converges to exp(−1/6) rather than 1. The [arbitrary triangular-array theorem](arbitrary-arrays.md) establishes the joint projected root-n covariance even with unbounded normalized loads, spectral degeneracy/phase classification, sparse missing-mass collision limits and heterogeneous coverage limits. Both use the exact fixed-total sampling law.

The manuscripts explicitly credit prior Esty/Zhang–Zhang nondegenerate scalar r=0 triangular-array Gaussian, Zhang 2013 fixed-population joint law/whitening and conditional Poisson method, Chang–Grabchak 2023 scalar higher-order sparse Gaussian/Poisson limits, and Wagner–Viswanath–Kulkarni rare-event strong consistency. The distinct scope is joint evolving arrays with nonnegligible fixed-total projection, particularly higher-order positive loads, sparse r=0, precise degenerate coverage and geometric phase. The source journal body was unavailable; claims concern the exact accessible v2 rather than a journal erratum.

[Main audit A](audit-a.md), [main audit B](audit-b.md), [array audit A](arrays-audit-a.md), [array audit B](arrays-audit-b.md). Root verified actual manuscript diffs: prior attribution paragraphs expanded, degenerate Gaussian convention clarified, and the statement about all relevant occupancy counts above r+2 corrected to match the original proof. Mathematical proofs otherwise unchanged. Original review SHA256 references refer to pre-editorial drafts. Current exact source and author searches did not establish competing proof; specialist coverage remains incomplete.

## Subsequent formal component

An [actual finite Poisson covariance, Gram positivity and corrected occupancy variance Lean proof](Formal-Finite/README.md) passed independent pinned local replay of 22 named declarations. The asymptotic distributions remain mathematical prose, not a fully formalized theorem.
