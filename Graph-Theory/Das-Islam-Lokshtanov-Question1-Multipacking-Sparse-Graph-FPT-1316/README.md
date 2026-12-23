# Multipacking: fixed-parameter algorithms for sparse graphs

This note answers the **solution-size fixed-parameter tractability clause of Question 1** of Das, Islam and Lokshtanov, ESA 2026, by an application of established first-order model-checking meta-theorems. It does not settle classical planar complexity (the separate Q032 hardness problem), treewidth alone on general graphs, or approximation questions.

- [Paper (PDF)](paper.pdf) and [LaTeX](paper.tex)
- [Prior-art gate](PRIOR-ART.md), including established results credited in the paper and search limitations
- Two independent internal mathematical audits: [Peres](AUDIT-PERES.md) and [complementary audit](AUDIT-SECOND.md)
- [Exact SHA-256 manifest](SHA256SUMS)

Theorem: solution-size Multipacking is decidable in time f(k)(n+m) on fixed effectively bounded-expansion classes, including planar graphs, and f(k,epsilon)n^(1+epsilon) on fixed effectively nowhere-dense classes. These are applications of prior model-checking algorithms, not a newly invented model-checking technique. The alternative planar proof also credits the prior geodesic multipacking lemma. This is an internally checked research note, not external peer review or a Lean formalization. Priority is provisional.

Source: [DOI 10.4230/LIPIcs.ESA.2026.152](https://doi.org/10.4230/LIPIcs.ESA.2026.152), Section 6 Question 1.
