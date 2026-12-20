# A two-lead heat interval and a replay on published experiments

**Scope.** This is an experimental-data replay of two components of a calibration method. The thermal example uses eight published fitted coefficients. The electrical example uses broad visual ranges around four measured power peaks. Neither data set contains time-resolved mean current and independent, simultaneous heat measurements from a running engine. A test of that combination on a blind laboratory record remains open.

Run `python3 -B replay.py` here with assertions enabled. No dependencies outside Python's standard library. [Printed results](replay.txt) include two literature checks, an exact minimax fit, four load calculations, and synthetic controls. The tests intentionally separate these evidence levels.

## 1. Ballistic heat data and an exact gain test

[Jezouin et al., Science 342 (2013)](https://doi.org/10.1126/science.1241912) used Joule heating and noise thermometry. [Supplementary Table S1, PDF page 11](https://arxiv.org/pdf/1502.07856#page=11) reports coefficients extracted from measurements. [slopes.csv](slopes.csv) transcribes the numerical cells. Columns give filling factor, number of open spin-resolved channels, the measured change coefficient relative to four open channels and the total fitted coefficient. Empty differences mark the reference. The ordinate is in units of $\pi^2 k_B^2/(6h)$ for the ratio of electronic heat current to $T_{\rm island}^2-T_{\rm base}^2$. Total estimates involve a model of the reference heat loss including phonons. Within each field the two coefficient columns agree exactly by subtraction at printed precision. They are correlated.

The ideal zero-current, zero-power heat ceiling in Section 2 gives one coefficient unit per ballistic mode. Applying this comparison to the extracted *electronic* component is a calibration check. Total injected Joule power also supplies other losses.

| Extraction | Weight per normalized datum | Reconstructed mean | Standard error convention used here | Reported, rounded |
|---|---|---|---|---|
| Change relative to four | Absolute change in channel count | 1.06111 | 0.06730 | 1.06 ± 0.07 |
| Reference model included | Channel count | 0.98000 | 0.01991 | 0.98 ± 0.02 |

These reproduce the reported rounded values from Eqs. S6 and S7. With $m$ normalized observations the standard error convention here is the square root of the weighted mean squared deviation divided by $m-1$. This reconstruction does not account for a common fitted reference, gain errors or other systematic effects. Both reported uncertainty ranges reach the ideal endpoint. A mean above one alone would be a poor reason to flag an instrument.

**A further question.** Can a common gain and an arbitrary reference offset for each field explain the configuration dependence? Let $y_{fn}$ denote a total coefficient. Fit
$$
 |y_{fn}-g n-b_f|\le d,\qquad g\ge0.
$$
The additive budget $d$ is on the coefficient before division by $n$. The model allows both a changed common slope and an unmeasured baseline per field. For every pair in one field let $z$ be the difference of ordinates and $m>0$ the difference of counts in increasing order. Feasibility is equivalent to a nonnegative common point of the intervals $[(z-2d)/m,(z+2d)/m]$. Indeed for fixed $g$ the admissible interval for $b_f$ is the intersection of the radius-$d$ intervals centered at $y_{fn}-gn$. Their centers have range at most $2d$ exactly under the pair constraints. Thus the least $d$ is the largest of zero, all $-z/2$, and all
$$
 \frac{m' z-m z'}{2(m+m')}.
$$
There is no continuous optimizer in [the replay](replay.py).

The answer for all eight printed values is **$d=97/600\approx0.16167$**. A short witness uses filling factor four alone. The increases from three to four channels and four to six channels are 1.40 and 1.83. Hence $1.40-2d\le g\le(1.83+2d)/2$. The bound is attained by $g=323/300$ and offsets $-107/200$ and $-179/600$. The residual obstruction survives arbitrary subtraction of each field's fitted reference and even allowing separate gains per field, since its lower witness uses only one field.

An illustrative **post hoc** configuration screen gives these exact budgets.

| Omitted table cells | Best possible residual | Next-best residual for a different omission set |
|---|---|---|
| None | 97/600 | n/a |
| One | 2/15 | 27/200 |
| Two | 11/200 | 23/300 |

The unique best two-cell omission is $(f,n)=(4,4),(4,5)$. The code evaluates all 28 such choices. If every total is perturbed by at most .005 from rounding, the minimax value of *any fixed subset* changes by at most .005 by the triangle inequality. Consequently for a budget of .065, exactly one six-cell subset passes and no larger one passes even allowing all these rounding errors. More generally this holds from .060 inclusive to $23/300-.005$ exclusive. This range concerns rounding alone. A common arbitrary field offset also absorbs the effect of shifting the reference in the differenced representation.

This identifies configurations to revisit under a specified residual budget. It does **not** imply corrupted data, an anomalous heat quantum or an experimental disagreement with the published study. The screen inspects fitted summaries sharing references. It does not remove the original four-channel calibration from any data reduction. Repeated raw traces and an independently justified error model would be needed to interpret the size of the residual.

## 2. Two-sided bounds in SI units

Consider two fixed ideal Fermi leads with $T_H>T_C>0$ and at most $N$ spin-resolved propagating modes per lead. Pad any unused modes by perfect reflection. The energy axis is unbounded, the flux density is $1/h$ per mode, and the charge magnitude is $e$. Take a steady state, complete periods or an invariant average with no net energy, particle or entropy storage. Let $P\ge0$ be the generated electrical power, $I$ the mean electrical current in amperes in magnitude and $Q$ the mean electronic heat removed from H. Then $P-Q$ is the heat removed from C. Let $W_H,W_C$ be variances of the **deterministic mean electric currents** at the two contacts in A². Never substitute shot noise, detector noise, or a sweep over loads or gate settings.

Set
$$
 A=\frac{\pi^2 N k_B^2}{3h},\quad R=\frac{h}{Ne^2},\quad
 S=T_H+T_C,\quad \Delta=T_H-T_C,
$$
$$
 M=P+R[I^2+(W_H+W_C)/2],\qquad D=\Delta^2-4M/A,
 \quad B=P/2+R(W_C-W_H)/4 .
$$
The necessary conditions are
$$
 \boxed{D\ge0,\qquad B+\frac{SM}{\Delta+\sqrt D}
 \ \le Q\le\ B+\frac{AS}{4}(\Delta+\sqrt D).}
$$
At zero power and zero current with no variation this gives $0\le Q\le A(T_H^2-T_C^2)/2$.

**Proof.** For each time and lead, form the common Fermi state having the same total charge and energy as the outgoing stream from the device toward the lead. The subtracted particle and energy moments per mode, with the common factor $1/h$ removed, are $\mu$ and $(\mu^2+\pi^2 k_B^2 T^2/3)/2$. The Fermi state maximizes the summed binary entropies at those moments by concavity and the affine logit tangent. Its entropy flux at temperature $z$ is $Az$. Subtracting the moments yields
$$
 z_i(t)^2=T_i^2-[2q_i(t)+R I_i(t)^2]/A,
$$
where $q_i$ is heat removed from the reservoir. The sole entropy assumption needed is that the mean sum of the outgoing single-mode entropy fluxes is at least the sum for the two fixed incoming Fermi leads. In the instantaneous scattering and floating-probe model this follows by applying concavity to every receiving mode using the row and column sums of the transmission probabilities. For each probe the net incoming minus outgoing binary entropy is bounded above by its inventory entropy derivative by the Fermi tangent. This averages to zero. This argument tolerates directional scattering. For background, compare the [prior current identity](https://github.com/blakestone-x/math/blob/fe145e80abdfadadbd365e54f1d5161a984912c9/science/quantum-transport/2026-12-20-steady-emulation/directional.md) and [Whitney's work on quantum limits](https://arxiv.org/abs/1408.3348).

Write $Z_i=\sqrt{\langle z_i^2\rangle}$. By the entropy inequality and Cauchy,
$$
 Z_H+Z_C\ge S,\qquad
 Z_H^2+Z_C^2=T_H^2+T_C^2-2M/A=(S^2+D)/2 .
$$
This implies $D\ge0$. Moreover $Z_H<S$ since the sum of squares is strictly below $S^2$. Squaring $Z_C\ge S-Z_H$ now gives $|2Z_H-S|\le\sqrt D$. Substituting the two endpoints into $Q=[A(T_H^2-Z_H^2)-R(I^2+W_H)]/2$ gives the interval. This is a necessary test only.

**Outward inputs.** For fixed $N$ use an upper bound on $T_H$, a lower bound on $T_C$, and lower bounds on $P,I^2,W_H,W_C$. The feasible interval can only expand. Indeed for $D>0$ the derivatives with respect to $P$ of the floor and ceiling are $(1\pm S/\sqrt D)/2$ respectively. For $I^2$ the derivatives are $\pm RS/(2\sqrt D)$. For the two variances the respective derivative pairs are $R(-1\pm S/\sqrt D)/4$ and $R(1\pm S/\sqrt D)/4$. The thermal factor $S/(\Delta+\sqrt D)$ decreases with $T_H$ and increases with $T_C$, with the opposite monotonicities for $S(\Delta+\sqrt D)$. Increasing $A$ widens the interval, and continuity handles $D=0$. [heat.py](heat.py) uses exact fractions, an upper decimal bound on $\pi$, and an outward integer square root. [SI constants](https://www.nist.gov/si-redefinition/definitions-si-base-units) are exact. If a known bypass contributes nonnegative extra heat with unchanged electronic conditions, only the floor applies directly to total hot heat. For extra baths drawing energy from the probes or nonzero storage, the premises must be reestablished first.

## 3. Applying the floor to published electrical data

[Josefsson et al., Nature Nanotechnology (2018)](https://doi.org/10.1038/s41565-018-0200-5), [Fig. 3c, PDF page 9](https://arxiv.org/pdf/1710.00742#page=9) displays measured electrical power versus a model-assisted efficiency. The temperatures were fitted and the electronic heat was calculated. [power.csv](power.csv) records the four printed panel settings and **broad visual brackets** chosen here around the larger peak of the measured power point cloud. Inspect the vertical axis in femtowatts, using the markers, not the theoretical line. The brackets are a sensitivity exercise. They are neither raw observations nor experimental uncertainty bounds. The paper describes raw data access on request. No request was sent.

Assume the two spin channels of one orbital provide an effective $N=2$, the fitted temperatures and printed load $R_L$ are exact, $I^2=P/R_L$ and $W_H=W_C=0$ at each steady setting. Under those conditions the lower-limit calculation gives

| Load, MΩ | Visual power range, fW | Implied current magnitude, pA | Heat floor at each power endpoint, fW |
|---|---|---|---|
| 0.4 | 0.9–2.1 | 47.4–72.5 | 2.51–5.88 |
| 1.5 | 1.4–2.7 | 30.6–42.4 | 3.96–7.64 |
| 3.3 | 1.0–2.1 | 17.4–25.2 | 2.78–5.85 |
| 9.4 | 0.4–1.4 | 6.5–12.2 | 1.07–3.76 |

For example at the assumed lower endpoint of 0.9 fW for 0.4 MΩ, the required electronic heat is at least 2.5149 fW, about 2.76% above the reversible limit. The upper endpoint of a **floor** range is not an upper bound on the heat. The device is interacting and the paper discusses additional lead effects. Eligibility under the entropy and mode assumptions is conditional. No comparison with the paper's calculated heat can independently validate the bound. In particular these sweeps are ineligible as time records for a modulation test. The waveform part of [replay.py](replay.py) is a synthetic regression check only.
