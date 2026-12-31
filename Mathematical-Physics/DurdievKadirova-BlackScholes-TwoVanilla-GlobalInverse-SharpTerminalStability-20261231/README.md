# Exact two-option identification and sharp terminal stability

Durdiev and Kadirova's [recent Black–Scholes inverse-problem paper](https://arxiv.org/abs/2612.47909), Section 7, asks about recovering deterministic time-dependent interest and volatility simultaneously from two option trajectories.

We characterize the exact image and uniqueness of every pair of normalized European vanilla option prices, including the nonnegative cumulative-interest restriction. Identifying pairs admit a monotone one-dimensional inversion.

The main result is a sharp stability dichotomy for both coefficient functions under fixed positive variance bounds and Lipschitz bounds:

| Option observations | Uniform coefficient-error modulus |
|---|---|
| One at-the-money and one strictly in-the-money, or two opposite-type at-the-money options | Square root of the price error |
| All other identifying pairs | Reciprocal logarithm of the price error |

Both rates have matching constructions. One at-the-money plus one out-of-the-money option requires an exact compensated perturbation preserving the first price. The theorem concerns fixed deterministic model traces, not market forecasting.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex)
