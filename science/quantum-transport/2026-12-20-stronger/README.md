# A heat engine whose cycle beats all steady voltages by over 0.21485%

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Global comparison](strong.md) · [Orbit](cycle.md) · [Limit for every direct spectrum](converse.md)

**Proposed computer-assisted result.** Consider a static passive reciprocal device with one channel at each of four terminals. Two are fixed leads at temperatures 2 and 1 and potentials −0.78 and −1.48. Two are floating Fermi reservoirs. Eight narrow energy intervals suffice. The best steady operation falls short even allowing the competitor to choose both lead potentials, reverse polarity, use unstable equilibria and mix settings. The cycle needs no periodic control. We use instantaneous equilibration, flat unit probe storage and units $h_{\rm Planck}=k_B=1$.

| Quantity | Enclosure |
|---|---:|
| Cycle power in billionths of a model unit | 128.3406211 to 128.3406213 |
| Mean hot heat in billionths | 1789.8147954 to 1789.8147957 |
| Efficiency | 7.17060901% to 7.17060903% |
| Period | 5,338,542,368 to 5,338,542,369 |
| Steady shortfall with unlimited heat | 0.214850% to 0.214864% |
| Steady shortfall at exact mean heat or under that cap | 0.214850% to 0.216311% |

Shortfalls are percentages of cycle power. The [matching branch](witness.txt) contains a single equilibrium at exactly the mean heat, at the original voltage difference with the two lead potentials translated together. The [earlier engine](../2026-12-20-narrow-engine/README.md) has much higher absolute output and 24.24% efficiency. The present design improves the relative separation by about nineteen times. The [minimum of two reservoirs](../2026-12-20-narrow-engine/minimal.md) still applies.

## How much can new filters buy?

Six intervals connect to the moving reservoirs. This part consumes power. Two intervals connect the leads directly and generate power. Oscillation slightly lowers the loss in the first part. With the six intervals and cycle fixed, the relative advantage over unrestricted steady power must remain **below 0.2181%** for *any* additional direct spectrum, even with arbitrarily many extra direct modes. One and the same steady setting proves the bound by a quartic inequality at every energy. The two direct intervals attain over 98.5% of the best possible relative advantage on this scale.

Changing the two direct centers independently by up to $5\cdot10^{-6}$ and their widths independently by up to one part per million retains over 0.128% separation. All other intervals must be held fixed for that bound. The nominal strict separation also persists for sufficiently accurate finite rational approximants without a known practical degree. A [different steady device with more probes](../2026-12-20-steady-emulation/stable.md) is outside the comparison.

## Evidence and falsification

A nonuniform phase grid resolves fast changes during each turn. Analytic strip bounds and contraction between the [4,096 sample points](cycle.txt) enclose a full attracting orbit. At equilibrium, inequalities for both current signs exclude the tails. The [interval checks](gates.txt) cover 24,474 exterior boxes with 380,890 current projections and 1,850 central tests. The [quartic and steady solution](converse.txt) give the independent obstruction to improving the filters.

A competing equilibrium above $128.06488\cdot10^{-9}$ at *any* lead potentials would falsify the proposed global bound. The smallest filter width is only $1.2223\cdot10^{-9}$. The period is extremely long. Noise, memory, finite energy resolution and parasitic losses are not controlled by this proof. The next question is whether changing the six probe contacts can improve both absolute power and relative advantage.

Use Python 3.11+, a C++17 compiler with IEEE binary64 and assertions enabled, and the adjacent derivations. The cycle check can take several minutes. The guide is input to the verifier. Its optional regeneration uses NumPy, SciPy and mpmath. Document builds require Pandoc and pdfLaTeX. AI-assisted research for independent review.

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
