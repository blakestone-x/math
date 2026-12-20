# Phase improves prediction of current changes on one molecular junction

**Retrospective, noncommercial research check.** On 110 held-out gate sweeps from one published device, a two-parameter calibration using the recorded phase reduced mean absolute error in DC current changes by **39.25%** relative to an equally calibrated magnitude-only predictor. It won in all five held-out gate blocks and all three secondary bias windows. The measured target and the input are different channels recorded at the same time. Errors can be correlated. No new measurements, traceable calibration, heat measurement, waveform test, device approval or estimate of performance on another instrument follows.

## Why test this

A large correlation can hide a bad calibration. Integrating the published conductance magnitude over the bias sweep gave a Pearson correlation of 0.99716 with the measured current change, yet missed it by 1.691 pA on average. A lock-in amplifier reports an amplitude and a phase. The signed projection of that response is a plausible way to remove a signal that is out of phase with the electrical drive. The projection is standard instrument physics [3]. This study tests its usefulness on a specific archive, with an equally flexible magnitude comparator, held-out gate blocks and deliberately corrupted controls.

## Data and split

The source is Hsu and Gehring's [4TU archive, version 2](https://doi.org/10.4121/13264931.v2) [1], specifically the July 2019 data behind Figures 2 and 3 of Gehring et al. [2]. The study uses 31,724 recorded bias points in 308 sweeps of 103 points each. It does not use the separate Figure 4 temperature sweep. The paper's double-modulation methods describe a simultaneous DC readout and a 100 µV AC bias excitation for the conductance measurement. The bias grid spans about −5 to +5 mV. These are bias and gate sweeps, not a time series of stationary fluctuations.

Sort by ascending gate voltage and bias. Choose 22-gate blocks in order, numbered 0 through 13. Set aside blocks 1, 4, 7, 10 and 13. Fit on the remaining 198 sweeps. We set the split and primary metric before quantitative exploration of the records for this analysis. Development included signed and unsigned projections, fits with a quadrature term, bias-dependent coefficients, robust loss and registration shifts. We locked the predictor and validation comparisons on the development data before computing held-out scores. See the [initial protocol](protocol.md) and [locked choices](locked.md). This is a local analysis record. It has no external preregistration. The analysts had access to the archive, its script and example rows, and nearby gates can be strongly correlated.

## Transform and calibration

All column numbers are one-based. Use column 4 directly in mV and multiply column 11 in nA by 1,000 to obtain DC current in pA. Column 9 is labelled in nA in the header. The supplied plotting script treats its numbers as µS, so we multiply by 1,000 to obtain $R$ in nS. The code checks this against column 7, the current magnitude in nA. Dividing column 7 by 0.0001 V gives the same nS numbers within numerical precision. The two columns supply one amplitude observation. Column 8 gives phase $\phi$ in degrees.

Use the signed input $X=-R\cos(\pi\phi/180)$, adopting the sign present in this archive. Both the projection and the sign are empirical choices subject to instrument conventions. The comparator is $X=R$. Define $D(f)$ as the mean of the last ten samples minus the mean of the first ten. For each gate $i$ integrate $X_i$ by cumulative trapezoids on the recorded voltage axis $v$, then fit

$$
Y_i = D(I_{\mathrm{DC},i}), \qquad
\widehat Y_i = a D\left(\int^v X_i(u)\,du\right)+b D(v).
$$

One nS times one mV gives one pA. The same global coefficients apply to every gate and to every secondary window, with the corresponding voltage span. Least squares on the 198 development contrasts gave $a=1.175942517$ and $b=-0.019493745$ nS for the signed predictor. The magnitude predictor had $a=1.468286709$ and $b=-0.402438506$ nS. These are predictive coefficients. The data cannot distinguish an absolute gain error from an error in the DC channel, unmodeled broadening or phase response. Squaring a projection or discarding negative samples would change the test.

## Held-out results

| Predictor | Mean absolute error, pA | RMS error, pA |
|---|---:|---:|
| Zero change | 4.228454 | 6.215204 |
| Mean development change | 4.239054 | 4.628105 |
| Linear interpolation of nearby development DC contrasts | 0.360908 | 0.509328 |
| Recorded magnitude alone | 1.690815 | 1.896961 |
| Magnitude and fitted gain | 1.690643 | 1.901770 |
| Magnitude, gain and offset | 0.270818 | 0.344465 |
| Signed projection alone | 0.571584 | 0.800645 |
| Signed projection and fitted gain | 0.209317 | 0.268497 |
| **Signed projection, gain and offset** | **0.164510** | **0.249091** |

