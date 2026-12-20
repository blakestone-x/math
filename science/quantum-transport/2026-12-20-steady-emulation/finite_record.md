# A finite record with unknown final probe states

The [modulation bound](modulation.md) can be used on any finite time window, including startup. This version needs the probe inventories at the start or conservative bounds on them. For electrical work it needs only the cold lead current, fixed bias and temperature calibration, plus a heat bound if using the tighter comparison. No endpoint thermometer, integer number of cycles or estimate of the oscillation frequency is required.

## 1. Statement

Take the same static reciprocal model at $T_H=2,T_C=1,\mu_H=0,\mu_C=v>0$ with one mode per external lead. Each probe has positive constant density of states $\nu_p$ and flat full-line inventories
$$
 N_p=\nu_p\mu_p,\qquad U_p=\nu_p(\mu_p^2+S T_p^2)/2,\qquad
 S_p=\nu_p S T_p,\qquad S=\pi^2/3
$$
in units $k_B=h=1$. Use a time window of length $L>0$ on which all probe states exist at finite positive temperatures. Let $q$ be mean hot heat drawn on this same window. There are two conventions corresponding to the [load and reservoir work distinction](../2026-12-20-oscillation/readout.md).

| Convention | Measured rate $J$ | Mean power $p$ | Reference potential interval $[l,r]$ | Matched coefficient $c$ |
|---|---|---|---|---|
| Electrical work delivered to fixed reservoirs in this reference | Into C, $-I_C$ | $v\langle -I_C\rangle$ | $[-1,0]$ | .257 |
| Load proxy | Out of H, $I_H$ | $v\langle I_H\rangle$ | $[v,v+1]$ | .225 |

These two means can differ over a finite record. With every probe parameter below evaluated at the start, put
$$
 B_0=\frac{1}{2L}\sum_p \nu_p
 \left[
 \max\{(\mu_p-l)^2,(\mu_p-r)^2\}+
 S\max\{(T_p-1)^2,(T_p-5/3)^2\}
 \right].
$$
For interval uncertainty use the largest possible separations of the endpoints in this formula. Then
$$
 p+.247\,\operatorname{Var}(J)\le .43854182826+B_0
$$
without a heat restriction, and
$$
 p+c\,\operatorname{Var}(J)\le .43162296414+B_0
 \qquad\text{if }q\le Q_*=1.520925068455\ldots.
$$
The recorded current must be a mean transfer rate of the inventory model, with simultaneous bounds on bin averages. Bins must partition the window. Point samples and uncorrected shot noise cannot be substituted.

## 2. Accounting for stored energy, particles and entropy

Use the [previous proof](modulation.md) with support prices $t,s,d,e$ and $\beta=1+s+(d-e)/v$. Set $b=1+s$ and $a=e-bv$, so $A_C=a+bE$. The probe charge and energy balances give
$$
 \int_0^L (I_H+I_C)\,dt=\Delta N,\qquad
 \int_0^L (Q_H+Q_C+vI_C)\,dt=\Delta U ,
$$
where $\Delta$ denotes the final minus initial value summed over probes. The contact entropy term now contributes at least $-\Delta S_{\rm probes}/L$ since the internal entropy production is nonnegative. Thus for the hot load proxy the weighted left side acquires the additional term
$$
 (a\Delta N+b\Delta U-\Delta S_{\rm probes})/L
$$
before dividing by $\beta$. For cold work use $v\langle I_H\rangle=v\langle-I_C\rangle+v\Delta N/L$, which replaces $a$ by $a+\beta v=d$. Denote the applicable constant by $a_0$. The entire boundary term after division is exactly
$$
 \frac{\Delta\mathcal F}{\beta L},\qquad
 \mathcal F=\frac b2\sum_p\nu_p
 \left[(\mu_p+a_0/b)^2+S(T_p-1/b)^2\right].
$$
Indeed expanding the squares gives the three inventory terms and a constant. Discard the nonnegative final $\mathcal F$.

The [global prices](../2026-12-19-support/high.md) have $0.6\le b\le1$, $0\le d\le.5$, $-.5\le e\le0$, $\beta\ge b$ by the table check. This includes the high-bias choices $d=e=0$. The same bounds follow on the inner free and matched paths by the price neighborhoods in the [free](../2026-12-19-support/saddle.md) and [matched](../2026-12-19-support/matched_saddle.md) proofs, with the matched drift in $s$ bounded by $.0075\cdot.036$. Hence $1/b$ lies in $[1,5/3]$ and $-a_0/b$ lies in the interval of the table above. This proves $\mathcal F(0)/(\beta L)\le B_0$. The centered tilt calculation is unchanged on a finite window. Keep the variance of the measured current only. For matched power the effective heat coefficient in each supporting inequality is nonnegative. Use $q\le Q_*$ directly, including negative heat. The outer comparison uses $.3331507+.06474287333(1.52092508)<.43162296413$. This completes the two estimates.

## 3. Test, examples and scope

Run these commands from the current directory.

~~~sh
python3 -B finite_record.py --self-test
python3 -B finite_record.py cold_bins.csv cold_initial.csv --voltage 2.14 --matched --cold
python3 -B finite_record.py finite_bins.csv initial.csv --voltage 2.14 --matched
~~~

The first CSV gives duration, lower and upper simultaneous bounds on each bin's mean current. Supply the actual durations in the time units of the equations. The second CSV gives one row per probe with density or density upper bound, potential lower and upper limits and temperature lower and upper limits at the initial instant. Include every energy-storing probe. The script uses rational arithmetic and $\pi<22/7$ for an upper allowance. Removing the matched flag applies the free bound. Removing the cold flag uses the hot proxy.

**Synthetic cold input.** Let two unit-density probes start at $\mu_p=0,T_p=1.5$. Set $v=2.14$ and suppose two consecutive bins of duration 1000 each report incoming cold rates $.030\pm.001$ and $.370\pm.001$. The greatest mean work allowed by these measurements alone is $.43014$. The minimum of work plus the matched variance penalty is $.4332873$. Even paying the full initial allowance of $67/73500$, this exceeds the corrected ceiling by over $.000752$. The matched model is excluded. Halving both durations with the same bin-mean bounds yields an inconclusive result, because the stored energy can then be spent over a shorter span. These are examples of a consistency check. They do not establish that a physical device can produce either record.

The inequalities assume no unmodeled sources, baths, particle leakage or external gate work. Failure can indicate a wrong calibration, an incorrect mode count, unsuitable initial bounds or a breakdown of these assumptions. Passing gives no certification of the engine.
