# Three global bounds for reciprocal heat engines

**19 December 2026 · Proposed computer-assisted results**

[Brief](brief.pdf) · [Global bounds](paper.pdf) · [Matched proof](matched_saddle.md) ([PDF](matched_saddle.pdf)) · [Free proof](saddle.md) ([PDF](saddle.pdf)) · [Switching operating points](mixed.md) · [Matched and unrestricted power](high.md)

For temperatures 2 and 1, with one mode on each lead, the predicted maximum steady power improves on the one-mode direct benchmark by approximately **36.440% at matched heat** and **38.627% with unrestricted heat**. The upper bounds cover variable bias, any finite number of individually balanced reciprocal Fermi probes, arbitrary finite internal mode counts and time sharing. No channel or delay budget is imposed.

| Heat condition | Lower bound | Upper bound |
|---|---:|---:|
| Average 1.066, with time sharing | 0.37300103504 | 0.37300104206304 |
| Direct maximum-power heat, approximately 1.520925 | 0.43162296413 | 0.43162296414 |
| Unrestricted | 0.43854182825 | 0.43854182826 |

Use $k_B=h=1$, hot and cold chemical potentials 0 and $V>0$, full-line elastic scattering and one particle and energy balance per probe. The second and third lower witnesses use fixed voltages. The second meets the reference heat exactly. The upper bounds survive a cap on average heat since each is a linear inequality with nonnegative slope. The [direct reference](../2026-12-19-matched-heat/README.md) is approximately 0.31634671137.

## What fixes the optimal bias

The [matched-heat proof](matched_saddle.md) narrows the supremum to an interval of width $10^{-11}$. Approaching it at steady operation forces the voltage within $2\cdot10^{-7}$ of 2.1398607294 in the limit. Without a heat constraint the [corresponding voltage](saddle.md) lies within $10^{-5}$ of 1.81306497. The limiting routing sends particles directly between the leads on a single energy interval and uses separate probe contacts elsewhere. These results strengthen the coarser bounds in [the first comparison](high.md). No fixed finite number of reservoirs reaches the unrestricted power limit.

The upper certificates cover every voltage. Inside each candidate interval the proof uses a strictly concave voltage objective with a strictly convex price minimization. The two stationary systems have five and six scalar equations respectively. At matched heat a separate supporting line over all voltages extends the ceiling to arbitrary cost-free time sharing. The next question is how the two limiting biases vary with temperature ratio.

## Why switching helps at a different heat

At average heat 1.066, spend 45.194% of the time near heat 1.11 at voltage 2.9892, with the rest near heat 1.03 at sufficiently high finite voltage. The [exact fractions](mixed.md) give a feasible power within $7.1\cdot10^{-9}$ of the global time-sharing upper bound. The gain over every static system is more than 0.0002635. This sharpens the [earlier switching example](../2026-12-19-corner/README.md). It allows the whole network to change and neglects switching losses.

The proof bounds the combined power and heat reward directly across the full voltage axis. Near the optimizing voltage, changing the contact prices continuously within each interval keeps the heat coefficient under control. The construction uses [Blake Stone’s internal balance argument](../2026-12-19-contacts/contact.md) after paying the entropy cost of the two lead contacts and any direct exchanges. The near-ceiling designs may need an impractical number of reservoirs, modes and poles. The claims are mathematical predictions and carry no measurement or stability guarantee.

## Independent replay

Use Python 3.11 or later with assertions enabled. All checks use the standard library plus the sibling scripts [continuation.py](../2026-12-19-corner/continuation.py) and [transition.py](../2026-12-19-jeffreys/transition.py). Run from this directory.

~~~sh
export PYTHONPATH=../2026-12-19-corner:../2026-12-19-jeffreys
python3 -B support.py
python3 -B mix.py
python3 -B high_support.py matched
python3 -B high_primal.py matched
python3 -B high_support.py free
python3 -B high_primal.py free
python3 -B single_band.py
python3 -B saddle.py --outer
python3 -B matched_saddle.py
python3 -B bridge.py --outer
python3 -B margins.py
~~~

The [final sign check](margins.py) evaluates the [endpoint margins](margins.txt) after both error allowances. The support calculations can take several minutes. Run **OPENBLAS_NUM_THREADS=1 python3 -B float_check.py** with NumPy and SciPy for an independent numerical check. To regenerate the two saddle PDFs use **pandoc saddle.md --pdf-engine=pdflatex -o saddle.pdf** and the analogous command for **matched_saddle.md**. Rebuild the [paper](paper.py) with **python3 paper.py** using Pandoc and pdfLaTeX. Rebuild the [brief](brief.tex) with pdfLaTeX. Independent review should test the voltage interpolation for varying prices, the contact derivatives after the direct term changes sign, the arithmetic bounds and the transfer from a positive entropy reserve to exactly balanced probes.
