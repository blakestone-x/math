# Reciprocal positivity for the shifted torus and Ramanujan Habiro families

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Exact supplemental checker](verify.py) · [Reproduction output](verification.txt)

This AI-assisted manuscript proves all parameters of Goswami–Jha–Kim–Osburn Conjecture 4.1(2), and Conjecture 4.1(3) for the intended Ahlgren–Kim–Lovejoy multisum, equivalently the partial-theta identity printed in the source. The distinct literal exponent in equation (3.18) of the published paper is **not** covered. The manuscript explains the normalization discrepancy and checks Table 7 against the exact multisum.

The reciprocal positivity criterion of Chicharro Gordo (arXiv:2612.41011, Lemma 5.1), his resolution of part (1), and the previously known cases are credited. The proof extends the criterion by a parameter-uniform comparison of sine and cosine root products. Source: [GJKO arXiv:2204.02628v2](https://arxiv.org/abs/2204.02628), Math. Z. 304 (2023), 57. Independent internal mathematical reviews and recent/historical prior checks passed; external peer review and priority remain provisional.

Run `python verify.py` with Python 3 standard library (1,785 exact rational positivity/integrality checks and independently extracted coefficients of the intended multisums). The executable is corroboration; the all-parameter proof is in the manuscript. No Lean claim.
