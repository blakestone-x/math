# Peak temperature from boundary observations

**Research drafts · 27 December 2026.** These are proposed proofs with AI-assisted review and reproducible checks. No formal verification, external peer review or claim of priority. All quantities describe ideal linear models.

## Network results

Start with the [14-site circuit on page 15](sparse/Hidden-heat-II.pdf#page=15). Both devices have the same labeled graph, the same links to the terminal and unit heat capacities. Every mode appears in the data. Even with independent power and temperature access at eight of the fourteen sites, the two steady maxima differ by exactly $8\frac{1}{3}\%$ under uniform generation.

| Paper | Main conclusion | Verification |
|---|---|---|
| [How much peak heat can a perfect boundary measurement miss?](general/Hidden-heat.pdf) | For unit capacities, the worst ratio approaches the sharp single-graph bound $\sum_{i=1}^n(\sqrt i-\sqrt{i-1})^2$ with vanishing additive error. This grows as $(\log n)/4+O(1)$. The unequal-capacity result uses a different source law. | [Source](general/Hidden-heat.tex) · [Exact example](general/exact.py) · [Recovery](general/recover.py) · [Numerical checks](general/simulation.py) |
| [The degree threshold for hidden heat](sparse/Hidden-heat-II.pdf) | A common connected topology, all modes visible, conductances in $[1,1+\varepsilon]$ and degree three allow excess of order $\varepsilon\sqrt{\log n}+\varepsilon^2\log n$. At degree two the ratio is at most $1+\varepsilon$. | [Source](sparse/Hidden-heat-II.tex) · [Family proof](sparse/finite.md) · [Rational checks](sparse/finite.py) · [Moments](sparse/measure.py) · [Construction checks](sparse/audit.py) |

The first paper's separate sparse and fully observable constructions were superseded by the simultaneous result in the second. Its asymptotic constants need not be large at realistic sizes. The number of terminal connections may grow with size. A mode can be visible with arbitrarily small amplitude.

The [exact moment check](sparse/measure.txt) covers ten inputs and nine outputs through order 27. Cayley–Hamilton on the block-diagonal pair of dimension 28 extends the agreement to all orders. The two 153-site tests in [audit.txt](sparse/audit.txt) use simplified delays and have small gaps. They verify the mechanism, not the asymptotic rate.

## Frontiers

Do sparse networks have the same sharp leading coefficient with a bounded number of terminal connections? Which three-dimensional media permit exact ambiguity, and which extra measurements identify them?

[Research index and reproduction instructions](../observability-20261227/README.md)
