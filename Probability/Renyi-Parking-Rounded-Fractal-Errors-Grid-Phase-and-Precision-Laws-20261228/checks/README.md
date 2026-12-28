# Reproduce the experiments and finite certificates

Use the project root containing [paper.tex](../paper.tex) as the working directory.

```sh
sh checks/replay.sh
sh build.sh
sh formal/check.sh > /tmp/rounded-parking-axioms.txt
diff -u formal/axioms.txt /tmp/rounded-parking-axioms.txt
sha256sum --quiet -c SHA256SUMS
```

The replay script builds into a temporary directory and compares every saved transcript and plot source. The working versions here were CPython 3.12.14, NumPy 2.3.5, SciPy 1.17.0, GCC 14.2 with C++17 on x86-64 Linux, pdfTeX 1.40.26, latexmk and Lean 4.19.0 with Std. The document uses TeX Live with Latin Modern, TikZ, AMS, microtype, enumitem, booktabs, mathtools, hyperref and fancyhdr. The full Lean replay is separate. Use the toolchain named in [lean-toolchain](../formal/lean-toolchain). An alternate system or floating-point library can affect the last decimals, a platform-specific Lean version string or the PDF bytes. Check the original hashes before rebuilding on a different platform.

## What the checks test

| Source and output | Calculation | Status |
| --- | --- | --- |
| [heat.py](heat.py) · [output](heat.txt) | Finite rank sums and Laguerre rows for exponential mixtures with exact geometric remainders. A disk test uses overlap area, Poisson ranks and scaled Bessel functions. Also a nonintegrable profile. | Mixture identities use rational arithmetic. Other profiles use numerical quadrature or truncation. |
| [grid.py](grid.py) · [output](grid.txt) | Integrated cell likelihoods by independent phase integration, sorted Poisson intensities, the cube-root crossover and the two equal-span branches. | Floating point. The finite ranking proxy differs from the exact finite Bayes rule. |
| [phase_check.py](phase_check.py) · [output](phase_check.txt) | Character cancellation under a barrier, Fourier coefficients at the fair base, bounded-energy examples and calibration averages. | Integer recursion plus floating-point tests. See [phase note](../phase.md#8-independent-checks). |
| [coarse-check.py](coarse-check.py) · [output](coarse-check.txt) | Exhaustive short suffix tests, the free location of the final nonminimal digit and one periodic summand. | Symbolic tail bounds exclude roundoff. The oscillation proof is in [Note C](../coarse-pixels.md). |
| [extra.py](extra.py) · [output](extra.txt) | Enclosures for the one-pixel limit at eight arguments, with 6,561 subintervals per retained shell. | Integer arithmetic with outward rounding. [Derivation and harmonic proof](extra.md). |
| [offsets.py](offsets.py) · [output](offsets.txt) | Independent integration of the first-span formula for three laws and three list lengths. | Floating point on two refined meshes. This tests the transform and constants after reducing to the span. |
| [streets.cpp](streets.cpp) · [output](streets.txt) | Two simultaneously measured bin grids on each of 12,000 coupled streets. | Monte Carlo, using a single fair displacement digit. |
| [plots.py](plots.py) | Recreates the three TikZ figures from formulas. | Illustrative curves. The one-pixel points use the independent enclosures above. |
| [formal/sweep.py](../formal/sweep.py) · [output](../formal/sweep.txt) | Cross-checks finite integer identities. | Separate from the [Lean kernel checks](../formal/README.md). |

## Reading the numerical columns

In the grid output, `full/proxy` compares integrated cells across the entire translated hexagon with the calculation restricted to the nonpositive-sum portion. Both calculations rank by the ratio of zero-rate likelihood to integrated likelihood. A ratio far from one on a small grid is expected when later span layers remain competitive. Large-grid comparisons use just the latter restriction and a separate first-span sum. The asymptotic suppression of the discarded cells in the claimed ranges is proved in Section 6. The very narrow two-branch test is sensitive to cancellation in `1-t`. The reported number is a floating-point diagnostic.

In the offset output, the densities are $a x^{a-1}$ for $a=1,1/4,1/8$. The two singularities at zero in the latter densities are integrable. The circular difference density is the sum of a line difference density and its reflection. In the two power cases this is evaluated with an incomplete beta integral at each point. Both the cumulative intensity and the list transform are integrated numerically on the logit scale. In contrast the predicted column uses the asymptotic beta integral at zero and the gamma multiplier for the given list length.

For the street simulation, every active interval of available starts has an exponentially distributed wait with rate equal to its width. Its accepted point is uniform. The two residual domains are independent after that acceptance. Recursion therefore samples the parking model and its times without simulating rejected attempts. The photography rule uses only reported integer bins and spatial order. A second rule gets the true digit differences as well. Both use a span ranking and conditional uniform tie probabilities. The two errors in the last column of [the saved results](streets.txt) are sample standard errors over streets for the paired differences. No claim of finite optimality is made for these rules. This is a practical check on finite cameras, distinct from the infinite error series used in Theorem 7.

The [research checkpoint](../checkpoint.md) records hypotheses and observations in working order. The manuscript and proofs control all limits separately from the numerical data.
