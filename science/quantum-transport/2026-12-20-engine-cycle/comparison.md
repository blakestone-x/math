# When does the oscillating engine beat the stable equilibrium?

## 1. Compare the same hardware under the same heat cap

Take each of the [two initial circuits](engine.md) and [two warmer circuits](warm.md) in order A through D. In each case add one direct hot-to-cold swap. Its center and full width are exact decimals in the physical coordinates of the tables. Write $w_+$ for the listed width.

| Case | $T_H$ | Center | $w_+$ | Limiting power | Limiting heat |
|---|---:|---:|---:|---:|---:|
| A | 2 | 2.73725848 | 0.00000235362 | $1.77864\,10^{-7}$ | $1.23832\,10^{-6}$ |
| B | 8 | 8.15455250 | 0.0000298108 | $3.23764\,10^{-4}$ | $6.80451\,10^{-4}$ |
| C | 8 | 5.75719569 | 0.00000253513 | $9.06979\,10^{-6}$ | $3.72069\,10^{-5}$ |
| D | 20 | 9.23572211 | 0.0000420455 | $1.95621\,10^{-3}$ | $5.33156\,10^{-3}$ |

Set $T_C=1$. Both leads and both probes have one channel. Keep the seven intervals fixed. Use one control $\tau$ that shifts **both** lead potentials by the same amount relative to the filters,
$$
             \mu_H=h_*+\tau,\qquad \mu_C=V+\tau ,
$$
where $h_*$ is the exact crossing from the six-band proof and $V$ the original cold potential. Equivalently keep the leads fixed and translate every filter by $-\tau$. This equivalence includes translation of all probe potentials and the corresponding change of inventory reference. Thus the voltage $v=V-h_*$ never changes. Each run holds the gate at a constant setting. There is no periodic drive, feedback or switching cost in the model.

**Proposed computer-assisted result.** At width $w_+$ let $Q_0,P_0$ be the hot heat and power at the crossing. The last two columns give their rounded values. For all sufficiently small $\Delta>0$, two settings with exactly the same heat $Q_0-\Delta$ exist close to the crossing. A positive setting yields a locally attracting equilibrium. A negative setting yields a locally attracting periodic orbit with varying current. Both continuously draw positive hot heat and generate positive electrical power in the convention of the first chapter. On the periodic orbit comparisons use full-period averages. Then
$$
            P_{\rm cycle}>P_0>P_{\rm steady},\qquad
            P_{\rm cycle}-P_{\rm steady}=G\Delta+o(\Delta).
$$
The certified ranges of the **differential** coefficient $G$ are $(479,582)$, $(20.45,20.46)$, $(258.85,258.86)$ and $(204.71,204.72)$ respectively.

This comparison is local in both gate and state. The cycle also beats every locally attracting equilibrium in that neighborhood under the same cap, and any mixture of those steady operating points with negligible transition costs. Every such steady point at nonzero shift has power below $P_0$. The crossing itself can attract algebraically and has power $P_0$ at heat $Q_0$. Any mixture under the lower cap must give positive weight to points with strictly smaller power. The branches use different gate settings. There is no claim of coexistence of two sinks at a single setting, of gain over remote settings or other filters, or of a uniform nonzero power margin. $G$ is a ratio of differences near a turning point in heat. In particular it is **not** an efficiency.

The seventh contact is near a lead occupation crossing. Its current there can be tiny but its derivative with respect to the common gate is substantial. It changes the two readouts without changing the probe dynamics. We will also find a width at which the difference in power has square-root order.

## 2. How to price an oscillation

Use the local affine inventory displacements and scaled time of the first chapter. Use the equilibrium at each setting as the origin. At the crossing let $J$ be the rate derivative, $B$ the second derivative, $q$ the right eigenvector of frequency $\omega$ normalized as in that chapter. Write $z$ for the four displacements. Along the small cycle,
$$
 z=r(qe^{i\phi}+\bar q e^{-i\phi})+O(r^2),
 \qquad \phi=2\pi t/\mathcal T,
$$
with period $\mathcal T$ and smooth choice of time origin. If the eigenvalue real part has derivative $-\alpha<0$ in the control, the supercritical Hopf branch has
$$
        \tau=-d r^2+O(r^3),\qquad
        d=-\omega l_1/\alpha>0.                              \tag{1}
