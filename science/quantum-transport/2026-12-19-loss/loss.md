# Three resonances with imperfect mixers and a larger routing tolerance

**Proposed computer-assisted bounds.** A three-pole reciprocal design delivers over **1.18% more net power** than the ideal direct one-mode maximum under the same heat cap. This guarantee combines 2% attenuation, half-percent resonance offsets, imperfect mixing, phase noise, thermal leaks and an absolute routing error of $10^{-3}$ per pair **before attenuation**. Allowing additional routes to use reflected probability after attenuation enlarges the error class and can change the outcome. We give an exact failure example and separate positive guarantees for this larger class.

The routing tolerance is 100 times that of the [earlier three-pole certificate](../2026-12-19-three-poles/paper.md). These are new designs. The certified margins are smaller. Some are below two tenths of one percent, where omitted physical effects could easily matter. No hardware has been tested.

## 1. Comparison and operating points

Use the full real energy line, $h=k_B=1$, $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v>0$, and one mode at each terminal $H,A,B,C$. The [direct benchmark](../2026-12-19-matched-heat/matched.md) is $P_*=0.316346711370\ldots$ at hot heat $Q_*=1.520925068455\ldots$. The extra resources here are two floating Fermi probes and an energy-dependent four-port.

Write $x=E-2v$, $f_i=1/(1+\exp(a_i+b_i x))$, $T_i=1/b_i$, $\mu_i=2v-a_i/b_i$. The two outgoing moments are
$$
 F_i=\sum_j\int_{\mathbb R}(1,x)^\top t_{ij}(f_i-f_j)\,dx+
 \left(0,\sum_j K_{ij}(T_i-T_j)\right)^\top.
$$
The fixed symmetric conductances are independently in $[0,0.05]$ on $HB,AB,AC$ and zero elsewhere. Require $F_A=F_B=0$. Gross power and hot heat are $P=vF_{H,0}$ and $Q=2P+F_{H,1}$. Include separate external costs
$$
 P_{\mathrm{net}}=(1-\ell)P-C,\qquad Q_{\mathrm{total}}=Q+L,
 \qquad 0\le\ell\le0.001,\quad 0\le C\le10^{-4},\quad 0\le L\le0.0004.
$$
These costs do not alter the balances. Each [input row](loss.json) gives a fixed bias, nominal gate, center and box for the unknown $y=(-a_A,-b_A,-a_B,-b_B)$, and a matrix for the interval proof. Every admitted simultaneous error choice has a balanced solution unique in this box, with both probe temperatures in $(1,2)$. Scattering and the environment remain fixed as the probes equilibrate.

Use $\rho$ for each pole's center and half-width tolerance in units of its own nominal half-width. The constant phase tolerance on each scalar branch is numerically $\rho$ radians. The centered phase noise limit is $\sigma$ radians RMS per branch. Each of the two static mixer angles can deviate by $m$ radians from $\pi/4$. Attenuation is fractional suppression of transmission probability, up to $d$ on each edge. The residual limit is $\epsilon=0.001$ on each unordered pair throughout.

| Row | $v$ | $\rho$ | $\sigma$ | $m$ | $d$ | Residual model | Net power above | Total heat below | Gain above |
|---:|---:|---:|---:|---:|---:|:---|---:|---:|---:|
| 0 | 1.538 | .010 | .010 | .005 | 2% | Before | .31715 | 1.51902 | 0.25% |
| 1 | 1.546 | .005 | .010 | .005 | 2% | Before | .32008 | 1.51831 | 1.18% |
| 2 | 1.543 | .005 | .010 | .010 | 2% | Before | .31821 | 1.51834 | 0.58% |
| 3 | 1.531 | .010 | .010 | .005 | 0.5% | After | .31714 | 1.51639 | 0.25% |
| 4 | 1.538 | .005 | .010 | .005 | 1% | After | .31804 | 1.51607 | 0.53% |
| 5 | 1.539 | .005 | .010 | .005 | 0% | After | .32178 | 1.51502 | 1.71% |
| 6 | 1.538 | .003 | .010 | .005 | 1% | After | .31873 | 1.51567 | 0.75% |
| 7 | 1.536 | .0025 | .0025 | .0025 | 2% | After | .31648 | 1.52022 | 0.04% |
| 8 | 1.535 | .001 | .001 | .001 | 2% | After | .31695 | 1.51974 | 0.19% |

### What attenuation means

