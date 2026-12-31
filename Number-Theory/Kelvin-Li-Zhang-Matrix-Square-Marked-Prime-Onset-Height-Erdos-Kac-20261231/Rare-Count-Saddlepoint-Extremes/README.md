# Rare prime marks: count tails, selected-prime profiles, and Fréchet extremes

For independent Bernoulli marks on the odd primes with probabilities $q_p\sim Cp^{-\alpha}$, $\alpha>1$, the entire law of an unusually large count can be made explicit at the scale of its logarithm and its conditional selected-prime configuration.

- Multiplicative saddlepoint asymptotic, consecutive mass ratio, and a sharp logarithmic count law through the term linear in $k$: $-\alpha k(\log k+\log\log k)+k[\log C+\alpha(1+\log J_\alpha)]+o(k)$.
- Given exactly $k$ marks (or at least $k$), selected primes concentrate on a deterministic profile at scale $t_k\sim k\log k/J_\alpha$, including an explicit geometric mean.
- At the larger scale $a_k=t_k[k/(\alpha J_\alpha)]^{1/(\alpha-1)}$, the extreme point process is Poisson with intensity $(\alpha-1)x^{-\alpha}dx$; the largest selected prime has limiting CDF $e^{-x^{1-\alpha}}$.
- For the local obstruction marks in Li–Zhang's matrix-square universality problem, these laws transfer jointly to finite coefficient boxes under $k\log k=o(\log\log H)$.

[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.js)

The arithmetic application uses the [marked-prime companion, immutable snapshot](https://github.com/blakestone-x/math/tree/44de3940b1600f0add82b54da44635d60bc705a8/Number-Theory/Kelvin-Li-Zhang-Matrix-Square-Marked-Prime-Onset-Height-Erdos-Kac-20261231) and [Li–Zhang's original representation classification](https://arxiv.org/abs/2612.48474v1).

**Scope:** Hayman's saddlepoint method and Hájek's rejective sampling (fixed-count Bernoulli tilting) are classical dependencies; the explicit prime power-law constants and conditional selected-prime geometry are the contribution. The abstract probabilistic theorem assumes independent marks and $\alpha>1$, not arbitrary correlated marks or the divergent critical case. No stronger finite-height window is claimed. Internal proof review, not external expert acceptance.


[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

