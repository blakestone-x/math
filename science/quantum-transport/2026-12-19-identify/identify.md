---
title: "Can a sparse sweep decide the power comparison?"
subtitle: "A 19-frequency test, a global equilibrium certificate and a finite-data obstruction"
date: "19 December 2026"
geometry: margin=0.86in
fontsize: 11pt
---

**Proposed computer-assisted result.** Yes, under a verified order cap and fixed reservoir and operating assumptions. Test six power fractions at 19 frequencies, with no phase readings. Near the two tables below these data force opposite power decisions among **all reciprocal rational inner networks of determinant degree at most six**. The networks may have arbitrarily many hidden cold modes. We impose no linewidth floor, pole positions or damping law on the unknown network.

The order cap matters. For any finite list of point measurements there are higher-degree devices matching even the full complex scattering matrices of the references at those points, with balanced operations giving the opposite decisions. Also, if the absolute error is .001, even a perfect sweep of measured central values over the entire line near one reference can admit the opposite answer at degree six.

## 1. What the test assumes

Use the [common cold reservoir model](../2026-12-19-absorption/absorption.md). Take the full energy line and $k_B=h=1$. One hot mode has $T_H=2$, $\mu_H=0$. Every cold mode has $T_C=1$, $\mu_C=v=1.538$ on the same electrical and thermal bus. Two one-mode Fermi probes $A,B$ float in particle and energy balance, with positive finite temperatures and unrestricted chemical potentials. Three symmetric thermal conductances $K=.025$ connect $HB,AB,AC$. Other thermal links vanish. The argument uses these fixed values, including the bias. All cold currents count.

The scattering law is one fixed symmetric matrix of rational functions, analytic and contractive in the upper half-plane and unitary on the real line. The total pole count of its determinant, including multiplicity, is at most six. The spectrum remains the same over the sweep and equilibration. Time variation, inelastic sidebands, unknown temperature or bias shifts, probe-dependent scattering and ensembles of different matrices are outside the theorem.

Write $x=E-2v$, $z_i=\mu_i-2v$, $f_i=(1+\exp((x-z_i)/T_i))^{-1}$ and $t_{ij}=|S_{ij}|^2$. Because all other modes share the same occupation $f_C$, the six fractions
$$
                HH,\ AA,\ BB,\ HA,\ HB,\ AB
$$
determine the currents. In this list $HH,AA,BB$ are reflections. With $N=\{H,A,B\}$ the electronic current density at $i\in N$ is
$$
 j_i=(f_i-f_C)-\sum_{j\in N} t_{ij}(f_j-f_C).                     \tag{1}
$$
This follows from the unit row sum, including the diagonal. Use
$$
 F_i=\int_{\mathbb R}(1,x)^\top j_i\,dx+
       (0,\sum_j K_{ij}(T_i-T_j))^\top .
$$
Set $F_A=F_B=0$. Gross power and hot heat are $P=vF_{H,0}$ and $Q=2P+F_{H,1}$. Conservation gives $P=-v\sum_C I_C$ and total cold heat out $P-Q$. Unknown auxiliary terminations at other temperatures or voltages would invalidate (1).

### The two templates

These are rows 2 and 3 of the [absorption study](../2026-12-19-absorption/data.json). Define $s=.995$, $g=7.283$ and
$$
 \begin{aligned}
 (a_j,b_j)={}&(6.11580700552,3.92228916736),\\
             &(1.54849105756,-1.74690373349),\\
             &(.75069696209,.37370079779),\\
 B(x)={}&\prod_j((x-a_j)^2+b_j^2),\\
 r(x)={}&\frac{s[\operatorname{Im}((1+ig)\prod_j(x-a_j-ib_j))]^2}
                   {(1+g^2)B(x)} .
 \end{aligned}
$$
The nominal fractions are $(p,p,p,0,r,s-r)$ with $p=0$ for row 2 and $p=.005$ for row 3. Only the templates use the displayed poles. The supplied [row 2](synthetic2.csv) and [row 3](synthetic3.csv) synthetic tables use rounded fractions for display. The [reader](assess.py) compares with exact rational targets at the following coordinates:
$$
 \begin{aligned}
 X=\{&-19.995,-4.093,-1.224,-.171,.298,.544,.713,.869,1.058,1.337,\\
     &1.757,2.331,3.108,4.169,5.470,6.944,8.864,12.464,28.852\}.
 \end{aligned}
