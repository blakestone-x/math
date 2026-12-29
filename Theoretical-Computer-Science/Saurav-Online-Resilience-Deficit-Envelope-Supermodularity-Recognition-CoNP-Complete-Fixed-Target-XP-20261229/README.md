# Recognizing supermodularity of the resilience deficit envelope is coNP-complete

**Status:** complete proof of both stated complexity results, independent dual mathematical audits for each and exact small-overlap characterization verified in Lean. Priority provisional, no external peer review. AI-assisted.

[Saurav arXiv:2612.44189v1](https://arxiv.org/abs/2612.44189) Proposition 28 establishes coNP membership and explicitly asks about polynomial-time recognition. We prove coNP-completeness for arbitrary initially operational bipartite resource instance and integer target via balanced biclique, using an exact small-overlap non-supermodularity criterion. Classical balanced biclique hardness credited. For each fixed absolute target k we also give an exact XP polynomial-time algorithm enumerating small matching boundaries and sink strongly connected components. This does not show P≠NP, does not give an FPT algorithm in k or deficit Δ, and does not contradict the source single-value envelope computation.

[Combined six-page paper](manuscript.pdf) · [TeX](manuscript.tex) · [hardness and structural proof](hardness-proof.md) · [fixed-target algorithm](fixed-target-proof.md) · [audit](audit.md) · [Lean exact criterion](lean/README.md).
