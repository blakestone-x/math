# A global power bound for two floating probes

**19 December 2026 · Proposed computer-assisted result**

[One-page brief](brief.pdf) · [Proof](bound.md) ([PDF](bound.pdf)) · [Replay](replay.py) · [Search record](exploration.md)

Take one mode per external lead and per floating Fermi probe. At the heat input of the best direct engine with lead temperatures 2 and 1, the power supremum with exactly two probes satisfies

$$
 0.37038077406152 < P_2 \le 0.390.
$$

The same bounds hold for a positive heat cap instead of exact equality. They allow arbitrary real bias, arbitrary probe potentials, any positive probe temperatures and all measurable reciprocal scattering. Internal exchange between probes is allowed. The particle and energy currents of each probe vanish after integration. Use $k_B=h_{\rm Planck}=1$ and $Q_*\simeq1.520925068455$.

| Probe budget | Power supremum at $Q_*$ |
|---|---:|
| [No probes](../2026-12-19-matched-heat/README.md) | 0.316346711370… |
| [Two-probe local construction](../2026-12-19-local/README.md) and new global upper bound | Above 0.37038077406152 and at most 0.390 |
| [Any finite probe count](../2026-12-19-contacts/README.md) | Between 0.4316226 and 0.431628 |

The two-probe lower endpoint comes from the earlier strict local maximum. Its global optimality remains open. The new upper bound establishes a strict separation from unrestricted finite counts, even with one mode per probe. Increasing the probe budget can raise the power by over 0.0416226 beyond the two-probe ceiling.

## How the bound works

At high bias the proposed target power would force both probes to supply specific contacts at different energies. Their increasing affine logits would then force one probe near each lead. The current across the resulting partition is too small. This argument excludes every bias of magnitude at least 10.

At smaller bias a compact representation of the two affine logits covers arbitrarily hot, cold and distant probe states. A price test can bound any measurable routing at the states within a box. Binary prices handle some states immediately by integration of Fermi differences. For other states, two different probe prices lead to restricted contact bounds and a charge for the internal exchange. The verifier checks 4,249 binary cuts and 143,054 affine price bounds across 200 bias intervals. Analytic error estimates control both tails and the gaps between samples.

## Replay

Use Python 3.11 or later, GNU C++17 with signed 128-bit integers, and assertions enabled. Keep the sibling [contacts folder](../2026-12-19-contacts/) in place or pass its location with `--contacts`.

~~~sh
python3 -B replay.py
~~~

The [driver](replay.py) rechecks the analytic constants and high-bias windows with the earlier standard-library Fermi enclosures. It recomputes the interpolation and tail charges for every row in [prices.txt](prices.txt). It then compiles [verify.cpp](verify.cpp) with undefined-behavior sanitization and checks every prescribed subdivision in [trees.txt](trees.txt). The [replay log](replay.log) reports the counts. The script takes about a minute on the development machine. No numerical optimization is required.

Use `python3 -B build.py` with Pandoc and pdfLaTeX to regenerate both PDFs. This AI-assisted proposal concerns ideal transport. No laboratory result, stability claim or fabrication tolerance is implied.
