# The same leading power with or without reciprocity

**19 December 2026 · Proposed analytic theorem**

[Plain-language brief](brief.pdf) · [Combined paper](paper.pdf) · [Leading law](law.md) · [First correction](order.md)

For every fixed number of balanced Fermi probes and every fixed set of positive terminal mode counts, arbitrary directional scattering gives **exactly the same leading power near Carnot efficiency** as reciprocal scattering. The [full coefficient table](law.md) includes unequal lead and probe modes. Even an arbitrary nonnegative matrix of mode probabilities with unit row and column sums satisfies the upper bound. Symmetric unitaries achieve the limiting coefficient.

Take lead temperatures $T_H>T_C>0$, set $\Delta=T_H-T_C$, $k_B=h=1$, require $Q>0$ and $P/Q\ge(1-\delta)\Delta/T_H$. Optimize the bias, positive-temperature probe states and measurable energy-dependent scattering on the full real axis. Every floating probe separately balances particles and energy. Define
$$
 K_*=\tfrac98(T_H/T_C)\Delta^2\max_{v>0} v^3e^{-v}/(1+e^{-v})^2 .
$$

| One mode at every terminal | Limit of maximum power divided by $K_*\delta^2$ |
|---|---:|
| No probe or one probe | 1 |
| Two probes | 3 |
| Three probes | 6 |
| Four probes | 9 |
| Five probes | 12 |

With two probes of $N$ modes each and one mode per lead, the answer is $1+\max(2,N)$. At $N=1$ the normalized first correction is also the same for both routing classes, giving $3-8.916863693\ldots\sqrt\delta+o(\sqrt\delta)$. These comparisons concern **vanishing output** as efficiency approaches Carnot. With one mode per lead and optimization over all finite networks at each target, the power instead scales linearly in $\delta$ and [directional routing doubles its leading coefficient](../2026-12-19-jeffreys/README.md).

## The proof and what could go wrong

A three-cycle shows why a general directional current cannot simply be replaced by a reciprocal one with the same mode budgets. Two more limited replacements suffice. The first matches particle transfers at each occupation level. It preserves all currents with individual pair capacities but can overuse one terminal. The second keeps the simultaneous mode constraints for an objective assigning just two prices. Only one case of the [two-probe local estimate](../2026-12-19-mode-law/weighted-local.md) needs this second replacement. A separate overlap inequality supplies the extra information for the first correction.

The main review question is whether any other part of the [earlier upper proof](../2026-12-19-mode-law/README.md) needs simultaneous incident capacities, especially for diverging biases or coalescing lines. The new paper traces both reductions. The result permits unlimited scattering order and no extra topology restrictions. The projections can create transfers on previously absent links. Whether directionality increases power at finite heat for two one-mode probes remains a separate question.

## Exact checks

Use standard-library Python 3.11 or newer and enable assertions.

~~~sh
python3 -B project.py
python3 -B projections.py
python3 -B check.py
~~~

The [aggregate calculation](project.py) covers [37,284 flows and 505,512 cuts](project.txt), with all permutations and assignments of three levels through five modes plus 6,000 seeded unequal-mode mixtures. An [independent implementation](projections.py) checks [16,144 cases](projections.txt). The [overlap check](check.py) tests [11,664 four-terminal assignments](check.txt), each with all 16 price cuts. These finite tests check identities, not the limiting estimates. See the earlier [mode-count](../2026-12-19-mode-law/README.md) and [second-order](../2026-12-19-second-order/README.md) studies for their own checks.

Build the combined PDF with **python3 -B paper.py** using Pandoc and pdfLaTeX. Use **pdflatex brief.tex** for the brief. AI-assisted research for independent review.
