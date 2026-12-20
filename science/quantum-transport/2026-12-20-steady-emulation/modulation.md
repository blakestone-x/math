# What an alternating current costs in output power

**Proposed analytic result and conditional calibration test.** A time-independent reciprocal heat engine pays a variance penalty even relative to the optimized steady reciprocal bound. This uses the instantaneous Fermi inventory model. The external leads are fixed. The readouts below are the time-varying mean rates of that model. Raw shot noise and detector noise cannot be counted as modulation. The numerical corollary uses the existing [global support certificates](../2026-12-19-support/README.md).

## 1. Two numbers from one lead

Set $k_B=h=1$, $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v>0$, and one external mode per lead. Let $I_H,I_C$ denote outgoing particle rates, $q$ the *mean* outgoing hot heat rate and $p=v\langle I_H\rangle$. Write $W_i=\operatorname{Var}(I_i)$. For complete periods of bounded autonomous operation, with any finite collection of floating probes and finite mode counts, the following bounds hold in the model:
$$
 p+.247(W_H+W_C)\le P_f<.43854182826,
$$
$$
 p+.225W_H+.257W_C\le P_m+\lambda_m(q-Q_*).
$$
Here $P_f$ and $P_m$ are the unrestricted steady reciprocal suprema without and with the reference heat cap, respectively, and
$$
 P_m<.43162296414,\qquad Q_*=1.520925068455\ldots,\qquad
 |\lambda_m-.06474287333|<.0000005.
$$
The coefficients in front of the variances are conservative. Their optimality is open. One may discard an unmeasured variance. Variances of bin means over a partition of the period, or the energy of a finite set of nonconstant harmonics, give valid lower bounds on true variance. For positive complex Fourier indices use twice the sum of squared magnitudes. All statements hold for invariant probability averages on a compact subset of positive-temperature states, and for converging bounded long-time averages with vanishing inventory and entropy boundary terms.

**Synthetic diagnostic.** Let $v=2.14$ and let the mean hot particle currents in two equal-duration half periods lie in $[.029,.031]$ and $[.369,.371]$. Current alone gives $p\in[.42586,.43014]$, below the matched-power ceiling. Minimizing the joint expression over the measurement intervals gives
$$
 p+.225 W_H\ge .42586+.225(.17)^2=.4323625.
$$
The second supporting line therefore requires
$$
 q>1.52092506+\frac{.4323625-.43162296414}{.06474337333}>1.53234.
$$
A claimed heat cap of $Q_*$ is incompatible with these readings. This is a necessary condition. The calculation neither produces a physical engine with these readings nor diagnoses a specific faulty measurement.

## 2. The variance term from a static scatterer

Use the full real energy line. Let $f_i(E)=\sigma((\mu_i-E)/T_i)$, $\sigma(x)=1/(1+e^{-x})$, and $t_{ij}(E)$ be mode-summed transmission from $j$ into $i$. It is symmetric and time independent. Row sums including reflection are $n_i$. Put $j_i(E)=\sum_jt_{ij}(f_i-f_j)$, $I_i=\int j_i$, $Q_i=\int(E-\mu_i)j_i$. Probes have instantaneous positive-temperature Fermi states and obey $\dot N_i=-I_i$, $\dot U_i=-\int E j_i$, $\dot S_i=-Q_i/T_i$. There is no extra bath or work source. Over a cycle each inventory and entropy returns to its initial value.

Choose affine lead weights $A_H,A_C$ with strictly positive slopes $b_H,b_C$, respectively, and entropy multiplier $\Lambda>0$. Define
$$
 \Phi(f,A)=\max_{0<g<1}(A+\Lambda\operatorname{logit}g)(f-g).
$$
By adding the probe entropy balance to the contact score, one gets
$$
 \left\langle \int \sum_{i=H,C} A_i j_i \right\rangle\le U,
$$
where $D=(A_H-A_C)(f_H-f_C)$ and
$$
 U=\int\max_{0\le d\le\min(n_H,n_C)}
 \left\{dD+\sum_{i=H,C}(n_i-d)\Phi(f_i,A_i)\right\}\,dE.
