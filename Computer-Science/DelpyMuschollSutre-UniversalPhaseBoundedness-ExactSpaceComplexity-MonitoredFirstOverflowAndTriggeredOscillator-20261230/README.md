# Universal phase boundedness over rooted trees: exact space complexity

The source's Section 5 asks whether every execution of a homogeneous rendezvous PCA over trees of bounded depth respects a prescribed phase bound. The manuscript proves EXPSPACE-completeness for every fixed positive bound and 2EXPSPACE-completeness for unary input bounds, already at physical depth two and also without a depth bound. Depth at most one is trivial.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and scope](VERIFICATION.md)
- Source: [Delpy–Muscholl–Sutre, CONCUR 2026, Article 31](https://doi.org/10.4230/LIPIcs.CONCUR.2026.31), [arXiv:2606.27172v1](https://arxiv.org/abs/2606.27172v1).

The proof uses two reductions to/from established existential bounded-coverability results, not a new algorithm for that earlier problem. No result about an unspecified uniform bound, binary-encoded phase bounds, broadcast networks, or arbitrary graphs is claimed. This is AI-assisted independent research with two mathematical hard reviews, not external peer review or a complete Lean formalization.
