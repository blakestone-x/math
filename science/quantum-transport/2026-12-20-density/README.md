# The first loss with scheduled contacts

[Plain-language brief](brief.pdf) · [Complete paper](paper.pdf) · [Three-probe classification](density-map.md) · [Exact calculator](rates.py)

**Proposed sharp orders.** When the scattering rule can be prescribed as a function of time without work or energy sidebands, [the weighted cut](../2026-12-20-programmed/README.md) is the sharp leading multiplier at every fixed channel budget. Here we classify how fast the multiplier approaches that limit. Both the scatterer and the density choices may change as the target rises. The densities are constant throughout a run.

Fix $T_H>T_C>0$. Give every terminal a fixed positive integer number of modes and let $C$ be the maximum total capacity of a cut separating the leads, with each pair counted by its smaller mode count. Take the supremum $P_B$ of sustained power over the [moving model](../2026-12-20-moving-cut/cut.md), requiring positive hot heat and efficiency at least $1-\delta$ times Carnot. Probe storage densities have largest-to-smallest ratio at most $B$. Write $D$ for optimal direct one-channel power at the same efficiency. Compare the **normalized loss** $L_B=C-P_B/D$. In all cases power vanishes quadratically with $\delta$.

| Resources | Sharp order of $L_B$ near Carnot |
|---|---|
| [One probe](single_gap.md) of size $a$, leads $m\le n$ | $\delta$ for $n\ge m+a$, otherwise $\delta^{6/13}$ |
| [Two probes](forced-two.md), any counts | $\delta^{6/13}$ |
| [Three probes](density-map.md), bounded density ratio | $\delta^{6/13}$ |
| Three probes, free density ratio | $\delta^{6/13}$ if the smaller lead has strictly fewer channels than the other lead and every probe, otherwise $\sqrt\delta$ |
| [Four or more](../2026-12-20-programmed/root_gap.md), any ratio | $\sqrt\delta$ |

## Why three probes are special

One probe can alternate between groups in successive phases when both groupings maximize the cut. It takes time and entropy to change its state. A smaller storage density shortens the transition. To achieve the square-root loss the allowed ratio must grow **at least as fast as $\delta^{-3/2}$**, and this suffices whenever alternation is available. With all channel counts one the whole transition is

$$
       L_B\asymp\max\{\sqrt\delta,\min(\delta^{6/13},(\delta/B)^{1/5})\}.
$$

There are additional intermediate rates if one of the leads can serve both the opposite lead and the single probe beside it simultaneously. The [classification and closed channel test](density-map.md) give every case. The proof combines a gradient of the inventories with a [construction that moves the opposite pair](wide-column.md). An independent check should target the estimates in the [matching obstruction](wide-lower.md) when the two opposite probes nearly agree. Local attraction with the recorded schedule is treated in the [stability argument](wide-stability.md).

The [steady three-probe loss](../2026-12-19-approach/README.md) has a different exponent. The schedules here assume free energy-preserving control. These results determine orders up to positive constants. The leading constants and the physical cost of control are open here.

## Replay

The [test](rates.py) enumerates all cuts for 28,392 sorted budgets with counts up to 12 and checks the two channel tests. It also derives every breakpoint in the density table independently from intersections of rational affine functions. See [output](rates.txt). This checks the classification arithmetic. The dynamical and asymptotic arguments are analytic.

Use Python 3.11+, Pandoc and pdfLaTeX in this folder.

~~~sh
python3 -B rates.py | diff -u rates.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review.
