# Finite contacts, independent manufacturing errors and leakage into the probes

**Proposed uniform certificate.** We give two engines using the [model and balances](theorem.md) in Section 1 of the optimization paper. They have four or eight parallel channels. Each channel is a series of four coupled sites. Each probe has one additional full contact to its own lead. All temperatures are positive, both external potentials and both external temperatures are fixed, and all scattering probabilities are state independent.

## 1. Design and error boxes

Use $V=3.3$. All energies below are in units of the cold thermal energy $k_B T_C$, voltages in $k_B T_C/e$, particle rates in $k_B T_C/h$ and power and heat rates in $(k_B T_C)^2/h$ where $h$ here denotes Planck's constant.

| Channels | Nominal energy $m$ | Scale $w$ | Power floor | Total allowed leak |
|---|---|---|---|---|
| 4 | 6.86572 | .18487 | .0201465 | .000022 |
| 8 | 6.78930 | .12759 | .0200970 | .000600 |

Every site has nominal energy $m$. Hoppings are $w(a,b,a)$, and the retarded self-energies at the ends are $-iw\gamma$. Use the [earlier four-site formula](../2026-12-20-steady-emulation/bridge/chain/README.md) or the following exact nominal values, used as decimal design choices in the independent error test,
$$
 a=.86214804647447129,\quad b=.68704051135756668,\quad
 \gamma=.97909303558240109.
