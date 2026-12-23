# Selected Janson open questions: weighted allocations and conditioned trees

**Blake Stone — AI-assisted mathematical research**  
**December 23, 2026**

Four mathematical manuscripts, addressing seven distinct published question numbers in Svante Janson, *Simply generated trees, conditioned Galton–Watson trees, random allocations and condensation*, Probability Surveys **9** (2012), 103–252 ([primary PDF](https://www2.math.uu.se/~svantejs/papers/sj264.pdf); [arXiv:1112.0510](https://arxiv.org/abs/1112.0510)). The problem numbering below is from the published version. All four manuscripts passed independent internal AI-assisted mathematical audits. These are not Lean-certified proofs, external peer review, or established publication priority; we invite mathematical scrutiny. Searches for equivalent prior results were performed; novelty remains provisional.

| Published question | Exact result | Manuscript and audit |
|---|---|---|
| **19.10** Joint extreme ranks | Affirmative in all variants of Theorem 19.7, with joint TV for a growing number of ranks; stronger censoring law under a typical sum constraint. | [PDF](joint-extreme-tv.pdf) · [TeX](joint-extreme-tv.tex) · [Audit](joint-extreme-tv.audit.md) |
| **19.9** Zero-density tuned comparison | Negative: positive even-degree weights plus a single odd degree force the conditioned maximum ≥3 when the independent maximum is <3 with high probability. | [Same manuscript](joint-extreme-tv.pdf) |
| **19.4** Dilute maximum conjecture | Affirmative for every positive-radius nonnegative weight sequence and feasible m/n→0; maximum o_P(log n), with an explicit stronger density-dependent bound. | [PDF](dilute-switching-critical-growth.pdf) · [TeX](dilute-switching-critical-growth.tex) · [Audit](dilute-switching-critical-growth.audit.md) |
| **19.31** Critical maximum growth | All sublinear deterministic lower bounds can occur w.h.p. for suitable critical, aperiodic offspring laws; necessity is prior Janson Theorem 19.2, sufficiency is an explicit tail construction using the prior Kortchemski–Richier 2019 critical Cauchy theorem. | [Same manuscript](dilute-switching-critical-growth.pdf) |
| **19.30(iii)** Infinite-variance lower-tail comparison | Negative, even with finite (1+r) moment for any 0<r<1: conditioned maximum is smaller than a typical independent maximum by an arbitrarily divergent factor along a subsequence. The earlier Cauchy condensation result of Kortchemski–Richier already negates the upper-direction comparison (ii); this paper makes a distinct lower-direction contribution. | [PDF](lower-tail-order-separation.pdf) · [TeX](lower-tail-order-separation.tex) · [Audit](lower-tail-order-separation.audit.md) |
| **19.42** Nonincreasing weights and complete condensation | Negative: a strictly positive nonincreasing sequence of radius one and subcritical mean has maximum o_P(n) along an infinite subsequence. | [PDF](regular-weight-condensation.pdf) · [TeX](regular-weight-condensation.tex) · [Audit](regular-weight-condensation.audit.md) |
| **19.43** Consecutive ratios tending to infinity | Negative: a strictly positive sequence with consecutive ratios→∞ (radius zero) has maximum o_P(n) along a subsequence. | [Same manuscript](regular-weight-condensation.pdf) |

The last two examples do not show absence of a macroscopic degree along *all* orders. These manuscripts do not resolve the universal all-sequence questions 19.40–19.41.

## Prior literature and reproduction

The critical Cauchy condensation theorem used in Problem 19.31 is due to I. Kortchemski and L. Richier, *Condensation in critical Cauchy Bienaymé–Galton–Watson trees*, Annals of Applied Probability 29 (2019), 1837–1877 ([arXiv:1804.10183](https://arxiv.org/abs/1804.10183)). Their paper explicitly discusses the negative answer to Janson Problem 19.30 in the upper-tail comparison. No original-priority claim is made for their theorem or that consequence.

All proofs here are analytic, with explicit probability and asymptotic estimates. No numerical search, formal axioms, or external software dependency is used in the mathematical arguments. Each TeX file is standalone; run `pdflatex manuscript.tex` in an ordinary TeX Live installation (amsmath, amssymb, amsthm, url packages). The accompanying audit files describe the independent symbolic review. Editorial title, authorship, date, and citation updates were applied after review without changing the audited arguments.


**Complement:** [Same-law two-sided maximum counterexamples and fractional profile theorems](../Janson-Fractional-Moments-Lacunary-Complement-0405-0409/README.md), with earlier Cauchy condensation credited.

**Further resolution:** [Universal complete-condensation subsequence](../Janson-Universal-Complete-Condensation-Subsequence-0414/README.md) resolves exact simply generated tree cases of 19.40–19.41 (not arbitrary prescribed allocation total sequences), consistent with the irregular all-order counterexamples above.
