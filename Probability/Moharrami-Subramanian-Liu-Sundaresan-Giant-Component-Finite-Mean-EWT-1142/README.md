# The giant component of the La–Kabkab graph and the Erlang weighted tree

This answers Question 3 of Moharrami, Subramanian, Liu and Sundaresan (arXiv:2002.03993v5, Section 4) for the finite-mean capacity law of their EWT model. The fraction of vertices in the largest bilateral-preference graph component converges in probability to the EWT survival probability, and the second-largest component is sublinear. The result allows deterministic potential-degree sequences whose empirical laws converge, without a uniform moment bound on those sequences.

The proof exposes costs chronologically. An already mutually preferred edge remains preferred; a vertex with an unfilled raw preference slot can accept an isolated later arrival. Local active-vertex certificates and an independent sprinkling over a fixed later interval connect all macroscopic groups of large early components.

As a partial answer to Question 4, the extinction spectral criterion, uniqueness of the nonzero scalar survival fixed point, and convergence of finite-time cutoff survival to full survival are proved under only a finite first moment (no moment-generating-function assumption). The other growth and Yaglom conclusions of the source are not claimed here.

[Primary source](https://arxiv.org/abs/2002.03993), [PDF](paper.pdf), [LaTeX](paper.tex), [prior-art gate](PRIOR-ART.md), [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md).

Two independent internal exact-source mathematical audits passed. No external peer review or formal Lean certification is claimed. Priority remains provisional. The 2025 bilateral-connectivity primary paper still cites this giant-component conjecture; direct WRS full-text access was unavailable, as recorded in the prior-art gate.

Verify with `sha256sum -c SHA256SUMS`; compile the LaTeX source twice with pdflatex.
