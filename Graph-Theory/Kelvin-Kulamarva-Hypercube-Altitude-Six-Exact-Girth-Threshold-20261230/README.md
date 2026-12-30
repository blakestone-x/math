# Exact altitude of the six-dimensional hypercube and a general girth theorem

**Status:** internally independently audited analytic proof; external review pending.

[Manuscript (PDF)](manuscript.pdf) · [Editable LaTeX](manuscript.tex) · [Verification and prior-art record](VERIFICATION.md)

## What is proved

- Any nonempty finite simple graph of girth at least integer g ≥ 4, average degree at least g + 2, and no cycle of length g + 1 forces a simple increasing path of g + 1 edges in every edge ordering, provided codegree is at most two for g = 4.
- Thus f(Q₆) = 5, filling the explicit {4, 5} gap in Table 1 of [Kulamarva, arXiv:2612.43876v1](https://arxiv.org/html/2612.43876v1).
- The bipartite codegree-two case is sharp at integer average degree five versus six, by the source's Q₅ result.

The proof sharpens the classical token-swap trail method by studying the equality case. Every length-six token must pair its second step with a first step, contradicting the global first edge; the same reasoning extends to the girth theorem.

The product upper bound, the lower-dimensional cases and the classical trail argument are prior. No optimal real-valued threshold, higher-dimensional exact value, asymptotic-order improvement, or external priority certification is claimed.

Compile with `pdflatex manuscript.tex` twice. No numerical or computational premise is used.

