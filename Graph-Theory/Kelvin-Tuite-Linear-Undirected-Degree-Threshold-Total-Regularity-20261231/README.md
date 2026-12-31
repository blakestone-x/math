# Linear undirected-degree threshold for total regularity of 2-geodetic mixed graphs

Independent extension of James Tuite, [arXiv:2612.48036v1](https://arxiv.org/abs/2612.48036v1).

**Theorem.** For a finite simple 2-geodetic mixed graph of order
`(r+z)^2+z+1+epsilon`, minimum undirected degree `r`, minimum directed out-degree `z`, and integer excess `epsilon >= 1`, total regularity follows whenever `r >= 2 epsilon`. For out-regular graphs, irregularity implies `r <= 2 epsilon-1`; the manuscript gives necessary equality conditions. No boundary existence or sharpness claim.

For excess two, the sufficient undirected degree is now 4, independent of directed degree. The improvement over the source is meaningful for excess at least two and positive directed degree. The proof is exact and analytic: the outlier commutator controls weighted one-step incidence, then weighted degree deficits are double-counted. No numerical extrapolation or solver certification is used.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and scope](verification.md)

The source's Lemmas 5.1–5.2 and Corollary 5.4, earlier Tuite–Erskine excess-one results, and Dec. 18, 2026 Erskine–Tuite classification are credited. Two independent mathematical audits passed. Recompile with `pdflatex manuscript.tex` twice.
