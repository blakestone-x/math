# Complementary preference ranks and the inapproximability of disjoint stable roommate matchings

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [BibTeX](references.bib)

**Status:** Complete answer to the constant-factor approximation question in [Antony–Borse §7](https://arxiv.org/abs/2612.40845v1), under the standard P≠NP assumption. Independently audited by science and probability reviewers, contributor recheck and director review. No formal or external peer review; historical priority provisional.

For every fixed odd d≥3, it is NP-hard to distinguish OPT=d from OPT=1 on feasible simple d-regular strict incomplete stable roommate instances. Thus no polynomial-time approximation factor less than d exists in that class unless P=NP. An arbitrary proposed constant is defeated by choosing a larger fixed odd d, ruling out all deterministic polynomial-time constant-factor approximations in general. The trivial single-matching factor d is sharp on these odd-degree classes. The classical Krokhin–Opršal–Wrochna–Živný odd-cycle promise coloring hardness is credited.

The paper additionally proves exact complementary-rank desire saturation, c−1 completion, complementary residual ranks, and a polynomial parity/XOR test for extending c−2 supplied disjoint stable perfect matchings. Separate cold proof checks passed for these lemmas. They do not give arbitrary residual completion or a solution to the source's treewidth question. No even-degree approximation threshold or randomized complexity result claimed.

This complements the [all-fixed-c decision threshold](../Antony-Borse-DisjointStableRoommates-AllFixedC-SharpThreshold-20261229/README.md). Developed with substantial AI assistance.

PDF SHA-256: 8b9f6b3b162057e40bd20fc6e36dc6429c286fe1ee1eb7957f3357a8a4f01d77.
