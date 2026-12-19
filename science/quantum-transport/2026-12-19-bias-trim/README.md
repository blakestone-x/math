# Four probes at equal heat with bounded losses

**19 December 2026 · Proposed computer-assisted design and calibration result**

[One-page brief](brief.pdf) · [Two-reading method](adjustment.md) ([PDF](adjustment.pdf)) · [Paper](compact.md) ([PDF](compact.pdf)) · [Exact settings](inputs.json) · [Certificate](check.py) · [Bias adjustment](trim.py) · [Through test](screen.py)

A passive six-port circuit with four floating probes exceeds **0.37585 net power** at the direct engine's maximum-power heat. The [two-probe ideal ceiling](../2026-12-19-three-probe-separation/README.md) is 0.37530. The comparison includes unequal mixers, independent pole and phase errors, transmission suppression, extra paths, thermal leaks, electrical charges and added heat.

| Row | Probes | Nominal poles, distinct / determinant | Suppression | Matched net power above | Gain above |
|:--|--:|--:|--:|--:|--:|
| A | 6 | 6 / 16 | 0.2% | 0.37589 | 18.82% |
| B | 6 | 7 / 19 | 0.4% | 0.37738 | 19.29% |
| C | 4 | 8 / 19 | 0.2% | 0.37585 | 18.81% |

All terminals have one mode. Temperatures are 2 and 1, $k_B=h_{\rm Planck}=1$, direct power $P_*=0.316346711370\ldots$ and heat $Q_*=1.520925068455\ldots$. For each allowed disturbance one bias matches total heat exactly on the certified equilibrium branch. This is a local result. The dynamics require a positive-definite capacity law.

The [earlier twelve-probe filters](../2026-12-19-probe-banks/README.md) used 21 distinct nominal poles and determinant degree 44. Here every pole of the middle filter has the same nominal location as a pole in another filter. Independent copies may drift apart. Row C needs only one dark channel pair and two balanced two-way mixers. Row A minimizes the pole counts among these examples, while B allows larger errors. On the illustrative RF scale the narrowest half-width in B is 10.9614 MHz, with a permitted shift of about 5.48 kHz.

## Two readings for A and C, three for B

The [shorter method](adjustment.md) uses two readings on A or C and three on B. It exploits the size of each discrepancy. For C the heat error can be as large as 0.00026 per reading. With setting error at most 0.00001 the last bias command keeps total heat strictly below the reference by less than 0.0007 and net power above 0.37580. The intermediate measurements may exceed the final heat cap. All spectra, leaks and charges must be static, and the probes must settle on the certified branch. A [through-power test](one_tone.py) rejects center shifts of 1% through 70% of the narrowest routing pole’s half-width under the stated assumptions. It allows absolute reading error 0.00235 for C. The model requires a common direction of displacement across any mixture.

~~~sh
python3 -B feedback.py C
python3 -B feedback.py C 0.0004
python3 -B feedback.py C 0.0004 -0.00029
python3 -B one_tone.py C 0.510 0.00235
~~~

These inputs are synthetic. Each feedback call uses the chronological list of measured differences in total heat relative to the reference. The through test is separate from the heat adjustment.

### Alternative using only signs and thresholds

The [bias tool](trim.py) starts at the center of the certified interval. Move both lead potentials in the stated ratio, let all probes settle and enter the measured difference $Q_{\rm total}-Q_*$ after each setting. Supply readings in chronological order. For example, the first two calls for a simulated positive reading would be

~~~sh
python3 -B trim.py C
python3 -B trim.py C 0.0004
~~~

With absolute heat error at most 0.0001 and common bias setting error at most 0.00001 the final command keeps heat within 0.0007 below the cap and net power **above 0.37580**. These estimates require static spectra, leaks and costs throughout adjustment and settling on the specified branch.

The [two-port test](screen.py) can reject an out-of-model response using one H-to-C power fraction with all unused ports matched. Use the 4 kHz band in Section 6. In C, on the illustrative RF scale, its center is 5.026460 GHz. A reading 0.510 at absolute error 0.001 rejects. A reading 0.500 is inconclusive.

Transmission suppression returns probability to the input. An insertion-loss measurement cannot establish that assumption. The RF map is a synthetic complex-envelope target. No experimental validation or full real-frequency synthesis is implied.

## Replay

Use standard-library Python 3.11 or later with assertions enabled.

~~~sh
python3 -B check.py
python3 -B feedback.py test
python3 -B one_tone.py test
python3 -B trim.py test
python3 -B screen.py test
~~~

The [certificate log](check.log) verifies individual balances, local stability at fixed bias, strict monotonicity of hot heat and net power bounds. It uses [validated integration](integrate.py) and the [rational benchmark](heat_intervals.py). The [calibration log](trim.log) checks all decision paths. The [through-test log](screen.log) checks a deliberate fault of either sign on each circuit.

The optional [full-matrix simulation](calibrate.py) uses [physical amplitudes](amplitudes.py), NumPy 2.3.5 and SciPy 1.17.0. Its [log](calibrate.log) covers 72 disturbed trials. Rebuilding the PDF uses Pandoc and pdfLaTeX.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B calibrate.py
python3 -B build.py
~~~

AI-assisted mathematical research for independent review.

## Synthetic RF targets and short calibration replay

Use Python 3.11+, NumPy, SciPy, scikit-rf 2.3.0 and an empty output directory. The [exporter](targets.py) produces the nominal 50-ohm A and B eight-port and C six-port Touchstone matrices, with the receiving port first and conjugation for the engineering time convention. Port order is H, all A probes, all B probes, C. Frequencies include five test points within the narrow band on each row. The port names are independent of the row labels.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B adversarial.py
python3 -B targets.py /tmp/compact-ports
python3 -B readback.py /tmp/compact-ports
~~~

The [reader](readback.py) checks the ports, unitarity and independent phase-difference predictions over [1,600 sampled frequencies](targets.log). The [second simulation](adversarial.py) applies the shorter policy over 36 additional disturbed cases with [opposed signs of reading and bias errors](adversarial.log). These diagnostics supplement the [feedback proof log](feedback.log) and [single-band certificate](one_tone.log). Use **pandoc adjustment.md --pdf-engine=pdflatex -o adjustment.pdf** to rebuild the addendum and pdfLaTeX for the [brief](brief.tex).
