# A fixed heat engine with 17 distinct poles

**19 December 2026 · Proposed computer-assisted theorem · AI-assisted research**

[RF targets and test protocol](bench.md) · [One-page brief](brief.pdf) · [Paper](paper.pdf) · [Editable paper](paper.md) · [Exact designs](inputs.json)

A passive reciprocal four-port with **17 distinct poles** and determinant pole count **24** delivers **over 12% more net power** under the heat cap of the best direct elastic engine with one mode per external lead. The proof covers up to 2% attenuation. An alternative error model for pole drift and phase noise gives **over 14% more**. These are separate predictions. No hardware has been tested.

At temperatures 2 and 1 with $k_B=h=1$, the [elastic maximum](../2026-12-19-matched-heat/matched.md) is 0.31634671137 at heat input 1.52092506845, rounded. All three designs add two floating single-mode Fermi reservoirs. No spectra or biases are retuned as the probes equilibrate. All six guarantees include three passive heat leaks, residual transmission errors, loading and control costs, with net efficiency above 23%.

| Distinct poles | Bias | Attenuation model | Pole and phase model |
|---:|---:|---|---|
| 10 | 1.524 | Net power > 0.35118, heat < 1.52043 | Net power > 0.35822, heat < 1.520914 |
| 17 | 1.544 | Net power > 0.35436, heat < 1.52012 | Net power > 0.36127, heat < 1.520678 |
| 20 | 1.546 | Net power > 0.35433, heat < 1.52016 | Net power > 0.36149, heat < 1.520388 |

* **Model I** permits up to 2% attenuation at each energy plus an absolute probability error of $10^{-5}$ on any pair, raised to $3\cdot10^{-5}$ in the 20-pole design. Actual scattering must remain reciprocal and unitary.
* **Model II** permits independent errors of $10^{-4}$ of each resonance's half-width in its center and half-width, a static phase error of $10^{-4}$ radians per branch, centered phase noise of at most 0.0025 radians root mean square per branch (0.001 in the 10-pole design), and an extra $10^{-5}$ absolute probability error. It assumes ideal mixers and stationary elastic ensemble-averaged currents.

The earlier [fixed-band result](../2026-12-19-fixed-heat/fixed.md) gave an upper bound of 288 distinct poles and 1,152 determinant poles on one realization. The new network uses complementary routing on two gates. The proof integrates its actual smooth probabilities and localizes angle sensitivity to where channels partially transmit. The error envelopes are centered on different spectra in the two papers. No minimum hardware count or monetary saving is established.

The floating equilibrium is unique in a certified box. Local exponential stability requires convex storage and instantaneous currents. Probe potentials can lie outside the external range. Spectra that change with the probe potentials could invalidate the analysis.

## Reproduction

Use Python 3.11 or newer with assertions enabled. Retain the sibling [matched-heat checker](../2026-12-19-matched-heat/heat_intervals.py) for the elastic benchmark. Run from this directory.

~~~sh
python3 -B check.py
OPENBLAS_NUM_THREADS=1 python3 -B replay.py
~~~

The first command uses only the standard library. It combines [validated quadrature](integrate.py), [spectral root disks](poles.py) and rational inequalities. It checks 606, 949 and 1,159 analytic panels in each model and 192 positive stability pivots in total. Printed decimals are diagnostics. Pass argument 1 to check just the 17-pole design.

The second command needs NumPy and SciPy. It independently assembles complex matrices, solves unshifted probe balances and verifies nominal, attenuated and phase-perturbed cases at all eight leak corners. All 72 cases pass on both quadrature grids. In an early trial the oscillatory attenuation test shifted by $2.8\cdot10^{-5}$ between grids. Adding one-unit panel cuts through the active energy range reduced the largest observed change over the full replay below $3\cdot10^{-14}$. This numerical check carries no proof weight.

The optional [numerical search](search.py) used deterministic real-root initializations, sequential least squares and a 500-iteration cap for the larger designs. Run with `OPENBLAS_NUM_THREADS=1 python3 -B search.py`. The two larger runs reached the cap. The saved bias was then reduced by about 0.005 to leave a safety margin. Other numerical environments can yield different candidates. The verifier uses the saved decimals directly. Search convergence is unnecessary. The checks ran on Python 3.12.14, NumPy 2.3.5 and SciPy 1.17.0. Regenerate the paper with Pandoc and LaTeX, and the brief with [its plotting script](brief.py) using Matplotlib 3.10.8 and NumPy.

~~~sh
pandoc paper.md -o paper.pdf
python3 -B brief.py
~~~

## Next test

Test the widest, ten-pole design on a room-temperature analog. Measure all channels, both directions, reflection and branch phases before and after thermal cycling. A resolved hot-to-A probability above $10^{-5}$ fails both models. A finite sweep cannot prove the continuum guarantee. A separate electronic experiment must test probe balances and delivered power. The main open design question is how far the half-width tolerances can be relaxed while preserving the advantage.

**Related designs.** [Three distinct poles at 1% half-width tolerance](../2026-12-19-three-poles/README.md) give over 5% net gain under a fixed-offset model. An eight-pole version exceeds 10%. Those guarantees do not include the independent attenuation allowance of Model I here.
