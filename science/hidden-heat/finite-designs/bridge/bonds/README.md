# What happens when the materials are imperfectly bonded?

**Follow-up · 27 December 2026.** We can now [certify the peak throughout the stated resistance range](sweep/README.md), even for independent profiles. [Optimized trials](optimized/README.md) also bracket a sign reversal for each cooling law with one common uniform resistance. The [all-resistance calculation](optimized/extreme.md) proves the corresponding mean always falls. The estimates below record the earlier method and its limits.

**27 December 2026 · Addendum to the [rectangular plate](../README.md).** This is a proposed continuum proof with a rational arithmetic certificate. The added bridge connects unlike materials in the original design. Putting resistance at every remaining change of material could alter the temperature pattern. We allow independent contact resistances, including perfect contacts, in the two specimens.

## 1. Results at the illustrative scale

Use the same 32 by 16 by 1 mm specimens, generation of 2.56 W, fixed geometry and nominal bulk materials as in the [surface calculation](../window.md). The new parameter is thermal contact resistance **per unit area** at internal unlike-material interfaces. Temperature can jump in proportion to normal heat flux there. Allow every interface its own nonnegative resistance up to the specified cap, constant on each segment of a finite partition and independent of depth. No additional heat capacity, source or lateral conduction within an interface is modeled. Same-material regions are continuously bonded. The base conditions concern the external edge and are unchanged. Compare like cooling conditions.

### A surface signal and a simultaneous decrease in the mean

With insulated broad faces, write $T$ for the average over the same 1 mm corner square on either face, and $A$ for the volume mean. All temperatures are rises above the bath. Each table entry is a **strict lower bound** for the indicated change. The two specimens can have different interface errors.

| Resistance cap in m² K/W | Fixed bottom, $T_1-T_0$ | Fixed bottom, mean drop | Finite bottom, $T_1-T_0$ | Finite bottom, mean drop |
|---|---:|---:|---:|---:|
| $10^{-6}$ | 3.66 K | 9.83% | 3.33 K | 1.66% |
| $5\times10^{-6}$ | 2.06 K | 8.47% | 1.58 K | 0.62% |
| $7\times10^{-6}$ | 1.25 K | 7.80% | 0.70 K | 0.10% |

The finite bottom condition here and below is exchange of $10^4$ W/(m² K) into the reference reservoir. A separate combined test allows broad-face losses up to 5 W/(m² K) and source errors up to 0.5% throughout either sample. With internal resistance at most $10^{-7}$ m² K/W the same window gains over 2.71 K for the fixed bottom and over 0.71 K for finite exchange. At $2\times10^{-7}$ m² K/W these bounds are 2.50 K and 0.27 K. These combined tests keep bulk conductivities fixed. They do not assert a mean drop.

### The true peak

A stronger conclusion about the maximum costs much tighter resistance bounds with this method. At fixed uniform generation and with both broad faces insulated, the [peak proof](peak.md) and the certificate give the following strict lower bounds on $100(M_1/M_0-1)$.

| Resistance cap in m² K/W | Fixed bottom | Finite bottom |
|---|---:|---:|
| $10^{-10}$ | 16.30% | 10.12% |
| $5\times10^{-10}$ | 10.81% | 5.23% |
| $10^{-9}$ | 6.89% | 1.71% |

One useful asymmetric comparison follows without bounding the modified peak from above. If all baseline joins are at most $5\times10^{-10}$ m² K/W and all modified joins may reach $7\times10^{-6}$ m² K/W, the new window exceeds the old peak by over 0.42 K with fixed cooling and over 0.24 K with finite exchange. Use the lower window bound for the modified plate and the upper peak bound for the initial one. This also covers an initially perfectly bonded plate with resistance introduced only during the modification.

These are sufficient conditions. We have no evidence of a transition at the last row. The window result alone cannot determine how the global peak changes at larger resistance. There is no claim that a particular fabrication technique meets these limits.

## 2. A bound using two different source fields

Use the dimensionless coordinates of the main proof. A resistance $R$ in these coordinates corresponds to $10^{-3}R$ m² K/W since the unit is $L/k_{\min}$. Work first on the rectangle with no depth variation. Let $K_R$ map a source to its steady temperature for the actual contacts, where $R$ denotes their common upper bound. It is a self-adjoint positive operator on $L^2$. Its bilinear form for diffusion is given by polarization of

$$
 E_R(v)=\int_\Omega k|\nabla v|^2+
 \sum_e \int_e \frac{[v]^2}{R_e} + h\int_{y=0} v^2 .
$$

Here $e$ ranges over positive-resistance segments, $[v]$ is the trace difference, and $h=10$ for finite cooling. For a fixed-temperature bottom remove the last term and impose zero trace there. Take piecewise $H^1$ functions continuous across perfect bonds. The form is coercive for each finite design by the connected partition and the cooled bottom. For example the vertical-line estimate of the [peak note](peak.md) controls the bulk norm for finite resistance, and zero trace works the same way. Standard minimization gives

$$
 \langle w,K_R w\rangle=\sup_v\{2\langle w,v\rangle-E_R(v)\}.
$$

In particular $K_R-K_0$ is positive semidefinite by restricting the competitors to continuous functions. This is a quadratic-form ordering. It does not give pointwise ordering of temperatures.

