# Polynomial kernels for achromatic number on graphs of bounded VC-dimension and quadratic sparse kernels

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

We obtain a polynomial vertex kernel for **Achromatic Number** on every fixed class of bounded neighborhood VC-dimension, allowing dense graph classes. The connection uses the first switch-matrix homogenization of Hons' recent polynomial Ramsey theorem and the achromatic partial-coloring certificates.

A separate induced-star-forest capacity bound gives sharper sparse kernels:

| Input class | Vertex kernel |
|---|---:|
| Fixed neighborhood VC-dimension | Polynomial in (k), with explicit exponent in the paper |
| Fixed (d)-degeneracy | (O_d(k^{d+1})) |
| Fixed (K_{t,t})-subgraph-free | (O_t(k^{2t^2})) |
| Fixed bounded expansion | (O(k^2)) |
| Fixed nowhere dense | (O_arepsilon(k^{2+arepsilon})), every (arepsilon>0) |

The bounded-expansion encoding uses (O(k^2log(k+2))) bits, and the nowhere dense encoding can also be bounded by (O_arepsilon(k^{2+arepsilon})) bits. The fixed-degeneracy result improves the previous (O(k^{24d+2})) bound for (dge2); the earlier forest quadratic bound is credited.

**Source question:** Jana, Saha, Saurabh and Upasana, *Parameterized Reunion with Achromatic Number*, [ISAAC 2025, article 42](https://doi.org/10.4230/LIPIcs.ISAAC.2025.42), §6 Question 1. The unrestricted polynomial-kernel question remains outside the proven scope.

The Ramsey ingredients are credited to Nguyen–Scott–Seymour and [Hons](https://arxiv.org/abs/2502.20461); the optional explicit quantitative bound uses [Sun–Wang–Zeng](https://arxiv.org/abs/2607.09049). The paper also credits the original twin reduction, induced-matching framework, weak coloring numbers and neighborhood-complexity theorems.
