# Counterexamples to Mercer Conjectures 12 and 14: a global rank-weight obstruction
 
**Status: complete explicit counterexamples to both conjectures as printed, independently internally audited; not externally peer-reviewed.** This addresses [Jacob Mercer, arXiv:2605.04860v1 (May 2026)](https://arxiv.org/abs/2605.04860), Section 6, Conjectures 12 and 14. The exact model is Section 2 (independent old ascending parent and victim ranks, replacement at the old parent's coordinate). The two results do not depend on our earlier branching-selection speed or genealogy theorems.
 
## Main result
 
For two explicit continuous probability densities satisfying the respective stated hypotheses, the common velocity exists for each fixed population size N and obeys
 
\[
v_N^\psi\le C N^{5/2}e^{-2N}.
\]
 
Thus its large-population limsup is nonpositive, contradicting the positive limits predicted in both conjectures. We do not claim an exact negative limiting speed. The first density decays quadratically at the top; the second has a strictly positive constant top plateau. The harmonic rank-weight identity cancels expected replacement drift exactly. Convex top-rank sums bound the Brownian contribution by the positive differences of successive weights, which are exponentially small for these densities.
 
- [Six-page joint proof (PDF)](Mercer-Conjectures-12-and-14-Rank-BBM-Counterexamples-Review-1830.pdf)
- [LaTeX source](Mercer-Conjectures-12-and-14-Rank-BBM-Counterexamples-Review-1830.tex)
- [Detailed analytical proof](mercer-conjecture12-counterexample-harmonic-rank-weights-1830.md)
- [Independent cold audit 1](mercer-conjecture12-counterexample-harmonic-rank-weights-cold-audit-move-1830.md)
- [Independent cold audit 2](mercer-conj12-conj14-rate-proof-cold-audit-st-1834.md)
- [Independent alternate local-time reconstruction for Conjecture 12](mercer-conj12-harmonic-barycenter-cold-audit-st-1832.md)
 
## Corrected positive regime
 
The extra hypothesis of cumulative dominance F(x) ≥ x yields a separate proof of Conjecture 12's predicted leading logarithmic correction within that restricted class (not an unrestricted claim). See [proof](mercer-conjecture12-cumulative-dominance-leading-speed-1827.md) and [independent audit](mercer-conjecture12-cumulative-dominance-leading-speed-cold-audit-move-1827.md).
 
The original hard-cutoff theorem is not contradicted. A targeted literature search on 22 December 2026 found no matching counterexample; priority remains provisional. The analytic argument requires no numerical approximation or computational certificate.
