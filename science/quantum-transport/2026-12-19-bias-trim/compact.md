---
title: "Four floating probes at equal heat with bounded losses"
date: "19 December 2026"
geometry: margin=0.82in
fontsize: 11pt
---

**Proposed computer-assisted result.** An engine with four floating probes and a passive six-port filter delivers net power above $0.37585$ at the heat input of the maximum-power direct engine, even with independent errors and losses. The [ideal two-probe ceiling](../2026-12-19-three-probe-separation/README.md) is $0.37530$. A second design uses six probes but only six distinct nominal poles. A third allows larger losses and still exceeds $0.37738$.

Exact heat matching needs just one adjustable scalar, a bias that moves both lead potentials in a fixed ratio. With noisy measurements, five or six heat readings suffice to stay within $0.0007$ of the cap on the safe side and still deliver more than $0.37580$. The tests concern the stated transport model. No experimental performance is inferred.

# 1. Circuits and results

Use [the probe bank](../2026-12-19-probe-banks/robust.md) with one mode per terminal, probe groups $A_1,\ldots,A_m$ and $B_1,\ldots,B_m$, $T_H=2$, $T_C=1$ and $k_B=h_{\mathrm{Planck}}=1$. Each row below is a separate circuit. The decimal [settings](inputs.json) are exact. The fixed heat budget is the direct optimum's $Q_*\simeq1.520925068455$, the comparator power $P_*\simeq0.316346711370$. Both values are enclosed by [rational arithmetic](heat_intervals.py).

| Row | Probes | Filter degrees $(d_s,d_w,d_u)$ | $N$ | $D$ | Net power above | Gain above |
|:--|--:|:--|--:|--:|--:|--:|
| A | 6 | $(4,4,2)$ | 6 | 16 | 0.37589 | 18.82% |
| B | 6 | $(4,5,3)$ | 7 | 19 | 0.37738 | 19.29% |
| C | 4 | $(5,6,3)$ | 8 | 19 | 0.37585 | 18.81% |

Here $N$ counts distinct nominal poles, $D$ counts determinant poles with multiplicity and gain means $100(P_{\rm net}/P_*-1)$. The earlier twelve-probe designs used $N=21$, $D=44$. Row C uses two groups of just two probes. Each mixer can be a single balanced two-way splitter, and there is only one dark channel pair. Row A has fewer pole locations and a smaller determinant degree. These are different resource measures. The rows do not assume equal tolerances or equal fabrication costs.

For each filter $\tau=s,w,u$, take the corresponding list of pairs $(a,b)$ from `roots` and number $g$ from `angles`. The latter specifies a tangent. Define
$$
 E_\pm=\frac{1\pm i g}{\sqrt{1+g^2}}
 \prod_{\pm b>0}\frac{x-a-i|b|}{x-a+i|b|},
 \qquad a_\tau=\frac{E_+-E_-}{2i},\quad b_\tau=\frac{E_++E_-}{2}.
$$
Write $\tau=|a_\tau|^2$ for the associated probability. Use
$$
 R_\tau=\begin{pmatrix}b_\tau&a_\tau\\-a_\tau&b_\tau\end{pmatrix},\qquad
 J_\tau=\operatorname{diag}(1,-1)R_\tau.
$$
Let $U$ be any real orthogonal mixer with first column $(1,\ldots,1)^{\mathsf T}/\sqrt m$. Put $V=1\oplus U\oplus U\oplus1$ in order $H,A,B,C$. In each group call its first mixed coordinate bright and its remaining coordinates dark. In the mixed basis $R$ is the identity except for $R_s$ on the bright $B$ coordinate and $C$. The matrix $J$ swaps $H,C$, acts by $J_w$ on the bright $A,B$ pair and by $J_u$ on each of the $m-1$ dark pairs. The scattering matrix
$$
 S=VRJR^{\mathsf T}V^{\mathsf T}
$$
is symmetric, unitary on the real axis and contractive in the upper half-plane, since $R_\tau$ is unitarily diagonalizable in a fixed circular basis with diagonal $E_\pm$. A matched stage uses its transpose for reverse transmission.

