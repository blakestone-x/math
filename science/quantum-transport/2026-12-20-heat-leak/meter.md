# Can the measured heat support the current?

This small [offline checker](meter.py) is for a **steady forward two-probe bridge** with one complete lead contact per side and at most $n$ spin-resolved bridge channels. It permits passive local thermal contacts as in [the split-bath model](theorem.md). It can be used for the corresponding architecture without thermal contacts. The output is a consistency screen. A rejection pertains to the combination of readings, uncertainty budget and physical assumptions. An inconclusive outcome cannot certify a device.

Run with Python 3.11 or later and no additional dependencies.

    python3 -B meter.py limits.json
    python3 -B test_meter.py

Use the [synthetic example](limits.json) as the input schema. Provide simultaneous conservative lower limits on the positive voltage and delivered current in V and A, an upper limit on hot temperature and lower limit on cold temperature in K, an upper limit on total hot-side input in W and an integer channel ceiling. Use quoted decimal strings except for channel count. These are deterministic operating bounds. The code does no noise modeling or inference from samples. It requires fixed parameters, thermally ordered probes and positive power. Do not use it on gate sweeps as a whole, on an AC waveform, on a multi-orbital device with unverified contact counts or on a device with active auxiliary heating. The [separate two-terminal test](measured/README.md) has different assumptions. In particular it cannot silently omit new heat ports.

## Worked example

For the assumed bounds 284.3 µV, 20.4 pA, 2 K hot, 1 K cold and 12 fW hot input, a reversible check requires only 11.59944 fW. The four-channel test instead requires at least **12.17044 fW**. Even eight channels require at least 12.00326 fW. Nine channels give an inconclusive result. The difference at eight is only about 3.27 aW. The conclusion at that count is sensitive to even very small calibration changes. Test output gives floors rounded down to integer multiples of $10^{-24}$ W. A current exclusion takes priority over either listed floor.

## Derivation with SI inputs

Let $H>C$ be the two temperature bounds, $V,I$ the lower limits, $J=I/e$, $R=h/e^2$, $D=k_B(H-C)$, $B=C/(H-C)$ and $z=(eV+2hJ)/D$. Here $h$ is Planck's constant. Use the clamped crossing $x_0=(1+B)eV+(1+2B)hJ$. For $t>0$ put
$$
 f(t)=F(z+t/(1+B))-F(z+t/B).
$$
At actual fixed inputs replace the temperature endpoints by $H,C$ in the crossing proof of (2) in [the paper](theorem.md). Equivalently, at any energy above the comparison crossing both occupations have positive exponents. A hotter first lead and a colder second lead increase their difference. Using the lower bounds on current and voltage also moves the probe potentials toward each other, and lowers the comparison crossing. The actual positive-current interval starts at or above $x_0$. The same two cases in (2) therefore give, for every $r\ge0$,
$$
 J\le \frac{nD}{h}\log(1+e^{-z}),\qquad
 Q_{\mathrm{hot}}\ge (1+B)VI+(1+2B)RI^2+
 \frac{nD^2}{h}\left[r\frac{hJ}{nD}-\int_0^r(r-t)f(t)\,dt\right].
$$
The second inequality follows by multiplying the actual particle rate by $x_0+rD>0$ before substituting its lower bound. This permits arbitrary dependencies between calibration intervals. Use $r=0$ as an additional comparison. At exact inputs, clamped probes and unrestricted filters the best support is sharp in the interior of the feasible current range. Filling one band up to the $r$ giving the requested current attains equality.

A floating-point bisection suggests a nonnegative rational $r$ only. The decision uses rational arithmetic. The checker rounds exponentials outward on a $10^{-44}$ mesh. For $0\le x\le128$, evaluate $\exp(x/256)$ through degree 28 and bound the omitted tail by twice the next term, then square eight times and invert. For larger arguments use $e^{-128}<10^{-44}$. For a single Fermi factor with scaled temperature $m$, the $j$th unsigned integral term is
$$
 \frac{m(jr-m)e^{-jz}+m^2e^{-j(z+r/m)}}{j^2}.
$$
The alternating sum decreases in term magnitude by the original pointwise geometric series. The hot integral uses 65 terms for an upper bound and the subtracted cold integral 64 for a lower bound. The current capacity uses 65 terms of the logarithm series. The test can lose sensitivity near zero bias. The [test log](test_meter.txt) includes synthetic passbands evaluated separately by numerical quadrature. No measurements from the proposed engine were available.
