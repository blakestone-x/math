# Testing a four-port engine with shaped broadband inputs

**Proposed conditional certification method.** Two devices can send exactly 99% of incident power to other ports at **every frequency** and reach opposite conclusions about useful power. For two concrete designs we can test the relevant particle and energy integrals directly. The cost is eight nonnegative broadband input patterns, or two with a prior on how the probes respond. We give deterministic error bounds, a 99% confidence plan under explicit noise assumptions and an independent numerical replay. No hardware has been tested.

## 1. What the measurement establishes

Use the fixed biases and centers in rows 1 and 8 of the [three-resonance loss study](../2026-12-19-loss/loss.md), respectively 1.546 and 1.535. Units have $h_{\rm Planck}=k_B=1$. The leads each have one mode, with $(T_H,T_C)=(2,1)$ and $(\mu_H,\mu_C)=(0,v)$. The device has two additional single-mode floating Fermi reservoirs $A,B$. The [direct one-mode optimum](../2026-12-19-matched-heat/matched.md) delivers $P_*=0.31634671137\ldots$ at heat $Q_*=1.52092506845\ldots$.

**Acceptance theorem.** Suppose the routing model, any required prior and the simultaneous measurement error limits below hold. If the [rational test](certify_moments.py) accepts, the device has a unique balance in the specified box, both probe temperatures are between 1 and 2, $P_{\rm net}>P_*$ and $0<Q_{\rm total}<Q_*$. The code supplies the actual bounds case by case. This is a heat-cap comparison. Probe hardware and its equilibration remain additional resources.

The table gives **guaranteed passage examples**. Every report within the stated limits of the designated example passes. Power and heat are conservative bounds from the certificate, including auxiliary costs. The exposure counts are one possible 99% plan, conditional on Section 5. Each exposure measures four simultaneous integrated powers. Each is paired with an additional dark exposure.

| Row | Masks | Example | Signal exposures | Net above | Heat below | Gain above |
|---:|---:|:---|---:|---:|---:|---:|
| 1 | 2 | Reference | 61,212 | .31710 | 1.51751 | 0.23% |
| 1 | 8 | Reference | 27,186 | .32049 | 1.51798 | 1.31% |
| 8 | 2 | Reference | 296 | .31889 | 1.51725 | 0.80% |
| 8 | 8 | Reference | 438 | .32053 | 1.51787 | 1.32% |
| 8 | 8 precise | Mixed | 3,766 | .31664 | 1.50697 | 0.09% |

Here reference means the nominal gate with 1% reflection. Mixed includes two unwanted permutation paths of 0.001 each, described in Section 2. The precise plan uses the same shapes at a tighter precision. The worst net efficiency bounds in this table exceed 20.8%, compared with a Carnot value of 50%. The test can abstain even for devices that really achieve a gain. The example bounds do not extend to every device in the fabrication class.

An [earlier screen](../2026-12-19-resolution/samples.md) requires over 412 million independent samples in one specified rare-excursion problem very close to Carnot. These counts answer different questions. Here the operating point is far from Carnot, the observations are integrated responses to designed spectra and the test may abstain. Neither the displacement distribution nor its tails are identified. An exposure integrates many frequencies, and the number of underlying independent field samples needed to meet the receiver precision is an engineering input. The two counts have no common unit of measurement.

### Physical assumptions

In port order $H,A,B,C$ let $T(x)$ be the final stationary reciprocal matrix of probabilities, including elastic reflection, at $x=E-2v$. It is nonnegative with row and column sums one and is unchanged by the probe state or measurement drive. Use a unitary or stationary mixture of elastic unitaries. There are no unmodeled absorbing ports or sidebands. The bounds use only the conservation and positivity conditions. Write $L=I-T$.

