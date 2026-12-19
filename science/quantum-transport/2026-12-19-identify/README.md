# Can 19 frequencies decide a power comparison?

**19 December 2026 · Proposed computer-assisted results**

[One-page brief](brief.pdf) · [Proof](identify.md) ([PDF](identify.pdf)) · [CSV reader](assess.py) · [Adversarial tests](adverse.py)

A power-only sweep can certify opposite results near two [absorption examples](../2026-12-19-absorption/). The test allows an unknown reciprocal rational inner network with no prescribed pole positions, linewidths or damping spectrum. It requires **independent evidence of a full determinant degree at most six**. It also requires every hidden channel to terminate on the same cold electrical and thermal bus.

At each of 19 specified frequencies, measure reflected power at H, A and B and transmitted power for HA, HB and AB. Compare all 114 power fractions with one reference. Count the absolute error of each measurement **plus** its distance from the target. The following limits suffice, in parts per million of incident power.

| Reference | Point limit | Centered band limit | Gross power | Hot heat |
|:---|---:|---:|:---|:---|
| [2 · Absorbing](synthetic2.csv) | 40 | 25 | .31416 to .31610 | 1.51566 to 1.51892 |
| [3 · Reflecting](synthetic3.csv) | 100 | 75 | .33041 to .34671 | 1.46802 to 1.49511 |

Each accepted law has exactly one positive-temperature equilibrium. The direct maximum is .3163467 at hot heat 1.5209251. Row 2 loses even at its actual heat. Row 3 gains over 4.3% after a .1% electrical draw, .0001 fixed electrical charge and .0004 added heat, assuming these charges leave the operating state unchanged. A failed screen is inconclusive.

The proof controls a common denominator through two-by-two scattering minors and then bounds interpolation error on the full energy line. A separate [global state calculation](global_state.py) proves uniqueness for the whole [absorption crossover family](../2026-12-19-absorption/crossover.md) and nearby spectra. That part needs no order cap.

## Where the test can fail

* With only the two exact candidates, one hot reflection reading at .001 absolute uncertainty distinguishes them. With an unknown degree-six law, even .000286 uncertainty can leave opposite verdicts consistent with all six central traces at every energy.
* Without an order cap, higher-degree devices can match **all complex scattering amplitudes exactly** at every sampled point while giving the opposite power verdict. This construction applies to any finite point grid.
* The tolerance includes fabrication departure. Shifting all three resonance centers by .0001 in shifted energy changes one measured power by more than .0002. It fails both screens. A fit to these data cannot establish an upper order bound.
* The centered band test requires normalized averages of powers with mean at each grid point and support within .0007 of it. At an illustrative 100 MHz per energy unit, this is a 70 kHz half-width. The shift example corresponds to 10 kHz. The [proof](identify.md) also treats known asymmetric apertures.

The operating assumptions include one hot mode at temperature 2, two floating Fermi probes, a cold bus at temperature 1 and bias 1.538, fixed .025 thermal conductances on HB, AB and AC, and one static scattering law. Neither a successful RF sweep nor the CSV reader validates these assumptions. The examples are synthetic. No hardware or measurement performance is claimed.

## Replay

Use Python 3.11 or later with assertions enabled. The [thermal](thermal.txt), [global state](global_state.txt) and [band](band.txt) certificates and the reader use the standard library. Keep the absorption, three-pole and matched-heat studies in the neighboring directories. For a separate copy set ABSORPTION to the absorption directory and TRANSPORT_ROOT to the parent of the other two.

~~~sh
python3 -B split_test.py
python3 -B reader_test.py
python3 -B thermal.py
python3 -B global_state.py
python3 -B band.py
python3 -B assess.py symmetric --csv synthetic2.csv
python3 -B assess.py point --csv synthetic3.csv
~~~

The [reader checks](reader_test.py) cover both apertures, exact boundaries, reordered and malformed data, and 456 individual perturbations of the synthetic inputs. A separate [subdivision test](split_test.py) checks all 19 degree-18 homogeneous basis terms and evaluates the interpolation bound at all 320 interval endpoints and midpoints.

Use the example CSV header exactly. The final column bounds the absolute uncertainty of every fraction on that line. The reader accepts the slightly sharper centered rule in Section 4 of the proof. Its decision is conditional on all model and measurement assumptions. The [full-matrix diagnostic](adverse.txt) requires NumPy and SciPy. Optional document builds use Pandoc with LaTeX and Matplotlib.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B adverse.py
pandoc identify.md -o identify.pdf
MPLBACKEND=Agg python3 -B brief.py
~~~

AI-assisted research for independent review.
