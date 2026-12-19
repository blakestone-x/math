# How many probes, bands and poles buy a power gain at matched heat?

**19 December 2026 · Proposed computer-assisted results**

Update · [A tighter ceiling of 0.380](../2026-12-19-two-probe-refinement/README.md) establishes that the four-probe, two-link design below already beats every two-probe design.

[One-page brief](brief.pdf) · [Swap networks](windows.pdf) · [Passive filters](banks.pdf) · [Four-band limit](split.pdf)

**Seven probes beat every two-probe design** with one channel per terminal under the same ideal assumptions. At temperatures 2 and 1 and heat 1.520925068455… the [two-probe ceiling](../2026-12-19-two-probe-ceiling/README.md) is 0.390. The seven-probe circuit exceeds 0.39145589 at bias about 1.67603 with efficiency about 25.74%. Eight probes exceed 0.39062849 with four internal links. A passive rational design with twelve probes, 21 distinct poles and determinant degree 44 exceeds 0.39464772. These comparisons permit extra internal hardware. Whether fewer than seven one-mode probes suffice for 0.390 remains open.

Three separately balanced probes and two links between probes beat the direct engine by **18.64%**. Seven consecutive energy bands suffice. With four probes the same two internal links suffice for **20.43%**. These circuits switch between full swaps and reflection. All probe temperatures are distinct, strictly between the two lead temperatures.

| One-mode probes | Internal links | Swap bands | Guaranteed gain |
|---:|---:|---:|---:|
| 3 | 2 | 7 | >18.64166% |
| 4 | 2 | 8 | >20.43513% |
| 6 | 3 | 12 | >22.26014% |
| 7 | 12 | 19 | >23.74267% |
| 8 | 4 | 16 | >23.48113% |
| 12 | 6 | 24 | >25.08853% |
| 32 | 256 | 86 | >30.05770% |

The [first paper](windows.md) ([PDF](windows.pdf)) lists eleven examples, gives the complete three-probe schedule and proves exact feasibility. The two-probe strict [local maximum](../2026-12-19-local/README.md) reaches 17.08064625%. The [unrestricted limit](../2026-12-19-contacts/README.md) over arbitrary finite reciprocal networks is between 36.4397% and 36.4415%. The new designs give lower bounds at fixed resources.

**Three rational filters.** The [second paper](banks.md) ([PDF](banks.pdf)) uses a fixed real mixer to couple each lead to one combination of a group of probes. A repeated filter provides extra internal capacity on the orthogonal combinations. Each individual one-mode probe balances, with two distinct states across the entire network. Four probes and ten distinct poles give a gain over 18% with 14 determinant poles. Six probes and eleven distinct poles give over 20% with 18 determinant poles. These networks allow dense physical connections.

**Four bands.** The [third paper](split.md) ([PDF](split.pdf)) gives a two-state family with a limiting gain of 36.2073086% rounded. The loss in percentage points from this limit is asymptotic to $44.960817/\sqrt m$ with $2m$ probes. Four energy bands suffice with a real mixer. An alternative implementation uses $m$ independent internal links and at most $4m$ swap bands. Separate finite checks give over 30% with 62 probes, over 35% with 4,096 probes and over 36% with 131,072 probes.

All results use temperatures 2 and 1, one mode per lead, $k_B=h_{\rm Planck}=1$, and exact heat equality at the maximum-power direct engine's heat input of approximately 1.520925068455. The reference power is approximately 0.316346711370. Each probe conserves particle and energy currents separately. Power is ideal with no added load or heat costs. No fabrication tolerances, physical stability, global optimality or hardware measurements are claimed.

## Replay

Use standard-library Python 3.11 or newer with assertions enabled.

~~~sh
python3 -B circuit.py
python3 -B banks.py
python3 -B split.py
~~~

The scripts use [exact Fermi moment enclosures](heat_intervals.py) from the matched-heat study. The checks use rational arithmetic to verify floating-point proposals. See the [swap inputs](circuits.json) and [log](circuit.log), [filter inputs](banks.json) and [log](banks.log), and [two-state inputs](split.json) and [log](split.log).

* The optional [full-matrix check](independent.py) constructs physical matrices on quadrature nodes for all 20 swap and rational examples. Run `OPENBLAS_NUM_THREADS=1 python3 -B independent.py` with NumPy 2.3.5 for the [log](independent.log).
* The [two-state check](direct.py) uses mpmath 1.3.0. Run `python3 -B direct.py` to reproduce [the direct quadrature and centered differences](direct.log).
* The optional [filter search](search.py) uses NumPy 2.3.5 and SciPy 1.17.0. Run `OPENBLAS_NUM_THREADS=1 python3 -B search.py` for the [record](search.log). Three searches reached their iteration limit. All candidate filters were rounded, held fixed and certified separately.
* Run `python3 -B build.py` with Pandoc and pdfLaTeX to regenerate the three papers.

AI-assisted mathematical research for independent review.

Two additional checks use different numerical representations. Run **OPENBLAS_NUM_THREADS=1 python3 -B gate.py** with NumPy, SymPy and SciPy for the [eight-port spectral factors and physical unitary](gate.log), then **python3 -B asymptotic.py** with mpmath for the [complex-step derivative and independent quadrature](asymptotic.log). These calculations test the six-probe eleven-pole circuit and the limiting coefficient respectively. Rebuild the [brief](brief.tex) with pdfLaTeX.
