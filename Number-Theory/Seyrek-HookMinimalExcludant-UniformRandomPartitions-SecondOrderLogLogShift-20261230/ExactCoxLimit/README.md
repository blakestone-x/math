# Exact Cox limit of the local missing-hook process

For a uniform random partition of n, put b=sqrt(6n)/pi and L=log b. Scale a missing hook length t by z_t=L(t/b−L)−log L. The entire locally finite process of missing lengths converges in the vague topology to a Cox Poisson process with conditional intensity W exp(z) dz.

W is the positive limit of exp(2A) times the product of 1/(1+exp(w)) over points w≥−A of a Poisson process of intensity 2 exp(−w) dw. Its positive moments are exp(2s[γ+ψ(s+1)−1]); in particular E W=1 and E W²=e². The intensity is genuinely random.

The first missing hook therefore obeys P(L(hmex/b−L)−log L>x) → E exp(−W exp(x)). This identifies its full limiting law. No moment-determinacy assertion, total-count limit, or growing-window uniformity is claimed.

[Standalone mathematical paper](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Earlier concentration and tightness theorem](https://github.com/blakestone-x/math/blob/ef28f7dc9cba71cec54e15970e2d92b46e97c4b8/Number-Theory/Seyrek-HookMinimalExcludant-UniformRandomPartitions-SecondOrderLogLogShift-20261230/manuscript.pdf).

Proof: independent Maya occupations, two-dimensional Fourier local limit and reserved-block atom-gradient bounds, monotone coupling controlled by Harris/Strassen, relative conditioning for rare joint absences, Janson/Harris factorial moment bounds, Poisson compensation, finite Bonferroni, and independent thinning. Two internal independent mathematical reconstructions; no external peer review or Lean formalization claimed.

Source [Seyrek, arXiv:2612.44384v1](https://arxiv.org/abs/2612.44384v1) introduces the statistic and exact enumerative results; it does not explicitly pose this random-limit conjecture. Recent and historical exact-source literature searches and direct registries found no matching result. Priority remains provisional. Fixed-modulus hook and core results and classical probabilistic tools are credited.
