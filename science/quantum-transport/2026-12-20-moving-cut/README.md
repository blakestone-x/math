# One power bound for steady, oscillating and irregular engines

[Plain-language brief](brief.pdf) · [Paper](paper.pdf) · [Main argument](folded.md) · [Strictness](strict.md) · [Uniform shortfall](cubic_gap.md)

**Proposed analytic theorem.** Fix any two lead temperatures $T_H>T_C>0$ and a required efficiency $(1-\delta)$ times Carnot, $0<\delta<1$. Let $D(\delta)$ be the maximum power of a direct one-mode engine at that requirement, optimizing its voltage and filter. The following comparison holds for any finite number of floating Fermi reservoirs in the instantaneous model, including arbitrary directional scattering.

1. Count $m$ modes on the smaller external lead. For each pair of terminals give their link a weight equal to the smaller of their mode counts.
2. Divide the terminals into two groups, keeping the two leads apart. Add up the weights of all links between groups. Call the largest possible sum $C$.
3. Every sustained engine power at the required efficiency obeys
$$
             \boxed{\displaystyle P\le[C-c\delta(C-m)]D(\delta)}
$$
for some $c>0$ depending only on the temperature ratio. The same constant works for **every** finite number of reservoirs and every list of positive mode counts. The proof does not give a numerical value for $c$.

The simpler bound $P\le C D(\delta)$ uses the full direct power curve at the actual target. As soon as there is a probe, even the supremum falls strictly below this curve times $C$ at any fixed positive deficit. Yet with three or more probes **no smaller constant multiplier works over the whole efficiency range**. The ratio approaches $C$ near Carnot by a [steady construction](../2026-12-19-many-probes/weighted.md). For example, three one-mode probes and one mode on each lead give $C=6$. The power itself vanishes quadratically there.

## Why motion does not remove the bound

The instantaneous particle and energy equations allow a floating reservoir to accumulate both. Requiring zero currents at every instant would exclude the dynamics being studied. Instead each price depends only on the reservoir's own entropy. Its contribution is then an exact time derivative. Average it out and compare the remaining flow on each pair with the direct device. Above the hot temperature a simple temperature cutoff can lose control of the comparison. The proof turns the price back toward the middle and checks both directions of the resulting inequalities. A second, small price change on probes alone gives the strict loss.

This allows subsequential averages with sublinear inventory changes even if temperatures escape. Fixed lead states, flat positive probe densities, Fermi occupations and energy-preserving scattering at each instant are essential to the argument. Time-dependent probabilities are allowed as a mathematical relaxation. Frequency conversion, external drive work, memory and changing lead potentials within a run are outside the comparison.

The [one-percent example](../2026-12-20-one-percent/README.md) can exceed every steady operating point of the **same circuit**. Here the benchmark optimizes the direct circuit and multiplies its power by a channel-dependent number. With two one-mode probes and unit leads the cut gives four and the steady leading multiplier is three. Determining the sharp dynamical value in that case requires more information than this theorem uses.

## Context and independent checks

Whitney's [direct-engine calculation](https://arxiv.org/abs/1408.3348), Eq. (31) and Section IX, gives the optimal transmission window. This paper recovers that benchmark from the supported objectives. The [stationary cut argument](../2026-12-19-directional-law/law.md) provides the mode projection and a small-deficit estimate. The [invariant-law resource study](../2026-12-20-steady-emulation/resources.md) also uses gradients of stored quantities. Its target is a fixed heat budget with growing hardware.

The [first derivation](cut.md) defines the model, proves the entropy identity and gives the direct optimization argument. A [second approach](all_efficiency.md) handles all efficiencies up to a twofold temperature ratio. The [folded price](folded.md) works without a ratio restriction. A useful way to challenge the proof is to rederive the reversed-price estimate for two terminals hotter than the hot lead, then test sequences with one temperature diverging in the strictness argument.

The [stress test](stress.py) covers 5,512 pair configurations at eight temperature ratios from 1.01 to 101. Exact fractions check the price inequalities. Two numerical quadratures compare all 4,752 non-tied cases at two crossings each. The largest sampled reversed-price ratio to the optimized direct support was about 0.07253. The [table](stress.txt) includes the direct curve for temperatures 2 and 1. The proof is analytic and does not depend on these finite diagnostics.

Use Python 3.11+, NumPy, SciPy, Pandoc and pdfLaTeX. Keep the sibling folders for the proof links.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B stress.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review.
