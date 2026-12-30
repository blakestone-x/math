# Upper Clique Transversal by Leafage

**Classification.** Upper Clique Transversal is W[1]-hard parameterized by leafage, even on connected chordal graphs with a supplied subdivided-star representation in which each vertex subtree has at most five leaves. Conversely, an optimum minimal clique transversal can be computed in \(n^{O(\lambda+1)}\) time for leafage \(\lambda\), without a representation supplied.

The reduction encodes label equality by paired prefix ranges and a private-group fallback penalty. The algorithm enumerates the bounded number of globally crossing subtrees and their private witnesses, leaving independent exact interval-cover problems.

This is distinct from the solution-size W[1]-hardness of Gollin et al. and from the simultaneous-interval-number question in Jaffke–de Lima–Nikabadi [MFCS 2026.99](https://doi.org/10.4230/LIPIcs.MFCS.2026.99).

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification evidence](VERIFICATION.md)
