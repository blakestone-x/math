# The first power advantage from directional routing is of order heat to the 15/8

Use the one-mode, two-probe setting and the heat parameter $q$ of [the single-cycle theorem](small.md). Fix any $T_H>T_C>0$. The hot and cold leads have potentials $0,V>0$ and the probes balance particle and energy currents separately. Allow the bias, both positive-temperature Fermi states and all measurable transmissions to vary. Compare reciprocal scattering with arbitrary directional scattering. The respective upper bounds allow symmetric probabilities or arbitrary doubly stochastic probabilities. All lower constructions are permutations. The leading and next terms agree by the [directional power theorem](../2026-12-19-directional-law/order.md). We calculate the first term at which the optima differ.

## 1. Sharp asymptotics

Write $\eta_C=1-T_C/T_H$, $c=1/T_C-1/T_H$, $h=1/(cT_H)$, $F(x)=1/(1+e^x)$ and $g=-F'$. Let $v_*>0$ solve $v_*\tanh(v_*/2)=3$, and set
$$
 U_*=T_H v_*,\quad V_*=(T_H-T_C)v_*,\quad g_*=g(v_*),\quad
 L_*=\frac{3c U_*}{2},\quad
 A=\frac{3g_* U_*}{2c},\quad B=\frac{g_*}{c^2}.
$$
Use the constant $\mathcal C=8.9168636931798\ldots$ of the [second-order power theorem](../2026-12-19-second-order/second-order.md). Define
$$
 R=\frac{\mathcal C}{2\sqrt{L_*}},\qquad
 k=\sqrt{R/6},\qquad \tau=\sqrt{q/A}.
$$

**Proposed theorem.** As $q\downarrow0$, at exact heat $q$ or under the cap $Q\le q$, the optimal powers satisfy
$$
 \boxed{\displaystyle
 P_s(q)=\eta_C\left[q-B\tau^3
       \left(1+\frac R3\tau^{1/2}-\frac{2s k^3}{3}\tau^{3/4}
                         +O(\tau)\right)\right],}              \tag{1}
$$
where $s=0$ denotes reciprocal and $s=1$ directional scattering. In particular
$$
          P_1(q)-P_0(q)\sim
                  \frac{2\eta_C B k^3}{3 A^{15/8}}q^{15/8}.
$$
Two short intervals of directed three-cycles among otherwise reciprocal swaps suffice to attain the directional expansion. In units of a natural productive width, the two overlaps in this construction both have length asymptotic to $k\tau^{1/4}$. We also prove the corresponding necessity for the separation of the underlying crossings.

The role of the exponent is geometric. Reducing the separation between productive bands decreases the internal return cost to first order in the reduction. For overlapping favorable windows, reciprocal scattering loses a quadratic amount in the overlap. Directional scattering can retain more of both currents, leaving a cubic loss instead.

## 2. Fixed particle scale and the cost of returning the charge

Use $v=V/(T_H-T_C)$, $U=T_H v$, $z=c(E-U)$ and $x_i$ the Fermi arguments. In particular $x_H=v+hz$, $x_C=v+(h+1)z$. Integrate particle currents and entropy in $dz$, writing $J$ for the hot current and $S$ for total entropy. Then
$$
        P=VJ/c,\qquad Q=P/\eta_C+S/c^2 .
$$
Use the [common pair representation](../2026-12-19-directional-law/law.md) throughout in the directional case, and the actual symmetric pairs in the reciprocal one. Thus $j_{ij}=T_{ij}(F(x_i)-F(x_j))$, $0\le T_{ij}=T_{ji}\le1$, with the correct terminal currents and $S=\sum_{i<j}\int(x_j-x_i)j_{ij}$. In the directional representation $T$ need not satisfy the incident sums.

It suffices to consider sequences with heat $Q\le q$ and power at least that of the reciprocal benchmark of [Section 1 of the single-cycle proof](small.md). The same comparison there, using the directional theorem for the upper bound, puts these sequences in the sharp second-order rigidity regime. If taking suprema, one can include the benchmark among the candidates. In particular $v\to v_*$, $P\sim\eta_C q$ and the probes approach the hot lead. Set
$$
 t=\sqrt{\frac{2J}{3g(v)}},\qquad J_0=\tfrac12 g(v)t^2,
 \qquad \mathcal E=\frac{S}{g(v)t^3/3}.