$$
Indeed the extra total from contacts is $\Lambda B$ with
$$
 B=\sum_{i=H,C}\sum_{r\,{\rm probe}}\int
 t_{ir}\operatorname{logit}(f_r)(f_i-f_r).
$$
The sum of probe entropy derivatives equals the nonnegative internal edge entropy production minus $B$. Thus $\langle B\rangle\ge0$. A direct transfer consumes equal mode capacity in both leads. Reflection gives zero, allowed by $\Phi\ge0$. The tails are integrable since both lead logits and $-A_i/\Lambda$ grow linearly with the same sign in each tail.

**Improvement.** Add a bounded zero-mean term $u_i(t)$ to each $A_i$. Keep the actual direct transmission $d(E)=t_{HC}(E)$ until after time averaging. Its tilt contribution integrates to zero. For either external contact, fix $f=f_i$ and let $g$ be the maximizer at $A+u$. The stationarity equation is
$$
 (A+u)/\Lambda+\operatorname{logit}g+(g-f)/[g(1-g)]=0.
$$
The left side ranges from negative to positive infinity with derivative $(g+f-2fg)/[g^2(1-g)^2]>0$. Thus $g_A<0$, $g_f>0$, $\Phi_A=f-g$ and $\Phi_{AA}=-g_A$. Along the energy axis,
$$
 \frac{dg}{dE}=b_i g_A+f_i'(E)g_f\le b_i g_A.
$$
The total drop of $g$ is at most one. Hence for every real shift $u$,
$$
 \int (n_i-d)\Phi_{AA}(f_i,A_i+u)\,dE\le n_i/b_i.
$$
Integrate Taylor's formula with remainder, using positivity and Tonelli for the quadratic term. The term linear in the shift vanishes after averaging. It follows that
$$
 \left\langle\int \sum_i A_i j_i\right\rangle
 +\sum_i\left(\langle u_i I_i\rangle-\frac{n_i\langle u_i^2\rangle}{2b_i}\right)
 \le U.
$$
Taking $u_i=b_i(I_i-\langle I_i\rangle)/n_i$ charges $b_i W_i/(2n_i)$ on the left. The same calculation works for centered projections. The weights on the different leads may vary independently because the lead capacities and all direct transmissions stay fixed. Reoptimizing direct routing separately at each phase without accounting for that change would invalidate this step.

## 3. Numerical coefficients and dependencies

Use the support notation of the [free saddle](../2026-12-19-support/saddle.md) and [matched saddle](../2026-12-19-support/matched_saddle.md). These earlier computer-assisted proofs remain dependencies. With prices $t,s,d,e$ (here $d$ is a scalar price), take
$$
 \Lambda=1,\qquad A_H=(1+t)E/2+d,\qquad A_C=(1+s)(E-v)+e.
$$
The weighted left side before adding the variance terms is $\beta p-aq/2$ by average particle and energy balance, where
$$
 \beta=1+s+(d-e)/v,\quad a=1-t+2s .
$$
The contact score is precisely the earlier $H(x,w)$ with $w=tx_H+d$ or $sx_C+e$. After division by $\beta>0$, each support witness therefore adds coefficients
$$
 c_H=(1+t)/(4\beta),\qquad c_C=(1+s)/(2\beta).
$$
In the [outer certificates](../2026-12-19-support/high.md), $d=hv$, $e=-kv$, and $t$ is rounded upward from $1+2s-2\lambda\beta$. The [rational check](coefficients.py) verifies all 58 free and 57 matched rows. The lower bounds from these tables are $125/506$ on both free coefficients, and $1486348518011/6600000000000$, $17/66$ on the matched hot and cold coefficients. At $v\ge6$ the tail prices have $h=k=0$, giving still larger lower bounds.

For the inner free saddle at $1.811\le v\le1.815$ and matched path at $2.105\le v\le2.175$, both use $-.38<s<-.33$ and $0<d-e<.55$ by their price enclosures and the matched path derivative bound $|s'|<.0075$. Thus $c_C\ge .62/[2(.62+.55/1.8)]$ and $c_H=c_C-a/(4\beta)$, where $a/(2\beta)$ is zero or $\lambda_m$. These exceed the stated coefficients. The comparison of the matched outer and inner intercepts for nonnegative heat is unchanged since $q\le2\pi^2/3$ for any one-mode hot lead even instantaneously. At negative mean heat use the entropy inequality in section 4. This proves the two claimed bounds with the existing saddle estimates.