The signed fit had mean bias +0.031171 pA. Its mean absolute errors by held-out block were 0.0876, 0.2105, 0.2974, 0.1578 and 0.0693 pA. In the first 52, last 52 and central 51 bias samples, its errors were 0.1000, 0.1401 and 0.1188 pA respectively, compared with 0.1977, 0.1953 and 0.1733 pA for the magnitude fit. The [full output](results.txt) includes every comparison. Gate interpolation uses the closest development gate for extrapolation. The magnitude-alone comparator replicates the script's scaling and adds our integration step. We make no claim that the original authors used that comparator or that their data are faulty.

### What the alarm missed

Leave out each development block in turn, refit on the other eight and calculate its mean absolute error. Freeze the worst such error, 0.367541 pA, as a review threshold for a 22-gate block. Use the full development fit to score each test block. Alter the derivative inputs only for the artificial stress tests.

| Input condition | Blocks above threshold out of five |
|---|---:|
| Original archive | 0 |
| Reversed sign or 90 degree rotation | 5 each |
| Multiply by 1,000 or divide by 1,000 | 5 and 4 |
| Gain −10% or +10% | 2 each |
| Bias index −3 or +3 | 2 and 3 |
| Gate index −2 or +2 | 1 each |
| Phase −5 or +5 degrees | 0 and 1 |

Shifted inputs use constant edge continuation. Gate shifts stay within the test block. Many small injected errors passed unnoticed. A quiet block is inconclusive. Zero alerts on five original blocks cannot establish a general false-positive rate. The experiment leaves open whether relative phase and gain are transferable across cooldowns.

## Post-hoc finite-excitation check

Averaging a DC response under sinusoidal drive and measuring its first harmonic blur the current differently. Let $I(v)$ be a smooth quasistatic current and $h$ the peak modulation amplitude. For $|x|<h$, put

$$
A_h(x)=\frac1{\pi\sqrt{h^2-x^2}}, \qquad
H_h(x)=\frac{2\sqrt{h^2-x^2}}{\pi h^2}
$$

and set both kernels to zero outside the interval. If the response depends only on the instantaneous bias, averaging $I(v+h\cos t)$ gives $J=A_h*I$. The in-phase harmonic normalized as $2\langle I(v+h\cos t)\cos t\rangle/h$ gives $G=H_h*I'$ by integration by parts. Thus $A_h*G=(H_h*J)'$. This identity compares measured channels without deconvolution. A finite modulation and a simultaneous heater can depart from this simple one-tone model. It presumes the other excitation can be averaged independently and that the detector responds without memory.

[amplitude.py](amplitude.py) convolves piecewise-linear interpolants using analytic kernel masses and first moments. It then applies the trapezoidal test with two points discarded at each end to avoid extrapolation. Each candidate uses its own refit on the development gates. For peak amplitudes 0, 100 and 141.4 µV, the signed errors were 0.14962, 0.14908 and 0.14983 pA versus magnitude errors 0.27277, 0.26989 and 0.26879 pA. The latter two amplitudes cover treating 100 µV as peak or RMS. See [output](amplitude.txt). These are post-hoc sensitivity tests on a different, trimmed contrast. They do not establish which amplitude convention applied.

## Reproduce

Use Python 3.11 or later, standard library only. Download the unchanged [4TU v2 ZIP](https://data.4tu.nl/ndownloader/items/ac871c39-3fa4-4e9d-a710-616d98595903/versions/2). Each program accepts that archive or the original Figure 2 data file. It verifies the SHA-256 digest of the numerical file before analysis.

```sh
python3 -B check.py /path/to/archive.zip --training-only
python3 -B check.py /path/to/archive.zip
python3 -B amplitude.py /path/to/archive.zip
```

## Sources and permitted scope

1. C. Hsu and P. Gehring (2021). [Supplementary data for Complete mapping of the thermoelectric properties of a single molecule](https://doi.org/10.4121/13264931.v2), 4TU.ResearchData, version 2, [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/). This retrospective exercise is for noncommercial research only. No raw data are bundled. We sorted, rescaled, projected, integrated and fit the measurements, then altered copies for the stated stress tests. Preserve the source attribution and terms for derived material. The original authors have not endorsed this analysis.
2. P. Gehring et al. (2021). [Complete mapping of the thermoelectric properties of a single molecule](https://doi.org/10.1038/s41565-021-00859-7), Nature Nanotechnology 16, 426–430. See the [author manuscript](https://pure.hw.ac.uk/ws/portalfiles/portal/43337237/thermoelectric_paper_aam.pdf), Figure 2 and double-modulation methods.
3. Stanford Research Systems. [About lock-in amplifiers](https://thinksrs.com/downloads/pdfs/applicationnotes/Lock-In%20Basics.pdf), dual-phase detection. The basic projection formula is established practice. This comparison evaluates an empirical predictive choice on a particular recorded dataset.
