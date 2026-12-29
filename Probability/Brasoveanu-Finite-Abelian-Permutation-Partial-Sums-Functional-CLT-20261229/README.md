# Functional CLT for finite abelian permutation partial-sum range

**Status:** Complete proof of the stated functional convergence and moments below order four, two independent internal mathematical audits. Not externally peer-reviewed or Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

This answers the full functional central limit theorem asked in Brasoveanu arXiv:2612.43290v1 §13 for the normalized partial-sum range process of a uniformly permuted finite abelian group, under the source hypotheses. The source anticipated a uniform-prefix upgrade of its own bias bounds; we track the estimates in Appendix B.3 and derive the maximal bias control. This gives convergence in the path space and convergence of moments and polynomial-growth continuous functionals of order p<4, including third moments, not all higher moments.

The source's finite-dimensional convergence, quantitative combinatorial occupancy estimates and anticipated proof route are explicitly credited, alongside standard martingale FCLT. Recent 90-day/24-month, historical equivalent-term, current source/author repository, own repository and live WRS on December 29, 2026 found no exact functional result. Priority provisional.

Compile twice with pdfLaTeX. Source SHA-256 386b62bd99b9919e58ec851604b51fa080c2000189f116af349d948c0cabfb14; PDF SHA-256 e94e1cc7c368f1c0b43803c7ee303d03bcb3faa63e1e9b4368a70708816530eb. Five pages visually inspected.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/PrefixBias/README.md). Actual deterministic bias recursion and stronger cubic maximal inequality; stochastic limit theorem remains prose.
