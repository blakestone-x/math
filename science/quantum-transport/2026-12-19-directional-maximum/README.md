# The maximum power of a directional two-probe engine

[One-page brief](brief.pdf) · [Main paper](paper.pdf) · [Main proof](global.md) · [Heat response](heat.md)

**Proposed computer-assisted theorem.** With one mode in each of two leads and each of two separately balanced Fermi probes, the best directional engine at the heat of the best direct engine delivers **0.37428424456118044…**. The optimum uses thirteen energy intervals, at bias about 1.533816. Its state and all transmission probabilities almost everywhere are unique up to probe labels and particle-hole reflection.

| Allowed scattering | Best power | Efficiency at the common heat |
|---|---:|---:|
| [Direct, no floating probes](../2026-12-19-contacts/contact.md) | 0.31634671 | 20.80% |
| [Reciprocal with two probes](../2026-12-19-two-probe-optimum/optimum.md) | 0.37038077 | 24.35% |
| [Directional with two probes](../2026-12-19-directional-heat/directional.md) | 0.37428424 | 24.61% |

The lead temperatures are 2 and 1, and hot heat is 1.520925068455… with Boltzmann's and Planck's constants set to one. The maximum is the same under this heat cap. The directional advantage over reciprocity is about **1.05391%**, with an absolute power margin of **0.00390347**. This is the entire allowance for an additional power cost if the heat and routing stay fixed. The result covers passive elastic scattering. Driven sidebands, magnetic hardware costs, leaks and experimental verification are separate questions.

## Why the result is global

The [earlier stationary design](../2026-12-19-directional-heat/README.md) supplies a lower bound and exact feasibility. The new upper proof allows every measurable doubly stochastic routing, arbitrary real potentials and all positive probe temperatures.

1. [Large bias](large.md) uses two insertions into a sorted list and ten contact tests to prove power below 0.371 when the bias magnitude is at least 12.
2. [Compact exterior](fees.md) uses a preliminary exchange of the two lead occupations, followed by pair prices. There are 240 bias panels. The [tree specification](global.md) explains how states pass to the next step.
3. [Interior](middle.md) checks 2,983,648 vertices with one-sided curvature bounds. Both voltage and probe temperatures can vary within each box.
4. [Local strict penalty](radius.md) permits line crossings to change order and proves a quadratic power loss from any nearby change of state.

An [additional consequence](heat.md) gives the first two heat derivatives of **both** global power curves. The directional advantage increases and is strictly convex near the reference heat. The size of that neighborhood is open.

## Cost of approaching the maximum

The [rational filter theorem](cost.md) ([PDF](cost.pdf)) gives the minimum determinant degree asymptotic to $3\log^2(1/\varepsilon)/\pi^2$ and peak delay of order $1/\sqrt{\varepsilon}$ for absolute power loss $\varepsilon$. Each of the twelve boundaries changes only two rows of the permutation. The optimal [reciprocal engine](../2026-12-19-two-probe-optimum/optimum.md) needs peak delay of order $1/\varepsilon$ to approach its own lower maximum. The estimates compare rates as the loss vanishes. They do not order the delays at a given finite power. The [rank check](rank_cost.txt) verifies the two sorting sequences and a lower bound on delay.

## Replay

Use Python 3.11 or later with assertions enabled, the standard library and GNU C++17 with signed 128-bit integers and undefined-behavior sanitization. Keep the sibling projects in place. Start with the two root checks, then run the four exclusion stages and the derivative calculation.

~~~sh
(cd ../2026-12-19-directional-heat && python3 -B verify.py)
(cd ../2026-12-19-local && python3 -B certify.py)
python3 -B large.py
python3 -B replay.py
python3 -B middle.py
python3 -B radius.py
python3 -B sensitivity.py
python3 -B rank_cost.py
~~~

Compare the [large-bias](large.txt), [exterior](replay.log), [middle](middle.log), [local](radius.txt) and [derivative](sensitivity.txt) logs. The optional [stress replay](stress.log) changes the error budgets and summation implementation. The document builds use Pandoc and pdfLaTeX.

~~~sh
python3 -B stress.py
python3 -B paper.py
pdflatex brief.tex
pandoc cost.md -o cost.pdf
~~~

These AI-assisted results are proposals for independent review. In particular, check the analytic bounds connecting the numerical regions, as well as the arithmetic in the verifiers.