Let $t^m$ denote the effective response including the poles, mixers and stationary phase noise. In either model attenuation can be common at every energy or vary independently by pair and energy. Let $1-d\le r_{ij}(x)\le1$. The final probabilities are reciprocal and come from a unitary or a stationary mixture of elastic unitaries. The error law describes suppression of routed probability. Unrouted probability can be reflected. It gives no free disposal of heat into unmodeled reservoirs.

* **Before.** Allow $\widehat t=t^m+u$ with $|u_{ij}|\le\epsilon$, nonnegative and reciprocal, with off-diagonal row sums at most one. Then $t_{ij}=r_{ij}\widehat t_{ij}$ for $i\ne j$. A physical pre-attenuation scattering law automatically obeys this row condition.
* **After.** Allow $t_{ij}=r_{ij}t^m_{ij}+e_{ij}$ with $|e_{ij}|\le\epsilon$. Only the final law must be physically admissible. This allows residual paths to use some reflected probability. Rows 3–8 also cover the Before model at their stated parameters.

For rows 0–2 the proof in fact permits the After model with the additional condition $\sum_{j\ne i} e_{ij}\le 0.05\epsilon$ on each row at each energy. To see why this covers Before, take $e_{ij}=r_{ij}u_{ij}$. Every off-diagonal row sum of $t^m$ is one. Therefore $\sum_{j\ne i}u_{ij}\le0$. The sum after multiplication is at most $3d\epsilon/2$ by subtracting the midpoint $1-d/2$ from each factor. Here $3d/2\le0.03$. In the common attenuation case the sum remains nonpositive. Keeping the same pre-admissible residual $u$ and adding it after attenuation, with $e=u$, also keeps the sum nonpositive. The failure in Section 4 requires a larger error class.

## 2. Imperfect mixing

Each nominal gate in the input has real root lists $p,z$ and gain $g$. Use
$$
 A=g\prod_j(x-z_j),\quad B=\prod_j(x-p_j),\qquad s=A^2/(A^2+B^2).
$$
The [earlier construction](../2026-12-19-three-poles/paper.md) gives two scalar all-pass branches $(B\pm iA)/D$ with $D$ the lower-half-plane spectral factor of $A^2+B^2$. Each branch is a constant phase times a product of factors $(x-a-ib)/(x-a+ib)$ with $b>0$. Disjoint Rouché disks certify three distinct nominal poles, each half-width above 0.36. The determinant has six poles with multiplicity. These counts apply only to the nominal gate. The pole offsets are fixed over energy, as are the branch phase biases. Random phase changes have mean zero at each energy and may be correlated between branches. We use stationary mean probabilities with reciprocal return in each event. The model excludes energy transfer by modulation and probe-state-dependent spectra.

