# Pitman–Tang 2015: open-question results and remaining scope

Source: J. Pitman and W. Tang, *Patterns in random walks and Brownian motion*, In Memoriam Marc Yor, LNM 2137 (2015), 49–88. [DOI](https://doi.org/10.1007/978-3-319-18585-9_4) · [Author PDF](https://www.columbia.edu/~wt2319/Patterns.pdf). The results below have independent internal mathematical audits. No external peer review, formal Lean verification, or definitive global priority claim.

| Source question | Audited result | Proof and scope |
|---|---|---|
| Open Problem 1(1), p.65, exact bridge waiting mean | For any real limiting endpoint λ, detection time T_n/n tends to 1+Slepian hitting time, with all positive moments and exact mean coefficient. | [0730](https://github.com/blakestone-x/math/tree/0c091214e00f0c6519bc3cab38fe2e1637142942/Probability/Pitman-Tang-Bridge-Exact-Waiting-Time-0730). Zero-level weak limit and Shepp formulas are prior. |
| Open Problem 1(2)/Peres Conjecture 1, p.65 | F_n/(n log n) tends to Exp(rate 2√(2π)a e^(−a²/2)) with every positive moment, a>0, and exact mean. | [0726](https://github.com/blakestone-x/math/tree/9611fda2c4015f78287021bc2027c95b417c5aae/Probability/Pitman-Tang-First-Passage-Pattern-Exact-Exponential-Law-0726), [0722 order proof](https://github.com/blakestone-x/math/tree/cc5a6043e45af034686f079b36829d2b6a7483cb/Probability/Pitman-Tang-Peres-First-Passage-Waiting-Conjecture-0722). |
| Remark 3, p.80, integrable BES(3) embedding | Every positive time moment finite, Brownian path-only shift. | [0734](https://github.com/blakestone-x/math/tree/e2e541962043f45d7269a00e83e9fe79d66d7d1a/Probability/Pitman-Tang-Bessel-Integrable-Spacetime-Embedding-0734). Noncausal, not stopping time. Known PFR credited. |
| Remark 3, p.80, integrable co-meander embedding | Every positive time moment finite, Brownian path-only shift. | [0746](Pitman-Tang-Co-Meander-All-Moments-Spacetime-Embedding-0746/README.md). Continuum candidate mass, log diagonal and all moments; noncausal. Both Remark 3 halves answered. |
| Open Problem 2(1), p.84, capacity relation | Neither polar family contains the other, even closed sets. Neither capacity universally bounds the other by a finite multiple. | [0737](https://github.com/blakestone-x/math/tree/a35e368c0f53f0e2224f310954dab2d2fbb8cee6/Probability/Pitman-Tang-Incomparable-Wiener-Path-Capacities-0737). Forward cone direction follows prior results; reverse closed cylinder is new candidate. Not all relations classified. |
| Open Problem 2(2), p.84, nonsymmetric Dirichlet form | Not resolved in these manuscripts. | Separate remaining question. |

The waiting-time, finite-mean embedding and capacity-comparison questions use distinct techniques and are not repeated counts of the same conjecture. The two waiting-time packets are complementary. The published proofs and exact audit receipts should be reviewed in their full stated scopes.

## The sequel: first bridge-like process and Slepian zero sets

J. Pitman and W. Tang, *The Slepian zero set, and Brownian bridge embedded in Brownian motion by a spacetime shift*, EJP 20 (2015), paper 61, [arXiv:1411.0040](https://arxiv.org/abs/1411.0040). These further results concern this distinct source. They are independently internally audited; there is no external review or global priority certification.

| Source | Result | Proof |
|---|---|---|
| Conjecture 3.2, pp.7–8 | The Slepian finite-horizon zero-set law and normally-started Brownian zero-set law are mutually absolutely continuous. No full-path-law or infinite horizon equivalence. | [0751](https://github.com/blakestone-x/math/tree/48d12513bb9b648d5a533e5cc2ef6534c2691fd5/Probability/Pitman-Tang-Slepian-Zero-Set-Global-Absolute-Continuity-0751) |
| Question 1.2(1),(2), p.2 | Both answers negative: the first bridge-like path is mutually singular to ordinary Brownian bridge, by asymmetric terminal LIL. This does not conflict with the distinct embedding construction. | [0754](https://github.com/blakestone-x/math/tree/45cf5ac32a84929f2cfe13e3b74b8abf5f970b53/Probability/Pitman-Tang-First-Bridge-Like-Terminal-LIL-Singularity-0754) |
| Explicit semimartingale question, p.2 | Affirmative, every fixed real target level, usually augmented own natural filtration on [0,1], quadratic variation u. | [0758](Pitman-Tang-First-Bridge-Like-Semimartingale-All-Levels-0758/README.md) |
| Explicit Markov question, p.2 | Negative for every fixed real target level; stronger full path-space TV convergence to signed Bessel/Brownian terminal tangent. | [0802](Pitman-Tang-First-Bridge-Like-Non-Markov-Terminal-Tangent-TV-0802/README.md) |
