# The exact list-length threshold for edge-disjoint stable roommate matchings

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [BibTeX](references.bib)

**Status:** Complete bounded-list-length complexity classification for every fixed c≥2, answering the source question. Two genuinely independent hard cold audits, contributor recheck and director reconstruction. Not formally verified or externally reviewed; historical priority remains provisional.

- For two requested matchings: polynomial for maximum list length Δ≤2, NP-complete for every Δ≥3.
- For every fixed c≥3: impossible for Δ<c, and NP-complete for every Δ≥c, already on simple c-regular acceptability graphs.

The key new mechanism is complementary preference ranks encoding a Kneser set-color via exact prefix/suffix blocking constraints, with a prime-clone circuit lift for even c. For c=2 the cubic stable pair completes to a stable triple on the constructed class. The hardness is for strict symmetric incomplete preferences and Δ as an upper bound; no assertion of exact list length Δ>c, complete-list or bipartite restriction. The fixed-target graph-homomorphism dichotomy of Hell–Nešetřil and [Antony–Borse §7](https://arxiv.org/abs/2612.40845v1) prior results are credited. A separate earlier cubic/multiport package remains preserved and superseded for the bounded-list decision threshold.

Developed with substantial AI assistance.

PDF SHA-256: 982a7e112f4b93188afc6ea90a1b68ccc8ec8784812a53e4f406e04633477f59.


**Subsequent approximation result:** [No constant-factor approximation, exact odd-degree gap, and complementary-rank completion](../Antony-Borse-DisjointStableRoommates-NoConstantApproximation-20261229/README.md). The decision theorem remains unchanged.


**Actual Lean package:** [rank criterion, cubic pair completion and Kneser circuit soundness](Lean-Actual-Rank-Transfer-and-Cubic-Completion/README.md). 59 declarations/118 reports. Explicit construction/converse and NP-hardness inference remain prose.


**Complete gadget equivalence:** [literal odd/even/cubic Lean reduction](Lean-Exact-Odd-Even-Gadget-Equivalence/README.md), under explicit source incidence hypotheses. 125 cumulative names/250 reports; source compiler and complexity inference remain prose.
