# Independent verification and literature

**Frozen December 29, 2026.** The main growing-coefficient theorem, fixed-proportion asymptotic, near-one regime b≫log m and relative Bernoulli rigidity were independently derived and adversarially reviewed by separate workers. The original two-quantile approach uses conservation, conditional binomial counts and Stirling. Another route uses clipped sums and an exact exponential tilt; it does not require a prior coarse lower bound. Independent reviews checked finite atomic laws (including randomized quantile ties), laws varying with m, potentially infinite means, all-zero samples, strict inequality, finite sample rounding, sparse variance/cumulant scales, and near-one missing-mass variance/cumulant scales. The selected tilt in the near-one regime is at its **exact target mean**; approximating that mean by an error larger than √b would not be adequate.

The fixed-proportion and sparse results have two cold proofs plus supplemental exact checks. The near-one theorem and stability were also separately audited by two workers. The manuscript records both mechanisms and precise exclusions.

## Reproducible checker

`python checker.py` (stdlib only, Python 3.12.16). Root reran the exact checker, exit 0, output:

```
{'samples': 10632, 'good': 6518, 'low': 2071, 'high': 4447, 'T_equals_x': 319, 'overflow': 7865, 'overflow_equal': 636, 'marked_ties': 475798, 'extreme': 843, 'sparse': 3334, 'fixed': 7298}
```

All arithmetic for the sample identities is integral. The checker validates deterministic inequalities, legal tie marks and overflow implications, not the analytical asymptotic or a stochastic claim. Further independent sample tests (20,000, 32,000 and 60,000 fixtures) agreed; no empirical computation replaces the analytic proof.

## Dated source gate and nonduplication

Before choosing this problem and just before publishing, searches were conducted for the **September 30–December 29, 2026** window and older equivalent terms, including extremal iid inequality, many-against-one, Beat the Average, empirical fraction above own sample mean, self-normalized Markov gap, Bernoulli deficit and coefficient endpoint regimes. Primary versions, arXiv, Hexagon/aiXiv, earlier papers and current canonical repository catalog/main/recent commits were inspected. No exact growing-m counterpart was located, which does not certify priority.

- [Bellec–Fritz, arXiv:2412.15179v5](https://arxiv.org/html/2412.15179v5), [published DOI](https://doi.org/10.1080/00029890.2026.2702871), supplies the general iid optimization framework, exchangeability count bound, Bernoulli-like constructions, original four-roll conjecture.
- [Georgiev–Gómez-Serrano–Tao–Wagner, arXiv:2511.02864v3](https://arxiv.org/html/2511.02864v3), Section 6.22 Problem 6.39: AlphaEvolve fixed-four benchmark, not this asymptotic problem.
- [Zaytsev–Bellec, November 22 (2026), arXiv:2611.29223v1](https://arxiv.org/html/2611.29223v1), exact fixed-four answer and fixed-m staircases; §3.1.1 atomless perturbation antecedent explicitly credited.
- [Wu–Peng, November 29, Hexagon 2611.01339v1](https://hexagonmath.org/2611.01339v1), sharp endpoint as c→2 with **two summands fixed**, distinct from our growing-m near-one regime.
- [Brown et al., PNAS 2021](https://doi.org/10.1073/pnas.2108031118) studies counts above the mean for a fixed heavy-tailed law, not the optimized growing-m extremum.
- [Łuczak–Mieczkowska–Śileikis, December 16 v2](https://arxiv.org/abs/2610.16203v2), adjacent fixed deterministic threshold sum problem, not the same-law random target.

The elementary exponential tilting, Chernoff/Hoeffding and binomial Stirling tools are classical. The new candidate mechanism is the clipped-mass/winner-deficit connection, leading to exact asymptotics and relative rigidity. First-priority and external acceptance remain unestablished.

## Build

`pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` twice. Final 10-page PDF compiled, all pages visually inspected, no unresolved references. Git blob `2bd25a444b2379bc43bc960c5094f5c6b23b2953`. 
