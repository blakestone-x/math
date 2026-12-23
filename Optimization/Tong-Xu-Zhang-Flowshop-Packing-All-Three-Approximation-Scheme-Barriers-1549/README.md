# Approximation-scheme barriers for two-stage flowshop packing

Source: Tong, Xu and Zhang, [TCS 922 (2022), 438–446](https://doi.org/10.1016/j.tcs.2022.04.044), [arXiv:2201.04196v3](https://arxiv.org/abs/2201.04196), Section 6.

The theorem gives the following conditional lower bounds for the source's selected-job profit maximization under a hard makespan constraint:

- Every fixed positive number of identical flowshops: no EPTAS unless FPT=W[1].
- A single flowshop: no FPTAS unless P=NP. The source already establishes no FPTAS for fixed m≥2 by multiple knapsack; our blocker construction provides a unified extension, not a priority claim for that branch.
- Variable number of flowshops: no PTAS unless P=NP.

These statements are compatible with the source's fixed-m PTAS. The paper does not establish formal APX-hardness, a best approximation constant, or strong NP-hardness for one flowshop. Zhao et al.'s later constant-factor algorithms are credited. Zero processing times are allowed by the original model.

A pair of optional high-profit guard jobs enforces an exact two-dimensional capacity region; a repair argument ensures both guards can be restored even to approximately optimal schedules. The proof transfers sized subset sum and existing two-dimensional vector-packing approximation barriers.

[Paper (PDF)](paper.pdf) · [LaTeX](paper.tex) · [Prior-art gate](PRIOR-ART.md) · [Cold mathematical audit](AUDIT-MATH.md) · [Independent cold audit](AUDIT-INDEPENDENT.md) · [Replay](REPLAY.txt)

Both exact-source cold audits passed. These are internal AI-assisted reviews, not external peer review or a Lean formalization. The priority assessment remains provisional. The finite supplementary replay is not a substitute for the analytic reductions.
