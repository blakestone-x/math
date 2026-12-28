# Unequal barriers for stationary Gaussian fields

**28 December 2026 · Proof proposal awaiting independent review.** This packet addresses the existence question in [Feldheim, Feldheim and Mukherjee, Remark 8](https://arxiv.org/abs/2112.04820v3), the strict comparisons in Remark 4, and the qualifications needed for Remarks 3 and 5.

[13-page paper](Barriers.pdf) · [Editable source](Barriers.tex) · [Proof review, limitations and sources](Audit.md) · [Related high-level problem](../Gaussian-Rare-Events-and-Hard-Walls-20261228/README.md)

## What the proposed formula says

Let $X$ be a real continuous centered stationary Gaussian process. Use frequencies in cycles per unit time, so the covariance is $\int e^{2\pi i t\xi}\,d\mu(\xi)$. Suppose that $m=\lim_{x\downarrow0}\mu([-x,x])/(2x)$ exists in $(0,\infty]$. For any nonempty interval $I=(a,b)$, including either half-line, the proposed cost of staying in $I$ is

$$
\lim_{T\to\infty}-\frac1T\log\Pr(X([0,T])\subset I)
=\inf_{z\in I}\left(\frac{z^2}{2m}+\mathfrak c_\mu(I-z)\right).
$$

The quadratic term is zero for infinite $m$. For an interval $J$ containing zero, $\mathfrak c_\mu(J)$ is the limiting cost per unit time of requiring the path to stay in $J$ **and the constrained law to have mean zero at every site**. Its finite version minimizes relative entropy under those requirements, equivalently maximizing a negative log Gaussian integral over linear tilts. The limit exists without an origin hypothesis. The proof shows that this centered cost depends only on the absolutely continuous part of the spectrum.

**Key step.** Repeat a block with a prescribed mean profile periodically. After a common random translation, the average shift at every site is the original block average. Convexity and the [tilted Gaussian correlation inequality of Courtade](https://arxiv.org/abs/2612.29273v1) bound the centered cost below by the cost at that constant average. A low-frequency Gaussian shift gives the reverse bound.

| Result | Where to read |
|---|---|
| Finite-dimensional minimization, subadditivity and averaging over one period | [Center.tex](Center.tex), Lemma 2 |
| Barrier exponent on continuous and discrete boxes, including specified zero-density cases | [Shift.tex](Shift.tex), Theorem 1 |
| Conditional large deviations for the empirical mean | [Mean.tex](Mean.tex), Theorem 3 |
| Strict gain per unit volume on adding a nonzero absolutely continuous component | [Strict.tex](Strict.tex), Theorem 4 and Lemma 5 |
| Infinite-density exception, continuity, oscillating spectra and an autoregressive check | [Examples.tex](Examples.tex), Section 6 |

**Important exception.** For one-sided persistence the finite positive $m$ condition matters. If $m=\infty$ the exponent is zero at every fixed level. Adding noise with a bounded density supported away from zero leaves it zero. Thus the one-sided reading of the strictness conjecture fails on the infinite-density part of the stated class. For centered balls, strictness holds with no origin assumption.

The higher-dimensional result assumes a flat vague limit of the rescaled spectrum at the origin or the stated infinite-mass condition. The proof does not deduce a flat limit from radial mass alone in dimensions greater than one.

## Reproducing the checks

Run `bash verify.sh` here. [check.py](check.py) uses rational arithmetic and the standard library. [probe.py](probe.py) uses NumPy and SciPy for deterministic quadrature, comparing two resolutions. The saved [exact](checks.txt) and [numerical](probes.txt) outputs are checked by diff. The tests include profiles on periodic boxes, Gaussian completion of squares, a tilted transfer operator, and the covariance derivative for a two-dimensional truncated Gaussian. They do not establish the probability limits.

Build with `latexmk -pdf -halt-on-error Barriers.tex`, with the sibling TeX files available. The supplied PDF uses pdfTeX, Latin Modern, TikZ and microtype. The tested numerical environment was Python 3.12.14, NumPy 2.3.5 and SciPy 1.17.0.