Use $f_i(x)=1/(1+\exp(a_i+b_i x))$, $T_i=1/b_i$, $g_i=f_i(1-f_i)$. The lead logits have parameters $(v,1/2),(v,1)$. The probe unknowns $y=(-a_A,-b_A,-a_B,-b_B)$ have the [supplied center](../2026-12-19-loss/loss.json) $c$ and half-widths $h$ equal to 1.4 times the archived radii, or 0.94 times for the precise plan. For $q=0,1$ use
$$
 M_{iq}=\int_{\mathbb R} x^q(Lf)_i\,dx+
 {\bf1}_{q=1}\sum_j K_{ij}(T_i-T_j).
$$
Each fixed symmetric $K_{ij}$ on $HB,AB,AC$ independently lies in $[0,0.05]$, with all others zero. Set the four probe moments to zero. Then gross power is $P=vM_{H0}$ and heat is $Q=2P+M_{H1}$. The same external allowances as in the loss study give $P_{\rm net}\ge .999P-.0001$ for positive power and $Q\le Q_{\rm total}\le Q+.0004$. Extra costs must not change the balance.

## 2. A pair that defeats any test of total routing alone

Let $U$ be the nominal probability matrix for row 8, with no reflected power. Let $Y_0$ swap $(HC)(AB)$ and $Z_0$ swap $(HA)(BC)$. Use
$$
 T_\beta=(.99-2\beta)U+\beta(Y_0+Z_0)+.01I.
$$
All terms describe stationary mixtures of reciprocal scattering events. At $\beta=0,.001,.002$ the total outgoing transmission at every port and frequency is identical. Each case can be written as the same nominal routed matrix attenuated by .988 plus an off-diagonal residual of absolute size at most .002 per pair. Indeed $Y_0+Z_0$ has off-diagonal entries zero or one. The middle case can also be described by attenuation .988 and residuals of at most .001. The endpoint comparison permits a larger After class than the earlier guaranteed row 8.

Take $K_{AB}=.05$, $K_{HB}=K_{AC}=0$. The [two endpoint enclosures](ambiguity.py) give

* At $\beta=0$ the balance has $.3336<P<.3340$ and $1.4839<Q<1.4843$.
* At $\beta=.002$ it has $.3109<P<.3112$ and $1.4970<Q<1.4973$.

Thus the second device misses the direct maximum under the original heat cap even before costs. Both balances are unique inside the standard box. The derivative bound of Section 4 is uniform here because each probe column has total variation distance at most .004 from the reference. To locate each root, use the explicit nearby center in the script with radii .002 times the standard box half-widths. The inherited quadrature on $[-64,64]$ bounds each raw edge moment with error $128\cdot10^{-9}+10^{-20}$ plus $2\cdot10^{-9}$ for the tails. The coefficients on a nominal edge and a constant sum to at most one. The full derivative bound times .002 covers the displacement from the nearby center. The same contraction proves both existence in that small box and uniqueness in the large one.

This obstruction survives arbitrarily many measurements of total routed fractions. Under the simultaneous error limits the standard broadband tests always accept the first endpoint and must abstain at the second. They test where power goes.

## 3. Measuring the integrals

For each drive use mutually incoherent input spectra $a_i(x)\ge0$ supported in $[-32,32]$. Read the four **incident minus returned** integrated powers. The ideal vector is $\int L a\,dx$. The common scaling convention is part of the prescription. A common input spectrum cancels because $L\mathbf1=0$. After dark subtraction, project each four-vector onto zero sum by removing its mean, since $\mathbf1^TL=0$. Stable independent receiver offsets cancel against dark and arbitrary common additive drift cancels by projection. Independent residual drifts and relative gains consume the systematic budget.

Throughout the masks, evaluate $f,g$ at the fixed center. Divide each of the following input vectors by the corresponding scale, in order
$$
 S=(4.25,17.5,1.2,8,7,2,42,30).
$$

