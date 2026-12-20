# Can voltage alone select a persistent current?

**Follow-up of 20 December.** A [complete trajectory enclosure](../2026-12-20-switching/README.md) proves indefinite repeated switching for the longer reset of 10,000. The shorter reset and controls below keep their original numerical status.

[One-page protocol](brief.pdf) · [Paper](paper.pdf) · [Proof and simulation details](pulse.md) · [Fixed circuit](../2026-12-20-equal/binary.md)

**Proposed local theorem and numerical experiment.** Two broad resonances, four one-mode terminals, two floating Fermi probes and fixed temperatures 2 and 1. At the same holding bias 13, the model has two locally attracting currents near −0.05742142 and −0.25492683. Both consume power. The larger magnitude is about 4.44 times the smaller. Both probe potentials and temperatures can go outside the ranges set by the leads.

For the phase-shifted circuit the simultaneous balance equations have nondegenerate local folds at biases in (12.9508413876, 12.9508413877) and (13.8793472667, 13.8793472668). These bounds come from interval calculations. The [attraction test](capture.txt) certifies a neighborhood of each state at the holding bias. [Direct quadrature](directfold.txt) checks the fold calculations independently.

In a [simulated cycle](cycle.txt), an upward pulse to 15 sets the larger current magnitude and a downward pulse to 9 resets the smaller one. Shorter controls preserve the prior state. The pulses and long dwell times are specified in the [protocol](pulse.md). Neither the repeated switching nor the connection between the two folds is proved by local certificates. Validated integration through one complete cycle is the next test. Long dwell times, high internal temperatures, unknown losses and power consumption limit an immediate application.

## Reproduce

Keep the adjacent [equilibrium](../2026-12-20-equal/README.md) and [interval arithmetic](../2026-12-19-nine-poles/README.md) folders. Use Python 3 with assertions enabled, NumPy and SciPy. The first two tests use the standard library. Rebuilding documents requires Pandoc, pdfLaTeX and TikZ.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B folds.py
python3 -B capture.py
python3 -B directfold.py
python3 -B cycle.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

Compare the [fold](folds.txt), [capture](capture.txt), [quadrature](directfold.txt) and [cycle](cycle.txt) transcripts. The last two use floating point and may vary in the last digits. The circuit extends the [simultaneous floating-probe results](../2026-12-19-bistability/README.md). This AI-assisted draft proposes a model test for independent review. No measurement or priority claim is made.
