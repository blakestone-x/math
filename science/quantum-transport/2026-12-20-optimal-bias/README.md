# Voltage at maximum power in fixed two-terminal thermoelectrics

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Eight optimal designs](designs.md)

**Proposed analytic and computer-assisted results.** A designer specifies one elastic transmission spectrum and then optimizes **both** lead potentials for electrical power. Can the resulting engine deliver its maximum power at a higher voltage than an ideal single narrow line?

The answer changes at a cold-to-hot temperature ratio of **0.860005510…**. Below and at this threshold the single-line voltage bounds every positive stationary point. Above it even a one-channel filter with two separated bands can beat that voltage at its global maximum. The second band exploits a remote part of the occupation tails. A competing setting can shift the lead potentials to draw power from that band, which sharply limits how much voltage the device can gain.

Throughout, $r=T_C/T_H$ and $w=|\mu_C-\mu_H|/(T_H-T_C)$ in energy units with $k_B=1$. There is no heat constraint. The requirements on voltage apply **at the device's maximum power**, and the maximization itself allows both polarities and every voltage. A positive stationary point has zero derivatives of power with respect to both potentials.

## Results and proof order

| Proof | Main result |
|---|---|
| [Temperature threshold](voltage.md) | Derives the single-line reference $w_0(r)$, classifies when it is a universal ceiling, and gives a two-band construction above the threshold. At $r=1/2$ the sharp ceiling is about $1.20473$. |
| [Full frontier below the threshold](frontier.md) | Solves the design problem with a minimum required voltage at peak power. The optimal filter changes from a step to a unique full interval as the target rises. The interval narrows continuously to zero width at the ceiling. |
| [Local and global maxima](stationary.md) | Above the threshold, gives the exact local ceiling. A sequence approaching it captures a vanishing fraction of the best power on those same devices, even at unchanged voltage. |
| [Onset laws](onset.md) | From above the threshold, the excess over $w_0$ vanishes as the second power of the temperature-ratio difference for local maxima and as the $7.143\ldots$ power for global maxima. Both leading constants are determined. |
| [Available power and filter shape](cost.md) | Gives the sharp leading power frontier in this transition. For a target of $w_0$ the largest available power vanishes on the scale $(r-r_c)^{3.571\ldots}$. The limiting shape has a full primary interval and equal leading spectral weight logarithmically far away. |

The first two proofs give a finite-temperature classification through $r_c$. Above it, the exact global voltage ceiling for general fixed $r$ remains open. The asymptotic laws give no explicit interval of accuracy. In particular a strict theoretical gain can be very small.

## Checking the proof set

Three short Python 3 programs use only the standard library. Run with assertions enabled in this folder.

~~~sh
python3 -B voltage.py
python3 -B frontier.py
python3 -B designs.py
~~~

Compare with [voltage.txt](voltage.txt) and [frontier.txt](frontier.txt). The first program brackets logarithms by exact rational series and certifies the displayed numerical threshold. The second uses outward integer intervals and derivative enclosures for the continuation step in the finite-power frontier. That frontier has a separate analytic proof through $r=1/2$. The third encloses eight optimal filter designs. Compare with [the endpoint and power enclosures](designs.txt). The remaining proofs are analytic and use the first program's threshold brackets.


## Context and limits

Equations (10), (16) and (17) in the [single-level analysis](https://arxiv.org/abs/0808.0216) give the power and the two stationarity conditions used for the line here, up to a rate prefactor. See M. Esposito, K. Lindenberg and C. Van den Broeck, [EPL 85, 60010 (2009)](https://doi.org/10.1209/0295-5075/85/60010). For the elastic channel power limit and optimal energy windows under efficiency or heat constraints see R. S. Whitney, [Physical Review Letters 112, 130601 (2014)](https://doi.org/10.1103/PhysRevLett.112.130601) and [Physical Review B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425). The [longer analysis](https://arxiv.org/abs/1408.3348), Eqs. (42)–(44), gives the step optimum. The project's [direct heat frontier](../2026-12-19-direct/direct.md) treats that comparison. Here the constraint is a property of the power-maximizing operating point of one fixed spectrum.

These are proposed mathematical results for independent review. The model assumes ideal Fermi reservoirs, steady elastic transport, full energy access and spectra unaffected by either potential. Point masses describe the ideal narrow-line limit. The finite-band constructions use unit transmission in each band and zero elsewhere. They are existence proofs and do not bound fabrication tolerances, charging effects or parasitic losses. No historical priority, experimental validation or patentability claim is made.
