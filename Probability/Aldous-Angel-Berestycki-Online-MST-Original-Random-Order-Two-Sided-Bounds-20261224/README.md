# Original one-offer online MST: improved two-sided asymptotic bounds

Transfers the sharp improved interval 16/9≤liminf≤limsup≤4(log 2)² to the original uniform random-edge-order online complete-graph model, not merely repeated Poisson offers. Adaptive discrepancy, concealed-label backup, and full-history safety ensure valid completion. Does not establish exact limit value or existence in this packet.

- [Manuscript](paper.pdf), [exact audited LaTeX](paper.tex), [PDF build source](paper-layout.tex).
- [Independent audit 1](AUDIT-1.md), [independent audit 2](AUDIT-2.md), [wording delta](DELTA-AUDIT.md), [integrity](SHA256SUMS).
- [Poisson-model companion](../Aldous-Angel-Berestycki-Online-MST-Poisson-Two-Sided-Bounds-20261224/README.md).

Status: independently internally audited mathematical candidate; no external review, Lean verification or confirmed priority.

## Prior-work clarification (24 Dec 2026)

Frieze and Pegden, *Online purchasing under uncertainty* (Random Structures & Algorithms, 2018), Theorem 1.6 and §7.1.1 already prove an original one-offer random-order upper bound below 2.31. Their 2021 corrigendum withdraws only adversarial-order upper bounds, not the random-order result. This is distinct from the upper bound of 4 in the 2008 Poisson draft; the current internally audited common-cost upper endpoint is 1.9137392745, and the candidate common-limit theorem is not claimed in Frieze–Pegden. [Primary paper](https://arxiv.org/html/1605.06072#S7.SS1) · [Corrigendum](https://doi.org/10.1002/rsa.21012). The frozen theorem and audit sources are unchanged.
