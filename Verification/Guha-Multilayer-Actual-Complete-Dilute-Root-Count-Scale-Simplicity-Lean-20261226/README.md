# Actual complete dilute-root asymptotic classification in Lean

For every fixed layer count M, fixed 0<ρ<1 and scale tolerance ε>0, the theorem constructs exactly ceil(M/2) distinct simple roots of the actual source determinant in (0,ρ] for every sufficiently large excess C, with precise normalized scale for each odd index. Actual nested minors, rescaled polynomial identities, continuity, derivative nonzero/local uniqueness and compact normalized-weight exhaustion are included. No unsupported hypotheses. The near-one dense endpoint and full interior count remain separately audited prose. The prior finite uniqueness-disproof is credited to TrueTuring.

- [Core determinant and simple roots](GuhaDilute.lean)
- [Exact count and exhaustion](GuhaExhaust.lean)
- [Standalone importer](Check.lean)
- [Fresh build receipt](build-receipt.txt)
- [Independent importer](independent-importer.md)
- [Source scope audit](scope-audit.md)
- [Full mathematical proof including dense endpoint](../../Probability/Guha-Et-Al-Multilayer-Percolation-Determinant-All-Dilute-Root-Scales-20261226/README.md)
- [Primary source](https://arxiv.org/abs/1402.7057v4)

Fresh pinned Lean 4.30.0-rc1 build passed both modules and the standalone importer, 122 standard axiom reports, no added axioms or placeholders. To reproduce, set GUHA_DILUTE_DEPS to built exact dependencies and LEAN_BIN to the matching Lean executable specified by build.sh, then run bash build.sh. A clean public dependency bootstrap is not claimed. No external expert review or established novelty claim.
