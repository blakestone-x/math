# Two poles guarantee a steady state. Three can force runaway heating.

[One-page explanation](brief.pdf) · [Paper](paper.pdf) · [Network proof](index.md) · [Dynamics](inversion.md) · [Critical width](drift.md) · [Independent check](panels.md)

**Proposed theorem for the full-line scattering model.** Count poles of the determinant of a passive rational inner scatterer, including multiplicities. A probe adjusts both chemical potential and temperature to balance particle and energy currents. Each probe must be connected to at least one fixed positive-temperature lead. There may be any finite number of channels and probes, and reciprocity is optional.

* **At most two poles.** A simultaneous positive-temperature solution always exists. All equilibria lie in a compact set. Their total Brouwer degree is +1. If all are regular, their number is odd. With constant positive densities of states every finite initial condition at positive temperature eventually enters a common compact subset of the physical region. Multiple attractors are already [possible at two poles](../2026-12-20-equal/binary.md). Convergence to a steady state is a separate question.
* **Three poles.** For any two distinct lead states one can choose a symmetric three-port with one mode per port and one probe that never balances at positive temperature. From every finite positive-temperature start, the probe energy grows asymptotically linearly. No bias sweep, feedback or explicit time dependence is used.
* **Any degree.** A sufficient condition for the positive result is that each cut separating a nonempty set of probes from the rest has some outward transmission probability bounded below by a positive constant times inverse energy squared on both tails. The three-pole counterexample has fourth-power tails at the probe. This distinction makes the result sensitive to weak broadband leakage.

## A testable change of exponent

Take lead temperatures 2 and 1 and chemical potentials 0 and 16. Use the real symmetric three-site Hamiltonian in [Section 5](index.md), centered at 8. The parameter $h$ scales both widths and detunings. In the numerical example the flat density of states and the flux prefactor are one. Set $h_* \simeq 3.4852557526962618778128015592$.

| Width | Prediction for large model time $t$ |
|---|---|
| $0<h<h_*$ | $T$ grows as $\sqrt t$. At $h=1/4$, $T=0.25700567\ldots\sqrt t+0.51594053\ldots+o(1)$. |
| $h=h_*$ | $T$ grows as $t^{1/3}$, with constant correction about $-0.82496$. |
| $h>h_*$ | The unique equilibrium attracts all trajectories. Its temperature diverges as $(h-h_*)^{-1}$ and its slow relaxation time as $(h-h_*)^{-3}$ on approach from above. |

The exact threshold lies strictly between the printed decimal and that number plus $10^{-28}$. [Residue arithmetic](chain.txt) and [Taylor integration](panels.txt) give independent enclosures. The steady-state sign criterion for one probe is due to Shastry and Stafford, [Theorems 2 and 3](https://arxiv.org/abs/1603.00096). They also discuss negative-temperature readings. This project restricts the probes to positive-temperature Fermi states with finite inventories relative to a filled sea. The proposed additions are the coupled network guarantee, the minimum determinant order for failure, and dynamical predictions in that model.

**Scope.** Fixed external reservoirs supply energy. Passivity of the scatterer places no bound on total energy delivered over unlimited time. The dynamics assume an unbounded spectrum, constant probe density, instantaneous Fermi equilibration, and no extra energy leak. Real materials have finite bands and additional cooling mechanisms. The divergence is a model prediction. To challenge it, verify the high-energy tails and inventory law separately, then compare the temperature trajectory at multiple widths with the [transition law](inversion.md). The best next mathematical test is the singular limit of a small residual leak.

## Reproduction

Keep the neighboring [interval implementation](../2026-12-19-nine-poles/exact.py). Use Python 3.11 or newer with assertions enabled. The first two tests need only the standard library and the linked local code. The simulations also use NumPy, SciPy and mpmath. The documents use Pandoc and pdfLaTeX with TikZ.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B chain.py
python3 -B panels.py
python3 -B drift.py
python3 -B critical.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

Compare [chain.txt](chain.txt), [panels.txt](panels.txt), [drift.txt](drift.txt) and [critical.txt](critical.txt). The last two simulate the approach from three initial states and can vary with floating point. The symbol H in the drift output labels the radius R in the paper. This is an AI-assisted proposal for independent review.
