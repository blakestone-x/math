# Verification

## Proof and primary-source scope

- Fomin et al., *Sort and search: Exact algorithms for generalized domination*, IPL 109 (2009), 795–798, [DOI](https://doi.org/10.1016/j.ipl.2009.03.023), [author PDF](https://fedorvf.github.io/articles/2009/2009c.pdf), final p.798 lines 383–401. The question concerns general `σ,ρ`. Singleton, single progression, combined cardinality three and related two-residue special cases are prior (Theorems 1, 2, 5 and Corollary 6); Branch and Recharge (Algorithmica 2011) gives more restricted subexhaustive cases. The present statement is only the entire fixed ultimately periodic class, not arbitrary sets.
- Greilhuber and Marx, [ESA 2026.97](https://doi.org/10.4230/LIPIcs.ESA.2026.97), official HTML Definition 1.4 and following definition of MinParDomSet (lines 130–148), exactly match the violation and size thresholds. Their treewidth bounds are distinct.
- Chan, [author manuscript](https://tmc.web.engr.illinois.edu/high_ors3_17.pdf), §3 Theorem 3.1 (lines 1180–1185): deterministic offline dominance counting in dimension (c\log N), using the derandomized Boolean problem. This is not the online reporting theorem.
- Alman–Chan–Williams, [arXiv:1608.04355v1](https://arxiv.org/abs/1608.04355), Theorem 1.4 and §5 Remark 3 (actual HTML lines 434–436): deterministic exact offline Hamming nearest/farthest neighbors in (N^{2-1/O(c\log^2 c)}) for fixed (c>1).

## Exact regression diagnostic

Run `node verify.js`. The checker compares the local-state aggregate, forbidden-pair dot product, dominance feasibility, and Hamming embedding against direct evaluation for every labeling in each checked instance. It also checks the finite quotient congruence and includes ordered noncommutative transformation-monoid cases. The offline search algorithms are cited as established theorems rather than reimplemented here. The diagnostic checks the reduction identities, not the running-time theorem or exhaustive correctness for all graph sizes.

See [verification.log](verification.log).
