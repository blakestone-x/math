# What does a free switching schedule buy?

[Plain-language brief](brief.pdf) · [Paper](paper.pdf) · [All budgets](programmed.md) · [Three probes](relay.md)

**Proposed analytic theorem.** Fix two lead temperatures and any finite list of channel counts for the leads and floating probes. Allow energy-preserving scattering chosen in advance as a function of time, with no driving cost or frequency conversion. These are strong idealizations.

Let $D(\delta)$ be the best direct one-channel power at efficiency at least $1-\delta$ times Carnot and $P_{\max}$ the best sustained power at this requirement in the [instantaneous inventory model](../2026-12-20-moving-cut/cut.md). Hold the lead states fixed during each run. Allow sublinear changes of probe inventories. Let $N_k$ count all terminals with at least $k$ channels.

$$
  \lim_{\delta\downarrow0}\frac{P_{\max}(\delta)}{D(\delta)}
                = C = \sum_{k\ge1}\lfloor N_k^2/4\rfloor .
$$

This is the maximum total link capacity across a partition separating the leads, counting each pair by its smaller channel count. The upper bound covers directional routing. The construction uses reciprocal swaps, a periodic schedule and a locally exponentially attracting response at fixed phase.

| One channel per terminal | [Steady limit](../2026-12-19-directional-law/README.md) | Programmed limit |
|---|---|---|
| One probe | 1 | 2 |
| Two probes | 3 | 4 |
| Three probes | 6 | 6 |

The powers themselves vanish quadratically. Even spontaneous oscillation of a fixed scatterer stays at or below three for two unit probes with [common bounds](../2026-12-20-invariant/README.md). The programmed construction keeps its states and energy ranges bounded.

## How quickly can power approach the limit?

* [An explicit uniform loss](rate.md) sharpens the [all-efficiency comparison](../2026-12-20-moving-cut/README.md) at every $0<\delta<1$. At temperatures in ratio two the deficit $C-P_{\max}/D$ is at least $0.000225(C-m)\delta$, with $m$ the smaller lead count.
* With at least two probes and fixed resources, a [gradient in the two inventory variables](root_gap.md) forces a loss of at least a positive constant times $\sqrt\delta$. With four or more probes this order is already attained by [steady operation](../2026-12-19-approach/README.md).
* [A pair of operating arcs](programmed.md) gives a loss $O(\delta^{6/13})$ at every budget, with equal densities. One can [keep two of three probes stationary](three-moving.md) and still beat the first steady correction for three unit probes.
* For three unit probes the loss is **exactly of order $\sqrt\delta$** if the densities may depend on the target. A [small auxiliary reservoir](relay.md) joins different groups in the two phases. [Extra contacts](relay-stability.md) damp perturbations without changing either transition moment. This works for [unequal budgets](relay-modes.md) if the least probe count is no larger than the smaller lead count or the lead counts are equal. With unit counts the steady loss is asymptotic to $38.55653937526\ldots\,\delta^{2/9}$.

## Checks and limits

The separate [finite-heat comparison](../2026-12-20-steady-emulation/cut/README.md) uses a related cut with unit lead counts. Here the questions are attainability and the first loss under prescribed switching. Challenge simultaneous capacity at each energy, the entropy cost of changing groups and the variational equation with prescribed contacts.

[Exact tests](balances.py) enumerated 7,680 lists with counts through eight and solved 25,520 limiting systems by rational elimination. They also checked both moments of the extra transition currents. See [output](balances.txt). The proofs of continuation and attraction are analytic. Use Python 3.11+, Pandoc and pdfLaTeX.

~~~sh
python3 -B balances.py | diff -u balances.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The first loss coefficient and the minimum work needed to implement the schedule remain open here.

AI-assisted research draft for independent review.