1. For $q=0,1$ use $x^q f-\min_i(x^q f_i)\mathbf1$. The first two returned contrast vectors $z_0,z_1$, multiplied by $S_0,S_1$, give both center moments over the band.
2. For $n=A,B$, in order, use $e_n g_n$, $e_n x^2 g_n$ and $e_n(x+p_n)^2g_n$, with $p_A=2.5$, $p_B=5$. Here $e_n$ is the port basis vector. These are required only for eight masks. With $j=2$ for $A$ and $5$ for $B$, the derivative moments $D_{nm}=\int_{-32}^{32}x^m g_n L e_n\,dx$ are
$$
 D_{n0}=S_j z_j,\quad D_{n2}=S_{j+1}z_{j+1},\quad
 D_{n1}=\frac{S_{j+2}z_{j+2}-p_n^2D_{n0}-D_{n2}}{2p_n}.
$$
Propagate absolute errors with the absolute values of these coefficients. Denote the per-port bounds for $D$ by $d_{nm}$.

The **absolute per-receiver** limits in normalized units are below, expressed in millionths. They include every error source, including synthesis. All bounds are simultaneous. Any calibration giving these limits may be used.

| Row | Masks | First two | Other six |
|---:|---:|---:|---:|
| 1 | 2 | 140 | — |
| 8 | 2 | 200 | — |
| 1 or 8 | 8 | 230 | 1,600 |
| 8 | 8 precise | 90 | 500 |

### What replaces the six derivative drives

For a two-mask test only, the prior concerns the effect of errors on the derivative. Take $D$ from the reference $T^0=.99U+.01I$ for the appropriate row, with raw per-port quadrature error $3\cdot10^{-7}$. For columns $n=A,B$ let $v_n(x)=\frac12\sum_i |T_{in}-T^0_{in}|$. The simple sufficient prior is $v_n\le\tau$, with $\tau=.04$ in row 1 and $.022$ in row 8. Only the weighted conditions in Section 4 are needed, so isolated violations are possible. The center responses are measured even under this prior.

This condition covers the [fabrication assumptions](../2026-12-19-loss/loss.md) of the respective rows, even if both admit residuals of **.002 after attenuation** with no extra row constraint except physical feasibility. To check it, write $\rho$ for the static tolerance on both pole coordinates in units of half-width, also the branch phase tolerance in radians, $\sigma$ for the centered branch phase RMS bound, and $m$ for each mixer angle tolerance. A bound on the change in routed gate probability is
$$
 B=\rho+3\left(1.208\rho+\frac{\rho^2}{1-1.415\rho}\right)+\sigma^2+4m^2 .
$$
Indeed, at normalized offset $t$ the first-order half-phase error per pole is at most $\rho(1+|t|)/(1+t^2)\le1.208\rho$. The remainder in the imaginary part of $\log(1+z)$ with $|z|\le\sqrt2\rho$ is bounded by the displayed geometric term. The sine squared is one-Lipschitz and its second derivative is bounded by two. Centered phase noise in the half-difference has RMS at most $\sigma$, allowing arbitrary branch correlation. The mixer correction follows by the two-angle formula in the loss study. Thus the total variation shift of the complementary gate pair is at most $B$. Edge attenuation in $[.98,1]$ relative to .99 costs at most .01 in total variation, including the balancing reflection. Three further arbitrary off-diagonal errors cost at most .006. The checker verifies $B+.016\le\tau$ for each row. Neither test requires residual smoothness. The eight-mask deterministic certificate uses no such gate prior.

## 4. Why the acceptance test works

The [checker](certify_moments.py) uses rational arithmetic. We spell out the estimates because the small operating margins make it important to distinguish errors of the center response from errors of the derivative.

### Adjusted rows

For $k=0,\ldots,5$ write $R_k=\sum_q C_{kq}\cdot M_{\cdot q}$. Start with the four coefficients on $A,B$ from row $k$ of the archived $Y$ matrix, in probe-major order. Set the two coefficients on $C$ to zero. The coefficients on $H$ are $(0,0)$ in rows 0–3, $(v,0)$ in row 4 and $(2v,1)$ in row 5. Subtract the mean over ports in each order $q$, which preserves $R$ by conservation. The first four rows of $Y$ form an invertible matrix, checked by rational elimination. Thus the first four adjusted equations enforce exact balance, and rows 4 and 5 at balance equal $P,Q$.