$$
This fixes $J=3J_0$ exactly. The scale $t$ is asymptotic to the natural width $\eta$ of the power theorem by its three limiting productive currents. Replacing $\eta$ by $t$ in its state parametrization merely rescales all coefficients by a factor tending to one.

All bounded-error estimates may be taken after subsequence extraction, with constants depending on the limiting data. This gives the stated big-O bound on the optimum by contradiction, since a violating sequence with error divided by the target order tending to infinity would retain that property on every subsequence. Pass to subsequences and label $0=H$, $G=\{0,A',B'\}$, where primes distinguish probe labels from constants. For legibility in subscripts use $1=A'$ and $2=B'$. The [rigidity and entropy calculation](../2026-12-19-second-order/second-order.md), equations (1)–(9), therefore gives
$$
 x_i=x_H+t(a_i z+b_i)\quad (i\in G),\qquad
 a_0=b_0=0,\qquad b_1\to1,\quad b_2\to-1.
$$
The coefficients converge. The three internal slopes $a_i$ have distinct limits, and the crossings
$$
              Z_{ij}=-(b_j-b_i)/(a_j-a_i)
$$
have finite distinct nonzero limits on $01,02,12$. The internal entropies sum to $O(t^{7/2})$. Denote the currents on $iC$ by $Q_i$ and those on $01,02,12$ by $u,w,r$, respectively, **all in units $J_0$**. Here $Q_i$ are particle currents. We have $Q_i\to1$, $\sum_i Q_i=3$, and the internal signed currents have nonzero limits. Put
$$
 e=\max_i |Q_i-1|,\qquad d=(b_1-b_2)/2,\qquad h_s=1-d.
$$
The signed quantity $h_s$ measures a reduction of both spacings on average. It can have either sign. The subscript distinguishes it from the fixed temperature parameter $h$.

The normalized productive $z$ moments are $O(t)$. On each internal edge the moment equals the crossing times the current up to $O(\sqrt t)$, since the unnormalized absolute moment about the crossing is at most the edge entropy divided by $t|a_j-a_i|$. Therefore the balances give
$$
 u=Q_1+r,\qquad w=Q_2-r,\qquad
 Z_{01}u=-Z_{02}w+O(\sqrt t)= Z_{12}r+O(\sqrt t).
$$
In particular $b_1 Q_1+b_2 Q_2=O(\sqrt t)$, by multiplying the two moment equations by $a_1,a_2$ and using the crossing identities. Thus
$$
 b_1=d+O(e+\sqrt t),\qquad b_2=-d+O(e+\sqrt t).                 \tag{2}
$$
For $F_0=Z_{01}u$, bounded away from zero, we have
$$
 a_1=-d(1+r)/F_0+O(e+\sqrt t),\qquad
 a_2=-d(1-r)/F_0+O(e+\sqrt t).
$$

Write $\mathcal E_{\rm int}$ for the internal contribution to $\mathcal E$. We obtain
$$
 \mathcal E_{\rm int}\ge R\sqrt{d t}
             -O\big(t+\sqrt t(e+|v-v_*|)\big).                     \tag{3}
$$
Indeed on each internal edge of signed normalized current $q_e$, the contribution is at least
$$
      \sqrt t\sqrt{\frac{|a_j-a_i|g(v)}{g(v+h Z_{ij})}}\,
                       |q_e|^{3/2}-O(t).
$$
For the finite error, integrate the positive part of $(\lambda-(x_j-x_i))j_{ij}$ with $\lambda$ having the current sign and magnitude $t^{3/2}\sqrt{|a_j-a_i|g(v)|q_e|/g(v+h Z_{ij})}$. This ranges over distance $O(\sqrt t)$ from the crossing. The Fermi derivative there equals $g(v+hZ_{ij})+O(\sqrt t)$. Integrating the quadratic as in (6) of the power theorem proves the estimate. The leading sum divided by $\sqrt t$ is smooth at the limiting data. Replacing $v$ by $v_*$ and inserting (2) and the two slope estimates changes it by $O(e+\sqrt t+|v-v_*|)$. Its resulting value is $\sqrt{d h g_*}\,\Phi(h F_0,r)$ in the notation of (7) of the power theorem. The minimum over $F_0,r$ is $R\sqrt d$, proving (3).

## 3. The two overlap penalties

