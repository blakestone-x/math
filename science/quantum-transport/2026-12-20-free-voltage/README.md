# An autonomous engine beyond every steady mixture at any voltage

[Brief](brief.pdf) · [Paper](paper.pdf) · [Full proof](joint.md) · [Global sweep](gates.txt) · [Near match](bracket.txt)

**Proposed computer-assisted theorem.** A static four-terminal thermoelectric circuit has a stable oscillation whose mean power exceeds the supremum for all mixtures of steady operating points using no more heat. The steady competitor can independently vary both lead potentials over the entire real line. This includes both polarities, unstable equilibria and idling. The two temperatures and the eight filters are identical across the comparison. Even mixtures using some states above the heat budget are included, provided the mean satisfies it.

At the cycle the lead potentials are −0.969815384814427 and 0.8237215466. Temperatures are 2 and 1. With $k_B=h=1$ the cycle gives approximately **0.005605263817478 power** at **0.013793273885410 heat**, for 40.638% efficiency. One channel at each lead and each of the two floating Fermi probes suffices. The [attracting cycle](../2026-12-20-gate/cycle.md) has a period over 3.2 billion model time units. The gain is tiny.

## How small is the difference?

Let $P_c,Q_c$ be the cycle means. Take $P_*$ to be the best steady mixture power, using a supremum either at exactly $Q_c$ or under that cap. In both cases
$$
 5.70\cdot10^{-13} < P_c-P_* < 5.735\cdot10^{-13}.
$$
That is roughly one ten-billionth of mean power. The lower bound tests $P-0.29464028Q$ across every equilibrium. The upper bound uses two unstable equilibria just $10^{-8}$ in common potential to either side of the cycling setting. Their heat inputs straddle $Q_c$. Mixing them matches heat exactly and almost closes the gap.

The [fixed-voltage proof](../2026-12-20-steady-mixtures/README.md) had a larger relative margin. Free voltage introduces a reflected competitor. A small second direct band suppresses that competitor without altering the probe dynamics. For sufficiently close symmetric rational scatterers the separation survives, with no effective bound on how many resonances suffice.


## Replay

Run with Python 3, C++17, IEEE binary64, assertions enabled and the neighboring research folders available. Rebuild documents with Pandoc and pdfLaTeX.

~~~sh
set -e
(cd ../2026-12-20-gate && python3 -B cycle.py)
python3 -B nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  gates.cpp -o gates
./gates
python3 -B bracket.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The [checker](gates.cpp) verifies 3,960 exterior and 5,875 interior boxes including refinements. It uses [checked quadrature nodes](nodes.txt), analytic error bounds and a logit projection. The [separate witness calculation](bracket.py) uses potentials and temperatures with 32 nodes per band and integer interval arithmetic.

This concerns one device, instantaneous equilibration and unit flat storage density. The mixture omits transition energy and duration. The next mathematical test is to remove even the heat cap. The experimental challenge is to distinguish a genuine cycle from slow relaxation and then resolve an extremely small difference. AI-assisted research draft for independent review. No bench validation or priority claim.
