# Two floating reservoirs at a fixed heat budget

**19 December 2026 · Proposed constructive bounds with exact arithmetic**

At the heat input of the best elastic engine, the new design delivers **17.01428% more power**. With different settings it uses **29.79994% less heat** for the same power. These are lower bounds on what ideal four-terminal devices can achieve. The earlier 17 December matched-heat examples gave 12.1572% and 16.6349% respectively. The heat-saving comparison uses the heat necessary to achieve the elastic engine's *maximum* power.

[One-page brief](brief.pdf) · [Mathematical paper](matched.md) · [Designs](designs.json) · [Rational checks](verify_heat.py) · [Independent replay](duplicate.py)

## What changed

The switch between contact pairs now sits above the energy at which the lead occupations agree. The bias, floating states and interval limits vary with the objective. Four contact transmissions solve the two particle and two energy balances exactly. A fifth transmission sets the comparison. This is a finite-output test distinct from the [near-Carnot question](../2026-12-19-two-probes/README.md).

In units $k_B=h=1$, at hot and cold temperatures 2 and 1, the equal-heat design uses bias 1.51472 and delivers 0.370171 at heat input 1.520925. The best elastic engine delivers 0.316347. Both external leads have one mode. The alternative adds one mode at each of two floating Fermi reservoirs. The two probe potentials, about 1.65737 and −0.11040, exceed the external range at opposite ends. A separate design with both probe potentials inside that range still exceeds the elastic reference by 7.9333%.

A loss-tolerant variant allows up to 2% attenuation on two passbands and three independent heat leaks. Its guarantee above 12.0088% requires measuring the losses and retuning five transmissions. Resolving those controls and verifying both probe balances are important tests before a physical interpretation. No global optimum over probe designs, equal hardware cost, experimental output or manufacturing tolerance is asserted.

## Checks

Run in this directory with Python 3.11 or newer and assertions enabled. The first three commands use the standard library. The last two require mpmath. The quadrature uses a separate five-by-five solve and directly evaluates physical energy currents.

~~~sh
python3 audit_match.py
python3 verify_heat.py
python3 probe_jacobian.py
python3 duplicate.py designs.json /tmp/matched-replay.json
python3 compare.py . /tmp/matched-replay.json
~~~

The [independent check of the earlier designs](audit_match.py) reconstructs all eight comparisons in Blake Stone's *Thermoelectric power at matched heat input* (17 December 2026) by bounding Fermi antiderivatives. The new checks cover four individual designs and 32 loss corners. The proof of monotonicity between those corners and the proof of local uniqueness are in the [paper](matched.md). The quadrature cross-check compares 360 values for power, heat, efficiency, improvements and settings to the rational intervals. It also checks conservation, positive entropy production and the sign of the reduced Jacobian determinant. An optional [discovery script](search_heat.py) uses SciPy and NumPy. The certificate is independent of its convergence.

The remaining practical question is how much survives in a single causal device when the probe states float freely and the controls stay fixed. AI-assisted proposal for review.

**Further result.** A [second change of pairing](../2026-12-19-return-band/README.md) raises the attainable equal-heat gain above 17.080628% and gives a near-matching upper bound at the selected states.
