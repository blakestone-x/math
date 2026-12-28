# Peak temperature from boundary observations

**[Optimal recovery of a peak curve](finite-designs/slabs/switching/information/README.md) · 27 December 2026.** A [noise bound](finite-designs/slabs/switching/information/noise.md) and a protocol using only one end meter complement the impossibility results. [Five-page report](finite-designs/slabs/switching/information/Hidden-hot-spots.pdf).

## Two end currents and a mean can miss a doubling · 27 December 2026

[Finite binary rearrangements](finite-designs/slabs/switching/README.md) give sharp growth rates and arbitrarily many reversals of the peak comparison. The tests here concern steady measurements under spatially varying heaters.

## How the bridge changes sign · 27 December 2026

[Spatially varying bonds](finite-designs/bridge/bonds/sweep/README.md) still give a higher maximum throughout the previous resistance range. [Uniform-bond certificates](finite-designs/bridge/bonds/optimized/README.md) bracket two sign changes, one for each cooling law. [The mean falls for every common resistance](finite-designs/bridge/bonds/optimized/extreme.md). All are proposed model results pending external review.

## Finite designs and small-contrast limits · 27 December 2026

[Illustrated overview](finite-designs/overview/Heat-and-hot-spots.pdf) · [Technical index and verification](finite-designs/README.md) · AI-assisted proposed proofs, pending external review

- A [rectangular bridge](finite-designs/bridge/README.md) raises the peak by over 20% while the mean falls by over 10%. A [surface square](finite-designs/bridge/window.md) certifies a finite reading with losses and errors. [Two-material alternative](finite-designs/two-material/README.md) · [Single insert in a uniform plate](finite-designs/plate/README.md).
- [Six layers](finite-designs/slabs/README.md) hide an 11.48% peak gap in the complete summed response. [Coated contacts](finite-designs/slabs/contacts.md) · [Minimum counts and four-piece optimum](finite-designs/slabs/four.md).
- For a fully cooled ball, the best small-contrast gain is [exponentially small for scalar conductivity](finite-designs/ball/upper.md) and [cubic for directional conductivity](finite-designs/ball/tensors.md).

**[Internal contact resistance](finite-designs/bridge/bonds/README.md) · 27 December 2026** — A localized auxiliary source bounds the effect of uncertain bonds on the corner reading. A [piecewise energy argument](finite-designs/bridge/bonds/peak.md) controls the true peak in a smaller range. [Updated overview](finite-designs/overview/Heat-and-hot-spots.pdf).

**Research drafts · 27 December 2026.** These are proposed proofs with AI-assisted review and reproducible checks. No formal verification, external peer review or claim of priority. All quantities describe ideal linear models.

## Results for continuous materials

Each row has a different constraint or measurement.

| Experiment | What the proposed proof gives |
|---|---|
| [Total current at tied walls](shell/README.md) | [All radial matches to the uniform shell](shell/Heat-shell.pdf), two peaks separated by 3.64947% and a [shaped pulse](shell/pulse.py) with optimal noise order for a single extra inner-current reading. A box with a diagonal tensor gives exact ambiguity with every mode visible. |
| [Peak under a local increase](geometric-bounds/Conduction-and-peak.pdf) | A local increase can raise the highest temperature and lower the mean on any bounded convex body of dimension at least two. On the unit ball the logarithm of the required gradient bound has order $1/\varepsilon$ at small contrast. [Proof](geometric-bounds/local-increase.md) · [Source](geometric-bounds/Conduction-and-peak.tex). |
| [Fully cooled exterior](geometric-bounds/README.md) | A size-independent bound for relative peak sensitivity, with sharp order $\sqrt{1+\log\kappa}$ in the conductivity ratio. [High-contrast lower bound on a fixed solid cube](geometric-bounds/continuum.md). No matching of data is required for this bound. |
| [Small contacts and thin passages](thin-domains/README.md) | The peak ratio can diverge as contact flux error tends to zero. This uses a sequence of increasingly fine geometries and the graph arguments below. [Paper](thin-domains/Heat-in-three-dimensions.pdf) · [Explicit exponent](thin-domains/powers.md). |

## Network results

Start with the [14-site circuit on page 15](sparse/Hidden-heat-II.pdf#page=15). Both devices have the same labeled graph, the same links to the terminal and unit heat capacities. Every mode appears in the data. Even with independent power and temperature access at eight of the fourteen sites, the two steady maxima differ by exactly $8\frac{1}{3}\%$ under uniform generation.

| Paper | Main conclusion | Verification |
|---|---|---|
| [How much peak heat can a perfect boundary measurement miss?](general/Hidden-heat.pdf) | For unit capacities, the worst ratio approaches the sharp single-graph bound $\sum_{i=1}^n(\sqrt i-\sqrt{i-1})^2$ with vanishing additive error. This grows as $(\log n)/4+O(1)$. The unequal-capacity result uses a different source law. | [Source](general/Hidden-heat.tex) · [Exact example](general/exact.py) · [Recovery](general/recover.py) · [Numerical checks](general/simulation.py) |
| [The degree threshold for hidden heat](sparse/Hidden-heat-II.pdf) | A common connected topology, all modes visible, conductances in $[1,1+\varepsilon]$ and degree three allow excess of order $\varepsilon\sqrt{\log n}+\varepsilon^2\log n$. At degree two the ratio is at most $1+\varepsilon$. | [Source](sparse/Hidden-heat-II.tex) · [Family proof](sparse/finite.md) · [Rational checks](sparse/finite.py) · [Moments](sparse/measure.py) · [Construction checks](sparse/audit.py) |

The first paper's separate sparse and fully observable constructions were superseded by the simultaneous result in the second. Its asymptotic constants need not be large at realistic sizes. The number of terminal connections may grow with size. A mode can be visible with arbitrarily small amplitude.

The [exact moment check](sparse/measure.txt) covers ten inputs and nine outputs through order 27. Cayley–Hamilton on the block-diagonal pair of dimension 28 extends the agreement to all orders. The two 153-site tests in [audit.txt](sparse/audit.txt) use simplified delays and have small gaps. They verify the mechanism, not the asymptotic rate.

## Frontiers

Do sparse networks have the same sharp leading coefficient with a bounded number of terminal connections? Can a smooth isotropic three-dimensional material with every mode visible exhibit exact ambiguity? What peak increase is possible at realistic spatial resolution?

[Research index and reproduction instructions](../observability-20261227/README.md)