Take $f=1$ and $g$ the indicator of the unit square $[0,1]\times[15,16]$. The window reading at unit generation is $\langle g,K_R f\rangle$. For a load $w=f$ or $g$, choose a continuous trial temperature $U_w$ and a flux $q_w$ with divergence $w$, continuous normal component, and zero normal flux on insulated edges. Define

$$
 P_w=2\langle w,U_w\rangle-E_0(U_w),\quad
 D_w=\int_\Omega |q_w|^2/k+\int_{y=0}|q_w\cdot n|^2/h,\quad
 C_w=\sum_{\rm joins}\int_e |q_w\cdot n|^2 .
$$

The bottom integral in $D_w$ is omitted in the zero-temperature case. Count each unlike-material join once, including segments where the actual resistance vanishes. Integration by parts block by block, and completing the square in the bulk, jump and bottom terms, gives

$$
 P_w\le\langle w,K_0 w\rangle\le\langle w,K_R w\rangle\le D_w+R C_w.
$$

Indeed the interface term is bounded by maximizing $2jt-t^2/R_e$ in a signed trace jump $t$, giving $R_e j^2$ for normal current $j$. The other terms are exactly those in the [main proof](../README.md). Consequently $E_R(K_Rw-U_w)\le D_w-P_w+R C_w$ by expanding the square and using the weak equation.

With $\sigma_w=D_w-P_w$, positivity and Cauchy–Schwarz now imply

$$
 |\langle g,(K_R-K_0) f\rangle|
 \le \sqrt{(\sigma_f+RC_f)(\sigma_g+RC_g)}=J .
$$

This is why the auxiliary source matters. The contact contribution inside each factor is linear in resistance. When it dominates both numerical slacks, the product bound on the **reading** is also linear in resistance. Controlling the temperature error in energy alone loses a square root.

## 3. Converting the checks into the table

For each specimen the perfectly bonded window reading is within $1.23\sqrt{\sigma_f}$ of $\langle g,U_f\rangle$ by the [vertical integral estimate](../window.md). The contact model therefore needs at most $1.23\sqrt{\sigma_f}+J$ on either side of this trial reading. For the mean use $512 A=\langle f,K_R f\rangle$ and the bounds of §2. For the peak use $\delta=\sqrt{\sigma_f+R C_f}$ in the [piecewise energy proof](peak.md) when $R\le0.001$. Total join lengths are 61 before and 57 after. The modified trial lower bound uses the top-left square of side $1/16$ as in the original certificate.

For the combined test let $H=\sup U_f+c\delta+1/512$ bound the modified planar peak. Take $b=\eta=0.005$ for the broad-face exchange cap and generation error. If $W_-$ is the modified lower window bound just obtained, a lower bound for the surface average is

$$
 (1-\eta)\left((1-2bH)W_- - bH/6\right).
$$

Use the original upper window bound multiplied by $1+\eta$ for the other specimen. To justify this extension, the [thickness cosine argument](../window.md) applies to the form $E_R$ because the contact coefficients are independent of thickness. Projecting onto each cosine leaves the jump term in the planar operator. Comparison with a constant still works since a constant has zero jumps. The positive-part test used for comparison is valid since $[w][w_+]\ge [w_+]^2$ on each segment. With $R\le0.0002$ here the peak estimate is applicable and the factor $1-2bH$ is positive.

### Reproduction

Run **OPENBLAS_NUM_THREADS=1 python3 -B verify_bonds.py** here, with NumPy and SciPy and assertions enabled. [Script](verify_bonds.py) · [Auxiliary trial generator](dual.py) · [Run log](bonds.txt). The script computes the eight sets of inequalities below with rational arithmetic on rounded fields. The table shows the thresholds used for the slacks, interface costs, and baselines. For the last two columns the bounds are upper bounds before and lower bounds after for the window, and lower bounds before and upper bounds after for the integral. In all cases $\sigma_g<2\times10^{-7}$.

| Bottom | Sample | $\sqrt{\sigma_f}$ below | $C_f$ below | $C_g$ below | Trial window | $P_f$ before or $D_f$ after |
|---|---|---:|---:|---:|---:|---:|
| Fixed | Before | 0.002 | 5870 | 0.311 | 2.95634 | 1294.09 |
| Fixed | After | 0.003 | 4390 | 0.322 | 3.77637 | 1162.42 |
| Exchange | Before | 0.002 | 6111 | 0.326 | 5.11092 | 2153.65 |
| Exchange | After | 0.002 | 5592 | 0.330 | 5.87020 | 2112.30 |

For $f$ use the original flux $(W_y,y-16-W_x)$. For $g$ use $(W_y,-\mathbf{1}_{x<1}\min(16-y,1)-W_x)$. The added vertical component has the required divergence and vanishes at the top. Its discontinuity across $x=1$ is tangential. The stream function has the same zero traces as before. On an edge of length $l$ the integral of $(v-W')^2$ for constant $v$ is $lv^2-2v(W(l)-W(0))+\int|W'|^2$. All joins are unions of full polynomial cell edges. The edge stiffness matrix integrates the final term exactly. The bounds on $P_f,D_f$ and all square roots in the final comparisons use outward rounding.

**Earlier open calculation, now resolved in the follow-up.** The peak estimate here uses continuous temperature trials even at imperfect contacts. Optimizing discontinuous trials and including the interface contribution in the flux minimization should reduce the error at a specified positive resistance. The [square-average proof](sweep/README.md) now covers the true peak over the full range.