$$
A separate profile-preserving test uses the exact algebraic parameters of the earlier formula. The use of chains as energy filters has [prior literature](https://doi.org/10.1103/PhysRevB.104.045424). Our calculations concern explicit tolerances, leakage and stability in a floating-probe network.

Each of the following tests on its own certifies the full target including leakage.

* **Individual errors.** Each site energy can vary by up to .001 in absolute energy, each of the three hoppings and each of the two endpoint damping parameters by up to 0.5% of its nominal value. All 36 or 72 parameters may vary independently and at once. Keep them fixed during the dynamics.
* **Whole-filter errors.** Each channel may independently change its center and scale by up to .0008 for four channels, .0009 for eight. It must preserve the specified quartic transmission profile. This second test is separate from the individual error budget.

The thermal box is $1.99976\le T\le2$ and $1\le U\le1.00013$. The passive local heat currents must satisfy
$$
 H(T)\ge200(2-T),\qquad C(U)\ge200(U-1)
$$
on that box and vanish at their respective bath temperatures. They are continuously differentiable, with $H'\le0$, $C'\ge0$. For example the laws $k_A(2^5-T^5)$ and $k_B'(U^5-1)$ work with both coefficients at least 40. This is a sufficient design condition, with no upper bound. It indicates the conductance demanded of the two added contacts.

On this box permit **any split** of the tabulated total leak among $d_{HC},d_{AC},d_{HB},d_{AB}$ provided the rates are nonnegative and the cap holds everywhere. The first is constant. The next two are differentiable passive functions of their respective probe temperature with $d'_{AC}\ge0$ and $d'_{HB}\le0$. The last may be a differentiable function of both temperatures, with each absolute partial derivative at most .01. For example, any allocation to linear or fifth-power links that satisfies the cap meets this derivative test for the interprobe link. This includes nonzero paths affecting both probe temperatures.

## 2. Existence and efficiency

Let $W=Q-6.9I$. Give $I$ and $W$ these ranges.

| Channels | $I$ | $W$ |
|---|---|---|
| 4 | [.006105, .00647] | [.000210, .000267] |
| 8 | [.00609, .00663] | [−.000425, −.000315] |

At all points of these boxes times the thermal box, evaluate $(I',W')=\int (1,E-6.9)\tau j\,dE$ with potentials $-I,3.3+I$ and temperatures $T,U$. [filters.py](filters.py) encloses the image strictly inside the input rectangle for every allowed device. For example, in the individual-error test the eight-channel image has $I'$ between .0061751869 and .0065982764 and $W'$ between −.0003923012 and −.0003540804.

The functions $I'-I,W'-W$ therefore have opposite signs on their respective faces. In the first temperature equation (1) subtract the right side from the left side. At the low $T$ face the left side alone is at least .048, above the maximum right side. At $T=2$ it is zero and the right side is positive. For the other equation the right side is positive at $U=1$ and less than .026 at $U=1.00013$, where its left side is at least .026. All four pairs of inequalities are strict. The intermediate value theorem on a box (Poincaré–Miranda) gives a simultaneous zero for the actual thermal functions. We never set probe temperatures from external thermostats in this finite design.

For lower current endpoint $L$ and upper $W$ endpoint $Z$, the heat allowance is at least
$$
 (3.3/.475-6.9)L-Z.
$$
This exceeds .000022 and .000600 respectively. Adding the worst permitted leakage gives efficiency above .475 in both cases. All local heat supplied on the hot side is already in $Q+d$. The lower bounds on **electronic** efficiency printed by the checker use $\max(Z,0)$, conservatively ignoring a negative $Z$.

## 3. How the integer enclosure works

In the profile-preserving case the per-channel probability is $1/(1+B(x)^2)$ with $B(x)=(x^2-1/2)^2-.15$, $x=(E-m)/w$. Interval squaring includes the turning points. For independent perturbations use $y_i=(E-e_i)/w$ for actual site energies $e_i$, nominal $w$, and dimensionless hoppings $a_L,b,a_R$ and endpoint damping $\gamma_L,\gamma_R$. The real and imaginary components of the left reflection numerator are
$$
 B_R=(y_1y_2-a_L^2)(y_3y_4-a_R^2)-b^2 y_1y_4+
 \gamma_L\gamma_R(y_2y_3-b^2),
$$
$$
 B_I=\gamma_R y_3(y_1y_2-a_L^2)-\gamma_L y_2(y_3y_4-a_R^2)
 -b^2(\gamma_Ry_1-\gamma_L y_4).
$$
Indeed this is the determinant of the tridiagonal matrix with diagonal $y_1-i\gamma_L,y_2,y_3,y_4+i\gamma_R$ and off-diagonals minus the three hoppings. Flipping the left sign gives the retarded denominator. The endpoint inverse cofactor is the product of the hoppings. Unitarity, or direct determinant expansion, gives the transmission
$$
 G/(G+B_R^2+B_I^2),\qquad G=4\gamma_L\gamma_R a_L^2a_R^2b^2 .
$$
Independent interval products bound the real part. Both of the first two imaginary summands before subtraction belong to one common interval. Its width plus an analogous bound for the final difference bounds $|B_I|$.

The checker splits the central range from $m-2$ to $m+2$ into 50,000 whole energy cells. Every arithmetic enclosure is outward using integer scales and final fractional sums. The exponents in this range are positive and below 8. Evaluate $\exp(x/16)$ to degree 16 bounding the omitted positive tail by twice its first term, then square four times. Sum lower and upper integrands times cell width. The proof uses no interpolation between central samples.

For $t=|E-m|>2$ the nominal $|x|>10$. In the independent case $|y_i-x|<.01$, so $|y_i|\ge.999|x|$ with common sign. The hoppings and dampings have magnitude below 1. Consequently
$$
 B_R\ge(.999^2 x^2-1)^2-(1.001)^2 x^2 >.9 x^4 .
$$
The checker bounds $G<1.05$. In the profile-preserving case use $|B|\ge.99|x|^4$ with $|x|\ge t(1-\epsilon/2)/(w+\epsilon)$ for tolerance $\epsilon$. These give integrable multiples of $t^{-8}$ on both tails. Integrating against $1,t,t^2$ bounds all remainders.

## 4. Local stability

In coordinates $(\mu_i/T_i,-1/T_i)$ let perturbations be $v_i$, let $C_i$ denote the full-contact inventory Jacobian per unit density and set $a_i^2=v_i^TC_iv_i$. Use the [previous fixed-filter stability argument](../2026-12-20-steady-emulation/bridge/README.md). With $p_i=v_i^T(1,E)$ and $g_i=f_i(1-f_i)$ the outward quadratic form for the electronic part is
$$
 a_A^2+a_B^2+\int\tau[(\sqrt{g_A}p_A-\sqrt{g_B}p_B)^2
 -(\sqrt{g_A}-\sqrt{g_B})^2p_Ap_B]\,dE .
$$
Since the squared difference is bounded by $|j|$, and $p_i^2\le a_i^2[1+(E-\mu_i)^2/(cT_i^2)]/T_i$, the loss term has absolute value below $.111 a_A a_B$. The [transcript](filters.txt) bounds that coefficient using $1+(E+I_{\max})^2/3$ on central cells and $1+(t+8)^2/3$ on the tails.

Each separate bath link adds a nonnegative temperature diagonal by monotonicity. The interprobe term is
$$
 (v_{A,2}-v_{B,2})[(\partial_T d_{AB})T^2v_{A,2}+(\partial_U d_{AB})U^2v_{B,2}].
$$
Its absolute value is bounded by $.01\sqrt{(T^{-3}+U^{-3})(T+U)}(a_A^2+a_B^2)/c$ using the inverse inventory Jacobian. This costs less than .01 times the sum of squares. The remaining outward form is strictly positive definite. Multiplying the inventory matrices by any positive constant densities preserves the negative real parts of the dynamical eigenvalues by the weighted quadratic norm. This proves local exponential stability for instantaneous scattering. Large delay, temperature-dependent gates and self-heating outside this model have no guarantee here.

## 5. Experimental interpretation

At 1 K cold and 2 K hot the eight-channel design requires roughly 284 µV, sites centered near 585 µeV, a scale of 11.0 µeV, individual site accuracy of 86 neV and at least 57.5 pW/K of local thermal conductance in the sufficient linear design. Its direct bypass allowance .000600 corresponds to 172.6 aW. If that whole budget were spent on one linear bath-to-bath leak, the allowed conductance would be only 0.173 fW/K. The implied contrast between intended and unintended heat links is over 330,000. This remains a severe materials and measurement challenge. The [stress study](cooling/README.md) quantifies the effect of wrong-bath coupling. No cooling law has been measured on these proposed structures.