Set $r=.99$. Use the map $y\mapsto y-R_{0:4}(y)/r$, where the slice takes the first four entries. For convenience replace $R_k$ in those four rows by $R_k-r(y_k-c_k)$ when bounding derivatives and variations about $c$. This scale is just a fixed preconditioner. It imposes no transmission value.

Suppress the row index, write $N_q=\|C_q\|_1$, and put $\kappa=.025$. For each row compute its center estimate $m_k$ by applying $C$ to the first two readings after multiplying by $S_q$, plus the thermal contributions
$$
 \sum_{ij}\kappa(C_{1i}-C_{1j})(T_i-T_j)
$$
at the center over the three allowed edges. For center error use
$$
 E=\sum_q N_q(S_q\eta_0+t_q)+\sum_{ij}\kappa |C_{1i}-C_{1j}|\,|T_i-T_j|,
$$
where $\eta_0$ is the first-two limit of Section 3.

The tail bound here covers the **entire** state anywhere in the box. For all ports $|a_i|<2$ and $1/2\le b_i\le1$, so both $|f_i-f_j|$ and $g_i$ are bounded on the tails by $e^{2-|x|/2}$. For $M=32$, integrate this latter bound against $1,|x|,x^2$ to obtain
$$
 (t_0,t_1,t_2)=2e^{-14}(2,2M+4,2M^2+8M+16).
$$
The code uses the reciprocal of the positive exponential series through order 50 to enclose $e^{-14}$ from above.

### Linear part

Index the four unknowns by $j=(n,m)$ for $n=A,B$ and $m=0,1$. At $c$, $\partial_j f_n=x^m g_n$. The estimated derivative of the adjusted row, excluding tails, is
$$
 J_j=\sum_{q=0}^1 C_q\cdot D_{n,q+m}
 +\mathbf1_{m=1}T_n^2\sum_{i\sim n}\kappa(C_{1n}-C_{1i})-r\mathbf1_{j=k}.
$$
The last indicator vanishes on both output rows. Put
$$
 A=\sum_j h_j\left(|J_j|+\sum_q N_q d_{n,q+m}\right).
$$
Define $p_i=C_{0i}+C_{1i}x$, $V=\max_i p_i-\min_i p_i$, $G_n=\max_i|p_n-p_i|$ and $u_n=h_{n0}+|x|h_{n1}$. For the two-mask prior also add to $A$ the quantity
$$
 \tau\sum_n\int_{-32}^{32} V g_n u_n\,dx .
$$
The exact weighted prior requires only that replacing $\tau$ under each integral by $v_n(x)$ cannot increase the sum, for each of the six rows. This suffices because the change of the expectation of $p$ under a changed probability column is at most its range times total variation. The prior is charged on the derivative alone. It does not obscure any directly measured center effect.

### Nonlinear part

Use $F$ to bound variation of the derivative over the full box, in the box-weighted norm, and $B$ for its integrated bound along the straight segment from the center. Start with
$$
 F=\sum_n\int_{-32}^{32}\frac{G_n g_n u_n^2}{1-u_n/2}\,dx,\qquad
 B=\sum_n\int_{-32}^{32}\frac{G_n g_n u_n^2}{2(1-u_n/3)}\,dx .
$$
Indeed $|p\cdot Le_n|\le G_n$. The logarithm of $g$ has derivative bounded by one in absolute value in the logit, so the density change is at most $g_n(e^{u_n}-1)$, with $u_n<1$ checked on the band. Bounding the exponential series and its integral along the segment by geometric sums gives the two expressions. The code partitions the band into cells of width $1/16$. It bounds each convex factor $G_n,V,u_n$ by the larger endpoint value, integrates $g_n$ by $(f_n(l)-f_n(r))/b_n$ and rounds contributions upward. Endpoint occupations have absolute allowance $10^{-30}$ by the [inherited Fermi bounds](../2026-12-19-three-poles/paper.md).

