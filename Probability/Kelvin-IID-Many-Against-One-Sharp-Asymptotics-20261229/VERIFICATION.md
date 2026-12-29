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

## Endpoint supplement verification — December 29, 2026

Critical positive gap, shrinking gap, and every fixed finite hierarchy depth passed two independent analytic audits. The direct all-Borel lower-quantile-of-sum converse is independently reconstructed; the atomless quantile-gap/conditioning proof is also checked, including the positive additive penalty after each shift, strict winner inequalities, recursive conditional deficits, and tier rescue. Exact independent tests: 23,306 thresholds, 1,338 rational Chernoff inequalities, 1,338 binomial factorizations and 19,957 sample identities (critical); 2,480,679 strict comparisons across 711 shrinking-gap parameter pairs; 157,248 tier rescue comparisons, 1,728 deepest thresholds, 216 full multinomial failure bounds, 10,000 shifted identities, 97,008 shrinking-law checks. Two independent proof checks, no extrapolation from tests.

Final root repeated the September 30–December 29, 2026 primary and registry search with growing-m endpoint, iterated-log, multiscale, hierarchical and near-average variants and older sources. Direct [Wu–Peng Prop. 2.1](https://hexagonmath.org/pdf/2611.01339v1) conditions and translates/rescales fixed-two-summand events to amplify coefficients; this important antecedent is credited. Bellec–Fritz and Zaytsev–Bellec finite-game multiscale work is not claimed as new. No exact matching growing-summand hierarchy was located; priority/proof acceptance remain provisional.

Endpoint-Hierarchy.tex built twice with pdflatex, 10 pages visually verified, no unresolved refs/overfull warnings. PDF Git blob `00e2c90f92cf1b61fe4f523a15477c06389225b4`. Initial manuscript and checker unchanged.

## Global shrinking-gap companion verification — 29 December 2026

Independent internal analytic audits checked the all-Borel quantile inequality, uniform backward iteration, upper hierarchy, atom/tie/zero handling, bounded-prediction error, and necessary and sufficient cap criterion. Independent exact checks covered 800 atomful rational laws, 155,954 outcome checks, 783 all-high suffix identities and 11,590 terminal inequalities. Analytic proof is not extrapolated from those finite tests.

Final rolling 90-day check (30 September–29 December 2026), older sources, and canonical main screened against the exact arbitrary-growing-sample scope. Direct primary references: [Bellec–Fritz](https://arxiv.org/abs/2412.15179), [Zaytsev–Bellec](https://arxiv.org/abs/2611.29223) and [Wu–Peng, 29 November](https://hexagonmath.org/pdf/2611.01339v1). The latter's fixed-two-summand conditioning/rescaling and ladder recursion (Proposition 2.1 and Lemma 3.1) are explicitly credited. No exact matching growing-m arbitrary shrinking-gap classification located in this bounded screen; no definitive priority claim.

Global-Shrinking-Classification.tex compiled twice, seven pages inspected, final log free of overfull and warning messages. PDF Git blob `6199e3681a6b037f0440d8b7d895fd03596519fd`. Initial and endpoint papers unchanged; no Lean or external review claim.

## Bounded-coefficient and exact all-N first plateau companion — 29 December 2026

Two independent cold reviews passed all-law Poisson variational limit, top-intensity truncation, uniform rate, strict cap, conditional renewal, exact endpoint behavior, finite grid/local-memory and rational/algebraic effective finite-deck computation.

The strengthened first plateau has independent proofs via the top-neighborhood/connected-component affine conditional allocation surrogate and multinomial/Poisson coefficient curvature with a three-occurrence correction. The strongest theorem is all N≥3, 1<c≤√2, exact formula and actual countable geometric attainment, and a positive right-jump lower bound for every c>√2. The exact independent reviewer ran 201,548 sample multisets, 407,505 conditional affine split identities, and 15 rational beyond-√2 gain fixtures; all passed. The author independently checked 1,537,960 affine equalities on 624 support-graph arrays. Earlier component surrogate checks included 5,300,920 exact convexity inequalities. Root executed 10,952 rational Fraction derivative and objective identities for N=3..150; all passed. Both unique scalar maximizers and scaling convergence have analytic proofs; finite checks are corroboration, not the proof.

Rolling 90-day (30 September–29 December 2026) and older source/registry searches refreshed, including WRS, Hexagon, aiXiv, primary arXiv and full canonical repository source-name queries. [Zaytsev–Bellec arXiv:2611.29223v1](https://arxiv.org/html/2611.29223v1) Theorem 4.1 and §6.2.1 Eq. 16 already prove the exact N=3 and N=4 first plateaus and jumps at √2, including geometric constructions and two-level ratios. These are explicitly credited; do not claim rediscovering the small sample results as new. The all-N elementary proof (extension N≥5) and Poisson limit are the distinct scope. Bellec–Fritz finite deck/multiscale framework, Wu–Peng fixed-two Nov29 result, and classical Mecke/Poisson approximation credited. No matching all-N extension/limit was located in the bounded screen, no definitive priority claim.

Bounded-Coefficient-Poisson.tex compiled twice, 12 pages rendered and inspected, final log no overfull or warnings. PDF Git blob `ddbf92a53f1f5baad895b2f24a8043631e389b7d`. All previous companions unchanged; no formal Lean or external review claim.

## Quantitative superdeep cap rate — 29 December 2026

Two independent nonauthor reviews reconstructed the enlarged quantile lemma for eta=m^{-o(1)}, terminal deficit identity, extra conditioning stages t=o(d), backward error o(1/d), all-depth finite-tier construction, and uniform scalar iteration coefficient 2. The second independently proved a rational reciprocal-increment bound |1/log(1+u)−1/u−1/2|≤u/3 for 0<u≤1/2 using Taylor inequalities and ran 10,000 rational reciprocal bounds, 2,000 tier rescue and 2,000 normalization checks. All passed. Finite checks corroborate the analytic result.

Root latest rolling 90-day and prior source search, including WRS, Hexagon and arXiv, found the fixed-two-summand November 29 [Wu–Peng endpoint theorem](https://hexagonmath.org/pdf/2611.01339v1), whose conditioning and ladder recursion are explicitly credited; [Zaytsev–Bellec](https://arxiv.org/abs/2611.29223) fixed small sample and [Bellec–Fritz](https://arxiv.org/abs/2412.15179) framework also credited. No exact growing-sample rate located in this bounded search or current canonical scoped work; no priority assertion.

Six-page Superdeep-Excess-Rate.tex compiled twice, all pages rendered and inspected, final log clean. PDF Git blob `90541542123db439fdbd4bad7783e65e8a83dc21`. No external referee or Lean formalization.
