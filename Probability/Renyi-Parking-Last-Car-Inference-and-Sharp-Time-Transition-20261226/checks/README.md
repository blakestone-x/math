# Reproduction guide

From this directory run `sh replay.sh`. The script uses fresh temporary outputs and compares each saved result with a rerun. Tested with Python 3, mpmath 1.3.0, NumPy 2.3.5 and GCC 14.2.0 on x86-64 Linux. Python assertions must be enabled. The C++17 seeds are in the source. Standard library implementations of integer sampling and floating-point rounding can differ across machines. Exact output matching is expected on the tested toolchain. The asymptotic results do not rest on bitwise simulation reproducibility.

## What each calculation checks

- [enclose.py](enclose.py) bounds the continuum integral with integer outward rounding, Simpson error and exponential tail bounds. [Enclosure](enclose.txt)
- [predict.py](predict.py) integrates the rank and finite-grid limit laws using mpmath. The omitted grid classes have mass below 1e−12. Quadrature there is numerical. [Predictions](predictions.txt)
- [exact.py](exact.py) compares exact rational joint masses of layout and last car, from direct enumeration of active sites and from the time density integrated over all orders. It also checks the strict three-car examples. [Report](exact.txt)
- [five.py](five.py) integrates all 120 time orders in rational arithmetic for five prescribed cars. The exponent labels in the [report](five.txt) are in quarters. The scale is n to the fourth power. The output probabilities are rounded for reading.
- [grid_independent.py](grid_independent.py) extracts leading powers and rational coefficients for 2,940 shrinking-gap families and compares them with the independent-set theorem. It also checks the first-split recurrence against the quadrature in [the grid review](../grid-review.md). [Report](grid_independent.txt)
- [dimers.py](dimers.py) integrates powers of the dimer transfer kernel as polynomials with rational coefficients. The geometric tail bound uses the Hilbert–Schmidt norm. [Report](dimers.txt)
- [minimum.py](minimum.py) computes the infinite-line small-gap and creator intensities, the numerical finite-size correction and the separate test threshold. It subtracts the leading inverse square before quadrature. [Diagnostic](minimum.txt)
- [simulate.cpp](simulate.cpp) generates independent streets by recursive, continuous-time first hits. There is no time discretization. The first eight data rows of [simulation.csv](simulation.csv) were generated before the additional dimer prediction. Their exact replay was verified when adding the ninth row. The symbol k=0 denotes the continuum.
- [holdout.cpp](holdout.cpp) uses a new seed and an iterative gap stack. It counts small-gap creators at the instant of a split and checks the post-diagnostic threshold on fresh streets. [Results](holdout.txt)

## CSV definitions

The first three columns are length, reciprocal mesh (zero for continuous), and sample count. Rank columns are frequencies for the last car's rank in order of increasing total slack, with leftmost ties first. The `late` columns give frequencies of zero, one or two successes after the time solving Z=1. For each street let F be the conditional completion probability at this cutoff under the independent approximation. Then `proxy2` averages F squared and `proxy_actual` averages F times the actual completion indicator. The product drops factors with exponent above 40, costing at most L exp(−40) per product.

Continuum-only columns measure the following events.

| Column | Event |
| --- | --- |
| maxdef | Scaled largest-gap deficit at most one |
| joint | maxdef and no late success |
| minscaled | Leading scaled minimum gap at most one |
| birth_half | Time of creation of the minimum gap at most the square root of length |
| last_touches_min | Last car borders the minimum gap |

There are 98,000 streets in the main table and 30,000 in the separate follow-up. Replays are the same data. The [research log](../checkpoint.md) distinguishes the original predictions from post hoc diagnostics. Lean replay is separate under [formal](../formal/README.md).