The simple design rule is to **use only poles of $s$ and $u$ for $w$** and choose which eigenchannel gets each pole independently in each filter. For instance in A, numbering $s$ and $u$ separately in file order, $w$ uses $s_1,s_3,s_4,u_2$ with signs $+,-,+,+$. A sign changes the assigned eigenchannel, leaving its pole below the real axis. The nominal count is $N=d_s+d_u$ in all rows. Each factor contributes one determinant pole with no cancellation against any upper-half-plane zero, so
$$
 D=2d_s+d_w+(m-1)d_u .
$$
Equal pole locations are repeated settings. Each channel still needs its own physical implementation. Independent drift can split them. The pole counts concern the passive circuit before secondary probability errors.

# 2. Heat convention and disturbances

Choose an energy origin fixed in the circuit. At bias $v$ use $\mu_H=-2v,\mu_C=-v$ so that $\mu_C-\mu_H=v$. The spectral coordinate $x$ stays fixed during this adjustment. Translating energy by $2v$ at each setting gives the usual convention $\mu_H=0,\mu_C=v$. Occupations are
$$
 f_H=F(v+x/2),\qquad f_C=F(v+x),\qquad
 f_i=F(a_i+b_i x),\qquad F(z)=(1+e^z)^{-1}.
$$
A probe has $T_i=1/b_i$, $\mu_i=-a_i/b_i$. Let
$$
 \binom{N_i}{W_i}=\sum_{j\ne i}\left[
 \int_{\mathbb R}\binom{1}{x} t_{ij}(f_i-f_j)\,dx
 +\binom{0}{K_{ij}(T_i-T_j)}\right].
$$
All probes satisfy both balances $N_i=W_i=0$ individually. Charge losses to gross power $P=v N_H$ and include extra heat,
$$
 P_{\rm net}=(1-\ell)P-C_0,\qquad Q_{\rm total}=2vN_H+W_H+L,
$$
where $0\le\ell\le0.001$, $0\le C_0\le0.0001$ and $0\le L\le0.0004$. These terms account for external costs, with no feedback on the transport currents.

Use all errors simultaneously as in Section 3 of the [bank proof](../2026-12-19-probe-banks/robust.md). These are upper bounds.

| Row | $D_0$ | $\rho$ | $\psi$ | $\eta$ | $\epsilon$ | $K$ |
|:--|--:|--:|--:|--:|--:|--:|
| A | 0.002 | 0.00030 | 0.00030 | 0.001 | 0.0000005 | 0.0015 |
| B | 0.004 | 0.00050 | 0.00050 | 0.002 | 0.0000010 | 0.0020 |
| C | 0.002 | 0.00025 | 0.00025 | 0.001 | 0.0000005 | 0.0015 |

* Each pole may shift independently by $\rho$ of its nominal half-width in each of center and half-width. Each entire scalar eigenchannel may acquire an independent phase offset of magnitude $\psi$ radians. The forward and reverse occurrences of $R_s$ use the same perturbed parameters.
* The two group mixers may move independently to real orthogonal matrices within operator distance $\eta$ of $U$, retaining their respective transposes on reverse propagation. Write $t^p_{ij}$ for the resulting probabilities. Stationary averages of admissible filter responses at fixed mixers are also allowed.
* Each unordered off-diagonal pair independently permits $t_{ij}=(1-d_{ij})t^p_{ij}+e_{ij}$ with $0\le d_{ij}(x)\le D_0$, $|e_{ij}(x)|\le\epsilon$ across the full line. Require nonnegative reciprocal probabilities with row sums at most one. Unused probability returns by reflection. This envelope can include responses that have no unitary realization. Unmeasured absorption at another reservoir requires separate accounting.
* Independent thermal conductances on $HB_i,A_iB_i,A_iC$ lie in $[0,K/m]$. All other $K_{ij}$ vanish.

On the illustrative frequency scale in Section 6 the narrowest nominal half-widths are 10.3267, 10.9614 and 4.0887 MHz for A, B and C. On that pole the corresponding permitted independent shifts in center and half-width are about 3.10, 5.48 and 1.02 kHz. The earlier twelve-probe rows P and W allowed about 0.208 and 0.519 kHz on their narrowest pole. Other tolerances also change.

The spectra, error functions, thermal links and charges are static in the circuit coordinate as bias changes and probes settle. This assumption about bias independence matters for calibration. The exact equality claim is $Q_{\rm total}=Q_*$, including $L$.

