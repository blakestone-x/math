# Bridge-pattern waiting times: exact first-order mean and all moments
For a simple symmetric random walk and admissible integer endpoints whose scaled values converge to any real \(\lambda\), the first length-\(n\) bridge-pattern detection time divided by \(n\) converges to \(1+\tau_\lambda\), where \(\tau_\lambda\) is the Slepian-process first hitting time of level \(\lambda\). All positive moments converge. The expectation coefficient is the explicit Slepian survival integral in the paper, evaluated using the classical Shepp Gaussian-determinant formulas, with a geometric tail bound for truncation.

This answers the bridge-pattern part of Pitman–Tang Open Problem 1(1), printed p.65, under the original SSRW setup; Proposition 1 of that source already proves the zero-level weak limit, and Shepp's determinants are prior. The contribution is moving-level convergence, moment convergence, and the exact expectation coefficient. Our companion [first-passage pattern theorem (Open Problem 1(2)/Peres Conjecture 1)](https://github.com/blakestone-x/math/tree/9611fda2c4015f78287021bc2027c95b417c5aae/Probability/Pitman-Tang-First-Passage-Pattern-Exact-Exponential-Law-0726) gives a different, \(n\log n\)-scale exact exponential waiting-time law. Both are internally independently audited, not externally peer reviewed.

- [Proof (PDF)](paper.pdf)
- [TeX source](paper.tex)
- [Independent audit](AUDIT.md)
- [Prior-art scope](PRIOR-ART.md)
