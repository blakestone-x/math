# Three resonances and 1% fabrication offsets

**19 December 2026 · Proposed computer-assisted bounds · AI-assisted research**

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Editable paper](paper.md) · [Designs](inputs.json) · [Bench protocol](bench.md)

A single reciprocal routing block with **three distinct poles** gives **over 5% more net power** than the best direct elastic engine under its heat cap. An **eight-pole** version gives **over 10% more**. Each center and each half-width may independently drift by **1% of that pole's nominal half-width**. No bias or filter is retuned. These are mathematical guarantees under the assumptions below. No hardware has been tested.

At temperatures 2 and 1 with $k_B=h=1$, the [elastic maximum](../2026-12-19-matched-heat/matched.md) is 0.31634671137 at heat input 1.52092506846, rounded. The comparison keeps one mode per external lead. The new designs add two floating one-mode Fermi reservoirs and internal resonances.

| Row | Distinct poles | Determinant poles | Bias | Drift limit | Net power above | Heat below | Efficiency above | Gain above |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 3 | 6 | 1.561 | 1% | 0.33244 | 1.51719 | 21.9% | 5% |
| 1 | 3 | 6 | 1.557 | 0.5% | 0.33545 | 1.51574 | 22.1% | 6% |
| 2 | 4 | 7 | 1.489 | 1% | 0.33621 | 1.51789 | 22.1% | 6.2% |
| 3 | 5 | 8 | 1.504 | 1% | 0.34049 | 1.51740 | 22.4% | 7.6% |
| 4 | 8 | 12 | 1.536 | 1% | 0.34816 | 1.51790 | 22.9% | 10% |
| 5 | 8 | 12 | 1.525 | 0.5% | 0.35504 | 1.51841 | 23.3% | 12.2% |

## What changed

The [earlier pole and phase model](../2026-12-19-few-poles/paper.md) used offsets of 0.01% of each nominal half-width. Rows 0, 2, 3 and 4 allow 100 times that fraction with broader resonances. Row 0 also removes the second gate. A key step was to integrate the **signed** first-order effect of each fixed error across energy and terminal pairs before bounding its magnitude. The checker then bounds all remaining terms, including changes of the floating states.

The stronger tolerances rely on physical offsets being constant across energy. This is a separate model from the earlier arbitrary 2% attenuation guarantee. Pole counts measure complexity of an ideal rational scattering law. No minimum hardware count or manufacturing yield is established.

## Limits of the model

* The phase offset per scalar branch is at most 0.01 radians on the 1% rows and 0.005 on the 0.5% rows. Centered phase noise has root mean square at most 0.01 radians, reduced to 0.005 for row 5. The calculation uses stationary averages of reciprocal elastic events. All six pair probabilities have a further absolute error allowance of $10^{-5}$. This remaining precision requirement is demanding.
* The three independent thermal conductances on HB, AB and AC each range from 0 to 0.05. Separate losses include loading up to 0.1%, control draw up to 0.0001 and direct hot leak up to 0.0004. These final losses do not change the operating point.
* Probe temperatures stay between the external temperatures. Their chemical potentials may lie outside the lead range. The equilibrium is unique within its certified box. Local exponential stability assumes convex storage and instantaneous response. Changes of scattering with probe potential, parasitic absorption and time-dependent energy exchange require further work.

## Checks

Retain the sibling [elastic benchmark](../2026-12-19-matched-heat/heat_intervals.py). Use Python 3.11 or newer with assertions enabled. Run in this directory.

~~~sh
python3 -B check.py
OPENBLAS_NUM_THREADS=1 python3 -B replay.py
OPENBLAS_NUM_THREADS=1 python3 -B search.py
python3 -B screen.py --self-test
python3 -B screen.py synthetic.csv
python3 -B rf.py targets
~~~

* [check.py](check.py), [integrate.py](integrate.py) and [poles.py](poles.py) use standard-library rational arithmetic, validated quadrature and disjoint root disks. The six designs pass 2,584 analytic panels combined and 192 stability pivots. An optional row number checks just that row. Printed decimals are diagnostics.
* [replay.py](replay.py) independently builds complex four-ports and solves both balances using unshifted energies. All 2,864 simulated cases passed on two grids with observed change below $10^{-10}$. The stress signs are exhaustive for each three-pole design and sampled with seed 20261219 for the larger designs. These simulations supplement the full uncertainty proof.
* [search.py](search.py) repeats the final sequential least squares searches from [saved starting points](seeds.json). On the tested platform all six results agreed with the saved roots, gains and biases to rounding precision after replacing the constant second gate by a swap. Different numerical environments can yield different candidates. Search convergence has no proof role.
* [screen.py](screen.py) performs necessary tests for rows 0 and 1 using rational arithmetic. [rf.py](rf.py) exports simulated targets into a new folder. See [bench.md](bench.md). The synthetic test checks the joint probability relations, without assuming that a fitted spectrum is correct.

The numerical scripts ran with Python 3.12.14, NumPy 2.3.5 and SciPy 1.17.0. Generate the paper with Pandoc and LaTeX and the brief with Matplotlib 3.10.8 and NumPy.

~~~sh
pandoc paper.md -o paper.pdf
python3 -B brief.py
~~~

## First decision

Test row 0 in a room-temperature analog. With the proposed frequency scale its narrowest half-width is about 40.22 MHz and its allowed center and width offsets are each about 402 kHz. A resolved HB versus AC probability difference above 0.00002 excludes the assumed model without fitting a single pole. A compatible sweep alone cannot establish electronic performance. The next design question is whether the three-pole gain can survive measured mixer errors and dissipation.

## Adversarial checks

The [independent audit](audit.md) includes a numerical replay of 446,120 scalar moments, plus 72 stress designs with skewed phase noise and energy-dependent reciprocal perturbations. These checks need NumPy, SciPy and mpmath.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B compare_nodes.py
OPENBLAS_NUM_THREADS=1 python3 -B challenge.py
~~~
