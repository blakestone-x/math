# W[1]-hardness of autarky scheduling in the number of jobs

Answers Bredereck–Fluschnik–Heeger ESA 2026 Q1 negatively unless FPT=W[1].

- Lossless battery, identical job demand **and** duration, nonnegative integer energy forecasts: W[1]-hard in number of jobs.
- Fixed inefficient charging (1/2), no binding rate limit, identical durations: W[1]-hard even with nonnegative integer forecasts, with heterogeneous job demands.

Both constructions use paired start/finish windows, exact opposite battery thresholds, and explicit polynomial-size time horizons.

[Paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](verify.py) · [Output](verification.log)

Source: [arXiv:2607.03260v1](https://arxiv.org/abs/2607.03260), [ESA 2026](https://doi.org/10.4230/LIPIcs.ESA.2026.10).

- [Lean homogeneous no-loss reduction](Lean/Autarky)