$$

### Decision rule

For each of the 114 fractions add the absolute deviation of its reading from the appropriate target to its certified absolute measurement error. All must meet the same limit in the chosen column. A failure is inconclusive. No fitted parameter or inferred frequency shift is allowed.

| Template | Point limit | Symmetric band limit | Gross power | Hot heat |
|:---|---:|---:|:---|:---|
| 2 | .000040 | .000025 | .31416 to .31610 | 1.51566 to 1.51892 |
| 3 | .000100 | .000075 | .33041 to .34671 | 1.46802 to 1.49511 |

In the band column each power is averaged with a nonnegative normalized measure supported within .0007 of the stated coordinate and having that coordinate as its mean. This includes narrower centered bands. The limits already reserve the allowance for averaging the template. Section 4 gives a version for other known weights.

Each admitted law has **exactly one equilibrium among all positive finite probe temperatures**, and the bounds are strict. The one-hot-mode direct maximum at heat budget $Q_*$ is $P_*=.31634671137\ldots$ with $Q_*=1.52092506845\ldots$. The comparator may use the same number of cold modes by the single hot capacity argument. Row 3 beats it even with $P_{\rm net}=.999P-.0001$ and $Q_{\rm total}=Q+.0004$, giving over 4.3% gain if these charges leave the equilibrium unchanged. Row 2 loses before those costs even to a direct operation using exactly the same hot heat. The direct step at bias 1.152 has heat below 1.51566 and power above .31633 by the [direct benchmark checker](../2026-12-19-matched-heat/heat_intervals.py). Lowering that bias toward the maximizing one raises both quantities continuously until $Q_*$, by [the direct step formulas](../2026-12-19-absorption/crossover.md).

## 2. Why the unknown denominator is controlled

A very narrow additional pole could invalidate a smooth interpolation argument. We first constrain the **common denominator** using a measured minor. Let $D$ be the monic reduced denominator of the full determinant and $q=|D|^2$ on the real line. Every scalar entry and every square minor has denominator dividing $D$. Indeed Jacobi's complementary minor formula uses the determinant times a complementary minor of $S^{-1}$ up to sign. The identity $S^{-1}(z)=S(\bar z)^*$ makes that factor analytic below the real axis. All entries are proper and have no other poles. Consequently each power and each squared minor magnitude is a real polynomial of degree at most 12 divided by $q$.

Scale $q$ by a positive constant so that $Z=q/B^2$ has maximum one on the **sample points**. Denote $Z_i=Z(x_i)$. Use the two scalar functions $u,m$ below. Both $qu,qm$ are polynomials of degree at most 12 and the target pair is $r,r^2$.

* Row 2 uses $u=t_{HB}$ and $m=|S_{HH}S_{BB}-S_{HB}S_{BH}|^2$.
* Row 3 uses $u=(t_{HB}+s-t_{AB})/2$ and $m=su-|S_{HA}S_{BB}-S_{HB}S_{BA}|^2$.

For sample error $e$ write $a=t_{HB}-r$, $b=t_{AB}-(s-r)$. In row 2,
$$
 u-r=a,\qquad m-r^2=2ra+R,\qquad |R|\le2re+4e^2.
$$
Indeed $|S_{HH}S_{BB}|\le e$ and $|S_{HB}S_{BH}|=t_{HB}$. In row 3,
$$
 \begin{aligned}
 u-r&=(a-b)/2,\\
 m-r^2&=(r-s/2)a-(s/2+r)b+R,\\
 |R|&\le e^2+2\sqrt{(r+e)(s-r+e)}\,w+w^2,\qquad
 w=\sqrt{e(1-s+e)}.
 \end{aligned}
$$
Here $|S_{HA}S_{BB}|\le w$. No phases are used.

Put $d_i=\prod_{j\ne i}(x_i-x_j)$ and $W_{ki}=x_i^k B(x_i)^2/d_i$ for $0\le k\le5$. For any polynomial of degree at most 12, multiplying by $x^k$ gives degree at most 17. The leading coefficient of its interpolation on 19 nodes therefore vanishes. Applying this to $q,qu,qm$ gives
$$
 W Z=W(u Z)=W(m Z)=0