For each probe define $H_n=\kappa h_{n1}\sum_{i\sim n}|C_{1n}-C_{1i}|$, $T=1/b_n$ and $T_+=1/(b_n-h_{n1})$ at the center. Add $H_n(2T_+^2-T^2)$ to $F$ and $H_n(2T_+T-T^2)$ to $B$. This follows from $dT/d(-b)=T^2$, the conductance range $[0,2\kappa]$, and $\int_0^1(b_n-sh_{n1})^{-2}\,ds=T_+T$. Add $\sum_{j=(n,m),q}h_j N_q t_{q+m}$ to $F$ alone for derivative tails, using $|L_{in}|\le1$.

### Decision

Put $\Delta_k=E+A+B$ and $\Lambda_k=A+F$. For the first four rows require
$$
 |m_k|+\Delta_k<r h_k,\qquad \Lambda_k<r h_k .
$$
The map sends the box into itself and contracts in the norm $\max_j|y_j|/h_j$ on differences. Banach's theorem gives a unique balance there. Accept only if also
$$
 .999(m_4-\Delta_4)-.0001>P_*,\quad
 m_5-\Delta_5>0,\quad m_5+\Delta_5+.0004<Q_* .
$$
An inconclusive test gives no performance conclusion.

For the **guaranteed passage** table, the [rational nominal quadrature](../2026-12-19-three-poles/integrate.py) computes the ideal readings of $T_\beta$ over the band. Its edge-moment error is at most $64\cdot10^{-9}+10^{-20}<10^{-7}$. There are at most three incident edges. The shifted quadratic mask increases the raw moment error by at most $(1+p_n)^2$. After division by $S_j$ and rounding, every ideal normalized reading is within $10^{-6}$ of its synthetic value. Run the test about that synthetic value with **twice** each instrument allowance plus $10^{-6}$. One allowance covers displacement of the report, the other its uncertainty interval. The triangle inequality in each linear combination and each absolute value proves the table for every admissible report. This extra allowance is used only for forward verification.

## 5. A finite measurement plan

### Realizing nonnegative masks

The [mask generator](drive_masks.py) writes four normalized Bernstein controls per port on each of 256 panels of width $d=1/4$ spanning $[-32,32]$. For a smooth function $w$, use cubic Hermite controls
$$
 w(l),\quad w(l)+d w'(l)/3,\quad w(r)-d w'(r)/3,\quad w(r).
$$
For the first two masks interpolate each $x^q f_i$ and subtract the smallest coefficient across the four ports **separately per control**. A common polynomial then cancels exactly. This avoids interpolating a nonsmooth minimum. For $w=p^2g_n$ with $p=x$ or $x+p_n$, every zero of $p$ is a knot. At any other knot $d|w'/w|\le d+2<3$. At a zero both $w,w'$ vanish. For $p=1$ positivity is immediate. Consequently the masks are nonnegative. Each normalized mask has integrated total incident power below one, checked from the sum of controls times $d/4$.

The integrated Hermite error on a panel is at most $d^5\sup |w^{(4)}|/720$, by integrating $(x-l)^2(x-r)^2/24$. Each receiver error is bounded by the sum of these absolute errors because $|L_{ij}|\le1$. In logit coordinates, $g'=(2f-1)g$, $g''=(1-6g)g$, $g'''=(1-12g)(2f-1)g$ and $g^{(4)}=(1-30g+120g^2)g$. Thus we obtain the bounds below.
$$
 \frac{|w^{(4)}|}{g}\le
 \begin{cases}
 2b^4 & w=f,\\
 2b^4|x|+4b^3 & w=xf,\\
 b^4 & w=g,\\
 b^4 p^2+16b^3 |p|+12b^2 & w=p^2g,\ p'=1.
 \end{cases}
