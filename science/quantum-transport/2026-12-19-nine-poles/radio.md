# Synthetic radio-frequency targets for the directional four-ports

The [exporter](radio.py) writes three ideal Touchstone 1.x files named **degree9.s4p**, **degree11.s4p** and **degree13.s4p**. Each is a complex-envelope target computed from the corresponding [nine](degree9.json), [eleven](degree11.json) or [thirteen](degree13.json) pole data. The files contain no experimental measurements.

## Convention

Use the fixed coordinate $x=E-2v_0$ from [the device proof](design.md) and the illustrative positive affine frequency map
$$
                     \nu=(5\,\mathrm{GHz})+(100\,\mathrm{MHz})\,x .
$$
The 961 equally spaced points from $x=-8$ to $16$ have spacing $0.025$, giving 4.2 to 6.6 GHz in steps of 2.5 MHz. Four additional points supplement the existing point at $x=0.5$. Thus each file has 965 frequencies including five samples at offsets $-1000,-500,0,500,1000$ Hz from 5.05 GHz.

All four ports have 50-ohm reference impedance, in order $H,A,B,C$. At each frequency the rows identify receiving ports and columns identify driven ports. Each real-imaginary pair represents one **complex amplitude**. The exporter conjugates the entire scattering matrix for the engineering convention $\exp(+\mathrm j\omega t)$. It does not transpose it. The nominal targets correspond to zero return disturbance. Additional uniform return in the test below is an incoherent mixture of power fractions.

## Replay

Run next to the integer design files and [certify.py](certify.py) with Python 3.11 or later and assertions enabled. Choose an output directory with no preexisting degree targets.

~~~sh
python3 -B radio.py targets
python3 -B radio.py targets --read-only --skrf
~~~

The first command uses the standard library and also reads the files back. The second adds an independent scikit-rf parser, tested with version 2.3.0. The [record](radio.txt) includes SHA-256 file digests. One can generate and run both checks at once by adding **--skrf** to the first command.

At each listed frequency the exporter evaluates the Gaussian-integer matrix recurrence directly, divides by its common denominator and rounds each real and imaginary part to 16 places after the decimal point. The decimal reader checks all coordinates to half a final unit or better against the rational values and checks complex row orthogonality including diagonal norms. The largest absolute row Gram error is below $10^{-15}$. At all 965 points a separate evaluation via **certify.build** agrees exactly in squared amplitude before rounding for the nine off-diagonal entries used in the thermal integrals. The library readback checks the port labels, impedances, frequencies, unitarity and every complex amplitude.

## A check at 5.05 GHz

With the other ports matched, drive $A$ and measure received power at $C$. Then drive $C$ and measure at $A$. Use linear power fractions relative to the incident power. The first two columns after degree are the ideal predictions at the center. The final two are conservative bounds on readings with the errors specified below.

| Degree | $A\to C$ center | $C\to A$ center | Forward above | Reverse below |
|--:|--:|--:|--:|--:|
| 9 | 0.8871357651 | 0.0045295377 | 0.876761 | 0.006038 |
| 11 | 0.8957606053 | 0.0004500586 | 0.884989 | 0.002273 |
| 13 | 0.9876504173 | 0.0003171603 | 0.975822 | 0.002279 |

Allow an absolute reading error at most 0.001, a common uniform self-return probability of at most 1%, and any nonnegative frequency averaging of mass one supported on **5.05 GHz plus or minus 1 kHz**, including frequency uncertainty. In particular a forward reading at or below 0.875 or reverse reading at or above 0.007 rejects the model for any of the three designs.

The continuous-band guarantee uses the delay bound from Section 1 of the device proof. Set $d=10^{-5}\sum_j4/\gamma_j$. Each power fraction changes by at most $d$ from the center throughout the band. Thus the lower forward bound is $0.99(T_{CA}(1/2)-d)-0.001$, and the upper reverse bound is $T_{AC}(1/2)+d+0.001$. The values in the table round outwards. Interpolation between file samples is unnecessary.

A passing test does not verify the heat-engine performance. These synthetic positive-frequency targets supply neither a full real-frequency circuit model nor measurements of reservoir equilibration. The return allowance for this rejection test exceeds the [thresholds for power advantage](cutoff.md). The source and detector calibration, loading of the unused ports and the absence of additional loss paths require separate experimental control.
