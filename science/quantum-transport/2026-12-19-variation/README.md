# How a time-sharing advantage disappears as the filter budget grows

**19 December 2026 · Proposed computer-assisted result**

[One page](brief.pdf) · [Paper](paper.pdf) · [Proof and derivation](gamma.md) · [Rational verifier](check.py) · [Direct model and unit budget](../2026-12-19-direct/README.md)

When a single elastic channel converts heat to electrical power, how much can one gain by alternating between two settings? The answer depends on the allowed filter shapes. Here each rise or fall of transmission along the energy axis spends part of a budget $\gamma$. A complete rectangular band needs two units. Each setting must meet the budget individually.

For every $1<\gamma<2$ and every temperature ratio strictly between zero and one, **exactly one open interval of average heat caps rewards time sharing**. In that interval, two settings at different voltages outperform the supremum over single settings. The lower-heat filter has height $\gamma/2$ in the band and zero outside. The higher-heat filter rises to one in a different band and falls to a remaining transmission of $2-\gamma$ on the high-energy side. Every interior heat cap fixes the duty cycle by linear interpolation.

The distinction vanishes at a budget of two. With $a=2-\gamma$ the width of the interval is proportional to $a$ to leading order. At a fixed interior fraction of this interval, the power gain is proportional to $a^2$. The paper gives the limiting constants, proves that they are positive and shows how the transition moves with the temperature ratio and budget.

### Illustration

For a cold-to-hot temperature ratio of 0.5 the numerical endpoint heats below are in units of $T_H^2$ with $k_B=h=1$. Time sharing is optimal in the gap between each pair.

| Variation budget | Lower heat | Upper heat |
|---:|---:|---:|
| 1.5 | 0.068479 | 0.094274 |
| 1.9 | 0.102432 | 0.111160 |
| 1.99 | 0.111480 | 0.112481 |
| 1.999 | 0.112422 | 0.112524 |

The model permits the heat input to change between equilibrated settings and imposes a cap on its average. It omits switching losses, transition times and heat buffering. Holding voltage fixed removes the advantage because averaging the filters preserves the variation bound. The variation measure has no assumed relationship to fabrication cost or a causal pole count.

### Reproduction

Use Python 3.11 or later with assertions enabled. The first command uses only the standard library and checks the rational inequalities in the proof, including 96 rectangles and the full remaining tail in the curvature estimate. The next two are numerical diagnostics using mpmath. The final command builds both PDFs with Pandoc and pdfLaTeX.

~~~sh
python3 -B check.py
python3 -B examples.py
python3 -B coefficients.py
python3 -B paper.py
~~~

[Proof log](check.txt) · [Endpoint diagnostics](examples.txt) · [Leading coefficients](coefficients.txt). The diagnostic comparison checks equality of supporting values by direct integration at 15 parameter pairs. These floating-point checks are separate from the rational proof. AI-assisted research draft for independent review.
