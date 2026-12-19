---
title: "Two or three heat readings for the compact probe banks"
subtitle: "Bounded-error feedback and a one-tone rejection test"
date: "19 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

The [compact circuits](compact.md) admit a shorter calibration procedure. Use the same common bias control and the same static disturbances as in that paper. For each row the final operating point obeys
$$
 Q_* - 0.0007 < Q_{\rm total} < Q_*,\qquad P_{\rm net}>0.37580.
$$
Every command may have absolute error up to $10^{-5}$. Each settled reading of $Q_{\rm total}-Q_*$ may err by the amount below. Errors may be correlated, biased or selected adversarially. Section 2 also gives a stronger rejection test using one through-power reading before the heat trials.

| Row | Heat readings | Absolute heat error | Through-power error |
|:---|---:|---:|---:|
| A | 2 | 0.00024 | 0.00270 |
| B | 3 | 0.00011 | 0.00115 |
| C | 2 | 0.00026 | 0.00235 |

## 1. Use the size of each discrepancy

[feedback.py](feedback.py) returns the next bias command from the row and the chronological list of settled relative heat measurements. For example, simulated measurements on C give the sequence

~~~sh
python3 -B feedback.py C
python3 -B feedback.py C 0.0004
python3 -B feedback.py C 0.0004 -0.00029
~~~

These calls give measurement commands near 1.581474 and 1.582551, then the run command near 1.582637. Use the tool's output and include any rounding in the command error bound. Keep the two lead potentials in the specified ratio. The proof requires static spectra, thermal links and costs, and settling on the certified branch each time. Intermediate heat measurements may exceed the target. Only the final command is constrained to lie below the cap.

### Slope information from the balance proof

Let $e(v)=Q_{\rm total}(v)-Q_*$, $s=c/q_4>0$, using Section 3 of the compact paper, and set $a=0.00035$. We target $H(v)=e(v)+a=0$. Keep the input radii for A and C. For B use the smaller verification radii
$$
 (0.00440,0.00192,0.00375,0.00080,0.01170).
$$
This changes no physical settings. The checker reruns all balance, stability and power tests. Denote the last radius by $R$. In row 4 the center and derivative bounds imply, on the equilibrium branch,
$$
 |e(v)/s + (v-v_0)| < T,\qquad |1+e'(v)/s|<\delta .
$$
Indeed $Z_4=e/s$ there and the last coordinate is $-(v-v_0)$. Use $|Z_4^0(0)|+B_4+A_4<T$ for the first bound. For the second, the scaled branch tangent with respect to that last coordinate has maximum norm one, since each scaled probe derivative has magnitude at most $2/3$. The remainder derivative is therefore at most $A_4/R<\delta$. These comparisons use the following rational bounds.

| Row | $T$ | $\delta$ | $s$ approximately |
|:---|---:|---:|---:|
| A | 0.00514 | 0.151 | 0.671749 |
| B | 0.01104 | 0.310 | 0.669809 |
| C | 0.00447 | 0.131 | 0.696586 |

Write $\sigma=10^{-5}$ and $J=s(1+\delta)\sigma$. Restrict commands to $[v_0-R+\sigma,v_0+R-\sigma]$. The endpoint margin in the full bias interval exceeds $a+J$ in all rows. Thus $H$ has its unique zero inside the command interval. The first command $v_0+a/s$ lies inside as well, and has $|H|\le E_0=sT$.

### A bounded update

At a command with $|H|\le E$, let $Y$ be the reading of relative heat plus $a$. Write $\epsilon$ for the table's heat error plus $J$. Then $|Y-H|\le\epsilon$, including bias error. An observation $|Y|>E+\epsilon$ is inconsistent with the assumptions and the tool raises an error. Otherwise apply the following steps.

1. Clip $Y$ to $[-(E-\epsilon),E-\epsilon]$ to obtain $h$.
2. Add $h/s$ to the previous command and project the result onto the command interval.
3. Replace $E$ by $\epsilon+\delta(E-\epsilon)$.