On a productive edge let $D_i=x_C-x_i=(1-t a_i)(z-z_i)$ with $z_i=t b_i/(1-t a_i)$, and set $\lambda_i=t\sqrt{Q_i}$. The independent maximizing interval for $(\lambda_i-D_i)j_{iC}$ is exactly
$$
    I_i=(y_i,y_i+l_i)\quad\text{in }y=z/t,\qquad
    y_i=\frac{b_i}{1-t a_i},\quad l_i=\frac{\sqrt{Q_i}}{1-t a_i}.
$$
Subtract its independent maximum from $\lambda_i J_0 Q_i$ to bound the edge entropy below. Since the Fermi derivative on the interval is $g(v)+O(t)$, the resulting bound in the units of $\mathcal E$ is $Q_i^{3/2}-O(t)$. One can add to this bound every deficit from the independent maximum, in the same units. The sum of the three base terms is at least $3+c_0 e^2-O(t)$ for some $c_0>0$, by strict convexity and $\sum_i Q_i=3$.

Consider each of the two joints, with $i$ the earlier and $j$ the later member in order $2,0,1$. The intervals have increasing starts and increasing ends. Write
$$
           H_{ij}=(y_i+l_i-y_j)_+
                =\big(h_s+O(e+\sqrt t)\big)_+ .                  \tag{4}
$$
Here and below the positive part is denoted by a subscript $+$. The two overlaps are disjoint. In an overlap of length $H=H_{ij}>0$ put $u'=y-y_j\in(0,H)$. Uniformly there,
$$
 \begin{aligned}
 F(x_i)-F(x_C)&=g(v)t(1+o(1)),&
 \lambda_i-D_i&=t(H-u')(1+O(t)),\\
 F(x_j)-F(x_C)&=g(v)t u'(1+O(t)),&
 \lambda_j-D_j&=t(1+o(1)).
 \end{aligned}
$$
All four errors are relative, including arbitrarily near the endpoints. The sharper two bounds use the exact identities $D_j=t(1-t a_j)u'$ and $\lambda_i-D_i=t(1-t a_i)(H-u')$. Both logits at the later current are $v+O(t)$.

* For reciprocal scattering $T_{iC}+T_{jC}\le1$. Thus the missed priced reward is at least the smaller of the two full rewards. Integrating $\min(H-u',u')$ gives $H^2/4$.
* For directional scattering the **current** deficiencies of these two edges sum to at least $F(x_j)-F(x_C)$. This follows from the one-mode level capacity at $C$, since both occupation intervals are on the same side and the second lies within the first. Multiply by the smaller remaining price $\lambda_i-D_i$. Integrating $u'(H-u')$ gives $H^3/6$.

After multiplying by $g(v)t^3$ and normalizing, these contributions are at least $(3/4-o(1))H^2$ and $(1/2-O(t))H^3$, respectively. In particular the projected current inequality retains the sharp leading coefficient even though the projected transmissions need not share one mode.

Combining with (3), use $p=2$, $b_p=1/2$ for the reciprocal case, discarding part of its bound for convenience, and $p=3$, $b_p=1/2$ for the directional case. Since $H$ is bounded, the coefficient error $O(t)$ there can be absorbed in the remainder. Thus
$$
 \mathcal E\ge 3+c_0 e^2+R\sqrt{dt}
       +b_p\sum H_{ij}^p
       -O\big(t+\sqrt t(e+|v-v_*|)\big).                          \tag{5}
$$
By (4), $d\ge1-\tfrac12\sum H_{ij}-O(e+\sqrt t)$. Hence
$$
 \sqrt d\ge 1-\tfrac14\sum H_{ij}-O\left(e+\sqrt t+\sum H_{ij}^2\right).
$$
Absorb $O(\sqrt t e)$ by half the positive quadratic plus $O(t)$. It remains to minimize separately on each joint
$$
       \tfrac12 H^p-\tfrac R4\sqrt t\,H-C_1\sqrt t\,H^2
                       \qquad(H\ge0)
$$
for some fixed $C_1>0$. When $p=2$ the minimum is $O(t)$. When $p=3$ the derivative vanishes at its unique positive root $H=k t^{1/4}+O(\sqrt t)$, giving minimum $-k^3 t^{3/4}+O(t)$ per joint. Consequently
$$
 \mathcal E\ge 3+R\sqrt t-2s k^3 t^{3/4}
                -O(\sqrt t\,|v-v_*|+t).                          \tag{6}
$$
No rate of convergence of the crossing parameters or return-current ratios to their optimizers was assumed. The use of separate prices $\lambda_i$ retains the quadratic cost of the current imbalance while allowing the cubic overlap cost to be added in full.

## 4. A construction with two directional intervals

