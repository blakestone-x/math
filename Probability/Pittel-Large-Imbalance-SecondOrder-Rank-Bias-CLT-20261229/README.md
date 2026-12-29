# The first rank bias and the Gaussian shift in highly unbalanced random stable marriage

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** Complete mathematical proof of the stated second-order theorem, independently checked by two internal cold reviewers and the research director. Not externally peer-reviewed or Lean-formalized; novelty remains provisional.

For n men and m women with independent uniform strict preference lists, let R be the sum of wives' ranks of their husbands in the men-proposing deferred acceptance outcome. Whenever m/n → ∞, its exact first bias is

E R = n(n+1)/2 − (n+1)n(n−1)/(12m) + O(n⁴/m²).

Whenever m/n^(5/4) → ∞, subtracting this explicit bias gives a Gaussian limit with variance 1/12 at scale n^(3/2), for any stable matching selection. At the critical scale m/n^(3/2) → λ > 0, centering at n(n+1)/2 instead gives a nonzero shift −1/(12λ). The mean expansion itself is asserted only for the men-proposing output. No abrupt structural change of the set of stable matchings or optimality of the sufficient CLT threshold is claimed.

This refines the large-imbalance rank question in [Pittel, accessible arXiv v2](https://arxiv.org/abs/1701.08900v2); the published article is DOI 10.1287/moor.2017.0917, whose final text was not accessible. Pittel's Theorem 1.3 gives the uniqueness-in-probability transfer, and Gale–Shapley and Ashlagi–Kanoria–Leshno are credited. The first bias comes from isolated two-man collisions, controlled by exact occupancy estimates, deferred acceptance proposal bounds and an independent-rank coupling. Developed with substantial AI assistance. Two cold mathematical audits, director reconstruction, and two manuscript compilations passed; priority is provisional.

PDF SHA-256: 65bead817a9681431d68289d1a18f16d7dd91d42c2e1335447b808bd4c9e8ff5.
