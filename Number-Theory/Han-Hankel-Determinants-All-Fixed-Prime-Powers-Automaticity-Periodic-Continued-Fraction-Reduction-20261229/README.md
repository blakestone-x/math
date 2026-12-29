# Automaticity of Hankel determinants at every fixed prime-power modulus

Suppose a sequence modulo p^R is p-automatic, and its mod-p Laurent continued fraction is ultimately periodic (e.g. for quadratic irrational reductions), or the mod-p series is rational. This paper proves that the entire Hankel determinant residue sequence modulo p^R is also p-automatic, with an effective construction. It applies to arbitrary 3-Mahler multiplier degrees and all fixed coefficient shifts, and to other quadratic-reduction Mahler products.

**Mechanism:** lift the periodic denominator polynomials; form a degree-ordered basis with bounded invertible Gram blocks modulo p; expand after block normalization into principal minors. At precision p^R, only minors with fewer than R completed-block rows can contribute. These have bounded order and are computable by finite weighted automata.

**Source scope:** Han's revised 29 December 2026 Part K, Section 7, explicitly left the mod-27 automaton unwritten. The general construction allows a finite equality check for any prescribed automatic truncated valuation pattern, including the specific Conjecture 2.19, but we have not carried out that potentially huge automaton construction for its parameters and do not claim its numerical law or an efficient algorithm.

**Prior credit:** Han's Part K and M4mod9, Han 2016 HCF, Hu–Wei-Han arXiv:1806.05864 special mod-two automaticity, He WRS-P007326-v1 (12 Dec 2026) all powers of two for binary digit sum and special division-free digital recursions, Artin and Rowland–Yassawi prime-power Cartier method are all explicitly credited. The claim is the broad all-powers theorem under periodic/rational reduction, not first automaticity of these particular special sequences.

- manuscript.pdf — complete standalone proof
- manuscript.tex — source
- VERIFICATION.md — audit, source and release notes

The research and manuscript were developed with OpenAI AI assistance. Absolute priority and external expert review are unconfirmed.

**Lean-checked bounded-principal-minor theorem:** [12 declarations and pinned replay](lean/README.md) prove the complete finite determinant expansion and nilpotent-row bound. The automaticity construction is not fully formalized.

**Lean-checked prime-power Cartier polynomial core:** [18 actual declarations and pinned replay](lean/cartier/README.md); arbitrary multivariate Frobenius congruence, coefficient extraction, bounded numerator, product identity. Infinite series and DFAO remain prose.