# 3. A certified bias interval

Write $v_0$ for `v` in the settings and $R_v$ for the last entry of `radius`. Use $|v-v_0|\le R_v$.

| Row | $v_0$ | $R_v$ | Heat readings for Section 5 |
|:--|--:|--:|--:|
| A | 1.610838778609 | 0.0060 | 5 |
| B | 1.610633845420 | 0.0120 | 6 |
| C | 1.580971522224 | 0.0061 | 5 |

There is a unique equilibrium in the stated probe box at each bias. It has all probe temperatures strictly between 1 and 2 and satisfies
$$
 0.22<-\frac{d Q_{\rm total}}{dv}<1.17 .
$$
The low and high ends bracket $Q_*$ by more than $0.0002$ on each side. Consequently exactly one bias in the interval gives the stated heat on this branch. The branch has local exponential stability at fixed bias under the capacity hypothesis below. Neither global equilibrium uniqueness nor convergence of a particular controller is assumed in the static proof.

Here is the certificate. Normalize currents by $c=1-D_0/2$. Let $G$ stack the normalized probe currents. The reference circuit uses nominal filters, normalized probabilities $t^0_{ij}$ equal to the original nominal probabilities, normalized thermal links $k=K/(2mc)$ and external heat $L_0=0.0002$.

Put $w_0=-v_0$ and use the scalar $w_b=-v$ alongside the probe coordinates $y_i=(-a_i,-b_i)$. For each probe write
$$
 y_i=y_i^0+u_i+s_i(w_b-w_0),
$$
where $y_i^0$ is minus its `center` pair and $s_i$ is its `shear` pair. The pairs use group order $A,B$ and intercept before slope. Each $u_i$ ranges independently within the first four `radius` entries for its group. This follows the common change in probe populations as bias changes, leaving a narrow independent interval for each component. The variable vector is $\xi=((u_i),w_b-w_0)$ with radii $R_j$.

**Rows.** For any affine prices $p_i(x)=p_{i0}+p_{i1}x$, let $Z_p=\sum_i(p_{i0} N_i+p_{i1}W_i)/c$. The auxiliary current $M$ uses prices $(1,0)$ at $H$, zero at $C$ and the pairs `yn` repeated across the probes. It equals $N_H/c$ when $G=0$. Its smaller derivative away from equilibrium is useful in the product below.

Use five representative balance rows numbered 0 through 4 and one output row 5. Rows 0 through 4 use the respective rows of `yc`, row 5 uses `yo`. Split such a row into $(a,q)$ with four-vector $a$ and scalar $q$. For rows 0 through 3 take $b$ to be the same row of `yd`, and for the last two use $b=0$. Put $\lambda=1$ for the output and zero otherwise, and $f=2q+\lambda$.

Choose a representative index $i$. The probe prices at $A_i,B_i$ are $a+(m-1)b$, at the other indices $a-b$, using the two pairs of coefficients in each case. Take $p_H=(fv_0,q),p_C=(0,0)$. Form the actual row
$$
 Z=Z_p+q(L-Q_*)/c+f(v-v_0)M.
$$
Rows 0 through 3 have $q=0$ and are repeated over all indices. They implement a square map $YG$ of the $4m$ probe balances. On those balances the last two rows reduce to
$$
 Z_4=q_4(Q_{\rm total}-Q_*)/c,\qquad
 Z_5=(P+q_5(Q_{\rm total}-Q_*))/c.
$$
The checker verifies $1.43<q_4<1.50$ and $|q_5|<0.062$.

**Bounds and contraction.** Let $Z^0$ mean the reference value and $L_j$ the coordinate row selecting the corresponding variable for a balance row, zero for the output and $M$. For each row the [checker](check.py) encloses
$$
 |Z(0)-Z^0(0)|\le B_j,\qquad
 \sup_{\xi}\sum_l|\partial_l Z-(L_j)_l|R_l\le A_j .
$$
For the balances it proves $|Z^0(0)|+B_j+A_j<R_j$ and $A_j<2R_j/3$. The map $\Phi=\xi-Z_{\rm balances}$ thus sends the box strictly inside itself and contracts in the radius-weighted sup norm. Holding the last coordinate fixed leaves a contraction of the probe box. Since $I-YG_u$ has norm less than one, $Y$ and $G_u$ are invertible. This proves the individual balances, uniqueness in the box and differentiability along the branch. The integral derivatives are dominated by exponential tails uniformly on the box.

