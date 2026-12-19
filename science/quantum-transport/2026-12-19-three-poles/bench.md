# Challenging the three-pole design on one sweep

**A proposed test with synthetic inputs.** An RF network can test the routing law and calibration. Electronic heat-to-power conversion and reservoir equilibration require separate measurements.

## Reference targets

Choose a new output directory. Run from here with Python 3.11 or newer and NumPy and SciPy for the exporter. The screen uses only the standard library.

~~~sh
python3 -B rf.py targets
python3 -B screen.py --self-test
python3 -B screen.py synthetic.csv
~~~

The exporter adapts the [earlier bench workflow](../2026-12-19-few-poles/bench.md). It creates a simulated Touchstone file and a pole table for each design. Filenames use distinct pole count followed by bias in thousandths. The port order is H, A, B, C with 50-ohm reference impedances. The amplitudes use the positive time-exponential convention. We chose $f=5\,\mathrm{GHz}+100\,\mathrm{MHz}\,x$ on 3.4 to 6.6 GHz for comparison with the earlier targets. This is a complex band response. A real circuit also needs negative-frequency symmetry, possibly more components, and a loss budget. The table entries are model parameters.

For row 0, use ideal-3-1561.s4p and features-3-1561.csv. The three pole centers and half-widths are approximately as follows.

| Branch | Center (MHz) | Half-width (MHz) | Each coordinate may move by (MHz) |
|---|---:|---:|---:|
| + | 5626.576 | 490.117 | 4.901 |
| − | 5142.815 | 193.141 | 1.931 |
| + | 5072.600 | 40.222 | 0.402 |

Allow for the nominal pole disk radius of 0.1 Hz and the measurement uncertainty before comparing. Offsets are fixed across energy. Phase biases are bounded by 0.01 radians per branch, with additional centered noise up to 0.01 radians root mean square. Probe parameters must be independent of phase fluctuations in the stationary average. Fitting a different center at every frequency would defeat the test.

## A targeted falsifier

In rows 0 and 1, every ideal, perturbed or noise-averaged gate obeys

$$
 t_{HB}=t_{AC}=1-t_{HC}=1-t_{AB}=s_\mathrm{eff},\qquad
 t_{HA}=t_{BC}=0
$$

before the final absolute tolerance $\epsilon=10^{-5}$. A pair asymmetry of more than $2\epsilon$ between $HB$ and $AC$, resolved with simultaneous error bounds, falsifies the envelope without estimating any pole. The synthetic sweep B uses two measured fractions separated by $4\cdot10^{-5}$, each with bound $2\cdot10^{-6}$. Both could look plausible separately. Together they fail.

For a coarse additional test bound the half-angle displacement by $L=\rho+3(3/2)\rho/(1-\rho)$. The phase derivatives of one pole in center and width have magnitudes at most $2/b$ and $1/b$, where $b$ is the half-width. Integrate along a straight segment and divide by two for the half-angle. Thus with nominal power $s$,

$$
 |s_\mathrm{eff}-s|\le 2\sqrt{s(1-s)}\,L+L^2+\sigma^2 .
$$

The script uses rational arithmetic with an upward bound on the square root. At each frequency it intersects the allowed intervals for one common $s_\mathrm{eff}$. It checks $HA,BC$ against the residual limit separately. The intervals include the supplied measurement uncertainty and the final residual error. A missing pair is unconstrained. Multiple readings of the same unordered pair within a sweep must overlap before the residual allowance.

## Measurement procedure

1. Start with through, isolation and reflection standards. Freeze the gain and frequency calibration and de-embed to fixed reference planes. Measure both directions of all six pairs and the reflected powers. A fraction $10^{-5}$ is −50 dB. Testing a difference of a few parts in $10^5$ between two large transmissions requires accurate absolute power calibration too.
2. Fit the resonances and static phases on one sweep. Hold out a full sweep after thermal cycling. Apply the same uncertainty model and keep the unnormalized readings. Record a calibration check if a reading's entire interval lies outside $[0,1]$. For statistical simultaneous coverage use a validated joint uncertainty bound. Individual standard errors alone are insufficient.
3. Follow [synthetic.csv](synthetic.csv) with one row per reading. Use the same sweep label only when the effective device and calibration are common. The script treats frequency as exact. Include its propagated uncertainty in the absolute bounds or mark the check inconclusive.
4. The synthetic results are a compatible sweep A, rejection by shared routing for B, leakage for C, and an excessive shift for D. Passing these necessary checks cannot certify a continuum of frequencies, actual pole errors, absence of dissipation or delivered power. Check unitarity, reciprocity, phase noise and total loss separately.

The exporter read back all six serialized ideal files on 11,722 frequency points in total. The largest absolute entry of $S S^\dagger-I$ was below $2\cdot10^{-14}$. These results test file generation only.
