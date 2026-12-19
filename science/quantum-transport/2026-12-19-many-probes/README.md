# The power law for three or more floating probes

**19 December 2026 · Proposed analytic theorem · Independent review invited**

[One-page summary](brief.pdf) · [Uniform bound and one-mode proof](sharp_many.md) · [Arbitrary fixed mode counts](weighted.md)

Count the terminals with at least $k$ modes, including both leads. Call this count $N_k$. For $m\ge3$ probes the maximal power at relative Carnot deficit at most $\delta$ has the proposed sharp limit

$$
\lim_{\delta\downarrow0}\frac{P(\delta)}{K_*\delta^2}
=\sum_{k\ge1}\left\lfloor N_k^2/4\right\rfloor.
$$

The two lead temperatures are fixed. Bias, probe states and measurable reciprocal unitary scattering can vary. Each probe conserves both particle and energy currents after integration. All mode counts are fixed positive integers. See [the full conventions](sharp_many.md).

| Lead modes | Probe modes | Coefficient in units of the direct one-mode optimum |
|---|---|---:|
| 1, 1 | 1, 1, 1 | 6 |
| 1, 1 | 1, 1, 1, 1 | 9 |
| 1, 1 | 2, 2, 2, 2 | 13 |
| 1, 1 | 1, 3, 7 | 8 |
| 2, 3 | 1, 3, 7 | 12 |

Increasing only the largest mode count above the second largest adds nothing to this limit. Only one terminal can then use the extra modes.

## Mechanism and scope

Weight each pair by the smaller mode count. A clipped inverse temperature gives a dual bound by the largest weight crossing a partition that separates the leads. Sorting probes by size and assigning them alternately to the two sides maximizes every layer at once. The upper bound has an explicit finite-deficit correction factor and allows escaping states.

Each pair across the partition uses its own energy interval. Additional intervals inside the groups balance the probes. The proof first fixes the state separations and narrows the bands, then sends the separations to zero. This extends the [six-band idea](../2026-12-19-six-bands/README.md). With one probe per group there are too few independent internal currents for this construction. The three-probe case requires a special correction.

The result gives no uniform approximation when the probe count grows with decreasing deficit. Actual output tends to zero for every fixed budget. No device area or bandwidth is fixed.

## Replay and failure tests

Use Python 3.11 or newer with assertions enabled. Only the last simulation needs mpmath 1.3.0. Exact inputs, trial settings and random seed are in the scripts.

~~~sh
python3 check_many.py
python3 check_weighted.py
python3 finite.py > /tmp/probe-trials.json
diff -u trials.json /tmp/probe-trials.json
~~~

The first checker tests 24 three-probe settings and 121 two-group settings, then checks unit cut counts for 3 through 100 probes. The second checks 487 mode assignments with exhaustive cut comparisons up to eight probes. The tests reject coincident centers, a missing or zero lead edge, failure of either leading balance and disagreement with the layer sum.

The [finite-width simulation](trials.json) for $T_H=2,T_C=1,V\simeq3.243637$ uses 85 digits, solving with 12-point quadrature in the shifted coordinate and checking with 24 points in physical energy. It yields multiples of 5.24005 and 8.81273 for three and four probes respectively, at powers of about $3.89\times10^{-33}$ and $5.84\times10^{-31}$ in model units. Exact balance and sharpness rest on the proofs.

## Sources and next question

R. S. Whitney, [Phys. Rev. B **91**, 115425 (2015)](https://arxiv.org/abs/1408.3348), Sec. IX B, Eqs. (47)–(51), gives the direct low-power benchmark. Sec. XV, Fig. 13 uses one relaxation reservoir. This extension treats several separately balanced reservoirs with energy-dependent routing. It builds on Blake Stone's fixed-resource question. The proofs and checks are AI-assisted drafts. There is no priority or hardware claim.

A useful next problem is to prescribe a minimum energy separation or a pole budget and bound the fraction of the cut value that survives. The [brief source](brief.tex) builds with pdflatex.
