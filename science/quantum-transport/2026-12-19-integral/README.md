# Three power averages certify a gain without counting poles

**19 December 2026 · Proposed computer-assisted theorem**

[One-page brief](brief.pdf) · [Proof](integrated.md) ([PDF](integrated.pdf)) · [Illumination profiles](weights.csv) · [CSV reader](readout.py)

A small set of integrated power readings can certify that a two-probe engine beats the best direct elastic engine. **No pole count, linewidth floor or known background is required.** The proof covers arbitrary measurable reciprocal routing, including extra modes sharing the same cold electrical and thermal bus. Every passing device has a unique balanced state among all finite positive probe temperatures and all real probe potentials.

## What to measure

Use two drives and two monitored outputs. The target pairing changes on a single band of shifted energy. Drive B and C separately, splitting each prescribed incident power spectrum into that band and its complement. Count the power missing from the desired output in each part, including the absolute measurement uncertainty.

| Drive | Inside [.65, 10] | Outside [.65, 10] |
|:---|:---|:---|
| B | Detect A | Detect H |
| C | Detect H | Detect A |

**Four readings** suffice with a single combined profile and an upper missed fraction of .00113. The **12-reading** version uses three profiles and permits a larger deficit. Each score is the weighted average of four missed fractions.

| Largest of three upper scores | Net power above the direct maximum |
|---:|---:|
| .0023 | 1.11% |
| .0015 | 3.92% |
| .0010 | 5.53% |
| .0005 | 7.04% |

The certificate uses integrals of power under known incident profiles. Each row of the [profile table](weights.csv) covers a whole energy interval. A reading at its center is insufficient. [Earlier point tests](../2026-12-19-identify/) controlled the order separately.

## Accuracy and failure tests

An explicit reciprocal rational device with at most 14 distinct pole locations passes the three-profile test for every set of readings with absolute errors at most **.001 per reading**. This includes up to .00005 transfer to cold auxiliary modes and a common translation up to .0005 in shifted energy. The [witness calculation](witness.py) includes the full adverse measurement bias and the additional allowance for calibration uncertainty. The four-reading option allows .00047 absolute errors with the same example.

A [counterexample](adverse.py) puts a limit on this method. At missed fraction .0049, two reciprocal devices can agree on all the desired transmissions, even at every energy, and have balanced operations with opposite power decisions. One reflects the missing power. The other sends it to the auxiliary cold modes.

The comparison fixes one hot mode at temperature 2, one common cold bus at temperature 1 and bias 1.62, two floating Fermi probes and thermal conductances .025 on HB, AB and AC. It charges .1% of power plus .0001 fixed load and .0004 extra heat at unchanged equilibrium. Total heat stays below the direct maximum-power budget. The engine law must be fixed during measurement and operation. The readings cannot verify the thermal model, reciprocity, calibration or state independence. A failed screen is inconclusive.

## Replay

The [global equilibrium](verify.txt), [outputs](local.txt), [rational witnesses](witness.txt) and [counterexample](adverse.txt) use Python 3.11 or later with assertions enabled and the standard library. Keep the matched-heat study in its sibling directory or set TRANSPORT_ROOT to the parent of that directory. The first command regenerates the exact stepped profiles.

~~~sh
python3 -B weights.py
python3 -B verify.py
python3 -B local.py
python3 -B witness.py
python3 -B adverse.py
python3 -B readout.py synthetic_three.csv
python3 -B readout.py synthetic_single.csv
~~~

The reader accepts [12](synthetic_three.csv) or [four](synthetic_single.csv) calibrated fractions. Each detected fraction and absolute error are relative to the incident power in that setting. The [optional simulation](simulate.py) uses NumPy and SciPy to regenerate the example files and exercise rejection. The document builds use Matplotlib, Pandoc and LaTeX.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B simulate.py
MPLBACKEND=Agg python3 -B brief.py
pandoc integrated.md -o integrated.pdf
~~~

Synthetic examples only. No hardware performance has been demonstrated. AI-assisted research for independent review.
