# Heat alone can sustain a current oscillation

[Brief](brief.pdf) · [Paper](paper.pdf) · [Thermal proof](thermal.md) · [Exact isolation](dark.md) · [Closed formulas](returns.md) · [All distinct leads](fixed-two.md) · [Fixed-device obstruction](quiet.md)

**Proposed theorem.** Hold the two lead temperatures fixed at any $T_H>T_C>0$. Even at **zero voltage**, a fixed passive reciprocal four-port can sustain a stable periodic current driven by the temperature difference. At any prescribed positive voltage there is also a design with strictly positive average electrical output and positive hot heat throughout the cycle. No external clock or direct path between the two leads is required. One floating probe cannot oscillate. Two suffice.

Each probe has positive temperature, instantaneous internal equilibration and a flat unit density of states. Both particle and energy inventories evolve under the scattering currents. The periodic orbit is hyperbolic and locally attracting, and an unstable equilibrium coexists. Terminal potentials are fixed. Electrical power is counted as $(\mu_C-\mu_H)I_H$ with particle current positive out of the hot lead. Its period average is independent of the voltage reference by particle conservation. Zero voltage means zero electrical work.

## Which conditions hold together?

| Construction | Statement |
|---|---|
| [Exact isolation](dark.md) | One mode at each terminal, four simple determinant poles, arbitrarily weak transmission and $S_{HC}=S_{CH}=0$ at every energy. Both probe temperatures stay arbitrarily close to a chosen intermediate value. Potentials may leave the lead range. Five swap intervals suffice in the measurable version. |
| [A second mechanism](fixed-two.md) | Every distinct pair of lead states, even equal temperatures at nonzero bias. Probe potentials can stay arbitrarily near the midpoint and temperatures near the chosen value. With both temperature and voltage differences, either average power sign can be selected by design. Seven swap intervals with no bypass, or four simple poles allowing parasitic paths. |
| [Fixed device](quiet.md) | For any fixed connected measurable routing, even directional, all positive-temperature trajectories settle to a unique equilibrium for lead states sufficiently close to a common state. The neighborhood is uniform under the stated integrated connectivity condition. |

The last result explains why the order of the choices matters. First prescribe distinct leads, then design the oscillator for them. One fixed oscillator cannot continue oscillating all the way to common finite equilibrium.

## Evidence and limits

The first mechanism reduces to a nearly conservative two-dimensional motion. The first-order change over a turn selects a unique small limiting ellipse locally. One choice gives a limiting temperature range of about 1.44523 to 1.55477 at lead temperatures 2 and 1. [A 90-digit calculation](check.txt) checks the return integral and sampled drift at five scales. The second mechanism uses a supercritical Hopf bifurcation. A separate [numerical test](fixed_two.txt) checks the cubic sign and periodic motion in four reduced examples.

The [previous constant-voltage result](../2026-12-20-oscillation/README.md) certifies a specific electrically driven cycle at equal temperatures. The present thermal proofs are asymptotic. They require very remote energies and potentially tiny widths. In the first split-contact model a finite temperature oscillation can coexist with a relative current modulation of order $\epsilon^4$. In the isolated variant the current modulation can be exponentially smaller. These proofs give no practical lower bound on frequency, power or signal. A finite circuit with an enclosed period, output, noise and loss tolerance at unequal temperatures is the next test.

Earlier thermoelectric oscillator proposals include [Alicki's plasma model](https://arxiv.org/abs/1506.00094) and [Marchegiani et al., equations (3)–(6)](https://arxiv.org/abs/1607.02850), which use a Josephson weak link in the latter case. The mechanisms here use only evolving Fermi inventories and static energy selection. The proofs rely on classical persistence of normally hyperbolic invariant manifolds and the Hopf theorem. No experimental or priority claim is made.

## Replay

Keep the neighboring project folders for the model and the rational realization proofs. Use Python 3, mpmath, NumPy and SciPy. Floating-point diagnostics can vary in the last digits. The proofs do not depend on a numerical threshold inferred from the simulations. Rebuilding the documents also needs Pandoc and pdfLaTeX with TikZ.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B check.py
python3 -B fixed_two.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review.
