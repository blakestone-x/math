# When two power predictions have the same calibration scan

19 December 2026 · Proposed restricted proofs, exact examples and a synthetic holdout

[One-page explanation](brief.pdf) · [Paper](theorem.pdf) · [Editable paper](theorem.md) · [Synthetic tests](screen.md) · [Trial specification](PLAN.md) · [Counts](results.json)

## What would change a decision?

**Independent electron thermometry can matter even with perfect data.** The two explicit passive three-pole filters in the paper give identical thermally broadened conductance at every energy offset. Their optimized power coefficients are **0.940185** and **1.015516** times the best direct elastic one-mode coefficient near Carnot. They use the four-terminal reciprocal switch with two floating Fermi probes and no heat leak. Each comparison retunes the center and width at fixed efficiency. Both powers vanish quadratically with the efficiency deficit.

For those two candidates, raise the actual electron temperature by a factor between 1.8 and 2.2 without changing the spectrum. One center reading must lie in **[0.659, 0.763]** for the first candidate or **[0.520, 0.655]** for the second. The proof allows a center error of 0.05 in the given energy units and an absolute normalized conductance error of 0.03. A reading in neither interval calls the model or those tolerances into question. The two-candidate restriction is essential.

With at most two poles a whole noiseless scan cannot hide opposite answers to this specific power question, even at unknown temperature. At known temperature **nine** exact scalar readings always suffice and sometimes are necessary. A guaranteed zero high-frequency floor lowers that count to seven. The paper proves both counts for general amplitude degree and allows adaptive point selection. The proof does not promise stable inversion at finite precision.

The separate [RF screen](screen.md) therefore uses explicit nonzero tolerances on two tail coefficients. A single extra dark reading on a fresh synthetic holdout reduced false releases from 470 to zero in 10,000 cases with the modeled common offset. It did not test thermal conversion. A real bench test would need an independent reference, an uncertainty budget over the sweep, checks of the two-pole assumption and all four ports, and a separately measured heat and electrical ledger.

## Reproduction

Use Python 3.11 or newer with assertions enabled. The exact examples use only the standard library. The synthetic tests were run with Python 3.12.14 and NumPy 2.3.5. For the PDF builds use Pandoc and pdfLaTeX, plus Matplotlib 3.10.8 for the illustrated page.

```bash
python3 -B pair.py
OPENBLAS_NUM_THREADS=1 python3 -B design.py
OPENBLAS_NUM_THREADS=1 python3 -B trial.py --check results.json
OPENBLAS_NUM_THREADS=1 python3 -B brief.py
pandoc theorem.md -o theorem.pdf
```

[The exact checks](pair.py) use rational partial fractions, the Fourier identity, endpoint calculations and rigorous series tails. They also verify a distinct pair of two-pole filters with eight matching direct powers. The general arguments in the paper require mathematical review. [The illustration](brief.py) separately evaluates both convolutions numerically at 401 offsets. [The design search](design.py) and [trial code](trial.py) are synthetic. The latter validates all decisive coefficient boxes with integer arithmetic conditional on the stated model and the binary input values.

The next practical test is to interleave dark and reference readings to check for a shared offset throughout a physical sweep. The next mathematical test is to bound what an extra weak, unresolved resonance can do to the decision over a finite measurement interval. No independent laboratory, peer review or commercial validation is claimed.

## Independent comparison

Run `python3 -B crosscheck.py` with NumPy and SciPy. This numerical check integrates the logistic kernel by its quantile, then independently solves the [switch](../2026-12-19-rational-filters/README.md) moment equations. It uses one channel per terminal and no parasitic heat. With lead temperatures 2 and 1, bias approximately 3.24364 and a relative Carnot deficit budget of 0.00001, it gives 0.93796 and 1.01311 times the direct leading reference. It uses a width just inside the limiting efficiency constraint.

[Isotherm's synthetic equal-scan diagnostic](https://github.com/blakestone-x/isotherm/blob/00bf6a460ab3e279e1fa82caec34c9805d972ef7/docs/RESEARCH.md) reports +4.0673% and −6.5394% in its own fixed model. Here the opposing signs arise within the specified rational switch family. The reference and present exercises have different observation and operating models. A percentage comparison between them would be misleading.
