# Three floating probes beat every pair at matched heat

**19 December 2026 · Proposed computer-assisted theorem**

[One-page brief](brief.pdf) · [Proof](separation.md) ([PDF](separation.pdf)) · [Upper certificate](replay.py) · [Three-probe comparison](comparison.py)

At lead temperatures 2 and 1, a circuit with **three probes, two internal links and seven swap bands** beats every two-probe arrangement at the same heat input. Each terminal has one mode. The strict separation is more than 0.000019 in ideal power.

| Probe count | Power supremum at the direct engine's maximum-power heat |
|---:|:---|
| [0 or 1](../2026-12-19-one-probe/README.md) | 0.316346711370… |
| 2 | [Above 0.37038077406152](../2026-12-19-local/README.md) and at most 0.37530 |
| [3](../2026-12-19-networks/windows.md) | Above 0.3753190017 |

The new two-probe ceiling corresponds to a gain below 18.63566% over direct transport. The third probe permits over 18.64166%. Neither optimum is known exactly. These inequalities also hold with positive heat input no greater than the direct budget $Q_*\simeq1.520925068455$. We set $k_B=h_{\rm Planck}=1$. Each Fermi probe conserves both particle and energy currents after integration. The upper bound permits arbitrary bias, all positive probe temperatures, arbitrary potentials, internal exchange and measurable reciprocal scattering.

## How the proof works

At large bias a new choice of five contact windows gives the exclusion. At smaller bias the certificate combines the [original compact bound](../2026-12-19-two-probe-ceiling/bound.md), the [secant estimate](../2026-12-19-two-probe-refinement/refinement.md) and a new energy interpolation estimate using the true probe slopes. This allows a tighter price comparison at individual grid points.

The certificate covers 200 bias intervals. Its trees request 6,753 binary price cuts, 488,747 whole-cell bounds and 306,951 endpoint bounds. Integer and rational inequalities control interpolation, tails and rounding.

## Replay

Use Python 3.11 or later with assertions enabled and GNU C++17 with signed 128-bit integers. Keep the sibling [contacts](../2026-12-19-contacts/) and [networks](../2026-12-19-networks/) directories in place.

~~~sh
python3 -B comparison.py
python3 -B replay.py
python3 -B build.py
~~~

The first command verifies the three-probe circuit's lower bound and its strict separation from 0.37530 ([log](comparison.log)). The second checks the analytic constants, high-bias windows and [price data](prices.txt), compiles [verify.cpp](verify.cpp) with undefined-behavior sanitization, then checks the full [subdivision](trees.txt) ([log](replay.log)). This can take several minutes. No optimizer is needed. The third command rebuilds both PDFs with Pandoc and pdfLaTeX.

AI-assisted research for independent review. The proof concerns an ideal model and makes no laboratory, stability or fabrication claim.
