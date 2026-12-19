# Net power when the probes no longer match

**19 December 2026 · Proposed computer-assisted guarantees and a two-output RF test**

[One-page brief](brief.pdf) · [Proof](robust.md) ([PDF](robust.pdf)) · [RF test](bench.md) ([PDF](bench.pdf)) · [Inputs](inputs.json) · [Pole table](features.csv)

A twelve-probe circuit delivers **over 20.62% more net power** than the best direct one-mode engine at its heat cap, in a model allowing up to 2% suppression independently at each energy and on each pair. At tighter tolerances and a different fixed bias the same nominal filters give over 24.07%. Both estimates exceed the [ideal two-probe ceiling](../2026-12-19-two-probe-refinement/README.md) of 0.380.

| Row | Probes | Nominal poles, distinct / determinant | Suppression | Net power above | Total heat below | Net gain above |
|:---|---:|---:|---:|---:|---:|---:|
| P | 12 | 21 / 44 | 0.2% | 0.39250 | 1.51884 | 24.07% |
| W | 12 | 21 / 44 | 2% | 0.38159 | 1.51706 | 20.62% |
| M | 6 | 11 / 18 | 2% | 0.36501 | 1.51684 | 15.38% |

Temperatures are 2 and 1, with one mode per lead and probe, $k_B=h_{\rm Planck}=1$ and hot heat at most 1.520925068455… . The direct reference power is 0.316346711370… . All disturbances in Section 3 of the proof may occur together. They include unequal mixers, independent pole and phase errors across the repeated filters, extra paths and three independent thermal leaks per branch. A 0.1% electrical charge, a 0.0001 fixed load and 0.0004 added heat are included.

The [earlier ideal construction](../2026-12-19-networks/banks.md) used symmetry to balance two groups of identical probes. The new proof allows each probe temperature and potential to move independently. It verifies all 24 scalar balances for rows P and W. Each row has an equilibrium unique within its box, with local exponential stability for the specified positive-definite capacity law. The dynamics and the error model would need physical validation.

## First bench decision

Drive H and compare just two B outputs in the same narrow band. On the illustrative RF scale, use 4.914658 GHz for W. Normalized powers of 0.173 and 0.160 reject that guarantee at simultaneous absolute uncertainty 0.001. A deliberate mixer error can leave the whole-bank reading unchanged yet fail this test. Inconclusive readings cannot certify the transport gain.

The suppression model returns unused probability to the input. Insertion loss and unmeasured absorption require separate accounting. All examples and Touchstone targets are synthetic. The RF frequency map specifies a complex band response. The result gives no manufacturing, real broadband synthesis or experimental guarantee.

## Replay

Run the proof and the rejection test with standard-library Python 3.11 or later and assertions enabled.

~~~sh
python3 -B check.py
python3 -B screen.py demo
~~~

The [certificate](check.py) uses [validated integration](integrate.py) and the earlier [rational Fermi checker](heat_intervals.py). The [proof log](check.log) gives the panel counts and the pivots for the two symmetry subspaces. The [screen log](screen.log) checks all three deliberate mixer faults.

The following are optional numerical diagnostics. Use NumPy 2.3.5 and SciPy 1.17.0. Touchstone readback also uses scikit-rf 2.3.0. Choose a fresh output directory.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B simulate.py
OPENBLAS_NUM_THREADS=1 python3 -B challenge.py
python3 -B targets.py /tmp/probe-bank-targets
python3 -B readback.py /tmp/probe-bank-targets
OPENBLAS_NUM_THREADS=1 python3 -B audit.py . /tmp/probe-bank-targets
python3 -B build.py
~~~

The [full simulation](simulate.log) covers 72 disturbed equilibria. The [directed tests](challenge.log) target four preconditioned balance rows and the two outputs, then check the full physical Jacobian and stability numerically. The [readback](targets.log) checks 2,502 sample matrices. An [independent reconstruction](audit.log) uses direct polynomials for every complex matrix entry and finite differences of the full Jacobian at the reference states. Rebuilding the papers needs Pandoc and pdfLaTeX. AI-assisted mathematical work for independent review.