In radius-scaled coordinates the derivative of the probe solution with respect to the last coordinate has norm at most $2/3$. Indeed its norm $t$ obeys $t\le(2/3)\max(1,t)$ by differentiating the fixed point. Therefore the derivative of the last component of $\Phi$ on the branch has magnitude at most $2/3$. It follows that $-dQ_{\rm total}/dv$ is between $c/(3q_4)$ and $5c/(3q_4)$. The endpoint margin is bounded below by
$$
 \frac c{q_4}\big(R_v-|Z_4^0(0)|-B_4-A_4\big).
$$
The [log](check.log) reports these checks. At the exact match the power lower bound is
$$
 0.999 c\big(\inf Z_5^0(0)-B_5-A_5\big)-0.0001 .
$$
For any other bias on the branch deduct at most $|q_5|\,|Q_{\rm total}-Q_*|$ from this same bound.

# 4. Verification details

The certificate uses the error lemmas of Sections 5 through 9 of the [bank proof](../2026-12-19-probe-banks/robust.md). This section specifies the adaptations. The full numerical inputs and all code needed to replay the inequalities are included.

**Integration.** The [integrator](integrate.py) works directly with the signed pole lists. All nominal poles are exact, so the root enclosure radius is zero. The absolute tangent $|g|$ is below six. There are at most 24 listed factors across the three filters before dark replication and the minimum half-width is above 0.01. Coincident poles in different filters still count separately in the panel test. On each complex disk the sum of radius-to-pole-distance ratios is at most 0.8, giving the same bound nine per block, $9^6$ per probability and $2\cdot81^2\cdot9^6$ per integrand. The 44-node rational rule on panels in $[-80,80]$, arithmetic at scale $10^{36}$ and exponential tails give the same absolute tolerances $10^{-12}$ per probability mean and $2\cdot10^{-10}$ per whole-line moment. The integrator now includes density moments for both external leads.

**Center and derivatives.** At the center use exactly the signed mixer and cross-group estimates of Section 6 there, for every fixed-price row including $M$. Add $|q|\,0.0002/c$ to the center error for external heat. The reference derivative of the fixed-price part in the last coordinate sums both external intercept derivatives and every probe derivative paired with its `shear`. The product contributes $-f M^0(0)$ to this derivative. The center is permutation invariant. The labels first index and rest in each group suffice for the reference derivative. The program sums identical rest derivatives with their multiplicities before taking absolute values. It bounds every perturbed derivative separately.

On a panel $[l,h]$ the physical coordinate radii are the independent radii plus $R_v|s_i|$ componentwise, and $(R_v,0)$ at each external lead. Denote these by $(r_{i0},r_{i1})$ and put $H_i=r_{i0}+r_{i1}\max(|l|,|h|)$. These bounds apply also to radius-weighted derivatives in the sheared coordinates by the triangle inequality. Use Section 7 there with these enlarged radii and the following refinement.

Write $G_i$ for the upper bound on the logistic density at the reference state over the panel. Let $J_i$ bound $|1-2f_i|$ there using both endpoints. The absolute first and second derivatives of the density with respect to its logit are bounded respectively by the density times $|1-2f_i|$ and the density itself, since the second factor is $|1-6f_i(1-f_i)|\le1$. The density changes by at most
$$
 G_i\left(J_i H_i+\frac{H_i^2}{2(1-H_i)}\right),
$$
by Taylor's theorem and the logarithmic derivative bound one. For edge $ij$ let $B_{ij}$ bound its mean absolute normalized probability change, as in Section 5 there. For a fixed price, add to the weighted derivative allowance the panel length times $\max |p_i-p_j|$ times the sum over endpoints $k=i,j$ of
$$
 H_k G_k\left[B_{ij}
   +(\overline{t_{ij}^0}+B_{ij})
   \left(J_k H_k+\frac{H_k^2}{2(1-H_k)}\right)\right].
$$
The thermal derivative uses the enlarged slope radii. Center and derivative tails each use $10^{-7}$ as in the bank proof. All state radii after enlargement are below $1/20$.