$$
where the products denote samplewise multiplication. Stack the matrices $W,W\operatorname{diag}(r),W\operatorname{diag}(r^2)$ and append a row of ones. The [rational solve](grid.py) verifies invertibility. The first 18 rows annihilate the constant vector because $B^2,B^2r,B^2r^2$ are polynomials of degree at most 12. Hence, with $\bar Z$ the sample mean,
$$
 Z-\bar Z\mathbf1=-H
       \binom{(u-r)Z}{(m-r^2)Z}.
$$
To obtain $H$, multiply the middle twelve columns of the inverse, meaning columns 7 through 18 in one-based numbering, by the block diagonal matrix with two copies of $W$.

For each difference of two rows of $H$, denote by $A_i,C_i$ the entries multiplying the two residuals at point $i$. In row 2 the corresponding absolute contribution is at most
$$
 e |A_i+2r_i C_i|+(2r_i e+4e^2)|C_i|.
$$
In row 3 it is at most
$$
 e\left(|A_i/2+(r_i-s/2)C_i|+|-A_i/2-(s/2+r_i)C_i|\right)
       + |C_i|\sup|R_i| .
$$
We used $0<Z_i\le1$. Summing and taking the largest sample difference certifies
$$
    1-\Delta\le Z_i\le1,\qquad
    \Delta=.12\ \text{in row 2},\quad \Delta=.47\ \text{in row 3}.       \tag{2}
$$

## 3. Transfer to the whole energy line

Define an unwrapped angle by
$$
 e^{i\theta(x)}=\prod_j\frac{x-a_j-i|b_j|}{x-a_j+i|b_j|}.
$$
It increases by $6\pi$ on the compactified real line, with derivative $2\sum |b_j|/((x-a_j)^2+b_j^2)$. For a real rational function $f=P/B^m$, $\deg P\le6m$, the following variation bound holds in the angle coordinate:
$$
 |df/d\theta|\le m\sqrt{\|f\|_\infty^2-f^2}.                       \tag{3}
$$
To see this normalize the supremum to one. If a strict violation occurs, first shrink $f$ slightly so the violation persists with right side $m\sqrt{1-f^2}$ and $|f|<1$. Compare with $\cos(m\theta+c)$ matching the value and derivative sign at the violation. Between its $6m$ consecutive extrema around the projective circle the difference has at least one zero each, with at least three on the interval containing the violation by its crossing direction. This contradicts the degree bound on the homogeneous numerator of the difference, since the cosine has the same denominator. The coordinate change at infinity is regular in the local reciprocal coordinate. Integrating (3) gives the same Lipschitz bound $m$ for the arccosine of the normalized value, by a limit from strict scaling.

The [grid check](leb.py) verifies cosines of all positive successive angle increments, including the wrap, between .545 and .55 by rational complex products. Every increment exceeds .98, since $\cos(.98)>.55$ by the alternating series. No increment can reach $\pi$ as $18(.98)+\pi>6\pi$. Thus for $m=2$ a nearest grid point to a maximum of $|f|$ in this coordinate gives
$$
 \|f\|_\infty\le1.84\max_i|f(x_i)|
$$
by (3), because $1.84(.545)>1$. Apply this to $Z-(1-\Delta/2)$ to obtain
$$
                 Z(x)\ge L=1-1.42\Delta>0 .                       \tag{4}
$$
This proves also that the full determinant has degree **exactly six**. Otherwise $Z$ would vanish at infinity.

For each of the six traces $t$ with target $t_0$ use the weighted error $Y=(t-t_0)Z$. If the target is constant, $Y$ has denominator $B^2$ and $|Y|\le1.84 e$. If the target is zero the stronger bound $|Y|\le1.42e$ follows by applying the same argument to $Y-e/2$ using nonnegativity. For either active target $r,s-r$ the denominator is $B^3$ with numerator degree at most 18. Interpolation gives
$$
 |Y(x)|\le e\,\ell(x),\qquad
 \ell(x)=\sum_i\frac{B(x_i)^3}{|d_i|B(x)^3}
                  \left|\prod_{j\ne i}(x-x_j)\right|.
