# A single RF band can reject the adverse routing

**Proposed exclusion test for row 0 only.** Drive H. Measure the fraction of incident power reaching A and C, added after taking the squared moduli. All other ports should be terminated. Normalize to incident power, including mismatch and calibration uncertainty in the error bound. Average powers over any stationary phase or switching ensemble. Averaging complex amplitudes first can invalidate this test.

Use the illustrative mapping $\nu=5\ {\rm GHz}+x\cdot100\ {\rm MHz}$. Use the same nonnegative normalized frequency weighting for both outputs, with all but at most $0.000030$ of its mass between **4.2727 and 4.2927 GHz**. Allow a deterministic absolute error of $0.0004$ on the measured sum. An error of $0.0002$ per fraction suffices by addition.

* Above **0.001985**, reject the row 0 guarantee as a description of this routing. At or below that threshold, the measurement alone is inconclusive.
* The [adverse example](loss.md) must fail this test under those error bounds, even though its total attenuation and each individual residual obey the corresponding magnitude limits.
* For another calibrated error, the [checker](screen.py) uses the tighter rational limit and subtracts the stated absolute error from the observation. It only reports exclusion when the lower endpoint exceeds the model bound.

This tests a feature of a simulated four-port. An RF analog would require a physically valid mapping and control of unmodeled channels. The test establishes neither a thermal gain nor device fitness. Its error allowances are assumptions for a future measurement.

## Proof

Let $D=T_{HA}+T_{HC}$, with the notation in the [loss model](loss.md). In row 0 the admissible residuals satisfy $e_{HA}+e_{HC}+e_{HB}\le0.05\epsilon$, and $e_{HB}\ge-\epsilon$. Since $t^m_{HA}=0$ and attenuation can only reduce $t^m_{HC}$,
$$
 D\le 1-s_m+1.05\epsilon .
$$
This also covers the Before class. It does not assume a fitted attenuation.

On $-7.273\le x\le-7.073$ split the range into 200 equal closed cells. For a nominal gate put $b=1-s=B^2/(A^2+B^2)$. On each cell bound the absolute value of each linear factor by its endpoint distances and zero when its root lies in the cell. Product bounds give an upper bound $b_+$ on $b$. Let $a$ bound the deterministic half-phase error by the pole-disk calculation in the [earlier paper](../2026-12-19-three-poles/paper.md). The nominal magnitude of the first derivative in half-phase is $2\sqrt{b(1-b)}$. The absolute second derivative is at most two. Taylor expansion, centered noise with half-phase variance at most $\sigma^2$, and the mixer bound give
$$
 1-s_m\le b_++2a\sqrt{b_+}+a^2+\sigma^2+4m^2 .
$$
For the adverse case apply lower bounds to the corresponding $b$ in the adverse gate. The two probabilities in the sum are affine functions of that quantity with nonnegative slopes, as derived in the [adverse checker](adverse.py). In exact arithmetic, across all cells,
$$
 D_{\rm row\,0}<0.001534,\qquad D_{\rm adverse}>0.002407.
$$
Out of band, use $0\le D\le1$ from passivity. The corresponding averages are below 0.001564 and above 0.002406. Even with the measurement error the first is below 0.001964, the second above 0.002006. The fixed threshold lies between them.

## Synthetic targets

Run **python3 -B targets.py output_directory** in this directory, giving a fresh destination. It produces a four-port Touchstone file and feature table for each of nine **nominal** designs using the [earlier exporter](../2026-12-19-three-poles/rf.py). Port order is H, A, B, C. Reference impedance is 50 ohms. Port phases may differ from the real-rotation convention by constant reference factors. The table gives center and half-width tolerances per coordinate. These ideal targets contain no drift, phase noise or leakage. A stationary mixture including the adverse routing need not have a single scattering matrix representing its mean probabilities.
