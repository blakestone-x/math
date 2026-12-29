# Mathematical audits · 28 December 2026

**Research drafts for independent review.** The strongest finding concerns an algorithm for predicting intervals of ordered labels. On five labels, the published nesting claim fails. Even the implementation with corrected rank and search direction can deliver **zero coverage at a 90% target** on a constructed exchangeable sample. A separate independent example gives 86.45%. The [worst-case i.i.d. coverage shortfall](ordinal/rate.md) has inverse-square-root order for the inspected finite search with a feasible upper endpoint. [Read the construction and code replay](ordinal/bisection.md) or [the general criterion and repair](ordinal/repair.md).

The examples test mathematical guarantees. They do not estimate performance on real data. All findings below refer to identified versions, with no claim of publication priority, peer review or Lean certification.

## Results and dependencies

| Source or question | Result and scope | Evidence |
|---|---|---|
| Zhang et al., AAAI 2026, Lemma 1 and Theorem 2 | A shortest interval can lose a label as its mass threshold rises. Even after the rank and search direction are corrected, a uniform coverage claim fails. Pointwise minimum width survives. | [Five-label witness](ordinal/bisection.md), [independent integer certificate](ordinal/certificate.cpp), [replacement](ordinal/repair.md) |
| Angelopoulos et al., ICLR 2024, Theorem 2 | The proposed risk floor fails for continuous paths with an interior target. At the boundary the deficit can decay as the inverse square root of sample size. The primary exchangeable upper bound survives. | [Proof and exact counterexamples](conformal/README.md), [sharp fixed-start and Bernoulli bounds](conformal/extrema.md) |
| Xu, Guo and Wei, UAI 2023 | The supplement explicitly extends the earlier preprint's lower bound and inherits the failure. A separate greedy width claim has unbounded approximation ratio. | [Strictly positive loss example, replacement bounds and algorithm](ordinal/README.md) |
| How much does dependence cost? | Sharp maximum under an independent test, arbitrary calibration dependence and a pooled marginal total variation budget. Independent-product claims remain separate. | [Minimax proof and attaining laws](shift/README.md) |
| Livi et al., three graph heat appendices | Symmetric normalized heat kernels conserve degree-weighted quantities. Ordinary mass conservation requires regularity on every component. Prior literature recognizes the issue. | [Exact star, sharp bounds and stability](graph-heat/README.md) |
| Boldyriew et al., lattice discrepancy preprint | The exact metric contradicts the unrestricted corner rule. Equation (4.3) misses a diverging factor. The displacement proxy and the Erdős conjecture are separate questions. | [Exact proof](lattice/README.md), [three infinite regimes and a tilted optimizer](lattice/third.md) |

**How the errors travel.** The Xu supplement explicitly depends on the 2022 conformal risk preprint. The ordinal nesting and bisection failures have a separate cause. Within the graph papers the incorrect probability interpretation leaves the spectral trace intact. The lattice calculation loses control when a bound on a sum is turned into a mean with a different denominator. Each linked note gives its original references, hypotheses, relevant limits and checks.

## Reproduce

From this directory run `python3 replay.py` with Python 3.12, NumPy and a C++20 compiler named `c++`. This runs the ten local Python checks and independently compiles the finite ordinal certificate. No network access, training or data download is required. For the additional source comparison, see [the pinned file instructions](ordinal/bisection.md) and run `python3 replay.py /path/to/ocp.py`. The [recorded output](replay.txt) includes that comparison on Python 3.12.16, NumPy 2.3.5 and GCC 14.2.0.

The C++ certificate uses compiler evaluation of integer expressions. The graph checks combine an exact rational witness with floating-point regression. The other mathematical checkers use exact counts and fractions for the relevant comparisons. Universal results rely on the written proofs. The agent reviews and separate implementations are internal checks.

## Open questions

1. What is the sharp leading constant for coverage loss at fixed sample size and label count under independent draws for the bisection implementation? The zero-coverage construction uses dependence. The independent counterexample rules out a uniform 90% guarantee.
2. Determine the exact upper extremum for independent real-valued paths with Bernoulli starts at every fractional threshold. Binary paths can be suboptimal.
3. Can the exact dependence bound incorporate known independent blocks inside calibration?
4. Classify all four-point maximizers when all three largest candidate side lengths admit additional representations. At size 42 only tilted squares win.
