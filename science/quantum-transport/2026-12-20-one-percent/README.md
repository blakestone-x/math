# An autonomous heat engine beats every steady voltage by over 1%

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Device and power proof](wide.md) · [Periodic orbit](cycle.md) · [Direct filter limit](converse.md)

**Proposed computer-assisted comparison.** A static reciprocal four-port supports a stable cycle producing more electrical power than every equilibrium of that same device. The steady competitor can choose both potentials independently, use either polarity, mix settings and even use unstable states. No heat limit is needed. With exact heat matching the conclusion still holds.

The hot and cold leads have temperatures 2 and 1. The cycle runs at potentials −0.78 and −1.33. The two other terminals float in potential and temperature. Every terminal has one mode. There are eight energy intervals with full swaps and reflection elsewhere. Units use $k_B=h_{\rm Planck}=1$ and unit flat storage density. Internal equilibration is instantaneous.

| Quantity | Enclosure |
|---|---:|
| Cycle power in billionths | 1.82188326 to 1.82188439 |
| Best steady power in billionths, no heat limit | 1.8027162478 to 1.80271626 |
| Mean hot heat in billionths | 43.45644718 to 43.45644922 |
| Efficiency | 4.192434% to 4.192438% |
| Steady shortfall, any heat | 1.052043% to 1.052106% |
| Steady shortfall, matched heat or cap | 1.052043% to 1.052647% |

All shortfalls are percentages of cycle output. One [steady branch](witness.txt) crosses the target heat. The period is about **129.83 billion** model time units. The [previous design](../2026-12-20-stronger/README.md) has about one fifth the relative margin, but produces about 70 times more power. A [different steady device](../2026-12-20-steady-emulation/stable.md) can do better with enough additional reservoirs.

## Why the comparison works

The two direct filters generate power. Six other intervals connect the floating reservoirs, consuming some of that power. Oscillation reduces the loss. The [orbit check](cycle.txt) uses a nonuniform phase variable and bounds what happens between 4,096 samples. The [steady calculation](gates.txt) excludes unbounded potentials analytically, then checks both polarities with 20,532 exterior tests, 238,389 current projections and 2,353 central tests.

At this fixed orbit the unrestricted relative shortfall must be less than **1.1225%** for any additional nonnegative direct spectrum, even with unlimited extra direct modes. A [single equilibrium](converse.txt) gives this bound at every energy. The two filters already capture more than 93.7% of the best possible relative advantage under that restriction.

The power gap exceeds 0.908% of cycle power even with independent center errors up to five millionths and relative width errors up to one part per million **on the two direct paths only**. Keep the six probe contacts fixed for this statement. At nominal parameters strict separation transfers to sufficiently close finite reciprocal rational filters. The necessary order may be enormous.

## Verification and limits

A steady operating point on this circuit above $1.80271626\cdot10^{-9}$ at any pair of lead potentials would refute the upper bound. The smallest swap width is below $4\cdot10^{-11}$ and absolute extra power is only about $1.92\cdot10^{-11}$. This proof does not cover noise, finite response times, probe fabrication errors or the cost of maintaining the terminal states. The higher priority for a physical device is to recover absolute power while preserving a measurable margin.

Use Python 3.11+, a C++17 compiler with IEEE binary64 and assertions enabled, and the adjacent proofs. The guide is verified as data. Optional regeneration uses NumPy, SciPy and mpmath. Allow several minutes for the two large interval calculations. Pandoc and pdfLaTeX build the documents.

~~~sh
set -e
CYCLE_WORKERS=2 python3 -B cycle.py
python3 -B nodes.py
python3 -B converse.py
for p in gates witness
do
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
      -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
      "$p.cpp" -o "$p"
    "./$p"
done
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~