Use $v=v_*$. Take an actual minimizing $(f,r_*)$ in (9) of the power theorem, set $F_0=f/h$, and prescribe
$$
 b_1=d,\quad b_2=-d,\qquad
 a_1=-d(1+r_*)/F_0,\quad a_2=-d(1-r_*)/F_0 .
$$
Existence of a minimizer follows also by coercivity of that objective. For fixed $v_*$ and $|f|$ bounded above and away from zero, all excluded $r_*$ limits give divergence. As $f\to0$ at least one of $|1+r_*|,|1-r_*|$ stays bounded below, and as $|f|\to\infty$ use boundedness of $x^2\sqrt{g(v_*+x)}$. Choose
$$
    d=\begin{cases}
       1+M_0\sqrt t,& s=0,\\
       1-k t^{1/4},& s=1 .
    \end{cases}
$$
Here $M_0>0$ is a sufficiently large fixed constant. All internal crossings are fixed, mutually distinct and away from zero. Use isolated return swaps and independently specified productive intervals as in [Section 3 of the single-cycle proof](small.md). Specify the three signed return currents and the productive current **before resolving overlaps** on each edge, using units $J_0$. Each interval starts at the logit crossing, with the side chosen by the sign of current. Productive widths in $y$ equal the square root of the specified current up to $O(t)$. Return widths are of order $\sqrt t$ in $z$.

Keep the direct unadjusted current at one. Start the other productive currents at one and the return currents at $1+r_*,1-r_*,r_*$. For $s=0$ use the three productive swaps separately. For $s=1$ use a three-cycle on each overlap, with rows $C,i,j$ receiving columns $i,j,C$, in the order notation of Section 3. The fourth port reflects. Relative to the sum of the two independent swaps, a current $F(x_j)-F(x_C)$ from $i$ to $C$ is missing. More precisely the current at $i$ decreases by that amount, at $C$ it increases by the same amount, and the current at $j$ is unchanged. This missing current is $O(H^2)$ after integration in units $J_0$ for overlap length $H$ in $y$.

Restore the four probe balances and impose exact normalized total $J/J_0=3$, using the three return parameters and two probe productive parameters. The Jacobian at zero is the invertible matrix (4) of [the single-cycle proof](small.md). In the directional case the integrated changes from the two cycles are continuously differentiable at zero with vanishing first derivatives in the five controls. Indeed the missing density starts at a zero of the occupation difference, so the normalized integral and its moment have the form of squared positive overlap length times a smooth function of endpoints and other parameters. In the reciprocal case first solve without regard to overlaps. Use $t^{1/8}$ as small parameter. In either case the residuals at the initial parameters are $O(\sqrt t)$ by the return estimates, the productive moments and the $O(H^2)$ bound for the cycles. Thus the implicit function theorem gives exact controls differing by $O(\sqrt t)$ from the initial ones. In the reciprocal case without overlap corrections the limiting equations and reference currents solve the system at $t=0$ for every $d$ near one, since the internal crossings are unchanged. Hence the $O(\sqrt t)$ bound on the changes, and also on the changes of the three productive widths in $y$ from one, holds uniformly for such $d$ before choosing $M_0$. Taking $M_0$ sufficiently large makes the resulting intervals strictly disjoint. The directional overlap lengths both equal $k t^{1/4}+O(\sqrt t)$. The actual assignments therefore use valid permutations for every sufficiently small positive $t$.

The return contribution to $\mathcal E$ is $R\sqrt{dt}+O(t)$ by (3) of the single-cycle proof. To compute the productive part, use the common price $t-D_i$ on each independent interval. The three independent maximum integrals sum to $g_* t^3/2+O(t^4)$. The small change of each right endpoint from its maximizing value in $y$ is $O(\sqrt t)$, so its priced loss is $O(t^4)$ by the vanishing of the integrand at that endpoint. In the directional case the additional loss on an overlap of length $H$ is exactly
$$
      \int_{\rm overlap} (t-D_i)(F(x_j)-F(x_C))\,dz
                  =g_*t^3\big(H^3/6+O(t)\big) .
