# Sharp time-to-precision ratios for fixed-horizon Brownian scanning
[Proof PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** two independent internal analytic audits passed; external review and priority provisional.

A numerical observation of [Doerks–Ekström–Tolonen-Weckström, Remark 8.3](https://arxiv.org/html/2612.07553v1) is proved for every pair n>m≥2: the deterministic-horizon time ratio needed to achieve uniform-prior precision β strictly decreases on (1/m,1), from infinity to the sharp constant (m−1)n²/[m²(n−1)]<n/m. The binary case is derived directly from the observation model. We also give exact endpoint expansions, including the binary logarithmic correction, and the high-dimensional expansion Tₙ=2nL+2L−4+(2L−8)/n+Oβ(n⁻²), L=−log(1−β).

The source fixed-horizon optimal control and success formula are prior. This is not the fixed-confidence adaptive stopping-time problem, nor a theorem for arbitrary priors.

Compile: pdflatex manuscript.tex twice.