All steps have $E>\epsilon$. The clipping keeps $|H-h|\le\epsilon$ since $|H|\le E$. The slope bound gives
$$
 |H_{\rm next}|\le |H-h|+\delta|h|\le\epsilon+\delta(E-\epsilon).
$$
For an update extending beyond the interval, continue $H$ linearly with slope $-s$ outside it for this estimate. Projection can only reduce its absolute value because the zero lies inside. No physical setting outside the interval is required.

After $n$ readings, command the result and allow a fresh setting error. The final discrepancy from $-a$ is bounded by
$$
 \epsilon+\delta^n(E_0-\epsilon)+J<a.
$$
The [rational replay](feedback.log) verifies this inequality, both endpoint margins and the output bounds. The same row 5 deduction as in the compact paper gives the stated power.

## 2. One through reading with other disturbances present

Use exactly the 4 kHz bands, matched ports and frequency convention of Section 6 of the compact paper. The centers for A, B and C are respectively 5.032820, 5.034540 and 5.026460 GHz. Allow any nonnegative weighting of mass one supported on the specified band, including frequency uncertainty. The measured quantity is the linear $H$-to-$C$ power fraction.

The [test](one_tone.py) never rejects an admissible circuit under the stated absolute measurement error. It always rejects a displacement of the narrowest $s$ pole's center between **1% and 70% of its nominal half-width** in either direction, even when all other specified disturbances act simultaneously. This displacement replaces that center's normal error allowance. Its width retains its normal tolerance. For mixtures the fault must have a consistent sign and lie in the stated range in every realization. This is a one-sided test of model compatibility. Rejection cannot identify the cause, and an inconclusive test cannot certify the circuit.

### Through intervals

Write $z=E_+/E_-$ for the $s$ filter. The unsuppressed through probability is $(1+\Re z)/2$. At the band center $x_0$ use nominal settings, or the selected center displaced by exactly $\pm0.01$ of its half-width. For each signed pole $(p,b)$ put $u=(x_0-p)/|b|$, using the displaced $p$ in the fault calculation. Write
$$
 h=\frac{0.00002}{|b|}+\rho
$$
and omit the $\rho$ term only for the selected center held at its fault endpoint. In units of the nominal width the real detuning changes by at most $h$ and width by at most $\rho$. The half-angle change from the pole is bounded by
$$
 \frac{(1+\rho)h+(|u|+h)\rho}
 {\max(0,|u|-h)^2+(1-\rho)^2}.
$$
This follows by integrating the derivative of the argument of the detuning plus imaginary width along a straight segment. Add these fractions and $\psi$ to obtain $\eta$. Evaluate $z$ by rational arithmetic at the center. The through probability is within $\eta$ of its nominal or displaced value by the unit Lipschitz bound in the half-angle. Apply the allowed suppression to the lower endpoint and extra-path errors to both endpoints.

To extend both endpoint tests to all larger displacements in the stated range, the magnitude of the half-angle derivative with respect to the normalized displacement is at most $1/(1-\rho)$. Starting from the nominal phasor $z_0$, throughout this range the chord distance is bounded by $2(\eta+0.70/(1-\rho))$ using the nominal $\eta$. Its square is strictly less than $2-2|\Re z_0|$, the squared distance to the nearer of the two real unit phasors. Thus $\Im z$ cannot change sign. The selected factor has strictly monotone phase in its center, so the through probability is monotone throughout the range for fixed other settings. This extends the adverse endpoint bounds outward. The bounds are uniform and survive averaging.

Finally the [checker](one_tone.log) verifies that each adverse interval is separated from the admissible interval by more than twice the corresponding measurement error. Reject exactly when the calibrated measurement interval and the admissible interval are disjoint. For example, a synthetic reading on C can be tested with

~~~sh
python3 -B one_tone.py C 0.510 0.00235
~~~

### Replay

Run with the standard library and assertions enabled from the compact circuit folder.

~~~sh
python3 -B feedback.py test
python3 -B one_tone.py test
~~~

These are mathematical checks. The illustrative radio-frequency mapping does not establish thermal behavior, broadband realizability or experimental performance.
