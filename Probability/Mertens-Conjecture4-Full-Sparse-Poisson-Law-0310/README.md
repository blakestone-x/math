# Mertens Conjecture 4 (2005): exact sparse solvability (independent rediscovery)

[Zixuan He, *The exact sparse stable-roommates solvability law at every fixed connectivity*, 10 December 2026, WRS-P005970-v1](https://worldresearchstate.com/research/papers/WRS-P005970/v/1/) ([DOI](https://doi.org/10.5281/zenodo.25035293)) already establishes the same all-fixed-c limit, independent odd-cycle Poisson law, and long-cycle tail, in both parities. The present packet is an independently reviewed reconstruction, not a new solution. [Priority correction](../Mertens-Stable-Roommates-Research/PRIORITY-CORRECTION.md). The original proof PDFs, LaTeX and mathematical audits are preserved unchanged as historical records. Any provisional novelty or first-solution wording in them is superseded by this priority correction. Internal mathematical review is not external peer review or formal verification.

[All Mertens stable-roommates results, original conjectures, and companion proofs](../Mertens-Stable-Roommates-Research/README.md).
**Independent rediscovery of He's earlier full fixed-degree limit and disproof; internal audits PASS.** For every fixed c>0, with independent G(n,c/n) acceptability and independent uniform neighbor rankings, the probability of a stable matching permitting unmatched participants tends to

P(c) = exp(z) sqrt((1−z)/(1+z)), where λ²=c(1−exp(−λ)) and z=1−λ/(exp(λ)−1).

More strongly, fixed odd-cycle counts (lengths ℓ≥3) converge jointly to independent Poisson variables of means z^ℓ/ℓ, and long invariant odd cycles have a uniformly vanishing tail. The formula covers every fixed c including the giant-component regime, and has small-c behavior 1−c³/24+O(c⁴), rigorously excluding the conjectured exact exponential. It also gives the large-c asymptotic e c^(1/4) exp(−√c/2)/√2. No growing-c uniformity is claimed.

[Proof PDF](proof.pdf) · [LaTeX](proof.tex) · [Independent primary audit](audit.md) · [Second audit](secondary-audit.md) · [Third audit](third-independent-audit.md) · [original source](https://doi.org/10.1088/1742-5468/2005/10/P10008). The source's fitting and Tan's stable-partition theorem are credited; priority provisional, not external peer review or Lean.
