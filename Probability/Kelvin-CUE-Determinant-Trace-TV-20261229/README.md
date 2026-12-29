# Determinant concealment by low unitary traces up to the four-fifths scale

For Haar U(N) and SU(N), the joint laws of the first k power traces obey

**d_TV ≤ min(1, C k^(5/2)/N²).**

Thus the determinant is concealed in total variation for k=o(N^(4/5)), without erasing even one trace. Independent random retention inherits this bound. This rigorously extends the range of the specific comparison in [MO520014](https://mathoverflow.net/questions/520014). The full k=o(N) question is not answered.

- [PDF](manuscript.pdf) · [complete analytic proof](manuscript.md) · [standalone LaTeX](manuscript.tex)
- Two independent full proof audits, one with 1,008,168 exact finite symbolic global-chain terms used to check coefficients/frequencies and the other with direct leading-cubic variance verification. Proof relies on analytic estimates, not simulation.
- Classical trace moments, Haar disintegration, strong Szegő concentration and score identity explicitly credited. This is not a new Gaussian approximation theorem.
- PDF rendered from the manuscript using ReportLab/Matplotlib; standalone LaTeX not compiled in the available environment. SHA-256 408bdeb9d9e62e360a6c8a3e9ac0be47ebc38e11e7f3b7e9fa3840c3ce1fcb53.

Internally independently audited, not externally accepted or settled priority.


**Reviewed extension:** [Eight-ninths harmonic correction companion](Eight-Ninths-Harmonic-Correction/README.md), extending the no-erasure trace range to k=o(N^(8/9)); full o(N) remains open.

**Further reviewed extension:** [Every fixed polynomial sublinear trace scale](All-Fixed-Polynomial-Scales/README.md), covering k=O(N^(1-epsilon)) for each fixed epsilon>0; arbitrary o(N) remains unresolved.
