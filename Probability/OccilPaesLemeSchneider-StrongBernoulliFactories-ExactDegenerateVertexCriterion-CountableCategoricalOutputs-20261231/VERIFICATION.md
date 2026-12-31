# Verification and precise scope

## Mathematical checks (December 31, 2026)

- Independent first review and root review reconstructed the one-input deterministic-prefix necessity, lower bounds from finite leaf words, local linear endpoint estimates, one fixed screening depth, strict residual polynomial bounds, and exact output/termination.
- A second independently checked derivation covers compact multi-input domains: all-face monomial bounds, deterministic vertex necessity, a fixed finite vertex screen, uniform residual margins both away from and near matching vertices, ordinary factories for unnormalized residuals on the original compact domain, and exact fair-input extraction/race.
- Both reviewers checked the countable-output extension (Dini uniform tail, rational dyadic band caps, ordinary band factory with complement at least 1/2, within-band race), arbitrary-domain single-input sequential ratios, and the categorical/simplex corollary. The piecewise-affine combinatorial corollary uses the existing Paes Leme–Schneider construction.
- The final LaTeX was compiled twice, with no unresolved references or box warnings, into a five-page PDF; every page was rendered and visually inspected.

## Primary source and prior work

Peter Occil's current author pages dated December 30, 2026 explicitly ask whether upper/lower polynomial envelopes are necessary for strong simulation: [Open Questions](https://peteroupc.github.io/bernreq.html), endpoint item; [Supplemental Notes](https://peteroupc.github.io/bernsupp.html), Proposition 2 and Conjecture 1. His Proposition 2 gives a prior envelope-based sufficiency approach, credited here. His linked July discussion on Reddit was checked for context; no answer equivalent to the current result appeared there. The manuscript supplies the exact necessity proof and sufficient one-sided linear criterion, with an explicit residual polynomial margin rather than merely strict inequalities.

Classical ordinary existence theorems are not new:
- Keane–O'Brien, *A Bernoulli factory*, ACM TOMACS 4 (1994), 213–219, DOI 10.1145/175007.175019, provides the interior single-coin criterion. The present screen permits all included degenerate endpoints precisely under the stated extra conditions.
- Paes Leme–Schneider, *Multiparameter Bernoulli factories*, Ann. Appl. Probab. 33 (2023), 3987–4007, DOI 10.1214/22-aap1913, [arXiv:2202.07216](https://arxiv.org/abs/2202.07216), actual Theorems 3.2 and 5.2, provides the ordinary cube and compact-subdomain characterizations using auxiliary randomization. Their Eq. (16), Lemma 7.2 and Theorem 7.3 provide combinatorial vertex laws and ordinary boundary termination. Those constructions are expressly credited. The new claim is elimination of all auxiliary randomness under the exact vertex conditions, and the resulting categorical and countable-output extensions.
- Recent [arXiv:2611.17223](https://arxiv.org/abs/2611.17223) concerns polynomially many coin flips for combinatorial sampling in the interior. Its use of “strong” means boundary termination; it permits known rational randomization. The present theorem is about no auxiliary randomness and does not claim a complexity guarantee.
- Earlier and recent Bernoulli-factory literature, including Long's December 2026 work on exponential tails, moments and finite-state factories, was screened. These results concern different quantitative or model-restricted questions; this paper makes no stopping-time moment, optimal rate or finite-state synthesis claim. Current WRS exact Occil-source hits P006599 (PD rate), P004814 (geometric domination series), and P004836 (pushdown interior analyticity) were checked as different scopes.

The own-repository exact source search found no prior endpoint characterization, and an independent focused current/recent and historical search found no matching strong compact-domain/categorical/countable-output vertex characterization. These searches are not an assertion of exhaustive mathematical novelty.

## Boundaries

This is an abstract almost-sure finite stopping-tree existence characterization. It does not assert a computable algorithm uniformly for arbitrary noncomputable target functions. The finite screening and race operations preserve effectiveness whenever the corresponding ordinary factories and auxiliary parameters are effectively supplied. Multiple input parameter domains are compact; arbitrary noncompact domains are treated for a single Bernoulli input only. Outputs are finite or countably discrete, not continuous distributions. No claim is made about uniform mean running time, stopping-time moments, exponential tails or optimal rate.
