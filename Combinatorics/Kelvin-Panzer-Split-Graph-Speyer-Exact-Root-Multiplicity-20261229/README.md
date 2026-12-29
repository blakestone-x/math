# Exact zeros of Speyer’s polynomial for split graphs and an inverse-Bessel identity

**Status:** complete analytic proof of Panzer Conjecture 4.12, with two independent internal analytic audits and exact finite diagnostics. Not externally reviewed or Lean-formalized.

For all integers r,s≥1, the cycle matroid of the join of K_(r+2) and an independent set of size r+s has Speyer g-polynomial with a zero of exactly order s at t=−1−1/r. We prove a stronger all-variable finite binomial expansion for the bivariate polynomial of Xie–Zhang–Zhong. Its top coefficient is a power of u(1+u) times a strictly positive inverse-Bessel coefficient, equal to a classical genus-zero Weil–Petersson intersection number. The bivariate recurrence and the classical inverse series are prior work; their connection here supplies exact multiplicity.

- [Primary Panzer Conjecture 4.12](https://arxiv.org/html/2506.18788v1)
- [Bivariate recurrence and complete-graph result](https://arxiv.org/html/2612.43726v1)
- [Manin–Zograf prior inverse series](https://doi.org/10.5802/aif.1764)
- [Manuscript PDF](manuscript.pdf), [LaTeX source](manuscript.tex), [audit 1](audit-1.md), [audit 2](audit-2.md)
- `node checker.js`: exact flat-lattice recursion at five integral u values; 150 residual evaluations, 500 exact factor divisions, all passed including independent reproduction on the same inputs. Not a proof by finite testing.

No claim is made for the other Panzer conjectures or general g-positivity. A bounded recent and older prior-art search found no exact matching proof, but does not establish priority.

