# Two-sided oscillation in square-divisor Möbius sawtooth sums and an all-fixed-power upper bound

For F_k(y)=Σ_{m≤y^(1/k)} μ(m)({y/m^k}−1/2)/m, we establish:

- F₂(y)=Ω±(log₃ y/log₄ y), in particular unbounded both above and below along integers.
- F_k(y)=O_k((log y)^(2/3)(loglog y)^(1/3)) for each fixed positive integer k, all real y sufficiently large.

The first resolves the boundedness alternative in [MO519982](https://mathoverflow.net/questions/519982). The exact suggested sqrt(loglog y) omega scale remains unproved. Pétermann (1998) Theorem 2 already gives the qualitative sublog upper and exponent 7/3 on loglog for k≥2, so we do not claim its discovery. The all-fixed-power sharpening uses his primary Karatsuba Lemma C1 and classical Type I/II methods, recovering Liu's known k=1 bound. Priority provisional.

- [PDF](manuscript.pdf) · [full proof](manuscript.md) · [standalone LaTeX](manuscript.tex)
- `node verify-crt.js` verifies 108 projections and 187 active-subset terms over 1,143,932 residue terms with no discrepancies. [Output](verification.json). The exact finite tests supplement the analytic proof.
- Two independent audits of each lower and upper theorem. Prior search independently corrected the previously proposed weaker upper, verified the stronger existing bound and checked the precise applicability assumptions.
- PDF rendered from manuscript.md via ReportLab/Matplotlib; LaTeX not compiled here. SHA-256 9a3ffc83e35109fe0d6db21c91137f57062c07ab1f63b4429645395d41de71a2.

No claim of external peer review, optimal error, or definitive priority.