$$
Indeed $t-D_i=t(H-u'+O(\sqrt t))$ and $F(x_j)-F(x_C)=g_*t u'(1+O(t))$. This identity concerns the sum of terminal currents paired with prices, even on the directed cycle. The entropy there follows from the same terminal currents by linearity. Subtract the resulting total priced reward from $tJ$, using the **actual** fixed $J=3J_0$. We get
$$
 \mathcal E=3+R\sqrt{dt}+s k^3 t^{3/4}+O(t)
           =3+R\sqrt t-2s k^3 t^{3/4}+O(t) .
$$
Here $\sqrt{dt}=\sqrt t+O(t)$ for the reciprocal choice, and $\sqrt{dt}=\sqrt t-\tfrac12 k t^{3/4}+O(t)$ for the directional choice. The signs and the factor of two follow from $R=6k^2$.

## 5. Conversion to heat, optimal spacing, and the deficit form

To handle bias variation set
$$
       t_*=\sqrt{\frac{2cP}{3g_* V_*}},\qquad
       M(v)=\sqrt{\frac{v_*^3 g_*}{v^3 g(v)}}.
$$
Exactly,
$$
    P/\eta_C=A t_*^2,\qquad Q=A t_*^2+B t_*^3 M(v)\mathcal E/3.
$$
Here $t/t_*=1+O(|v-v_*|)$, and $M(v)\ge1+c_1|v-v_*|^2$ for $v$ near $v_*$ with $c_1>0$ by the nondegenerate maximum. Thus the error $O(\sqrt t\,|v-v_*|)$ and the change in both powers of $t$ in (6) can be absorbed by half the positive bias quadratic and $O(t_*)$. We obtain
$$
    M(v)\mathcal E/3\ge
        1+\tfrac R3\sqrt{t_*}
             -\tfrac23 s k^3 t_*^{3/4}+O(t_*).             \tag{7}
$$
The constructions have equality through this order. They vary continuously in $t=t_*$ and $Q\sim A t^2$, so every small positive heat is realized exactly. Under the cap, competing designs satisfy $t_*\le \tau$ and $t_*=\tau+O(\tau^2)$ by the benchmark and its order-$\sqrt q$ relative deficit. Replacing $t_*$ by $\tau$ throughout the entropy term therefore costs $O(\tau^4)$. This proves (1).

For a directional sequence attaining (1) through the displayed order the retained quadratic costs give $e+|v-v_*|=o(t^{3/8})$. The unique minimum of $x^3/2-(R/4)x$ over $x\ge0$ forces $H_{ij}/t^{1/4}\to k$ on each joint in Section 3. Hence $h_s=(k+o(1))t^{1/4}$ by (4), and (2) gives both successive spacings of the three scaled productive **crossings** as $1-k\tau^{1/4}+o(\tau^{1/4})$. This conclusion concerns the actual affine states, independently of any choice of projected pair currents.

Equivalently impose efficiency at least $(1-\delta)\eta_C$ and maximize power, calling this optimum $P_s^{\rm eff}(\delta)$. Then
$$
 \boxed{\displaystyle
 \frac{P_s^{\rm eff}(\delta)}{K_*\delta^2}
     =3-\mathcal C\sqrt\delta+
          4s\left(\frac{\mathcal C}{12}\right)^{3/2}\delta^{3/4}
                         +O(\delta).}                      \tag{8}
$$
Indeed competing sequences may be restricted to the sharp second-order regime by the power theorem. The entire argument of Sections 2–4 starting from that rigidity applies without a heat cap. The efficiency condition is
$$
       t_* M(v)\mathcal E/3\le L_*\delta/(1-\delta).
$$
Use (7) and $t_*=L_*\delta(1+O(\sqrt\delta))$ from the second-order regime. The substitution $t_*\mapsto L_*\delta$ in the square root costs $O(\delta)$. Square the resulting upper bound on $t_*$ and use $\eta_C A L_*^2=3K_*$. The reverse bound follows by continuity of the construction's actual relative deficit, asymptotic to $t/L_*$. Finally $2R\sqrt{L_*}=\mathcal C$ and $4k^3 L_*^{3/4}=4(\mathcal C/12)^{3/2}$. Thus the first directional coefficient in (8) is independent of the lead temperatures.

The proof gives asymptotic statements only. The [single-cycle result](small.md) addresses a different intervention. It improves a reciprocal optimizer at fixed reservoir states. Reaching the sharp directional coefficient here uses different states and two cycles.


The [diagnostic](third_check.py) solves for six widths by quadrature at fixed current, then replays each physical permutation directly from logarithm and dilogarithm antiderivatives. The [saved output](third_check.txt) divides the measured third terms by the predicted directional term, so the limits are zero and one respectively. These are numerical diagnostics for two temperature choices. The proof gives no numerical bound on the remainder constants.
