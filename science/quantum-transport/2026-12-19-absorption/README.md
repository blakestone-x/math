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

## Stronger absorption in a narrow band can still work

The [earlier loss bounds](../2026-12-19-loss/loss.md) concern suppression of routed probability. Here every absorbing input emits an equilibrium Fermi distribution. A new three-resonance example has at least 4.7% missing power in a specified band and delivers **over 2.06% more net power** than the direct maximum. A [two-resonance variant](../2026-12-19-two-poles/paper.md) retains over 0.51%. Both include internal damping, a small broadband loss, fabrication offsets, imperfect mixing, stationary phase noise, thermal leaks and external costs. Section 7 of the proof gives a two-band exclusion test. The frequency dependence of absorption matters.

The hot lead has one mode at temperature 2. Five cold modes, one visible and four auxiliary, share temperature 1 and the same voltage. The direct comparator may use all five. Two additional floating one-mode Fermi probes and the filter are internal resources of the proposed engines. For the absorbing amplitude laws the full unitary matrices require four auxiliary modes. The three-pole and two-pole examples attain determinant degree six and four respectively. A two-by-two minor proves these degrees are minimal for their complex transmission functions, even with unknown reflections. The proof establishes uniqueness in stated equilibrium boxes. Neither global uniqueness nor a gain for other loss spectra is claimed.

## Replay

Use Python 3.11+ with assertions enabled. The [certificate transcript](verify.txt) uses only the standard library and the sibling three-pole and matched-heat directories. For a separate copy set the environment variable TRANSPORT_ROOT to their parent. The [diagnostic replay](replay.txt) uses NumPy and SciPy to build the full eight-mode matrices, solve the ungrouped balances and report separate electrical and thermal currents on the cold modes.

~~~sh
python3 -B verify.py
OPENBLAS_NUM_THREADS=1 python3 -B replay.py
~~~

The optional document builds require Pandoc and LaTeX for the proof, and Matplotlib in addition to the replay dependencies for the brief.

~~~sh
pandoc absorption.md -o absorption.pdf
MPLBACKEND=Agg python3 -B brief.py
~~~

These are static transport models. A simulated RF test cannot establish the cold termination, electronic heat input or useful electrical power. The devices have not been built or measured. AI-assisted research for independent review.
