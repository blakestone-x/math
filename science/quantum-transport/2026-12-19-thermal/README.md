# Temperature and internal links at the reciprocal power limit

**19 December 2026 · Proposed mathematical results**

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Proof](thermal.md) · [Rational checks](bounds.py)

How hot must the probes be to approach maximum power? With $N$ one-mode probes, the fastest possible power loss is of order $N^{-2}$. A [single internal cycle](../2026-12-19-ring/README.md) achieves this rate with no temperature restriction. Here the available temperature and the number of internal links are budgeted together. With only linearly many links, reaching this rate requires the hottest probe temperature to grow at least as fast as $N^3$. Quadratically many links reduce that threshold to $N^2$. Both thresholds are achievable up to constants.

## Joint rates

Use one external mode per lead, lead temperatures 2 and 1, and $k_B=h=1$. Match the direct maximum-power heat $Q_*$ or stay within its positive cap. Each Fermi probe separately conserves particle and energy currents. Loss means the difference from the [unrestricted reciprocal ceiling](../2026-12-19-support/matched_saddle.md), about 0.431623. A link is an unordered pair of probes transmitting on some set of positive measure.

With one mode per probe, $N$ probes, $E$ links and all probe temperatures at most $T\ge2$, the smallest loss has order
$$
 \max\left\{\min(N,E)^{-2},\ \big(T\min(N^2,E)\big)^{-1/2}\right\}.
$$

| Link budget | Temperatures between 1 and 2 | Temperature ceiling $N$ | Unrestricted temperatures |
|:---|:---:|:---:|:---:|
| $N$ | $N^{-1/2}$ | $N^{-1}$ | $N^{-2}$ |
| $N^2$ | $N^{-1}$ | $N^{-3/2}$ | $N^{-2}$ |

With $M\ge N$ total probe modes and unrestricted links the smallest loss has order
$$
 \max\left\{N^{-4},\ \min(N^{-2},(NM)^{-1/2}),\ (NMT)^{-1/2}\right\}.
$$
These estimates extend the [resource theorem](../2026-12-19-resource-rates/README.md). One lower bound also applies to a cutoff in internal exchange energies. The construction at $T=2$ can keep all temperatures strictly between the lead temperatures. Three fixed temperatures suffice for the one-mode rate. The proof allows some high-degree vertices even when the total number of links is small.

**Scope.** The results concern orders with unspecified multiplicative constants. They use ideal reciprocal exchanges with no upper bound on potentials, switching complexity or rational order. They do not establish dynamic stability or practical feasibility.

## Replay

The elementary comparisons in Section 6 use rational arithmetic. Run **python3 -B bounds.py** with assertions enabled and compare with [bounds.txt](bounds.txt). The main numerical input is the previously [certified matched saddle](../2026-12-19-support/README.md). Rebuild the paper using **python3 paper.py** with Pandoc and pdfLaTeX installed, and the brief using **pdflatex brief.tex**.

AI-assisted mathematical research for independent review.
