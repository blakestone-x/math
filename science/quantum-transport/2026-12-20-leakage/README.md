# The same peak leakage can give radically different temperatures

[Brief](brief.pdf) · [Paper](paper.pdf) · [Equilibrium and uniform transient](leak.md) · [Numerical tests](realaxis.md) · [Additive correction](offsets.md)

**Proposed asymptotic theorem.** In the [single-probe heating model](../2026-12-20-existence/README.md), an arbitrarily weak resonant or broadband channel can arrest runaway heating. At fixed positive incoming centered moment $A$, a resonant path $\eta/(1+x^2)$ alone produces an equilibrium temperature proportional to $\exp(A/\eta)$ as the coupling vanishes. A constant path of the same peak gives an inverse square root. At the threshold the respective scales are $1/(\eta\log(1/\eta))$ and $\eta^{-1/3}$.

One scalar equation determines the leading equilibrium temperature and slow rate for all mixtures, even when $A$ approaches zero with either sign. The scaled trajectory approximation holds **from startup to infinite time** for bounded initial data. The two perturbations use additional orthogonal terminal modes. A resonant path costs one determinant pole. This comparison fixes peak transmission and allows different integrated bandwidths.

## How large is the effect?

These numerical solutions of the full balances use the three-site chain centered at 8 with width 1/4. The fixed lead states are $(\mu,T)=(0,2),(16,1)$, probe density one. Extra channels connect to the second lead.

| Resonant peak | Constant background | Probe temperature | Slow rate |
|---:|---:|---:|---:|
| 0 | 0.01 | 5.2024 | 0.010111 |
| 0.01 | 0 | 467,125 | $1.390\cdot10^{-14}$ |
| 0 | 0.005 | 5.8748 | 0.0050795 |
| 0.005 | 0 | $2.45845\cdot10^{10}$ | $2.511\cdot10^{-24}$ |
| 0.005 | $5.02132\cdot10^{-24}$ | $1.60528\cdot10^{10}$ | $1.091\cdot10^{-23}$ |

These are dimensionless model quantities. The extreme predictions show why high-energy tails, finite bandwidth and extra heat paths need separate tests. They should not be read as achievable material temperatures. At constant leakage 0.01 even the leading asymptotic temperature is only 2.80, far below the full numerical solution. The additional incoming heat from the leakage lead still matters there.

## Replay

With Python 3, extended-precision NumPy on x86-64, mpmath and SciPy, run

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B realaxis.py
python3 -B offset_check.py
python3 -B transient.py
~~~

Compare the [logarithmic energy grids](realaxis.txt), [60-digit pole calculation](offset_check.txt) and [arrival times](transient.txt). The transient test uses a different, symmetric pair of leads to remove one dynamical variable exactly. The checks are numerical and can differ in the final digits. Use Pandoc and pdfLaTeX with TikZ to rebuild the documents.

~~~sh
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

These AI-assisted arguments build on the [static inversion criterion](https://arxiv.org/abs/1603.00096) and [flat-density inventory law](../2026-12-20-existence/inversion.md). The next test is a simultaneous limit of growing but finite bandwidth and weakening leakage. No measurements are claimed.