$$
The checker bounds $\ell<3$ everywhere, retaining sharper local bounds on 320 intervals. Here are details of the positivity test. Represent consecutive endpoints by homogeneous vectors $a,b$, using $(-1,0),(1,0)$ at the two infinite ends and $(x,1)$ otherwise. Substitute $a+t b$, $0\le t<\infty$, in the degree-18 homogenizations. Each linear factor in an absolute product has endpoint coefficients of like sign or zero. Its product therefore takes absolute values coefficient by coefficient. The numerator and denominator polynomials are subdivided at $c=(a+b)/2$ using $(a,c)$ and $(c,b)$. In degree $k$, a term $p_jt^j$ transforms to $p_j(t/2)^j(1+t/2)^{k-j}$ on the first piece and $p_j2^{-(k-j)}(1/2+t)^j$ on the second. The checker accepts only positive denominator coefficients and uses the maximum ratio of corresponding coefficients. This proves the bounds even on the two tails. The [independent subdivision test](split_test.py) verifies both identities on every degree-18 homogeneous basis term at 19 distinct parameters. This checks all coefficients by polynomial uniqueness.

Dividing each weighted error by (4) gives a uniform error below .001 on **all six traces on the entire line** in both cases. Local bounds on the two active errors are used for the final output estimates.

## 4. Averages without a linewidth assumption

A finite frequency aperture need not resolve all poles of the unknown matrix. This section proves a separate sufficient condition for the pointwise bounds. For each reading use a nonnegative normalized measure on $[x_i-.0007,x_i+.0007]$ and compare the true average with the **same weighted average of the target**. Allow absolute discrepancies
$$
          E=.000035\ \text{in row 2},\qquad E=.000085\ \text{in row 3}.
$$
The measures may differ. Continuity gives a point in each interval where the trace residual is at most $E$ in absolute value. These points need not agree across traces.

Keep the normalization $\max_i Z_i=1$. Before using (2) we still have $\|Z\|_\infty\le1.42$ from $0<Z_i\le1$. The angular displacement in each interval from its center is at most $\delta=.005$. For any trace write $D=\max_i |Y(x_i)|$. The preceding norming bounds give $\|Y\|_\infty\le3D$. Hence by (3),
$$
 |Y(x_i)|\le E(Z_i+2\delta\cdot1.42)+9\delta D,\qquad
 D\le E\frac{1+2\delta\cdot1.42}{1-9\delta}<17E/16 .
$$
In particular each true pointwise error at sample $i$ is at most
$$
       u_i=\min(1,E+b/Z_i),\qquad b=E/16 .
$$
This step does not presume that the denominator is bounded away from zero.

Repeat the discrete difference estimate of Section 2. Put $A=E+b$, $V=E^2+(1+E)b$. We have $Z_i u_i\le A$ and $Z_i u_i^2\le V$ by $(u_i-E)(u_i+E)\le(1+E)b/Z_i$. In the linear terms use $A$ for $e$. In row 2 use $2r_i A+4V$ for the weighted remainder. For row 3 put $p=1-s$ and use
$$
 V + 2\sqrt{(r_i+E)(s-r_i+E)}\,\sqrt{A(p+A)}
   +2\sqrt{(s+1+E)b(pA+V)}+pA+V .
$$
Indeed $w_i^2=u_i(p+u_i)$ gives $Z_i w_i\le\sqrt{A(p+A)}$ and $Z_i w_i^2\le pA+V$. Split the other square root by
$$
 \sqrt{(r_i+u_i)(s-r_i+u_i)}
 \le\sqrt{(r_i+E)(s-r_i+E)}+\sqrt{(u_i-E)(s+1+E)} .
$$
The [band certificate](band.py) verifies a discrete spread below .5 for both rows. Thus $u_i\le9E/8$ suffices and is inside the respective point budget. Sections 2 and 3 now apply with those point budgets.

For measures centered at the sample coordinates, Taylor's formula bounds the target average correction by $.000009$. Indeed $r$ is $s$ times the squared sine of a phase whose first derivative is bounded by $J=\sum 1/|b_j|$ and whose second derivative is bounded by $\sum 1/b_j^2$. The resulting curvature is at most $2J^2+\sum 1/b_j^2<33$, checked rationally. The two symmetric band limits in Section 1 leave room for this correction.

## 5. Global uniqueness of both floating states

This step does **not** use rationality. Fix the same thermal conductances, chemical potentials and external temperatures. Assume the six measured traces differ by at most .001 everywhere from
$$
         (1-\rho,1-\rho,1-\rho,0,r,s-r)
$$
for some constant $\rho\in[s,1]$, with the same reciprocity, cold grouping and state independence. This includes the entire [absorption crossover](../2026-12-19-absorption/crossover.md). Then a unique balanced state exists globally.

