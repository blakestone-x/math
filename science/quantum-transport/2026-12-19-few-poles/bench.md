# A bench test for the reciprocal routing

**Simulated reference, 19 December 2026.** This is a test of routing laws and of the measurement floor. A microwave sweep cannot measure the predicted electronic power. The frequency map is a proposed lab convention. It is not a conversion from electron energy to photon frequency.

## Generate reference files

Run from this directory with Python 3.11 or newer, NumPy and SciPy. Choose a fresh output folder. The code writes or replaces three ideal Touchstone files and three tables there. The independent 120-case check additionally needs mpmath.

~~~sh
python3 -B rf.py /tmp/quantum-targets
python3 -B screen.py --self-test
python3 -B screen.py synthetic.csv
OPENBLAS_NUM_THREADS=1 python3 -B stress.py
~~~

[The exporter](rf.py) maps $x$ to $f=5\,\mathrm{GHz}+100\,\mathrm{MHz}\,x$. Each ideal-N.s4p is a simulated 50-ohm four-port over 3.4–6.6 GHz. The port order is **H, A, B, C**. The file uses real and imaginary parts with the scattering amplitudes conjugated to the positive time-exponential convention. It describes a complex band response only. A real broadband physical circuit needs suitable negative-frequency symmetry and may require additional components. The samples cluster near narrow resonances. No interpolation between samples is certified.

The feature tables list the filter and eigenchannel, center frequency, half-width, illustrative Model II drift allowance per coordinate and disk radius for the nominal pole. The [disk check](poles.py) is repeated at a scaled radius $10^{-9}$, equivalent to 0.1 Hz. The drift allowance is an error relative to the true nominal pole. Allow for the disk and instrument uncertainty before comparing. A center outside the sweep or a broad linewidth cannot be inferred reliably from this table's sweep alone. It may require a separate branch measurement.

| Design | Narrowest half-width | Allowed center or width drift on that pole | Number of sampled frequencies |
|---:|---:|---:|---:|
| 10 | 8.848 MHz | about 885 Hz | 2,774 |
| 17 | 1.260 MHz | about 126 Hz | 3,901 |
| 20 | 0.609 MHz | about 61 Hz | 4,450 |

A readback with scikit-rf 2.3.0 recovered all three files. Across the 11,125 frequency samples the largest absolute difference from the independent probability calculation in [replay.py](replay.py) was below $6\cdot10^{-12}$ and the largest entry of $S S^\dagger-I$ was below $1.7\cdot10^{-14}$. These are numerical file checks.

## Start with ten poles

1. Check the power floor and repeatability on through, reflection and isolation standards. Calibrate and de-embed to fixed reference planes. A power fraction $10^{-5}$ corresponds to −50 dB. Compare absolute probability errors, including the calibration uncertainty. If the instrument cannot resolve the exclusion threshold, record an inconclusive test.
2. Measure the six distinct pair transmissions in both directions and all four reflections. Retain the absolute normalization. Record power balance, reciprocity and phase. Fit the pole and phase parameters on a first sweep. Freeze the frequency scale and the calibration procedure. Repeat after thermal cycling and challenge the prediction on the new sweep. Evaluate losses separately if the four-port is not unitary within measurement error.
3. The [sample CSV](synthetic.csv) is a synthetic example. Give [the screen](screen.py) a comma-separated table with columns poles, frequency_Hz, pair, probability, absolute_bound. The last two columns are linear power fractions with a nonnegative **absolute uncertainty bound**. Use a simultaneous bound if reporting exclusions across many readings. A standard deviation alone is inadequate. Port order can be reversed in the pair column.
4. For Model I, the permitted interval at each point is $[0.98t^0-\epsilon,t^0+\epsilon]$ clipped to $[0,1]$. The screen computes $t^0$ by rational arithmetic on the input decimals. Disjoint intervals reject this model at that point. A partial intersection is inconclusive. Containment passes that point alone. A calibrated range wholly outside physical probabilities requires a calibration check. The synthetic rows demonstrate three outcomes.
5. For Model II, challenge the fitted pole locations, widths, phase biases and centered phase variability separately. The Model I screen cannot decide Model II. A resolved H–A transmission probability above $10^{-5}$ rules out both models for the ten- and seventeen-pole designs. See [the paper](paper.md) for the separate limits for twenty poles.

A failed envelope rules out that guarantee for the device. Passing individual points does not certify an unmeasured frequency interval, an equilibrium, or delivered electrical power. For a thermal test, measure both probe balances, external voltage and current, input heat, passive leaks and control consumption independently.
