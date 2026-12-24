# What half the returned power can tell us about a horizon

24 December 2026 · AI-generated research draft for independent review · No formal verification or claim of priority

## The answer depends on where the matter sits

Can an observer infer a black hole’s horizon area without predicting when a pulse will return? We study a controlled experiment using one massive scalar field. At each angular degree, vary the carrier frequency until half the incident energy returns. Compare that threshold with a calculated Schwarzschild reference. The interpretation depends on what lies between the photon orbit and the horizon.

**Recovery candidate.** In a static spherical black hole exterior, suppose the highest optical barrier is unique and is the photon orbit in an inner Schwarzschild vacuum connected to the horizon. The external mass distribution can be unknown. Locate the highest frequency at which the reflected fraction is one half at each of two well-separated angular degrees. Compare their squared frequencies with computed massless Schwarzschild reference values at the same degrees. The fitted slope tends to the optical peak $U_p$, and the intercept tends to $\mu^2N_p^2$ for known rest mass $\mu>0$. Thus
$$
 A_H=\frac{16\pi}{9\mu^2}\lim\frac{\text{intercept}}{\text{slope}} .
$$
The limit increases both angular degrees. A frequency search is needed for each threshold. No physical reference wave, returned phase or time-of-flight measurement is required. The finite-duration version assumes a controllable boundary and separate power readings in two real quadratures. It does not describe a passive telescope.

**Counterexample candidate.** A unique photon sphere and conventional energy inequalities by themselves are insufficient. If prescribed anisotropic matter is allowed between that sphere and the horizon, pairs can have any fixed finite area ratio, identical electromagnetic responses and a difference in the **full complex scalar reflection** smaller than every inverse power of angular degree, uniformly over all positive frequencies at a fixed passive detector. This includes arbitrary input shapes by the operator norm bound. In these pairs even the physical area of the outer photon sphere is the same. This is an asymptotic loss of sensitivity. A massless monopole can still distinguish the horizons in the low-frequency limit of the [original study](../README.md).

The distinction is geometric. The field's mass makes the local redshift at the orbit observable through a small shift in absorbed power. Converting that redshift into horizon size requires knowing how the orbit is connected to the horizon. The counterexample retains dominant and strong energy conditions but does not establish a collisionless material realization. The recovery argument applies to any geometry meeting its stated hypotheses. Neither argument needs a dynamical stability theorem.

## Proof map

1. [One field and two thresholds](one-field.md) states the exact experiments, highest-crossing selection, calibration, quantifiers and reconstruction formula. This is the entry point for the positive theorem.
2. [Barrier transition](barrier.md) compares two potentials using a differentiable version of the inverted-oscillator transition. The derivative matters because subtracting separate leading estimates would leave an error larger than the measured shift. The locality argument controls the effect of arbitrary fixed, separated outer structure in the comparison to Schwarzschild.
3. [A passive drive](port.md) proves a finite-record reduction by energy and frequency estimates. [Shorter records](short-record.md) use duration $2(\log k)^3/s$ per trial with $k=\sqrt{\ell(\ell+1)}$ and $s=\omega/k$. Frequency averaging is built into the reference. Treating the short pulse as monochromatic is not justified at the scale of the inferred intercept.
4. [All-frequency obstruction](hidden-power.md) gives the opposing result. A multiplier controls low-energy waves throughout the forbidden interval, including the small-frequency limit. At high energy the inward logarithmic derivative at a common cut agrees to every order. An invariant of real transfer matrices prevents the shared exterior from amplifying this discrepancy. The last section gives a separately checkable extension to scattering at infinity with the massive propagation threshold handled explicitly.
5. [Prior work](prior-power.md) places these claims in the literature on scattering, absorption and inverse problems.

## Failure checks and numerical evidence

These numbers are diagnostics from simulations, not observations. They check different claims and should not be pooled into a single accuracy figure.

| Experiment | Known value | Computation |
| --- | ---: | ---: |
| Two stationary test species on Schwarzschild, degree 96, difference of squared frequencies at half power | 0.14872469 | 0.14873855 |
| Single massive field with a synthetic smooth conformal transition over radii 4 to 8, stationary degrees 192 and 384, horizon area relative to mass-one vacuum | 0.5625 | 0.56391 |
| Same transition, finite records at degrees 48 and 96, no arrival gate | 0.5625 | 0.57587 |
| Narrower transition from 3.45 to 4.92, stationary degrees 96 and 192 | 0.5625 | 0.52913 |
| Same narrower transition at 192 and 384 | 0.5625 | 0.56085 |
| Transition moved strictly inside the photon sphere, stationary 192 and 384, deliberately misapplying the vacuum formula | 0.5625 | 1.01232 |

