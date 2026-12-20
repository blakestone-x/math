# When one optimal band gives way to infinitely many

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Nine transition voltages](critical.md) · [Earlier single-interval frontier](../2026-12-20-optimal-bias/README.md)

**Proposed analytic and computer-assisted results.** A designer specifies one elastic transmission spectrum and then optimizes **both** lead potentials for electrical power. Can the resulting engine deliver its maximum power at a higher voltage than an ideal single narrow line?

The answer changes at a cold-to-hot temperature ratio of **0.860005510…**. Below and at this threshold the single-line voltage bounds every positive stationary point. Above it even a one-channel filter with two separated bands can beat that voltage at its global maximum. The second band exploits a remote part of the occupation tails. A competing setting can shift the lead potentials to draw power from that band, which sharply limits how much voltage the device can gain.

A second question has a sharp answer at **every** temperature ratio. Given a minimum voltage requirement at the power maximum, when does the best design need more than one full interval? Above the temperature threshold, a unique critical voltage separates the interval optimum from strict improvement by a second band. Immediately above this critical voltage the unique optimum is an infinite sequence of full bands. Two bands give the leading power gain. The exact infinite sequence is needed to reach the optimum.

For temperature ratios just above 0.860005510…, we determine the **entire power frontier**. The result covers both arbitrary transmissions and a limit of $N$ bands for every finite $N$. At fixed ratio in this neighborhood the available power vanishes like the square root of the distance to the voltage ceiling.

Throughout, $r=T_C/T_H$ and $w=|\mu_C-\mu_H|/(T_H-T_C)$ in energy units with $k_B=1$. There is no heat constraint. The requirements on voltage apply **at the device's maximum power**, and the maximization itself allows both polarities and every voltage. A positive stationary point has zero derivatives of power with respect to both potentials.

## Results and proof order

| Proof | Main result |
|---|---|
| [Temperature threshold](../2026-12-20-optimal-bias/voltage.md) | Derives the single-line reference $w_0(r)$, classifies when it is a universal ceiling, and gives a two-band construction above the threshold. At $r=1/2$ the sharp ceiling is about $1.20473$. |
| [Full frontier below the threshold](../2026-12-20-optimal-bias/frontier.md) | Solves the design problem with a minimum required voltage at peak power. The optimal filter changes from a step to a unique full interval as the target rises. The interval narrows continuously to zero width at the ceiling. |
| [Exact interval test](band-test.md) | Proves strict decrease of the optimal voltage with interval width and gives a necessary and sufficient test for a single interval to be optimal. |
| [Unique transition](transition.md) | For every $r>r_c$, determines the unique critical voltage $w_\dagger$ separating the single-interval and multiple-band regimes. |
| [Transition limits](endpoints.md) | Computes sharp leading terms for the critical width, voltage and power as $r$ approaches the threshold or equal temperatures. |
| [First power gain from a second band](opening.md) | For fixed $r>r_c$, the first gain beyond one interval vanishes as $(W-w_\dagger)^{1/(1-r)}$ with a sharp coefficient. The second band must copy the first to leading order at a logarithmically growing distance. |
| [Local and global maxima](../2026-12-20-optimal-bias/stationary.md) | Above the threshold, gives the exact local ceiling. A sequence approaching it captures a vanishing fraction of the best power on those same devices, even at unchanged voltage. |
| [Onset laws](../2026-12-20-optimal-bias/onset.md) | From above the threshold, the excess over $w_0$ vanishes as the second power of the temperature-ratio difference for local maxima and as the $7.143\ldots$ power for global maxima. Both leading constants are determined. |
| [Available power and filter shape](../2026-12-20-optimal-bias/cost.md) | Gives the sharp leading power frontier in this transition. For a target of $w_0$ the largest available power vanishes on the scale $(r-r_c)^{3.571\ldots}$. The limiting shape has a full primary interval and equal leading spectral weight logarithmically far away. |
| [Third band](third.md) | Computes the first correction to the two-band voltage ceiling. |
| [Finite component obstruction](cascade.md) | Shows why no fixed finite band count suffices near the threshold. |
| [Finite spectral mass](infinite.md) | Rules out exact voltage optimizers with finite total transmission mass near the threshold. |
| [Exact voltage optimizer](chain.md) | Constructs the unique semi-infinite line array reaching the unrestricted voltage ceiling in a class allowing infinite spectral mass. |
| [Sharp voltage cost of a band limit](hierarchy.md) | Gives exact optimizers and leading losses for fixed finite band counts near threshold. |
| [Two-polarity comparison](mixed.md) | Proves the key pointwise inequality for a critical full interval and its reflection. |
| [Exact infinite-band design](array.md) | Just above the transition voltage at each fixed $r>r_c$, the best power is attained uniquely by an infinite sequence of full intervals. |
| [Full frontier near the threshold](uniform.md) | Gives every optimal filter and sharp power collapse at fixed ratio just above the threshold. A direct supporting inequality also proves the line-array ceiling and uniqueness. |
| [Every finite band budget](finite-power.md) | Determines the entire optimal power frontier for at most $N$ full intervals, for all finite $N$ in one common neighborhood above threshold. |
| [Uniform voltage hierarchy](alln.md) | At fixed temperature ratio sufficiently near the threshold the voltage gap closes geometrically with the number of bands. |
| [Precision and span](resolution.md) | To come within $\epsilon$ of the ceiling one needs logarithmically many bands and energy span, and independent edge tolerances of order $\epsilon^{3/2}$ or better. All three rates are attainable together. |