$$
For a point $x$ in a cell, replace the supremum of $g$ by $g(x)/(1-d)$ and that of $|p|$ by $|p(x)|+d$. Integrate these bounds on the full line. The logistic mass is $1/b$, its second moment against $(x+p_0)^2$ is $[(p_0-a/b)^2+\pi^2/(3b^2)]/b$ by the logistic variance formula, and Cauchy–Schwarz bounds the absolute first moment. Use $\pi^2<10$. The occupation evaluation error of $10^{-30}$ is multiplied by less than $10^6$ in these controls, using $|x+p_n|\le37$, $b\le1$, $S_j\ge1$. Including decimal rounding to 13 places, each normalized control has error below $10^{-13}$. The resulting per-port bounds are below 10 millionths for both center drives and 50 millionths for the others. This treats interpolation error only. The ability of a source to reproduce the controls is a separate requirement.

### Finite variance, independent exposures

Choose **one** row and plan in advance. We give sufficient conditions for a simultaneous confidence level of at least 99%. The plan uses neither Gaussian tails nor a bound on the largest phase excursion. The stochastic assumptions here are additional to the deterministic theorem.

For each mask and each of the four projected, dark-subtracted readings, take independent repetitions with the same mean equal to the cubic-mask response, before bounded systematic errors. Coordinates within one repetition may be arbitrarily dependent. Use the per-coordinate variance upper bounds
$$
 V_{\rm center}=(.5\sigma)^2+.0001^2,\qquad
 V_{\rm other}=\sigma^2+.0005^2,
$$
where $\sigma=.01$ for row 1 and $.001$ for row 8. Allow arbitrary further bounded errors of 19.9 or 99.9 millionths respectively in each projected reading. These include all residual gain, source mismatch, dark error and drift outside the stochastic model. Reserve another 0.1 millionth for reading and estimator rounding.

One sufficient variance model uses fixed mixers, attenuation and residuals during all shots. Suppose every shot has a conservative response, the only random routing term comes from the two branch phases with the stated RMS limits, and the additional zero-mean receiver noise after projection and dark subtraction is uncorrelated with routing noise with standard deviations at most .0001 and .0005. The random gate displacement from zero noise has RMS at most $\sigma$ by the Lipschitz bound. For each receiver $i$, label the two opposite-side ports $a,b$. For normalized illumination $z$, the coefficient multiplying this displacement has magnitude at most
$$
 .99 |z_a-z_b|+.01(|z_i-z_a|+|z_i-z_b|).
$$
Indeed the two phase-sensitive paths have opposite signs and attenuation factors in $[.98,1]$. By convexity use the largest such expression over receivers at each Bernstein control, sum and multiply by $d/4$. The [checked results](drive_masks.txt) are below .5 and 1 respectively. Minkowski's inequality gives the RMS bound even for fully correlated phase noise across frequencies. Other variability, including random selection of whole permutation events, requires its own variance budget. A stationary **mean** law alone does not imply these bounds. In particular, the examples using mixtures presuppose adequate averaging within exposures or another independently justified variance bound.

### A robust estimator with integer arithmetic

