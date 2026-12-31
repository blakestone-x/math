# Worst-case failure of the smallest alias-free drawing period

In spectral drawing of graded directed graphs, a period larger than the range of levels avoids aliasing. But the smallest such period can perform arbitrarily poorly after even a sparse set of arc reversals.

For every odd minimal period M ≥ 3, we construct graded cycles with exact level range M−1. Reversing a matching of fixed size (vanishing edge density) gives the following exact limits for the best fraction of original levels recovered from the top eigenvector:

| Drawing period | Correct fraction |
| --- | --- |
| M (smallest alias-free) | 1/(M−1) |
| M+1 | 1 |

Both top eigenspaces are simple. The proof explains the phenomenon through an exact cycle twist and arithmetic phase-window formula. It supplies a worst-case limitation on the empirical phase recommendation in [Verma and Sahoo (2026), Section 8.3](https://arxiv.org/html/2612.48824v1), not a contradiction of their reported average experiments or conditional spectral-gap stability theorem.

- [Three-page manuscript](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact checker](check.py)
- [Technical verification](VERIFICATION.md)