Far above both thresholds the exact best power remains open in general. The asymptotic laws give no explicit interval of accuracy. In particular a strict theoretical gain can be very small.

## Checking the proof set

The two Python 3 programs use the standard library and the [earlier integer arithmetic](../2026-12-20-optimal-bias/frontier.py) in the adjoining folder. Run here with assertions enabled. Rebuild the papers with Pandoc and pdfLaTeX.

~~~sh
python3 -B transition.py | diff -u transition.txt -
python3 -B critical.py | diff -u critical.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The first checker covers 15,271 boxes including the singular tail in the proof of a unique transition. The second encloses nine examples with a separate 100-decimal-place interval calculation. For example, at ratio 0.9 the transition voltage is about 1.156281387 in the units above. The remaining arguments are analytic. The most demanding step to check independently is the infinite supporting inequality in [the optimal band proof](array.md) and its uniform continuation to zero width in [the complete frontier](uniform.md). The interval and infinite-array results impose different hypotheses on the ratio. Only the former and the local change of shape are asserted for every ratio above the threshold.

## Context and limits

Equations (10), (16) and (17) in the [single-level analysis](https://arxiv.org/abs/0808.0216) give the power and the two stationarity conditions used for the line here, up to a rate prefactor. See M. Esposito, K. Lindenberg and C. Van den Broeck, [EPL 85, 60010 (2009)](https://doi.org/10.1209/0295-5075/85/60010). For the elastic channel power limit and optimal energy windows under efficiency or heat constraints see R. S. Whitney, [Physical Review Letters 112, 130601 (2014)](https://doi.org/10.1103/PhysRevLett.112.130601) and [Physical Review B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425). The [longer analysis](https://arxiv.org/abs/1408.3348), Eqs. (42)–(44), gives the step optimum. The project's [direct heat frontier](../2026-12-19-direct/direct.md) treats that comparison. Here the constraint is a property of the power-maximizing operating point of one fixed spectrum.

These are proposed mathematical results for independent review. The model assumes ideal Fermi reservoirs, steady elastic transport, full energy access and spectra unaffected by either potential. Point masses describe the ideal narrow-line limit. The finite-band constructions use unit transmission in each band and zero elsewhere. They are existence proofs and give asymptotic edge precision in one regime and no guarantees for charging effects or parasitic losses. No historical priority, experimental validation or patentability claim is made.
