# Integral parameters: complete classification

This companion to the [fixed-denominator universal tail](../README.md) classifies **every rational periodic orbit**, for every integer parameter t and both reversible signs of H(x,y)=(y,y²+t−δx). Every rational periodic coordinate is integral. Only exact periods 1–4 occur, and each occurs for each sign. The maximum number of periodic points at one parameter is four for δ=−1 and seven for δ=+1; seven occurs uniquely at t=−1.

Full parameter-and-coordinate tables, an analytic signed-deficit reduction, and an exhaustive bounded-case certificate are in `manuscript.tex` / `manuscript.pdf`. The standard-library Python checks are `check.py` and `check-independent.py`; see `VERIFICATION.md` for exact results.

Prior: [Ingram arXiv:1111.3609](https://arxiv.org/abs/1111.3609) for the unrestricted rational conjecture, square-denominator/height restriction and finite parameter computations; [Krumm arXiv:2612.45454v1](https://arxiv.org/abs/2612.45454) for Galois-invariant period-five exclusion (and credited parallel rational exclusion by Shmalo) for δ=−1, plus period-eight exclusion for δ=+1. These exclusions and the older denominator restriction are not rediscovered novelty. This is a same-source integral-parameter companion, not a solution of Ingram's unrestricted conjecture or a classification for all rational parameters.