### A fixed point map in physical moments

Let $g_i=f_i-\mathbf1_{x<0}$, $c=\pi^2/6$, $h_i=z_i^2/2+cT_i^2$. The zeroth and first moments of $g_i$ are $z_i,h_i$ respectively by subtracting the Fermi step and integrating its symmetric tails. In particular $\int |xg_i|=h_i$ and $\int |g_i|\le2\sqrt{h_i}$. For the latter inequality a density bounded by one on either half-line has first moment at least half the square of its mass, by filling an interval next to zero.

Put $t=s-r$ and write $\langle w\rangle=\int (1,x)^\top w\,dx$. For $i=A,B$ with $j$ the other probe, define $Z_i',H_i'$ by
$$
 \begin{aligned}
 \rho\binom{Z_A'}{H_A'}&=\langle (\rho-t)g_C +t g_B\rangle+
             \binom{0}{K(T_B+1-2T_A)}+E_A,\\
 \rho\binom{Z_B'}{H_B'}&=\langle (s-t)g_H+(\rho-s)g_C+t g_A\rangle+
             \binom{0}{K(T_A+2-2T_B)}+E_B,\\
 E_i&=\sum_{k\in N}\langle \delta t_{ik}(g_k-g_C)\rangle .
 \end{aligned}                                                       \tag{5}
