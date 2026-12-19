# The first loss near Carnot efficiency with three or more probes

**Proposed sharp asymptotic theorems · 19 December 2026**

[One-page brief](brief.pdf) · [Complete paper](paper.pdf) · [Leading coefficient](../2026-12-19-directional-law/README.md)

With three floating probes and one mode at every terminal the normalized maximum power is
$$
 \frac{P_{\max}(\delta)}{K_*\delta^2}
     =6-38.55653937526\ldots\,\delta^{2/9}+o(\delta^{2/9}).
$$
The coefficient is independent of the two bath temperatures. To attain this correction, two probes must approach the hot lead and one the cold. Ten disjoint bands suffice, even if every probe temperature must lie strictly between the bath temperatures. Increasing the mode count on just one lead from one to two leaves the leading six unchanged and changes the exponent to $1/4$.

## Which power is being compared?

Fix $T_H>T_C>0$ and mode counts at the two leads and at each of $p\ge3$ floating Fermi reservoirs. In full-line elastic transport set $k_B=h_{\rm Planck}=1$, demand exact particle and energy balance at every probe and maximize power over biases, states and unitary scattering at positive hot heat with efficiency at least $(1-\delta)(1-T_C/T_H)$. There are no other heat paths or loads. Use
$$
 K_*=\frac98\frac{T_H}{T_C}(T_H-T_C)^2
         \max_{v>0}\frac{v^3e^{-v}}{(1+e^{-v})^2}.
$$
Let $N_j$ count terminals with at least $j$ modes, including the leads. The leading normalized power is $C=\sum_j\lfloor N_j^2/4\rfloor$. We determine the first loss from $C$ for **both reciprocal and directional scattering**.

| Fixed resources | First loss in normalized power |
|---|---|
| Three probes, one mode at every terminal | $27(\mathcal C_2/4)^{4/9}\delta^{2/9}$ |
| Three probes, general modes | $\mathcal B\delta^{1/4}$ or $\mathcal B\delta^{2/9}$ by the [mode test](weighted-three.md) |
| Four probes, one mode at every terminal | $3^{3/2}(1+\sqrt{T_H/T_C})\mathcal C_2\sqrt\delta$ |
| Any fixed $p\ge4$ and any fixed mode counts | $\Gamma\sqrt\delta$ by the [finite minimization](weighted.md) |

Here $\mathcal C_2=8.91686369317982\ldots$ is the [previous two-probe constant](../2026-12-19-second-order/second-order.md). Constants for general networks are given by variational formulas. **These are limiting expansions of vanishing power.** No uniform numerical remainder at a specified efficiency is claimed.

## The mechanism and a change of design

Near equality forces the probes into two groups. They must carry almost the full available currents between groups. If two productive intervals would use the same mode, their centers must separate. The price of that separation is entropy generated in returning particles and energy within each group. With three probes, one group has only one probe. Its two balance equations can cancel the first change in the mean energy, forcing an additional loss.

With four probes the optimal grouping can change with temperature. For hot and cold lead counts 5 and 6 and probe counts 3, 4, 9 and 12, the hot group changes from taking the four-mode probe to taking the three-mode probe as $T_H/T_C$ increases through **1.479678820495040699…**. This concerns the first correction. Finding the transition at a fixed nonzero shortfall is open.

## Proof map

1. [Rigidity](rigidity.md) proves necessary conditions on all sequences approaching the leading coefficient. A key step for review is the case where a slope gap tends to zero.
2. [Ten-band construction](construction.md) sets up the smooth controls. [Sharp unit-mode value](three.md) gives the two-ninths law. [Interior temperatures](interior.md) also achieves a positive next term of order $\delta^{4/9}$ in this design. Its optimality is open.
3. [Three probes with arbitrary counts](weighted-three.md) separates two cases by crowded columns and proportionality. Each relevant cut needs eight strictly convex problems in two variables.
4. [Four or more probes](constant.md) constructs a finite limiting flow problem. [Unequal counts](weighted.md) treats a possible coincident pair by merging and splitting, and certifies the four-probe temperature example.

## Replay

Use Python 3.11 or later with assertions enabled. The first three scripts use rational bounds. The others use mpmath for finite-gap diagnostics.

~~~sh
python3 -B constant.py
python3 -B four.py
python3 -B switch.py
python3 -B numerics.py
python3 -B three_demo.py
python3 -B ten.py
python3 -B interior.py
python3 -B weighted_check.py
~~~

* [Constants](four.txt) and [temperature switch](switch.txt) use supporting planes with rational enclosures. The switch checker reads [the evaluation points](switch-data.txt).
* [Initial family](numerics.log), [optimized ten bands](three_demo.txt) and [independent controls](ten.txt) check the limiting power numerically. [Interior controls](interior.txt) test the next achievable term.
* [Mode checks](weighted_check.txt) include all 1,024 ordered mode tuples with counts from 1 to 4, including 3,804 maximum cuts, plus finite-gap simulations. These checks do not prove the limits.

Rebuild with `python3 paper.py` using Pandoc and pdfLaTeX, and `pdflatex brief.tex`. The project originates in Blake Stone's question about the two-probe switch. These AI-assisted proofs are proposed for independent review.