## 4. Independent directional identity

For this section the scattering probabilities need only have both row and column sums $n_i$. Reciprocity is unnecessary. Let $D(f\|r)$ be the Bernoulli relative entropy with natural logarithms. Choose any reference Fermi state $r_i$ at $(\mu_i-u_i,s_i)$ on each lead, possibly varying in time, with $s_i>0$. Set $r_i=f_i$ at every probe. With $S=\pi^2/3$,
$$
 R=\sum_{ij}\int t_{ij}D(f_j\|r_i)
 =-\sum_{p\,{\rm probe}} Q_p/T_p+
 \sum_{i\,{\rm lead}}\frac{n_i S(T_i-s_i)^2/2+n_i u_i^2/2-Q_i-u_iI_i}{s_i}.
$$
To see this, subtract $D(f_i\|r_i)$ inside each summand. The differences in Bernoulli entropies cancel by the row and column sums. The remaining logit terms integrate to $-(Q_i+u_i I_i)/s_i$. The Fermi-to-Fermi divergence integral equals $[S(T_i-s_i)^2+u_i^2]/(2s_i)$ by the filled-sea-subtracted moments $(\mu,\mu^2/2+ST^2/2)$ and entropy integral $ST$.

Taking $s_i=T_i$ and $u_i=I_i/n_i$ gives $-\sum_{i\,{\rm lead}}\langle Q_i\rangle/T_i\ge\sum_i\langle I_i^2\rangle/(2n_i T_i)$. This gives $p+.25W_H+.5W_C\le q/2$ in the two-temperature example, sufficient for negative heat. Taking both reference temperatures equal to $T_0=(n_HT_H+n_CT_C)/(n_H+n_C)$ instead yields the exact identity
$$
 \frac S2\frac{n_H n_C}{n_H+n_C}(T_H-T_C)^2-p
 =\sum_{i\,{\rm lead}}\frac{\langle I_i^2\rangle}{2n_i}+T_0\langle R\rangle.
$$
This accounts for both the mean current and its waveform. The identity uses average energy conservation and zero mean probe entropy derivative. Truncated records require storage corrections.

## 5. Conditional calibration screen

Run from this directory with Python 3.11 or newer and assertions enabled. The coefficient check expects the existing sibling support directory. It checks only the new multipliers. Replay the [saddle package](../2026-12-19-support/README.md) separately to check its upper bounds.

~~~sh
python3 -B coefficients.py
python3 -B screen.py --self-test
python3 -B screen.py synthetic.csv --voltage 2.14 --matched
~~~

The three CSV columns are positive duration and lower and upper bounds on each hot particle bin mean. The rows must partition a complete period or a validated time distribution, and all intervals must hold simultaneously. The voltage is fixed and assumed known exactly. The option `--matched` requires a separate independent upper bound $q\le Q_*$. Without it the program checks the free-heat inequality only. The device must obey the stated static reciprocal scattering model with one mode per lead. An exclusion flags an inconsistency of data, assumptions and claimed performance. An inconclusive result says nothing about realizability.

For weights $w_j$ proportional to durations with sum one, interval bounds $l_j,h_j$, voltage $v$ and penalty $c$, the script minimizes
$$
 \sum_j w_j[vx_j+c(x_j-z)^2]
$$
over $l_j\le x_j\le h_j$ and $z\in\mathbb R$. Optimizing $z$ first gives the required power plus bin variance cost. For fixed $z$ the solution is $x_j=\operatorname{clip}(z-v/(2c),l_j,h_j)$. The remaining condition $z=\sum_j w_j x_j$ solves a continuous piecewise affine equation. The right side minus $z$ decreases weakly, is positive at sufficiently negative $z$, and is negative at sufficiently positive $z$. Its only potentially flat segment has all coordinates unclipped and value $-v/(2c)<0$. Sorting breakpoints gives the exact solution for rational inputs. All decisions use rational arithmetic. The synthetic examples test the logic only. No laboratory result or novelty claim is made.
