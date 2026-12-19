# Where the missing current goes

**19 December 2026 · Proposed computer-assisted results**

[One-page brief](brief.pdf) · [Proof](absorption.md) ([PDF](absorption.pdf)) · [Inputs](data.json) · [Certificate](verify.py) · [Full scattering replay](replay.py)

**A 0.5% missing-power fraction can reverse a power comparison.** Two reciprocal devices agree on all six complex transmissions between four visible ports at every energy. Their full scattering determinants also agree. The difference is visible in reflection. One returns the remaining probability to the sender. The other sends it to auxiliary channels wired to the same cold reservoir.

| Disposition | Gross power | Hot heat |
|---|---:|---:|
| Reflected | 0.3387104 | 1.4821160 |
| Absorbed at the common cold reservoir | 0.3149947 | 1.5176187 |
| Best direct elastic engine at its optimum | 0.3163467 | 1.5209251 |

The table gives rounded numerical values. The [proof](absorption.md) encloses them and shows that the absorbing device also loses at exactly matched heat. Measuring the principal cold contact alone would suggest 0.3384241 power. The auxiliary contacts draw more than 0.023429, which must be deducted. One hot reflection measurement with absolute power-fraction uncertainty at most 0.001 distinguishes these two candidates.

## Two absorption thresholds

A [continuous family](crossover.md) ([PDF](crossover.pdf)) divides the missing fraction between reflection and absorption. Gross power decreases strictly as more of the incident flux reaches the auxiliary channels. The power advantage vanishes at an absorption fraction between .00471430 and .00471436 under the original heat cap. At the device's own heat it vanishes between .00471548 and .00471555. The difference matters only if the uniform loss model and its total missing fraction are known very accurately.

## How much can a finite sweep establish?

The [power-only test](order.md) ([PDF](order.pdf)) uses two drives and two outputs per frequency. At 15 specified frequencies a match to the three-resonance targets within .001 absolute fraction per power requires at least six determinant poles. The two-resonance test needs 10 frequencies at .003 tolerance to force four. The [wider grids](order.txt) tolerate larger errors. These lower bounds allow unknown reflections, arbitrary hidden modes and even nonreciprocal scattering. They require a single rational unitary model and pointwise powers.

## Stronger absorption in a narrow band can still work

The [earlier loss bounds](../2026-12-19-loss/loss.md) concern suppression of routed probability. Here every absorbing input emits an equilibrium Fermi distribution. A new three-resonance example has at least 4.7% missing power in a specified band and delivers **over 2.06% more net power** than the direct maximum. A [two-resonance variant](../2026-12-19-two-poles/paper.md) retains over 0.51%. Both include internal damping, a small broadband loss, fabrication offsets, imperfect mixing, stationary phase noise, thermal leaks and external costs. Section 7 of the proof gives a two-band exclusion test. The frequency dependence of absorption matters.

The hot lead has one mode at temperature 2. Five cold modes, one visible and four auxiliary, share temperature 1 and the same voltage. The direct comparator may use all five. Two additional floating one-mode Fermi probes and the filter are internal resources of the proposed engines. For the absorbing amplitude laws the full unitary matrices require four auxiliary modes. The three-pole and two-pole examples attain determinant degree six and four respectively. A two-by-two minor proves these degrees are minimal for their complex transmission functions, even with unknown reflections. The proof establishes uniqueness in stated equilibrium boxes. Neither global uniqueness nor a gain for other loss spectra is claimed.

## Replay

Use Python 3.11+ with assertions enabled. The [main certificate](verify.txt), [hidden currents](hidden.txt), [continuous crossover](crossover.txt) and [order tests](order.txt) use only the standard library and the sibling three-pole and matched-heat directories. For a separate copy set the environment variable TRANSPORT_ROOT to their parent. The [diagnostic replay](replay.txt) uses NumPy and SciPy to build the full eight-mode matrices, solve the ungrouped balances and report separate electrical and thermal currents on the cold modes.

~~~sh
python3 -B verify.py
python3 -B hidden.py
python3 -B crossover.py
python3 -B order.py
python3 -B readings.py 0 compact --csv synthetic.csv
OPENBLAS_NUM_THREADS=1 python3 -B replay.py
~~~

The optional document builds require Pandoc and LaTeX for the proof, and Matplotlib in addition to the replay dependencies for the brief.

~~~sh
pandoc absorption.md -o absorption.pdf
pandoc order.md -o order.pdf
pandoc crossover.md -o crossover.pdf
MPLBACKEND=Agg python3 -B brief.py
~~~

These are static transport models. A simulated RF test cannot establish the cold termination, electronic heat input or useful electrical power. The devices have not been built or measured. AI-assisted research for independent review.