$$
Here $l_1$ uses the [first chapter](engine.md) convention. To see the factor, write the quadratic correction in complex amplitude $a$ as
$h_{11}|a|^2+(h_{20}a^2+\bar h_{20}\bar a^2)/2$.
The quadratic equations give $h_{11}=-J^{-1}B(q,\bar q)$ and $h_{20}=(2i\omega I-J)^{-1}B(q,q)$. Project the resonant term at $a^2\bar a$ onto the normalized left row. Its real part is half the real projection of $C_3(q,q,\bar q)+2B(q,h_{11})+B(\bar q,h_{20})$, namely $\omega l_1$. The radial equation after division by $r$ begins $-\alpha\tau+\omega l_1 r^2$. The smooth local Hopf parametrization justifies (1) and the corresponding differentiated expansions. Equivalently use a return equation in the center manifold with phase fixed, divide by radius and apply the implicit function theorem in $\tau$.

For any instantaneous scalar readout $Y$ let $Y_e(\tau)$ be its equilibrium value and $Y_c(\tau)$ its cycle mean. Averaging the inventory equation at fixed setting gives $\langle z\rangle=r^2 h_{11}+O(r^3)$. Thus
$$
 \begin{aligned}
 Y_c(\tau)&=Y_e(\tau)+r^2Y_2+O(r^3),\\
 Y_2&=D_zY h_{11}+D_z^2Y(q,\bar q),\\
 Y'_c(0^-)&=Y'_e(0)-Y_2/d .
 \end{aligned} \tag{2}
$$
All unmarked derivatives in $Y_2$ are evaluated at the crossing. This correction compares the two motions at one setting. It has the same value for any direct band, which does not depend on $z$.

The [unmodified six-band test](gain.py) illustrates why the comparator matters. Vary only $\mu_H$ from the crossing, keeping $\mu_C$ fixed as in the first chapter. For current $I$, hot heat $Q$ and power $P$ the [enclosures](gain.txt) give $Q_2,P_2<0$ and $Q'_e>0$ in all four cases. At matched heat one must shift the steady setting relative to the cycle by $r^2Q_2/Q'_e+O(r^3)$. The power difference divided by $r^2$ tends to
$$
                 P_2-P'_e Q_2/Q'_e<0 .
$$
That steady reference is unstable since its hot potential lies still farther below the crossing. This is a different design and control from Section 1.

## 3. The seventh band and the common shift

In the [common-shift test](control.py) the equilibrium derivative $\theta$ in physical coordinates is obtained by differentiating the four inventory balances. The forcing from **each** incident lead $l$ at a probe is the integral of $(1,E)g_l/T_l$ on its contact. Here $g_l=f_l(1-f_l)$. The Jacobian in the fixed local inventory basis has no explicit dependence on either lead potential, since every probe rate is a sum of occupation differences. Write $H$ for the characteristic polynomial test of the first chapter. The sign calculation there gives
$$
 \alpha=\frac{D_{\rm probes}H\,\theta}
 {2A_1[(A_4/\omega^2-\omega^2)^2+A_1^2\omega^2]} .
$$
The [transcript](control.txt) verifies $\alpha>0$ and (1) for all four circuits.

At a direct contact the particle integrand and its derivative are $j=f_H-f_C$, $j'=g_H/T_H-g_C$. Its heat derivative integrand is $(E-\mu_H)j'-j$. At a hot contact to probe $B$ the state derivative comes from $-f_B$. The linear terms used for the equilibrium derivative take local displacements $\mu_B'/T_B,cT_B'/T_B$ with $c=\pi^2/3$. For the cycle correction use (2) with the same occupation expansions as in the first chapter. Finally $P=vI$ at this fixed voltage. The new direct band misses all six others and is very near the energy at which $f_H=f_C$. The integrated slope change is enough to reverse the sign of $Q'_e$.

| Case | $Q'_e$ | $Q'_c$ | $P'_e$ | $P'_c$ |
|---|---:|---:|---:|---:|
| A | $-0.6464$ | $0.6059$ to $0.6893$ | $-169.82$ | $-169.64$ to $-169.62$ |
| B | $-356.79$ | $356.89$ | $-3819.61$ | $-3480.04$ |
| C | $-17.69$ | $17.69$ | $-2293.65$ | $-2285.02$ |
| D | $-682.60$ | $682.52$ | $-70114.53$ | $-69613.65$ |

