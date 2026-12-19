# A strict local maximum at the direct engine’s heat input

**19 December 2026 · Proposed computer-assisted result**

[One-page brief](brief.pdf) · [Local proof](frontier.md) ([PDF](frontier.pdf)) · [Larger neighborhood](review.md) ([PDF](review.pdf)) · [Search record](exploration.md)

At temperatures 2 and 1, an ideal reciprocal engine with two balanced Fermi probes delivers **17.08064625% more power** than the best direct one-mode engine at the same heat input. The new result establishes strict local optimality. The design attains a rigorous upper bound on every reciprocal routing in a neighborhood of all five bias and probe parameters.

| Design | Hot heat | Power |
|---|---:|---:|
| [Direct maximum](../2026-12-19-direct/README.md) | 1.520925068455 | 0.316346711370 |
| [Earlier return-band design](../2026-12-19-return-band/README.md) | 1.520925068455 | 0.370380718954 |
| Local optimum | 1.520925068455 | 0.370380774062 |

The values are rounded. The earlier construction and this design each have one mode per lead and per probe. Each probe balances particle and energy currents separately. We set Boltzmann’s and Planck’s constants to one. There are no additional heat inputs or load costs.

## Why the contact pairing must return

At low energies, the hot lead exchanges particles with probe B and the cold lead with probe A, with separate gaps in the two contacts. The leads then exchange directly. At the highest energies the two contacts reopen. At the maximizing state this return is forced by the unique best routing almost everywhere. Each colored cell below is a full reciprocal swap. Unused modes reflect. The column widths show the order of the bands.

![Nine consecutive energy intervals showing both contacts reopening at x approximately 16.834](bands.png)

Write $v$ for the voltage bias, $x=E-2v$ and $F(u)=(1+e^u)^{-1}$. The probe occupations are $F(a+bx)$ and $F(d+ex)$. Collect the free parameters in $y=(v,a,b,d,e)$. The papers define the exact state $y_0$ and its power $P_0$ by a stationary root. They establish

$$
0.37038077406152<P_0<0.37038077406154.
$$

For every feasible state within the indicated radius and every measurable reciprocal routing with heat at most the direct maximum-power heat, the proposed bounds are

$$
P\le P_0-c\lVert y-y_0\rVert_2^2.
$$

| Radius in $\lVert y-y_0\rVert_\infty$ | $c$ |
|---:|---:|
| $3\times10^{-6}$ | 0.0395 |
| $3\times10^{-5}$ | 0.0200 |

The inequality is strict for $y\ne y_0$. At $y_0$ the off-diagonal probabilities are unique almost everywhere, with scattering phases unconstrained by this result. The [first proof](frontier.md) bounds all ten exchange patterns using affine prices and proves the smaller-radius result with $c=0.01$. The [second proof](review.md) checks the root independently and controls curvature in seven variables to obtain both rows above.

## Reproduce

Run from this folder in standard-library Python 3.11 or later with assertions enabled.

~~~sh
python3 -B replay.py
~~~

This runs both checks using [root.txt](root.txt) and [price-matrix.txt](price-matrix.txt). No other research folder is required.

* [certify.py](certify.py) uses rational and fixed-point interval arithmetic and checks 139 energy cells plus analytic tails. Its [log](certify.log) includes the reduced Hessian pivots.
* [independent.py](independent.py) uses outward decimal arithmetic and automatic differentiation, 2,388 fixed cells per radius plus analytic tails and 64 matrix tests per radius. Its [log](independent.log) records the two stronger penalties.
* Optional [crosscheck.py](crosscheck.py) uses mpmath 1.3.0 for direct quadrature and a numerical Hessian comparison. Run `python3 -B replay.py --numerical` to include this [diagnostic](crosscheck.log).

The [exploration record](exploration.md) includes a separate replay of 32,768 trial states and 72 local optimization runs. The proof does not rely on search convergence. To regenerate the PDFs use `python3 -B build.py` with Pandoc and pdfLaTeX. The optional [figure script](figure.py) requires Matplotlib.

## Scope

The global optimum over all probe states remains open. The exact design includes unbounded energy tails. These bounds establish no fabrication tolerances, minimum linewidths or finite-order device performance. The work is AI-assisted mathematical research for independent review.

Related results include the [earlier matched-heat construction](../2026-12-19-matched-heat/README.md) and the [current projection proof](../2026-12-19-current-projection/README.md).
