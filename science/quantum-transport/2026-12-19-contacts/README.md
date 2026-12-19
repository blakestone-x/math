# A global reciprocal power limit at matched heat

**19 December 2026 · Proposed analytic formula and computer-assisted bounds**

[One-page brief](brief.pdf) · [Contact formula and proofs](contact.md) ([PDF](contact.pdf)) · [Distinct probes](distinct.md) ([PDF](distinct.pdf)) · [Passive rational realization](rational.md) ([PDF](rational.pdf))

With one mode per external lead, let any finite number of separately balanced Fermi probes exchange particles and energy reciprocally. At the heat input of the most powerful direct one-mode engine, the gain in the ideal **power supremum is between 36.4397% and 36.4415%**. The global bracket is

$$
0.4316226 < P_{\mathrm{all}} < 0.431628 .
$$

Take temperatures 2 and 1, hot chemical potential zero and $k_B=h_{\rm Planck}=1$. The reference heat is $Q_*\simeq1.520925068455$. The same bracket holds for exactly this heat and for the positive heat cap $Q\le Q_*$. The bias and probe states may vary freely.

| Comparison at $Q_*$ | Bias | Power |
|---|---:|---:|
| [Best direct engine](../2026-12-19-matched-heat/README.md) | 1.14455444 | 0.316346711370 |
| [Two-probe local maximum](../2026-12-19-local/README.md) | 1.51406920 | 0.370380774062 |
| New completed contact design | 2.14 | 0.431622655403 |
| All reciprocal systems | Any | Below 0.431628 |

The first three rows are rounded. The upper bound covers two one-mode probes. The new lower bound uses more probes, so the global two-probe optimum remains open.

## What changes when the probe count is free

The [first paper](contact.md) replaces all internal exchanges by a single nonnegative entropy reserve. At fixed bias, minimizing over four prices gives the exact supremum under any positive heat cap. The proof first bounds each contact using the entropy price. It then restores every individual probe balance using extra internal channels. This step uses Blake Stone’s 17 December probe-count construction, also developed in the [directional count paper](../2026-12-19-directional/counts.md).

The [contact input](contacts.json) has 126 paired contact bands and 252 distinct states before adding internal modes. Two interior hot transmissions restore the two total moments exactly. One extra direct transmission matches the reference heat. A positive reserve of about $10^{-7}$ is enough for exact internal completion. The [second paper](distinct.md) separates the modes into individually balanced one-mode reservoirs with distinct states.

The [third paper](rational.md) shows that the fixed-bias heat-cap supremum survives the simultaneous requirements of passive rational reciprocal scattering, one mode per probe, distinct states and **any two prescribed distinct positive temperatures**. The contacts can all start at the first temperature. An auxiliary state at the second temperature supplies the noncollinearity needed for internal completion. Probe potentials remain unrestricted. The strict equal-heat lower bound survives as well.

With just one common probe temperature, there is a sharp distinction. If it is in the closed interval $[1,2]$, no number of probes can beat the direct reference at its heat cap. At every positive temperature outside this interval, **two one-mode probes at that same temperature** can beat the direct maximum at exactly the reference heat. Their potentials differ. The proof gives strict gain, with no uniform margin as the temperature approaches a lead value.

Each realization has finite order and finite size, but the proof gives no useful limit on either. These idealized existence results do not certify stability at fixed settings, linewidth, delay or fabrication tolerances.

## Replay

Use Python 3.11 or later with assertions enabled. The three commands require only the standard library. They read files relative to the scripts.

~~~sh
python3 -B lower_check.py
python3 -B common.py
python3 -B envelope.py
~~~

* [Lower certificate](lower_check.py) with [output](lower_check.log) uses [exact Fermi moment enclosures](heat_intervals.py) from the earlier [matched-heat work](../2026-12-19-matched-heat/heat_intervals.py). The arithmetic checks all signatures, the three transmissions, the strict entropy reserve, power and relative gain. Individual internal balances follow from the completion proof.
* [Common-temperature examples](common.py) with [output](common.log) check two distinct one-mode probes at shared temperatures 4 and 0.5, respectively. Their tiny positive power gains establish strictness for these two examples. The general result uses the proof in [Sections 6 and 7](rational.md).
* [Upper certificate](envelope.py) with [output](envelope.log) integrates [118 bias panels](prices.txt), including the interpolation error and both energy tails. The remaining bias half-line has a separate uniform bound. Rounded diagnostics use floating point. The acceptance tests are rational. The calculation takes about a minute on the development machine.
* Optional [independent quadrature](independent.py) uses mpmath 1.3.0 at 65 digits with 20 and 30 Gauss nodes per panel. Run `python3 -B independent.py` to reproduce the [diagnostic](independent.log).
* Optional [discovery script](search.py) uses NumPy 2.3.5 and SciPy 1.17.0. Run `OPENBLAS_NUM_THREADS=1 python3 -B search.py /tmp/contact-candidates` with a new or empty output directory. The [search record](exploration.md) describes the exclusions and refinement. No convergence claim is needed for either proof.
* Run `python3 -B build.py` with Pandoc and pdfLaTeX to regenerate all four PDFs.

AI-assisted mathematical research for independent review. No physical measurement or priority claim is made.
