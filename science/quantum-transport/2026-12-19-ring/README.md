# One ring of one-mode probes approaches the reciprocal power ceiling

**19 December 2026 · Proposed analytic and computer-assisted results**

[Brief](brief.pdf) · [Combined paper](paper.pdf) · [Ring construction and contact count](ring.md) · [Forests](forest.md)

At the direct engine’s maximum-power heat, a single cycle of one-mode probes suffices for the fastest possible approach to the [unrestricted reciprocal power limit](../2026-12-19-support/matched_saddle.md). With $N$ probes the smallest power loss has order $N^{-2}$. Each probe needs only two internal neighbors. Each internal connection uses one bounded energy interval of complete swaps.

The asymptotic construction gives each probe one external partner as well. With one mode per probe a forest of internal connections forces at least order $1/N$ loss, even if each probe can contact both leads. With arbitrary probe mode counts $M_i$, the forest loss is bounded below by a positive constant divided by $1+\sum_{ij}\min(M_i,M_j)$, summing over internal links. Thus a cycle is necessary for the inverse-square rate with one mode per probe. The best achievable forest rate remains open.

**Counting only contacts.** If $K$ one-mode probes meet the leads, the optimal loss has order $K^{-2}$ even if there are arbitrarily many additional internal probes with arbitrarily many modes. With $B$ consecutive bands of disjoint complete swaps, the optimal loss with one-mode contacts similarly has order $B^{-2}$. The [earlier resource law](../2026-12-19-resource-rates/README.md) counts all probes and modes.

## Six exact-heat examples

At temperatures 2 and 1, use $k_B=h=1$, hot chemical potential zero and bias 2.1398607294. Match the maximum-power direct engine’s heat $Q_*=1.520925068455\ldots$. Both leads have one mode. Each one-mode Fermi probe separately conserves particle and energy currents.

| Probes and internal links | Power | Gain over direct |
|---:|---:|---:|
| 31 | 0.411750 | >30.15% |
| 32 | 0.412950 | >30.53% |
| 67 | 0.427170 | >35.03% |
| 123 | 0.430240 | >36.00% |
| 256 | 0.431270 | >36.328% |
| 480 | 0.431506 | >36.402% |

These six examples permit the two leads to contact a probe on separate intervals. The 32-probe ring exceeds the power of a [32-probe network with 256 internal links](../2026-12-19-networks/windows.md). The 480-probe example comes within 0.000117 of the unrestricted ceiling.

**Scope.** These are ideal existence proofs. The sparse designs can require very high temperatures, potentials and energy ranges. Internal intervals are defined by continuation from rescaled moment equations. No usable upper bounds on those resources, passive rational order or switching losses are given. A passive rational approximation may have a different graph. No measurement or stability is claimed.

## Replay

Use Python 3.11 or later with assertions enabled. From this directory run

~~~sh
PYTHONPATH=../2026-12-19-networks python3 -B rings.py
~~~

The [checker](rings.py) verifies the [inputs](rings.json) by rational enclosures using [the sibling Fermi integrator](../2026-12-19-networks/heat_intervals.py). See the [log](rings.txt). The continuation argument in [the proof](ring.md) turns its strict margins into exactly balanced positive-temperature probes. Rebuild the paper with **python3 paper.py** using Pandoc and pdfLaTeX, and the brief with **pdflatex brief.tex**.

AI-assisted mathematical research for independent review.