$$
Here $\delta t$ denotes actual minus template. By (1), the equations are $z_i=Z_i'$, $h_i=H_i'$. Thus the map in coordinates $(z_i,T_i)$ returns
$$
        Z_i',\qquad \sqrt{(H_i'-(Z_i')^2/2)/c}
$$
where the radicand is positive. Componentwise bounds for $E_i$ are
$$
 .002\left(\sum_{k\in N}\sqrt{h_k}+3\sqrt{h_C}\right),\qquad
 .001\left(\sum_{k\in N}h_k+3h_C\right).
$$

First put $H=\max(h_A,h_B)$. Outside $|x|<R$ with $R=20$ or 64,
$$
 t\le\left(\frac17+\sum_j\frac{|b_j|}{R-|a_j|}\right)^2.
$$
Indeed the complementary transfer is $\sqrt s$ times the half-sum of the lossless branches. Its limiting magnitude is at most $1/7$. Telescope the branch products and bound each all-pass difference from one by $2|b_j|/(R-|a_j|)$. This gives bounds .4 and .07 respectively. A balanced state must satisfy
$$
 .995 H\le400+.4H+15+.001(2H+22)+.05(1+\sqrt H).
$$
Here $400$ is the integral of $|x|$ on $[-20,20]$. The fixed external terms use $h_H<15$ and $h_H+3h_C<22$, where the subscript $H$ denotes the hot mode. The inequality fails at 1000 and thereafter. Thus every solution has $|z_i|<45$ and $0<T_i<25$.

### Trapping the equilibria

The [global checker](global_state.py) intersects the state box with the interval consequences of (5) twenty times. All equilibria then lie strictly in
$$
 \begin{aligned}
 -1.51&\le z_A\le-1.32,&1.075&\le T_A\le1.26,\\
 -3.28&\le z_B\le-3.06,&1.79&\le T_B\le1.98 .
 \end{aligned}                                                       \tag{6}
$$
One more evaluation, **without** intersection, checks that the actual map is well defined and maps (6) strictly inside itself. The same enclosures cover $\rho\in[s,1]$ throughout.

Here are details of the interval computation. The only variable-weight moments are $\langle t g_i\rangle$. On $[0,64]$ and its reflection use cells of width .01. Evaluate $t$ at the midpoint exactly and use a Lipschitz bound from the branch half-sum derivative,
$$
 |t'|\le\sum_j |b_j|/\bigl(\operatorname{dist}(a_j,\mathrm{cell})^2+b_j^2\bigr).
$$
For $x\ge0$, $g_i=f_i$. On the opposite half-line use $-g_i(-x)$ with $z_i$ negated for $x>0$. The value at the isolated jump is immaterial. Take the extreme values of $x-z_i$ over each cell and state box, using the temperature endpoint that maximizes or minimizes the Fermi factor according to the sign. At zero lower temperature use the appropriate step bounds, allowing both limits at zero. Positive products give interval sums. If $|z_i|\le Z<64$, $T_i\le U$, use for the first moment on the omitted tails
$$
 .07\min\{Z^2/2+cU^2,\ 4U(64+U)F((64-Z)/U)\},\quad F(y)=(1+e^y)^{-1},
$$
and divide by 64 for the zeroth. This follows by exponential integration and $e^{-y}\le2F(y)$ for $y\ge0$.

The computation uses a $10^{-4}$ outward state grid and $10^{-12}$ outward occupation and transmission grids. For logits within 40 it uses the [validated exponential](../2026-12-19-three-poles/integrate.py) with error below $2\cdot10^{-32}$ in occupation and rounds the upper bound up by two grid units. Beyond 40 it uses $e^{-40}<10^{-12}$. Lower bounds follow by reflection. Machin's formula with 12 and 13 terms of the alternating arctangent series encloses $c$. Square roots use integer square root with outward rounding. For the lower heat bound in (5), division by $\rho\le1$ can be omitted when the lower numerator is positive. A negative bound gives only the trivial zero temperature lower bound.

### Contraction on (6)

For a probe rectangle $[l,u]\times[L,U]$ and an energy cell $J$, put $d=\operatorname{dist}(J,[l,u])$ and $D=\max_{x\in J,z\in[l,u]}|x-z|$. Per unit maximum-norm variation in $(z,T)$, the occupation changes by at most
$$
 G=F(d/U)(1-F(d/U))\,(1+D/L)/L .
$$
This follows by differentiating the two state variables. For output $i$, use $.001G_i+(t+.001)G_j$ to bound the electronic variation in (5) per unit maximum-norm state variation. In this expression use the upper cell bound on $t$. For energy multiply by $\max_J|x|$ and add $3K$ after integration for thermal links. Each tail pair adds at most $10^{-8}$ per moment and incident probe, since $|z_i|<4$, $1<T_i<2$ and the unweighted derivative is bounded there by $(5+|x|)e^{-(|x|-4)/2}$.

Divide by $s$ to obtain bounds $D_z,D_h$ for the two moment outputs. The returned temperature has derivative norm at most
$$
             \frac{D_h+\max(|l|,|u|)D_z}{2cL}
$$
using the verified inclusion in (6). All four resulting row bounds are below .90. Banach contraction gives the claimed global uniqueness. This fixed point iteration is a proof device. The argument makes no claim about transient dynamics under an arbitrary heat capacity law.

## 6. Tight equilibrium and output bounds

The [thermal certificate](thermal.py) uses the [absorber quadrature and state proof](../2026-12-19-absorption/absorption.md), Section 6. It imports the two centers in $y_i=(z_i/T_i,-1/T_i)$ and the six adjustment rows from the corresponding absorption inputs. Each four-by-four matrix of balance adjustments is invertible since the derivative of the adjusted balances lies within .051 of the identity in the weighted norm below and factors through the adjustment matrix. In coordinates $(y_{A,1},y_{A,2},y_{B,1},y_{B,2})$, the box radii for rows 2 and 3 respectively are
$$
 \begin{aligned}
 &(.0007,.0005,.0006,.00013),\\
 &(.005,.0035,.004,.001).
 \end{aligned}
$$
Keep the same nominal spectra and thermal terms. The only new terms are errors in the six measured powers. For each adjusted observable use the affine coefficient $p_i(x)$ at each noncold node $i$. Its electronic residual is exactly
$$
        -\sum_{i,j\in N}\int p_i\,\delta t_{ij}(f_j-f_C)\,dx .
$$
Here the sum is ordered and includes diagonal entries. On each sign cell use the Section 3 bounds after division by $L$, with $\ell$ bounded on that cell. For nominal zero powers the perturbation is nonnegative, so the center error is bounded one-sided according to the integral sign. The state derivatives use absolute errors with weights $p_i x^k f_j(1-f_j)$, $k=0,1$ for an incident probe $j$. Cuts include zeros of $p_i$, every isolated occupation crossing, zero energy and the interpolation boundaries. Thus the signed quadrature moments control their absolute integrals.

As in the earlier certificate, the full derivative allowance uses a relative density variation at most $z/(1-z/2)$ on the box for a maximum logit change $z<1$ on a cell. The inherited tail allowance applies directly to the **actual** effective pair probabilities in $[0,1]$, counting each effective pair once with its incidence coefficients. No independent tail charge for the ordered error expansion is needed. The positive 28-node rule, analytic panels and entire rounding proof for the nominal powers and unit weights are unchanged. The moment allowance per cell of length $l$ is $10^{-10}l+10^{-21}$.

For the first four adjusted rows the weighted derivative norm of the fixed point map is below .051 and the total center plus derivative allowance is below .75 times each radius. This proves the local inclusion. At balance the last two rows equal $P,Q$, giving Section 1's enclosures. Section 5 excludes solutions outside the small boxes.

## 7. What defeats identification

### The error budget in a two-choice test

If the only possible devices are the two exact templates, a single hot reflection reading with absolute error .001 separates 0 from .005. That prior restriction makes a large difference. Suppose all six central readings equal row 2 exactly **at every energy**. With absolute error .000286 the data admit both the row 2 device and the [continuous completion](../2026-12-19-absorption/crossover.md) with absorption $\alpha=.004714$. Their only deviations in these six fractions are the three reflections of size $.005-\alpha=.000286$. Both devices have degree six and unique equilibria by Section 5. The earlier threshold bracket $.00471430<\alpha_*<.00471436$ shows that the latter beats the direct maximum at the common heat cap, whereas the former loses. Thus even .000286 is too large to give a universal row 2 verdict for those readings. No optimal noise threshold is claimed.

### Exact matches at every spot, with the wrong power decision

Drop the degree cap. Fix any $n$ distinct real sampling coordinates $x_i$. For $\tau>0$ put
$$
 G(z)=1+\tau\sum_i\frac1{x_i-z},\qquad h(z)=\frac{G(z)-i}{G(z)+i}.
$$
The positive imaginary part of $G$ above the line makes $h$ rational inner of degree $n$. The singularities at $x_i$ are removable with $h(x_i)=1$. At every other real $x$, $h(x)\to-i$ as $\tau\to0$. Set
$$
             a=(1+h^2)/2,\qquad b=(1-h^2)/(2i).
$$
For an apparent match to row 3 use $(A,B)=(a,b)$, and for an apparent match to row 2 use $(A,B)=(b,a)$. On the real line $A/h$ and $B/h$ are real with squared sum one.

Use the eight-mode realization in Section 1 of the crossover study. In order $H,A,B,C$ followed by four additional cold modes, write $L=\operatorname{diag}(I_2,U,I_4)$ for its rational rotation using the same lossless two-port gate $U$. With $p=.005$, $Z_2=\operatorname{diag}(1,-1)$, put
$$
 M_h=\begin{pmatrix}\sqrt p\,A Z_2 &\sqrt s\,h I_2\\
              \sqrt s\,h I_2&-\sqrt p\,A Z_2\end{pmatrix},\qquad
 S=L\begin{pmatrix}M_h&\sqrt p\,B I_4\\
                     \sqrt p\,B I_4&-M_h\end{pmatrix}L^\top .
$$
On the real axis the middle matrix divided by $h$ is a traceless real symmetric involution, with determinant one. Thus $S$ is reciprocal, analytic above the line, unitary on it and contractive above by the maximum principle on scalar matrix elements between unit vectors. Its determinant $h^8(\det U)^2$ has degree $8n+6$.

At every sample the **full eight-mode complex matrix** agrees exactly with the corresponding endpoint realization in the crossover study. At every other real energy it converges to $-i$ times the opposite endpoint matrix. The six traces are those of an energy-dependent member of the crossover family with reflection $p|A|^2$ and absorption $p|B|^2$. The perturbation changes only the diagonal entries among the six powers. All thermal links and terminal parameters are unchanged.

On the rectangle (6), moments and first state derivatives converge uniformly to those of the opposite endpoint by dominated convergence. The integrated weights and their derivatives admit common exponential tails there, and the scattering probabilities lie in $[0,1]$. The strict inclusion and contraction of Section 5 therefore persist for sufficiently small positive $\tau$. Power and heat converge to those of the opposite endpoint, giving its strict power decision.

In fact no further positive-temperature solutions occur for sufficiently small $\tau$. In the coarse bound of Section 5, replacing .001 by .005 still excludes $H\ge1000$. If an additional solution existed along a sequence $\tau\to0$, a subsequence of its states would converge in the closed initial box, allowing zero temperatures. Fermi functions converge pointwise almost everywhere to their positive-temperature values or limiting steps, with common exponential tails after subtracting the reference step. Dominated convergence in (5) gives a solution of the limiting endpoint equations. The trapping calculation includes zero-temperature limits and forces this solution strictly into (6). Hence the subsequence eventually enters the contraction box, a contradiction.

This obstruction is for finitely many **point** evaluations. A fixed nonzero averaging aperture may detect the intervening spectrum. The construction gives no impossibility theorem for arbitrary finite sets of such averages.

### What a physical sweep would have to establish

An upper degree bound needs independent support, for example an independently validated rational state model with at most six internal states for the **complete** lossless dilation. The number of nominal resonant peaks, agreement with a fitted three-pole gate or a successful sparse screen cannot establish that bound. Even isolated cold spectator all-pass channels can add determinant degree without changing the visible sweep. Distributed delays, extra parasitic resonances and unknown terminations require separate treatment. The usual order of a magnitude trace need not equal the determinant degree.

For illustration only, the complex-envelope coordinate $\nu=5\,\mathrm{GHz}+x\,(100\,\mathrm{MHz})$ places the grid from 3.0005 to 7.8852 GHz. The centered apertures have half-width at most 70 kHz. Such a frequency mapping illustrates the transfer law. It supplies neither a real-frequency synthesis with the required frequency-reflection symmetry nor an electronic transport experiment. The averaging rule requires a calibrated **power** response with the stated support and mean. Coherent averaging of amplitudes followed by squaring would need a separate error allowance.

The convenient centered limits are 25 and 75 parts per million **of incident power**, including deviations from the nominal table. At a power fraction near unity these correspond to about .000109 and .000326 dB. At a nominal zero the entire limits correspond to about $-46.0$ and $-41.2$ dB relative to the input. A calibration uncertainty, a measured fabrication departure, a frequency offset and an aperture defect cannot each consume the entire budget. Errors must be simultaneous absolute enclosures across all channels and frequencies. A noise floor or a repeatability estimate alone is insufficient.

For example, shifting all three template centers by $+.0001$ changes the fraction $HB$ at $.713$ by more than .0002, checked with exact fractions. This 10 kHz shift in the illustrative mapping fails both screens even though it is small compared with the aperture. An inconclusive screen says nothing adverse about the device's actual performance. The protocol certifies static departures only when the measured intervals pass. Time drift during measurement or during operation would need an independent guarantee relating all readings to the same operating spectrum. Fixed bath occupations, conductances, reciprocity, bias, floating conditions and load accounting are also independent inputs. No fabrication or measurement accuracy is claimed for existing hardware.

## 8. Reproduction

Use Python 3.11 or later with assertions enabled. Keep the [absorption study](../2026-12-19-absorption/) and its dependencies in their sibling directories. The environment variable ABSORPTION can instead point to that study's directory. The first four checks use exact rational or outward-rounded integer comparisons. Decimal displays are diagnostic.

~~~sh
python3 -B split_test.py
python3 -B thermal.py
python3 -B global_state.py
python3 -B band.py
python3 -B assess.py symmetric --csv synthetic2.csv
python3 -B assess.py point --csv synthetic3.csv
OPENBLAS_NUM_THREADS=1 python3 -B adverse.py
~~~

[thermal.py](thermal.py) includes the [sample solve](grid.py), [global interpolation](leb.py), direct comparator and local balance tests. See the [thermal log](thermal.txt), [global uniqueness log](global_state.txt) and [band log](band.txt). The [CSV reader](assess.py) expects one row per coordinate, with the last column bounding the absolute uncertainty of **each** of that row's six powers. For centered bands it uses the slightly sharper rule of Section 4, reserving .000009 only for $HB,AB$ before comparison with .000035 or .000085. The Section 1 limits are sufficient for this rule.

The optional [adversarial replay](adverse.py) uses NumPy and SciPy. It exercises the reader, checks the common shift, forms full eight-mode complex matrices and sums currents over all eight modes. Its two quadrature orders resolve the added narrow features using geometrically spaced cuts. The [diagnostics](adverse.txt) at $\tau=10^{-5}$ give gross powers near .3387103 and .3149947 for devices that exactly imitate rows 2 and 3 respectively on this grid. This numerical illustration is separate from the limiting proof above.

All data in the examples are synthetic. This is an AI-assisted proof proposal for independent review.