For branch amplitudes $u,v'$ use a forward transfer between $(H,A)$ and $(B,C)$ given by
$$
 X O(\theta_2)\operatorname{diag}(u,v')O(\theta_1)^\top,\qquad
 O(\theta)=\begin{pmatrix}\cos\theta&-\sin\theta\\\sin\theta&\cos\theta\end{pmatrix},
$$
where $X$ swaps the two rows and $\theta_i=\pi/4+\gamma_i$, $|\gamma_i|\le m$. Use the transpose on return. The full four-port is symmetric and unitary. At nominal mixing it has the required probabilities, up to irrelevant port phase choices. The claim covers static real mixing-angle errors with any additional internal relative phase charged to the phase budget.

If $s_f$ is the stationary mean of the squared sine of half the perturbed branch phase difference, direct expansion gives
$$
 s_m=a+(1-a-b)s_f,\qquad
 a=\sin^2(\gamma_2-\gamma_1),\quad b=\sin^2(\gamma_2+\gamma_1),\qquad
 a+b\le4m^2.
$$
In the order $HB,HC,AB,AC,BC,HA$ the probabilities are $(s_m,1-s_m,1-s_m,s_m,0,0)$. Thus a constant mixer error costs only second order in its angular size. At $m=0.005$ the power splitting fraction of either mixer can change by almost 0.005 from one half.

## 3. Changes to the interval proof

The [exact checker](loss_check.py) imports the three-pole quadrature, pole-disk and phase bounds. Their [derivation](../2026-12-19-three-poles/paper.md) applies unchanged to the nominal gates and base moments. We describe the additions so that the treatment of simultaneous errors can be checked separately.

Divide all balances and both gross outputs by $R=1-d/2$. Work with conductance midpoint and radius $0.025/R$, nominal gate probabilities $t^0$, and
$$
 t/R=(1+\eta)t^m+e/R,\qquad |\eta|\le \lambda=(1-R)/R.
$$
The final outputs are multiplied by $R$ before applying the external costs. Omitted tails in the electronic bounds are multiplied by $1/R$. The six adjusted rows use the supplied matrix $Y$ on the two normalized moment pairs of $A,B$, adding the normalized power and heat in the final two rows. At a root these last two rows give the desired outputs. On a center row an edge contributes a weight $w_e=p_e(x)(f_i-f_j)$ with $p_e$ affine. Derivative weights use $p_e x^k f_i(1-f_i)$, $k=0,1$, at an incident probe with the appropriate sign.

### Three simultaneous spectral terms

On an active edge the fabricated gate and its complement satisfy
$$
 t^m-t^0=(1-a-b)(t^f-t^0)+a(\mathbf1_{e\in\{HB,AC\}}-t^0)
 +b(\mathbf1_{e\in\{HC,AB\}}-t^0),
$$
where $t^f$ uses $s_f$ with ideal mixers. The first multiplier is a common constant in $[0,1]$. Thus the earlier signed linear-response integrals across all energies and edges still apply. The two new coefficients are integrated as signed quantities over the same domain before multiplying the larger absolute value by $4m^2$. A base moment error is charged twice on their differences. For the nominally absent pairs $BC,HA$ only the residual term contributes.

On a sign cell write $J=\int |w_e|$, $T=\int |w_e| t^0$, $S=2\sqrt{T(J-T)}$, and let $A_0$ bound the full deterministic half-angle change, $d_0$ its nonlinear remainder as in the earlier paper. The center error beyond the signed pole terms costs $S d_0+(A_0^2+\sigma^2)J$. A bound for the full shift including the mixer is
$$
 B_0=S A_0+(A_0^2+\sigma^2+4m^2)J .
$$
To cover the simultaneous attenuation add $\lambda(T+B_0)$ on every active cell. For derivatives the total error beyond numerical rounding is bounded by $B_0+\lambda(T+B_0)+\epsilon J/R$, using the corresponding derivative weight. The center residual is treated separately.

### A joint bound for four residual paths

Set $\chi=0.05$ in the first three rows and $\chi=1$ in the remaining rows. In the first case use normalized residuals $d_e=e_e/\epsilon$. The two absent edges $BC,HA$ have $0\le d_e\le1$. Each of $HC,AB$ shares a vertex with each of $BC,HA$. The third incident residual is at least $-1$, so the sum of any such two normalized residuals is at most $1+\chi$. Their positive parts also satisfy this bound. For weights $w$ let
$$
 A_+=\sum_{e\in\{HC,AB\}}[w_e]_+,\qquad B_+=\sum_{e\in\{BC,HA\}}[w_e]_+ .
$$
Then $\sum_e w_e d_e$ is at most
$$
 S_\chi(w)=\sum_{e\in\{HB,HC,AB,AC\}}|w_e|+B_+-(1-\chi)\min(A_+,B_+).
$$
Indeed the maxima of the positive residuals in the two groups are each at most one and sum to at most $1+\chi$. Maximizing their positive contribution gives $A_++B_+-(1-\chi)\min(A_+,B_+)$. Negative active weights cost their absolute value. For $\chi=1$ the same formula holds without any row condition. The bound is convex in $w$ because the coupled positive term is $\max(A_++\chi B_+,\chi A_++B_+)$. It is Lipschitz with constant one in each coordinate. Apply it separately to $w$ and $-w$, integrate, and charge $\epsilon/R$ times the larger upper bound.

When $\chi=1$, each weight has constant sign on the chosen cells, so the base moments suffice. Otherwise interpolate the weights between endpoints on a cell of length $h\le1/2$. For $p_e=a_e+b_e x$ put $P_e=\max |p_e|$ on the cell. With $G_i$ bounding the logistic density at terminal $i$, the sum of the absolute second derivatives is bounded by
$$
 M=\sum_{e=(i,j)}(P_e+2|b_e|)(G_i+G_j).
$$
This follows from slopes at most one and the bound of the logistic density on the absolute second derivative of a Fermi function in its logit. The value at the left endpoint with its rounding allowance divided by $1-h$ bounds the density everywhere, since the logarithmic derivative is at most one in magnitude. The checker uses $10^{-30}$ as absolute endpoint occupation error, larger than the inherited $2\cdot10^4/10^{36}$. The density as a function of occupation is one-Lipschitz. By convexity the integral of the support bound for the interpolated weights is at most $h/2$ times the two endpoint values summed. Add $h^3 M/12$ for the integrated interpolation error and $2h\cdot10^{-30}\sum_e P_e$ for endpoint rounding.

### Re-equilibration

The same full and line-segment derivative enclosures as in the earlier paper apply, since actual probabilities are fixed and nonnegative. For the first four adjusted rows the weighted derivative of the fixed-point map has maximum norm below 0.24. The center displacement plus the integrated derivative allowance is below 0.95 times each radius. This proves existence and uniqueness in the box. The two remaining adjusted rows give the displayed bounds. The 32 elimination pivots per row also verify the symmetric-part bound $0.10I$ for the normalized raw probe Jacobian, hence at least $0.099I$ before normalization. Any dynamical interpretation of this last bound needs the separate storage assumptions in the earlier paper.

## 4. A failure when the residual paths bypass attenuation

Take row 0 and remove only the additional residual row condition. Keep all other tolerances, including a common attenuation factor 0.98. The [adverse input](adverse.json) specifies a perturbed gate. Its pole disks match those of row 0 by sign and ordering. The [counterexample checker](adverse.py) verifies both real-coordinate shifts and half-width shifts with the disk uncertainties. The branch constant phases differ by $\pm(\arctan g'-\arctan g)$ with $|g'-g|<0.01(1+gg')$. Thus each static phase shift is allowed.

Take equal mixer offsets $\arctan(0.005)$, and use equally likely opposite branch noises with values $\pm\arctan(0.01)$. If $s'$ is the adverse nominal gate, the averaged routed power is
$$
 s_m=\left(\frac{1-z^2}{1+z^2}\right)^2
 [(1-2\nu)s'+\nu],\qquad z=0.005,\quad \nu=0.01^2/(1+0.01^2).
$$
Use a stationary mixture of this four-port with weight 0.98, the two reciprocal permutations $(HC)(AB)$ and $(HA)(BC)$ each with weight 0.001, and reflection with weight 0.018. Every post-attenuation residual is at most 0.001, but each row has positive residual sum 0.002. Use $K_{AB}=0.05$ and the other two conductances zero. Even with zero external costs, the exact balanced solution has
$$
 0.3161<P<0.3163<P_*,\qquad 1.473<Q<1.474<Q_* .
$$
The probabilities are nonnegative affine combinations of the adverse gate or its complement and one, with coefficient sum at most one. The same rational quadrature therefore applies to each moment. The checker proves contraction and self-mapping in a small box strictly inside the original row 0 box. It additionally proves a derivative norm below 0.9 on the original box, so a second equilibrium there is impossible. The counterexample concerns this design and error model. It gives no upper bound on other designs.

For the same equilibrium, a direct engine restricted to its lower heat loses at zero cost. It wins even there if the four-port pays just the fractional electrical loss 0.001. See the [direct comparison](tighter.md) and the [break-even calculation](break_even.md).

## 5. Reproduction

With the sibling three-pole and matched-heat folders in place, run the two standard-library certificates from this folder.

~~~sh
python3 -B loss_check.py
python3 -B adverse.py
~~~

The optional **python3 -B search_loss.py** starts from the first earlier three-pole input and varies the bias, six real polynomial roots and log gain using sequential least squares and approximate sensitivities. Its heat targets are 1.515, 1.513 and 1.517 for rows 0–2, 3–6 and 7–8 respectively. In this run all nine returned designs agreed with the archived bias, roots and gain to within 0.00047 before rounding. The surrogate objectives neither certify the error cases nor establish optimality. Numerical search and replay require NumPy and SciPy.

The optional **python3 -B loss_replay.py** constructs the branch and mixer matrices independently, then solves the unshifted balances on two grids. It tests 1,224 equilibria per grid, including skewed centered noise, mixer corners, all eight thermal corners and examples of both orderings of the residual. The largest output difference between the grids was below $2\cdot10^{-14}$. For the adverse example it found gross power about 0.316204707 and heat about 1.473267362. These numerical checks are separate from the interval proof.

The gain depends on how unmodeled transmissions and attenuation combine. A useful calibration experiment would resolve the four active probabilities and two leakage paths simultaneously and test their common row sums after estimating attenuation. A total loss figure alone does not establish the required residual model. Device dissipation, finite equilibration times, inelastic sidebands and unmodeled reservoirs remain outside these guarantees.