The interior control is consistent with measuring the unmodified outer orbit. The large discrepancy from the actual horizon is the intended falsification. The narrow exterior case initially missed an absolute error target of 0.015. Going to higher degrees helped in this example. The stationary errors need not decrease monotonically. Omitting the derivative correction to the impedance gave 0.66855 instead of 0.56085 on the final narrow case. The original starting point for the horizon series also failed its last-term check at degree 384, so the intercept test starts closer to the horizon and retains 84 terms. None of these finite cutoffs is a certified numerical bound.

The separate [hidden-shell diagnostic](hidden-results.txt) uses an actual prescribed-stress example with area ratio 1.007705884, a short variant of the analytical construction. At six sampled frequency ratios the largest complex difference dropped from about $5.73\times10^{-7}$ at degree 12 to $1.12\times10^{-10}$ at 48. At degree 96 the largest difference was about $1.71\times10^{-13}$ and the change under solver refinement was already about $6.06\times10^{-14}$. The smallest values are numerically unresolved. The uniform result and arbitrary contrast are analytical claims.

## Reproduce and inspect

From this directory run `python replay_power.py` with assertions enabled. The scripts need NumPy, SciPy and SymPy. They run locally without downloads. [Run record](run.txt) includes the outputs of six programs. Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and SymPy 1.14.0 were used here. Last printed digits may vary across platforms.

* [Exact identities](test_port_identities.py) checks the virial identity, passive flux, disk invariant, WKB residual and vacuum peak constants. These are symbolic subcalculations.
* [Stationary solver](test_power.py) and [shell comparison](test_power_shell.py) are documented in [power-tests.md](power-tests.md).
* [Single channel](test_intercept.py) computes the intercept using a massless numerical calibration. Its root brackets use known simulation parameters to test the inversion formula. They do not validate a blind search algorithm. The synthetic conformal metrics in these tests have no specified nonnegative matter realization.
* [Finite record](test_clockfree.py) evolves the incident pulse spectrally by integrating the ingoing radial ODE for a vector of frequencies, multiplying by the frozen-port response, then inverse transforming and integrating over the prescribed window. The reference uses Gaussian spectral averaging. Doubling the Fourier period while increasing bandwidth and tightening ODE tolerance moved the inferred ratio by about $10^{-6}$. The reported outside-window power is for the finite Fourier period. This checks a discrete approximation, not an exact truncation error.
* [Complex reflection](test_hidden.py) uses two vacuum caps around a constant-compactness plateau, integrates the same power experiment on the two geometries with $a=0,b=1$, and keeps the complex amplitude. Here the time coordinate is chosen so $J=1$ at the start of the reference plateau. The common normalization change leaves the ratio unchanged.

Parallel work independently produced the transfer estimate, detector reduction and first numerical diagnostics. Skeptical checks covered the real impedance correction, branch ambiguity, translation of the reference scale, exponential tails, frequency smoothing and the small-energy flux normalization. This is internal review. No claim of formal verification, independent expert validation, priority or experimental viability follows.

## Strongest limitations and next test

Even the finite-record theorem needs errors smaller than order $1/k$ in normalized power and power thresholds determined to $o(1)$ in squared frequency. It is pointwise for fixed backgrounds and its constants can deteriorate with shell scales. The physical probe is hypothetical. No gravitational detector on Earth is assumed to provide a controllable massive scalar channel.

The most consequential remaining question is whether the all-frequency obstruction extends to the **coupled axial Einstein–Vlasov response** when the matter is dynamically active. First check whether a smooth self-consistent population can put a second, higher peak outside the inner orbit. A compact massive stationary population cannot simply fill the inner Schwarzschild vacuum down through $3m_b$. Multiple peaks and a trapping well invalidate the sign argument. Treat their narrow resonances explicitly before claiming any uniform suppression. On the recovery side, replace exact angular separation by a known spread in angular degrees and quantify which mixing errors can masquerade as the intercept.
