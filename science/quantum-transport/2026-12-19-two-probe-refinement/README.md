# Four floating probes beat every two-probe engine at matched heat

**19 December 2026 · Proposed computer-assisted theorem**

Update · [Three probes suffice](../2026-12-19-three-probe-separation/README.md). The later endpoint estimate tightens the two-probe ceiling to 0.37530.

[Brief](brief.pdf) · [Proof](refinement.md) ([PDF](refinement.pdf)) · [Replay](replay.py) · [Earlier bound](../2026-12-19-two-probe-ceiling/bound.md)

At the same heat as the maximum-power direct engine, the ideal reciprocal power with two one-mode probes satisfies

$$
0.37038077406152<P_2\le 0.380 .
$$

The upper bound improves the earlier 0.390. The lower endpoint comes from the [local maximum](../2026-12-19-local/README.md). Its global optimality remains open.

| One-mode probes | Design | Certified power |
|---:|:---|---:|
| 2 | Any reciprocal scattering | At most 0.380 |
| 4 | [Two internal links and eight bands](../2026-12-19-networks/windows.md) | Above 0.38099258 |
| 4 | [Four internal links and ten bands](../2026-12-19-networks/windows.md) | Above 0.38195750 |
| 6 | [Passive rational filter with eleven distinct poles](../2026-12-19-networks/banks.md) | Above 0.38003850 |

Thus four probes suffice for a strict separation. Whether three suffice is open. The same comparisons apply with a positive heat cap. Every terminal has one mode and both particle and energy currents of each probe vanish after integration. Lead temperatures are 2 and 1, $k_B=h_{\rm Planck}=1$ and $Q_*\simeq1.520925068455$.

The proof uses five required contact windows to exclude large bias. At smaller biases a secant estimate bounds internal exchange on each box. The new certificate checks 5,264 binary price bounds and 325,666 affine price bounds over 200 bias intervals. A separate exclusion shows that any improvement on the local design requires absolute bias below 12, even if heat is unrestricted.

## Reproduction

Use Python 3.11 or later with assertions enabled and GNU C++17 with signed 128-bit integers. Keep the sibling [contacts](../2026-12-19-contacts/) directory in place.

~~~sh
python3 -B replay.py
python3 -B high.py
pandoc refinement.md --pdf-engine=pdflatex -o refinement.pdf
~~~

The [driver](replay.py) checks the constants, high-bias argument, heat enclosure and [price data](prices.txt). It compiles [verify.cpp](verify.cpp) with undefined-behavior sanitization and validates [all trees](trees.txt). See the [full log](replay.log). The [second script](high.py) checks the optional stronger high-bias statement ([log](high.log)). The last command regenerates the paper. No optimizer is needed.

AI-assisted mathematical research for independent review. The model makes no claim about fabricated performance.