For the product $f(v-v_0)M$, after its reference linear term, the additional weighted derivative allowance is
$$
 |f|R_v(B_M+2A_M).
$$
Indeed $|M-M^0(0)|\le B_M+A_M$, and the derivative of $M$ costs a second $A_M$. This explains the separate auxiliary row 6 in the log.

**Stability.** At fixed bias use the original quadratic-form correction in Section 8 there with the enlarged physical radii. In particular the unrefined density change $G_i H_i/(1-H_i)$ suffices for that check. The symmetric part of the derivative of $G$ with respect to the physical $y_i$ exceeds $0.01I$ throughout the box. The common and zero-sum subspace pivots in the log check the corrected reference matrices. Local exponential stability follows for $C(y)\dot y=-G(y)$ with smooth symmetric positive-definite capacity $C$. The heat calibration presumes the branch is reached at each setting. No settling time follows from the electrical design alone.

# 5. Finite precision calibration

Assume a common bias command is realized within $\sigma=0.00001$ and each settled reading of total heat relative to $Q_*$ has error at most $0.0001$. Both bounds are absolute. The two lead potentials must track the stated ratio, so this covers error on their common control. Keep both endpoints of the command interval $\sigma$ inside the certified interval. The effective reading error relative to the command is at most $\delta=0.0001+1.17\sigma$.

Use $d=-0.000125$. Start at the midpoint. If the reading exceeds $d$, replace the lower endpoint by that command. Otherwise replace the upper endpoint. Repeat for the table's number of readings. Finally command the stored upper endpoint. The [tool](trim.py) takes the row and the chronological history of relative readings, returning the next command.

Writing $e(v)=Q_{\rm total}(v)-Q_*$, the lower command always has $e\ge d-\delta$ and the upper has $e\le d+\delta$. This holds initially by the endpoint margin, then by the decision rule. After $n$ readings the true operating heat including final setting error satisfies
$$
 d-\delta-1.17\left(\frac{2(R_v-\sigma)}{2^n}+\sigma\right)
 \le e \le d+\delta+1.17\sigma .
$$
The [checks](trim.log) place this interval inside $(-0.0007,0)$. The output allowance in Section 3 proves $P_{\rm net}>0.37580$ for all three rows. This procedure needs heat readings and reproducible bias control. It does not require fitting individual probe temperatures during adjustment. It does assume the stated component tolerances and static response.

# 6. One through measurement before heat tests

A two-port rejection test uses $H$ to $C$ with all probe ports matched. Under the illustrative complex-envelope convention $5\,\mathrm{GHz}+100\,\mathrm{MHz}\cdot x$, use a 4 kHz band centered at 5.032820 GHz for A, 5.034540 GHz for B or 5.026460 GHz for C. Normalize linear received power to incident power. Allow any nonnegative weighting of total mass one within this band. Include frequency uncertainty in its support.

The undisturbed through probability is $|b_s|^2=(1+\Re(E_+/E_-))/2$. This identity is independent of both group mixers and all other filters. At the band center $x_0$ the [checker](screen.py) evaluates it using only rational numbers. The half-band is $\Delta x=0.00002$. For a pole $(a,b)$ define $r=\sqrt{(x_0-a)^2+b^2}$ and $h=\Delta x+1.415\rho|b|$. Since $r>h$, the argument of the numerator can change by at most $h/(r-h)$ by integrating its logarithmic derivative. The denominator changes oppositely. The half-difference angle thus changes by at most $\psi+\sum h/(r-h)$. The squared cosine is 1-Lipschitz. Apply suppression and extra-path allowances to the resulting interval. Reject only if the calibrated measurement interval is disjoint from it.

As a deliberate fault, move only the narrowest $s$ pole's center by $1\%$ of its own half-width, in either direction. Leave all other parameters nominal. The [log](screen.log) checks a gap exceeding twice a $0.001$ absolute power-fraction error for all six tests. For illustration, a reading $0.510$ with error $0.001$ rejects every row. A reading $0.500$ at the same uncertainty is inconclusive.

This test can reject a circuit that violates the assumptions. It cannot validate the other filters, thermal behavior, all-energy return of unused probability or net transport gain. A physical real-frequency implementation would require a suitable broadband extension with negative-frequency symmetry. All RF examples are synthetic.
