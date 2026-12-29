# Pinwheel Covering is PSPACE-complete

**Theorem.** Perpetual Pinwheel Covering with an explicit binary list of positive minimum gaps is PSPACE-complete under polynomial-time many-one reductions. For every fixed rational ε>0, it remains PSPACE-complete restricted to instances with covering density strictly between 1 and 1+ε.

This answers the explicit covering transfer question of [Fotakis et al., Pinwheel Scheduling is PSPACE-Complete, §1.3](https://arxiv.org/html/2611.34869v1) and the perpetual complexity question identified in [Kanellopoulos, Finite Pinwheel Covering](https://arxiv.org/abs/2607.28574v5). Packing uses maximum gaps; covering uses minimum gaps and requires every slot filled. The proof reverses the source Daily Scheduling reduction using a new low-deviation endpoint-coverage lemma to handle potentially huge minimum-gap-allowed gaps, and opposite rank monotonicity. It uses their established PSPACE-hard saturated Daily Scheduling construction; that compiler is prior and credited.

[Complete proof](proof.md) · [Independent skeptical mathematical audits and prior-art receipt](audit.md)

No unary or compact-multiplicity claim, no finite-k-visits classification, and no claim PSPACE≠NP. The density-one exact-period result is prior. Two independent cold audits passed plus direct source and prior-art check; external peer review and priority remain unconfirmed.


## Standalone manuscript

[Five-page PDF](paper.pdf) · [TeX](paper.tex) · [BibTeX](references.bib). PDF SHA-256 `ef912fc2534f462b8f87b87e7ae4adb0f74b1afc3f71ad47cce049550c572fe6`; TeX `ff29e58eb0dc551481ea541a048eb2b9dbe1dcc8d2e3d4c5d527a80d5af6040b`. The third independent cold audit confirmed the source compiler and extension lemma, low-deviation/big-gap endpoint control, retained saturation, rank reversal, and reduction size.


**Near-threshold strengthening:** [PSPACE-complete on explicit rational density bands arbitrarily close below the sharp sufficient density](../Pinwheel-Covering-PSPACE-Near-Universal-Density-20261229/README.md).


[Actual finite reverse-slack Lean theorems and fresh kernel replay](Lean-Actual-Finite-Reverse-Slack/README.md) (not full complexity theorem formalization).


**Further Lean formalization:** [Actual dyadic completeness, min-gap word, clock quotas and exact density](Lean-Actual-Dyadic-Completeness/README.md). 60 names/120 axiom reports in clean independent replay; PSPACE inference and final reverse assembly remain prose.


**End-to-end mathematical Lean equivalence:** [actual arbitrary-word reverse](Lean-Actual-Arbitrary-Word-Reverse/README.md) and [exact covering equivalence](Lean-Exact-Covering-Equivalence/README.md), four cumulative packages 217 declarations/434 axiom reports. Source hardness compiler, binary bit length and PSPACE inference remain prose.


**Subsequent formal size bounds:** [Explicit polynomial frame selection, alphabet size and all gap magnitudes](Lean-Explicit-Polynomial-Output-Size/README.md). Machine encoding and time remain prose.
