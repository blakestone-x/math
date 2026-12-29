# Pinwheel Covering is PSPACE-complete

**Theorem.** Perpetual Pinwheel Covering with an explicit binary list of positive minimum gaps is PSPACE-complete under polynomial-time many-one reductions. For every fixed rational ε>0, it remains PSPACE-complete restricted to instances with covering density strictly between 1 and 1+ε.

This answers the explicit covering transfer question of [Fotakis et al., Pinwheel Scheduling is PSPACE-Complete, §1.3](https://arxiv.org/html/2611.34869v1) and the perpetual complexity question identified in [Kanellopoulos, Finite Pinwheel Covering](https://arxiv.org/abs/2607.28574v5). Packing uses maximum gaps; covering uses minimum gaps and requires every slot filled. The proof reverses the source Daily Scheduling reduction using a new low-deviation endpoint-coverage lemma to handle potentially huge minimum-gap-allowed gaps, and opposite rank monotonicity. It uses their established PSPACE-hard saturated Daily Scheduling construction; that compiler is prior and credited.

[Complete proof](proof.md) · [Independent skeptical mathematical audits and prior-art receipt](audit.md)

No unary or compact-multiplicity claim, no finite-k-visits classification, and no claim PSPACE≠NP. The density-one exact-period result is prior. Two independent cold audits passed plus direct source and prior-art check; external peer review and priority remain unconfirmed.