All entries here are approximate in units of $10^{-9}$ per unit common shift. Use the [outward bounds](control.txt) for signs and ratios. The equilibrium branch is unique in a neighborhood since the four-dimensional rate derivative is invertible. Its exponentially stable side is $\tau>0$, the cycle side $\tau<0$. Since $Q'_e<0<Q'_c$, both one-sided heat curves invert for $Q_0-\Delta$ near $Q_0$. The negative power derivatives give the strict ordering in Section 1, including the local cap comparison. Subtracting the two expansions gives
$$
           G=\frac{P'_e}{Q'_e}-\frac{P'_c}{Q'_c}.
$$

The seventh band alone cannot oscillate, and adds the same current to the equilibrium and cycle at the same setting. Its role is to change how the heat constraint selects the two settings. Using a nonzero bias difference between the runs, or comparing a stable cycle to the unstable equilibrium at its own gate, would answer different questions.

## 4. A square-root advantage at one special width

In each of the four examples there is a unique width $w_0\in(0.99w_+,w_+)$ where $Q'_e=0$. Use this new fixed width for both branches and redefine $Q_0,P_0$ at their common crossing. The control still uses exactly the same voltage and the same Hopf point. Now the sharp law at matched heat is
$$
 P_{\rm cycle}-P_{\rm steady}=
 |P'_e|\sqrt{\frac{2\Delta}{|Q''_e|}}+O(\Delta).                \tag{3}
$$
The derivative here and the curvature are with respect to the gate shift, evaluated at zero with width fixed at $w_0$.

Indeed, the [curvature enclosure](curvature.txt) proves $Q'_e>0$ at the smaller width and $Q'_e<0$ at the larger. Its direct integrand $(E-\mu_H)j'-j$ is strictly negative throughout the entire band, so $Q'_e$ decreases strictly with width. Throughout the width interval the enclosures give $I_e,Q_e>0$, $P'_e<0$ and $Q''_e<0$. Equation (2) gives $Q'_c=-Q_2/d>0$ at $w_0$. Thus $Q_0-\Delta$ on the positive side occurs at $\tau=\sqrt{2\Delta/|Q''_e|}+O(\Delta)$ and on the negative side at $\tau=-\Delta/Q'_c+o(\Delta)$. Expanding the powers gives (3). The steady setting still maximizes steady power under the cap within a small neighborhood. If comparing with mixtures at this special width, (3) concerns the individual matched equilibrium only.

The same proof gives arbitrarily large $G$ in Section 1 by taking widths just above $w_0$. Its first term diverges while the second stays bounded. The heat neighborhood over which a linear law is accurate can shrink to zero.

### Independent derivative coordinates

The [curvature check](curvature.py) differentiates in **fixed affine inventory coordinates** at the crossing. The two explicit rate derivatives $R_1,R_2$ with probe states held fixed integrate the receiver factor $(1,r_i)/T_i$ times $g_l/T_l$ and $g_l(1-2f_l)/T_l^2$ on every probe contact with lead $l$, using the same positive time multiplier as $J$. There are no explicit mixed derivatives of lead and probe occupations. Thus the first and second equilibrium displacements are
$$
       y=-J^{-1}R_1,\qquad y_2=-J^{-1}(R_2+B(y,y)).
$$
Apply the same first and second derivatives to the particle and energy integrands. For the heat, keep the weight $E-h_*$ fixed during this step, then subtract $I$ in the first derivative and $2I'$ in the second. This also reproduces the gate slopes in different coordinates from the check in Section 3.

### Error accounting

For all three extensions use the 32-node interval quadrature and tail proof of the first chapter. Only existing reservoir factors and their first two occupation derivatives occur in additional integrals. The new direct center has absolute value below 21 in the shifted coordinates of the tests, full width below $1/4$, and on the same complex disk $|E|<22$ there. Its temperatures are at least one. In all new integrals the coefficient bound $10^{14}$ before width and rate scaling remains sufficient. For example in the physical frame $|E-h_*|<75$ on that disk, and the second lead derivatives have modulus at most $3/T_l^2$. Taylor truncation still costs less than $10^{-31}$ even with seven contacts. Each integrated coefficient is padded **before** multiplication by the state derivatives. No floating-point Hopf parameter, eigenvector or cycle amplitude is taken as input. The shift used for the last two cases does not alter the derivatives.

The asymptotic statements do not give a usable gate interval, detector resolution or guaranteed physical power. A finite excursion with those quantities enclosed would be a stronger test.