We use a bounded cubic score in the style of [Catoni's mean estimators](https://doi.org/10.1214/11-AIHP454). Let $\psi(x)=x-x^3/6$ for $|x|\le1$ and $5\operatorname{sgn}(x)/6$ otherwise. It is nondecreasing and
$$
 -\log(1-x+x^2/2)\le\psi(x)\le\log(1+x+x^2/2).
$$
For the upper inequality on $[-1,1]$, the derivative of the right side minus the score has numerator $x^3(2+x)/4$ over $1+x+x^2/2$. The outer intervals follow by monotonicity of the logarithmic bound there. Odd symmetry gives the lower inequality.

For each scalar reading let $t$ be the remaining allowance after subtracting shape, systematic and rounding budgets. Set $\lambda=t/(V+t^2)$ and use the first grid point $m$ at which $\sum_i\psi(\lambda(X_i-m))\le0$, with grid spacing $10^{-8}$. For independent readings of mean $\mu$ and variance at most $V$,
$$
 \mathbb E\exp\{\psi(\lambda(X_i-\mu-t))\}
 \le1-\lambda t+\lambda^2(V+t^2)/2
 \le e^{-t^2/[2(V+t^2)]}.
$$
The other side follows similarly. The probability either endpoint has the wrong score sign is at most $2e^{-nt^2/[2(V+t^2)]}$. Bounded shifts of all observations move the score crossing by at most that bound on shifts plus grid rounding, by monotonicity. The [integer implementation](survey.py) uses readings rounded to the nearest $10^{-8}$, safely inside the rounding allowance.

Use $n=\lceil2L(1+V/t^2)\rceil$ per mask with $L=7.4$ for two masks or 8.8 for eight. The checker verifies $e^L>200$ times the number of scalar means by positive Taylor sums. A union bound then proves the claimed 99% simultaneous coverage and a false-release probability at most 1% for one prespecified plan. It also gives at least 99% passage probability for the designated examples. The probability bound applies before the test. It gives no posterior guarantee conditional on acceptance. Repeated plans, retests or screening a fleet require separate error allocation.

## 6. Verification and the next bench decision

The [exact test output](certify_moments.txt) records self-mapping and contraction ratios, net lower and heat interval endpoints. An independent [numerical integration](replay.py) uses midpoint panels at two resolutions and a nonlinear floating-probe solve for the three row 8 devices in Section 2. At $\beta=.001$ it gives gross power about .322376 and heat 1.490635 for $K_{AB}=.05$ and no other thermal conductances. It checks unitarity-compatible probability conservation, charge and energy conservation and direct integration of the cubic inputs against the exact-mask reference.

The [noise replay](replay.txt) is an illustrative software test. It uses seed 202612199, centered rare signed errors on 0.5% of unprojected receiver entries scaled to attain the assumed projected variance, common drift and fixed independent offsets. At 64 simulated trials per device and plan the two standard plans each accepted all reference trials and abstained on all mixed and adverse trials. The precise plan accepted all reference and mixed trials, and abstained on every adverse trial. No below-target releases occurred. This replay used synthetic errors, and the precise plan was tuned analytically against the mixed example. There is no held-out hardware estimate of acceptance rate. The confidence claim comes from the inequality in Section 5.

**First bench decision.** With no validated derivative prior, use the eight standard masks for row 8. The plan needs 132 exposures on each center mask and 29 on each derivative mask, each with a paired dark measurement. Before testing a candidate, use known four-port standards to assess source cross-correlation, shape error, dark stability, reflection, relative receiver calibration and repeat variance. An illustrative RF mapping $5\,{\rm GHz}+x\,100\,{\rm MHz}$ spans 1.8–8.2 GHz at 25 MHz knot spacing. Apply the frequency Jacobian when converting normalized densities into source power per hertz. A broadband generator, matched terminations and a calibrated directional readout of forward and reverse power are needed. A small set of discrete tones provides no substitute under arbitrary measurable routing errors. Frequency mapping, finite passband roll-off and each instrument's weighting belong in the error budget.

If the first-two projected systematic limit of 19.9 millionths cannot be justified, increased repetition alone cannot support this plan. The cost of establishing that tolerance, or averaging fast enough to attain the variance bound, may dominate the entire procedure. Thermal conductances, lead parameters and auxiliary losses require separate evidence. An RF analog can test routing assumptions and falsify a proposed design. It cannot demonstrate conversion of heat into electric power.

For reproduction, run the [certificate](certify_moments.py), [mask generator](drive_masks.py), [survey](survey.py) and [ambiguity test](ambiguity.py) with Python 3.10 or newer and the three sibling studies present. The numerical replay additionally needs NumPy and SciPy. The [instructions](README.md) describe input files and optional CSV export.
