# Nonattainment of the voltage ceiling by integrable spectra

In the [two-terminal problem](../2026-12-20-optimal-bias/voltage.md), power maxima are global over both chemical potentials. The normalized voltage of a device means the largest $w=|\mu_C-\mu_H|/(T_H-T_C)$ among its positive power maxima. We use hot temperature units. Translations, reflection and a common rescaling of all powers do not change this voltage.

**Theorem.** There exists $\eta>0$ such that at every $r_c<r<r_c+\eta$, the voltage of **every finite positive transmission measure** with positive maximum power can be strictly exceeded by a device made of finitely many bounded full-transmission intervals, with a unique power maximum. It can also be strictly exceeded by a finite collection of lines with a unique power maximum.

This includes integrable spectra with arbitrarily many bands, unbounded supports or singular parts. In particular there is no optimizer among finite positive measures at any of these fixed temperature ratios. The assertion is about voltage at maximum power. It imposes neither a minimum power nor a bound on energy range. It does not determine attainment for infinite-total-mass spectra.

The [finite-component proof](cascade.md) allows its neighborhood to depend on a component count. Removing this dependence needs two new estimates. First an elementary test with a small voltage controls the mass of distant regions, even when the total mass can grow without bound. Second, simultaneous optimality in the two polarities forces a succession of isolated lines to retain almost the same spacing, independently of how many have appeared. We give the proof using the notation and the local dual argument of that paper.

## 1. A uniform local mass bound

Translate and reflect to select the maximum with $h=0,v=V_w>0$. Normalize $G_H=g_c$ and let $P$ denote the power there. If the theorem fails, take a sequence $r\downarrow r_c$ of counterexamples. We may assume $w>w_0$, since the two-line construction of the threshold theorem already handles all smaller voltages. Thus (2) of the finite-component proof applies. In particular $P\to P_c>0$. Constants below are uniform along the sequence unless stated otherwise.

For a hot potential $h$ define
$$
 m(h)=\int g(x-h)\,d\sigma(x),\quad
 K_r(z)=\int_z^\infty [F(u)-F(u/r)]\,du,\qquad
 Z(h)=\int K_r(x-h)\,d\sigma(x).
$$
In this section $m(h)$ is a function, distinct from the threshold constant $m$ of the [three-band result](third.md). The kernel $K_r$ is even and strictly positive, by oddness and the sign of its integrand. It is bounded above and below by fixed positive multiples of $g$ by continuity and the exponential tails. Thus $Z(h)$ is comparable to $m(h)$. Its derivative $Z'(h)$ is the current at zero voltage. At any voltage $|V|\le1$ the power at this hot potential is at least
$$
                        VZ'(h)-C V^2 m(h).
$$
Indeed $g((x-h-V)/r)\le C g(x-h)$ uniformly for those voltages. Also $|Z'(h)|\le C m(h)$ by the zero-voltage integrand. Increasing $C$ if needed and testing $V=Z'(h)/(2C m(h))$ gives
$$
          |Z'(h)|^2\le4 C P m(h).
$$
Consequently $\sqrt{Z}$ is uniformly Lipschitz. For every real $h,y$ this proves
$$
       m(h+y)\le C\,[m(h)+y^2],\qquad
       \sigma([h+y,h+y+1])\le C\,[m(h)+y^2].                     \tag{1}
$$
In particular the local masses grow at most quadratically away from any location where $m$ is bounded. Exponentially decaying kernels and their derivatives can then be integrated with uniform tail control.

For every point attaining $P$, the magnitude of the voltage is bounded above by a uniform $V_{\max}$ by Section 6 of the threshold theorem. At such a point with hot potential $h$ one has
$$
                     P=V^2m(h),\qquad m(h)\ge P/V_{\max}^2 .     \tag{2}
$$
There need not be a uniform lower bound on $|V|$ at distant optima.

## 2. The dual inequality for a finite measure

For each measure separately, the positive part of the power density is bounded by $|x-h|F(|x-h|)$, and positivity requires $|V|<(1-r)|x-h|$. By finite total mass, power at escaping controls therefore has limsup at most zero. This follows by first discarding a set outside a large compact energy range in the upper bound, at arbitrarily small cost. The maximizing controls are compact. The same argument works uniformly for restrictions of this measure to large bounded ranges and for small additions of a fixed finite atomic measure. Such restrictions converge in $C^2$ for powers on compact control sets. Hence a strict improvement with a unique nondegenerate peak from adding atoms would again give strict improvement by both finite classes, by truncation, approximation by finite sums, and then by shrinking full intervals.

On bounded control sets, powers converge in $C^2$ along the sequence to the unit single-line problem at $x_c$. Indeed (2) of the finite-component proof gives local weak convergence of the spectra and (1) gives uniform tails. In particular the primary peak is nondegenerate and the only possible rival on bounded sets is close to its reflected counterpart. More precisely, choose a fixed large bounded neighborhood of the primary controls containing both single-line optima. Among rivals outside it the hot potentials escape uniformly in magnitude. The cold potentials stay within $V_{\max}$ of them.

The entire separation argument in Section 2 of the finite-component proof now applies. In its notation
$$
 M(x)=J(x)-\|\Lambda\|s_0(x)+\int s_\gamma(x)\,d\Lambda(\gamma)
       \ge0,\qquad M|_{\operatorname{supp}\sigma}=0,\qquad
       \|\Lambda\|=o(1),                                         \tag{3}
$$
where $J=A_w+e B_w$, $e=o(1)$, and the nonnegative measure $\Lambda$ is on competing controls attaining $P$. In detail, all derivatives used for that first variation converge by (1), and the uniform atom test at $x_c+a$ for small $a>0$ still separates every rival from the chosen peak. The bound on voltage makes remote rival kernels vanish uniformly on bounded sets. Testing at $x_c$ and then using the right tail of the limiting inequality excludes a nonvanishing multiplier exactly as in that proof.

Thus $M$ is analytic for each device and converges locally in $C^2$ to $A_{w_c}$ at threshold. It is not identically zero. Its zeros form a discrete set, so the spectrum is atomic with only finitely many atoms in each bounded range. The primary atom $X_0\to x_c$ is unique in every fixed sufficiently large bounded range, by strict curvature and positivity of the limiting inequality. Its mass $\alpha_0$ tends to one. All remaining support escapes uniformly.

There are no atoms to the left of the primary for sufficiently close members of the sequence. Otherwise let $X_-$ be the nearest one, with $X_-\to-\infty$. Call a rival left if $h'<(X_-+X_0)/2$. Every such rival earns at least $P_c/2$ from the left atoms alone, since the contribution from $x\ge X_0$ is $o(1)$ uniformly by (1) at zero and the bound on voltage. The other rivals have $h'$ bounded below uniformly. Indeed if $h'\to-\infty$ but lies above the midpoint, (1) at zero bounds $m(h')$ by
$$
     C\,[e^{h'}+(1+X_-^2)e^{-(h'-X_-)}]=o(1),
$$
contrary to (2). Thus on $x\le X_-$ their total term in (3) is $o(e^x)$ since $\|\Lambda\|\to0$. There the first two terms of (3) have leading coefficient tending to $2$ times $e^x$ by the left tail of $J$. Integrating over all the left atoms now gives a strictly positive integral, impossible. This leaves only atoms to the right. At least one is needed since $w>w_0$. Reflection about $X_0$ therefore excludes the primary negative rival, as in the finite-component proof.

## 3. A uniform step across one large gap

Write the atoms in increasing order as $X_i$ with masses $\alpha_i$, and put
$$
                      q_i=e^{-(X_i-X_{i-1})}\quad(i\ge1).
$$
Each measure can have finitely or countably many atoms. In particular $q_1\to0$. Fix a sufficiently large constant $R$ as described below. Attribute to atom $X_i$ the rivals with $|h'-X_i|\le R$ when analyzing isolated atoms. Let $M_0=J-\|\Lambda\|s_0$. For successive isolated atoms from $X_1$ onward, add their rival terms to form $M_i$ as in Section 4 of the finite-component proof.

We give a sequential induction step. Let $j\ge1$ be an index that may vary along the sequence. Suppose $X_j$ exists,
$$
 \max_{1\le i\le j}q_i\to0,\qquad
             1/2\le\alpha_i\le 2\quad(0\le i<j),                 \tag{4}
$$
and for $u=x-X_{j-1}$ sufficiently large the previous expansion is
$$
        M_{j-1}(x)=a e^{-u}+c e^{-u/r}+\mathcal E(u),\quad
        c>0,\qquad |\mathcal E^{(k)}(u)|\le C_0 c e^{-2u}
                            \quad(0\le k\le2).                  \tag{5}
$$
Here $C_0$ and the lower cutoff on $u$ are fixed sufficiently large constants. The expansion holds initially for $j=1$ by the same Fermi expansions as in the finite-component proof, now with the bounded change of origin to $X_0$. The initial cold coefficient has positive limit $(1-d_c)e^{(V_c-x_c)/r_c}$.

We will show that $\alpha_j\to1$, there is a next atom with $q_{j+1}\to0$, expansion (5) holds at the next step with the same constants, and **both polarities attain $P$ near $X_j$**. These statements apply also when $j$ tends to infinity.

### Localization at the first remaining atom

Test the positive single-line optimum centered at $X_j$. Its power per unit mass on $x\ge X_j$ is at least a fixed positive multiple of $e^{-(x-X_j)}$, by positivity and the tail. On the earlier atoms the cost is $O(q_j)$, by (4) and a geometric sum. Hence
$$
    \int_{x\ge X_j}e^{-(x-X_j)}d\sigma\le C,\qquad m(X_j)\le C .    \tag{6}
$$
It follows from (1) that masses relative to $X_j$ obey a uniform quadratic bound.

Every rival not yet attributed has $h'\ge X_j-R$. Indeed for $h'< X_j-R$ outside the earlier neighborhoods, the earlier atoms give at most $C e^{-R}$ to $m(h')$ by separation and (4), and the remaining atoms give at most $C e^{-R}$ by (6). Choose $R$ fixed large enough to contradict (2) there and to contain both single-line optima relative to their line. Every remaining rival earns at least $P_c/2$ from $x\ge X_j$ alone, since the earlier atoms contribute $O(e^R q_j)$ in absolute value.

Put $D=X_j-X_{j-1}$, $K=c e^{-D/r}$ and $b=a e^{-D}$. From (5), since $r_c>1/2$,
$$
 M_{j-1}(X_j+z)= b e^{-z}+K e^{-z/r}+o(K)e^{-2z}                 \tag{7}
$$
uniformly on $z\ge0$ and on each fixed bounded range with two derivatives. Integrate (3) over $x\ge X_j$ and use (6) and the remaining rivals' positive earnings. The total remaining multiplier is $O(|b|+K)$. Moreover $b=O(K)$. If $b/K\to+\infty$, (7) is positive over the entire remaining support, impossible in the same integral. If $b/K\to-\infty$, test at $z=-Z$ for large fixed $Z$ as in the finite-component proof. The term in (7) divided by $|b|$ tends to $-e^Z$ while the remaining rival terms divided by $|b|$ are bounded independently of $Z$ by the voltage bound.

### The limiting measures

Pass to a subsequence with $b/K\to-d_0$. Relative to $X_j$, take local weak limits $\rho$ of the remaining transmission and $\Gamma$ of the remaining multiplier divided by $K$, translating both rival potentials. The former has uniformly bounded mass on compact sets by (6) and (1), and the latter is a finite measure supported where the relative hot potential $h\ge-R$ and the voltage magnitude is at most $V_{\max}$. Multiplier mass escaping to infinity gives no contribution to the following local $C^2$ limit:
$$
  \frac{M(X_j+z)}{K}\ \longrightarrow\
 H(z)=-D_0(z)+\int s_\gamma(z)\,d\Gamma(\gamma)\ge0,\qquad
          D_0(z)=d_0e^{-z}-e^{-z/r_c}.                           \tag{8}
$$
Here the limiting kernels use $r_c$. Again $H(0)=0$ and $\Gamma\ne0$ since the exponential pair alone cannot have a finite zero and be nonnegative everywhere. Also $H$ vanishes on the support of $\rho$, a subset of $[0,\infty)$. Every control earns at most $P_c$ on $\rho$ by (1) and local convergence, and every control in the support of $\Gamma$ earns exactly $P_c$, by taking convergent rival controls. The earlier atoms give vanishing contributions in this limit.

Some care is needed to integrate (8) against $\rho$, whose total mass is not yet known. We claim
$$
                        \int D_0\,d\rho=P_c\|\Gamma\|.             \tag{9}
$$
For a rival in the support of $\Gamma$, with hot potential $h$ and voltage $V$, write $m_\rho(h)=\int g(z-h)d\rho$. Then $V^2m_\rho(h)=P_c$ by stationarity. The local bound (1) holds for $\rho$ by passage to limits, with $m_\rho(0)$ bounded. For $0<\beta<1/2$, the exponential tails and (1) centered at $h$ give
$$
   \int |z-h| e^{\beta|z-h|}|s_\gamma(z)|\,d\rho
         \le C|V|(1+m_\rho(h))\le C'(1+|h|).
$$
The first bound also holds with $1+|z-h|$ in place of $|z-h|$. For the second use $|V|m_\rho(h)=\sqrt{P_c m_\rho(h)}$. Thus
$$
 \left|\int e^{-\beta z}s_\gamma(z)\,d\rho
                     -e^{-\beta h}P_c\right|
                 \le C'\beta e^{-\beta h}(1+|h|).
$$
For fixed $\beta$ absolute integration against $\Gamma$ is legitimate by these bounds. The displayed error tends pointwise to zero and is uniformly bounded on $h\ge-R$. Integrating (8) against $e^{-\beta z}d\rho$ and passing to the limit proves (9).

### The two rival polarities

Now (8)–(9) give exactly the comparison in Section 5 of the finite-component proof. In detail $d_0>0$ by (9), and at the maximum $u_*$ of $D_0$,
$$
 P_c\|\Gamma\|=\int D_0\,d\rho
        \le D_0(u_*)\le \int s_\gamma(u_*)\,d\Gamma(\gamma)
        \le P_c\|\Gamma\|.
$$
The first inequality is the translated Fermi bound, strict off $u_*$ in the integrand. The other two follow from (8) and the single-line maximum. Thus $\rho$ is a unit atom at $u_*$ and $\Gamma$ is supported on its two single-line optima. The sharp two-polarity bound (8) in the three-band result shows the negative fraction $\theta$ in $\Gamma$ is at most $\theta_*$, and $H$ is strictly positive except at $u_*$, where it has positive curvature. Hence $u_*=0$. Since (8) converges in $C^2$ on compact sets, $X_j$ is the only atom in every fixed bounded range around itself for sufficiently close members. Its mass tends to one. There is a positive rival near $X_j$ since $\theta_*<1$. Thus $X_j$ cannot be last, as reflecting that rival about $X_j$ would strictly improve power. The next atom exists and $q_{j+1}\to0$.

Let $a',c'$ be the coefficients in the new expansion after adding the rivals with $|h'-X_j|\le R$. Their rescaled measure converges to $\Gamma$, since both limiting optima lie strictly inside that neighborhood. The computation in Section 5 of the finite-component proof gives
$$
 \frac{c'}K\to 1+\|\Gamma\|V_c[-(1-\theta)B+\theta/B]
                     \ge 1-\frac{B/A}{r_c m}>0 .
$$
The inherited remainder relative to $K$ costs at most $C_0 q_j^{2-1/r}e^{-2z}$ with two derivatives. The added remainder costs at most $C_R e^{-2z}$ relative to $K$ for $z$ above a fixed cutoff depending only on $R$. Indeed the added mass divided by $K$ converges to $\|\Gamma\|=1/(r_c m A V_c)$ and the relative controls are bounded. Thus choose the cutoff and $C_0$ once, with $C_0$ large enough for the initial expansion and greater than $2C_R/(1-(B/A)/(r_c m))$, enlarging $C_R$ to cover derivative bounds. This proves (5) for the next step.

If $\theta<\theta_*$, the coefficient $a'/K$ has a strictly positive limit, precisely the coefficient of $e^{-z}$ at the right end of $H$. This follows by expansion of the two limiting rival kernels, or by taking the uniform remainder estimate above to the limit. Thus $M_j$ is strictly positive at every remaining atom beyond $X_j$, since $q_{j+1}\to0$. Every still unattributed rival earns at least $P_c/2$ from those atoms alone by (6) and its localization argument at $j+1$, which uses only (4). This contradicts (3) integrated over that remaining tail. Hence $\theta=\theta_*>0$. There must be a negative rival too. All these conclusions follow along the original sequence, since any failure would persist on a subsequence to which the same argument applies. This proves the uniform step.

## 4. Control of a long chain

For each member of the sequence put $\delta=\sqrt{q_1}$. Look for the first index $J$ with $q_J>\delta$. All earlier steps satisfy the conclusions of Section 3 for sufficiently close members. To justify this when the index is unbounded, consider the first failure, if any, of the mass bound $[1/2,2]$, the existence of a next atom, the two rival polarities in the specified neighborhoods, or the expansion with the fixed constants. If failures occur with all gaps through that step satisfying $q_i\le\delta$, take the failing indices as the sequence $j$ in Section 3. Its hypotheses hold by first failure and its conclusions contradict the failure. Thus a first $J$ must exist. Otherwise there would be infinitely many masses at least $1/2$ on a finite measure, or the chain would have stopped at a forbidden last atom.

We have $J\ge2$ and $q_J\to0$ by applying Section 3 at $J-1$. The same step at $J$ gives $\alpha_J\to1$, existence of $X_{J+1}$ and $q_{J+1}\to0$. In fact $\max_{0\le i\le J}|\alpha_i-1|\to0$ by the same sequential argument. From (6) at $J+1$,
$$
         T=\int_{x>X_J} e^{-(x-X_J)}d\sigma=O(q_{J+1})=o(1).
                                                                    \tag{10}
$$
For every $1\le i<J$ both polarities give peaks of power $P$ near $X_i$. The primary positive peak also has this power. These peaks all lie uniformly close to the respective single-line optima relative to their centers. Indeed on the fixed neighborhoods with $|h'-X_i|\le R$ and bounded voltage, all other atoms contribute $o(1)$ in $C^2$ by (4), (10) and a geometric sum. Here the neighborhoods may be reduced to small fixed balls around the single-line controls with strict local concavity, by compactness and uniqueness for each polarity.

### The last tested gap

Write $\Phi_r(z)=F(x_*+z)-F(y_*+z/r)$ with the single-line data at $r$, and $V_0=(1-r)w_0$. For $q\in(0,1)$ let
$$
      L_\pm(q)=V_0\Phi_r(\pm\log(1/q)),\qquad L_\pm(0)=0,\qquad
      L=L_+-L_- .
$$
These functions have uniformly bounded first derivatives near zero. In particular $L'(q)\to V_c(A+A^{-1})>0$ as $(q,r)\to(0,r_c)$, by the exponential tails and $1/r_c>1$. The power contributions of a neighbor at the isolated optimum are $L_+$ ahead and $L_-$ behind, with ahead and behind exchanged at the negative optimum.

At $i=J-1$ the two optimized powers have difference
$$
  0=\alpha_J L(q_J)-\alpha_{J-2} L(q_{J-1})
                             +o(q_J+q_{J-1}).
$$
Indeed the other atoms contribute $O(\delta q_{J-1}+T q_J)$ with two derivatives there, the neighbors contribute $O(q_J+q_{J-1})$ with two derivatives, and the change from optimizing the controls instead of evaluating at the isolated peaks is $O((q_J+q_{J-1})^2)$ by uniform nondegeneracy. Hence $q_J/q_{J-1}\to1$. In particular $q_i\le 2\delta$ through $i=J$.

### Uniform estimates for truncated powers

Temporarily truncate the array to atoms $0,\ldots,J$. Extend the mass sequence constantly at both ends, and put $q_i=0$ for $i\le0$ or $i>J$. A zero $q_i$ means a missing connection, so terms across it contribute zero. Let $P_i^\pm$ be the two optimized powers near atom $i$ for the truncated array. For the positive peak write
$$
 P_i^+=\alpha_i P_{\rm line}
     +\alpha_{i+1}L_+(q_{i+1})+\alpha_{i-1}L_-(q_i)+R_i^+ ,        \tag{11}
$$
where $P_{\rm line}=V_0\Phi_r(0)$. For the negative peak exchange $+$ and $-$ on the $L$ terms and write the remainder $R_i^-$. For $0\le i<J$ the positive powers and for $1\le i<J$ the negative powers differ from $P$ by at most
$$
                    C T (2\delta)^{J-i}.                           \tag{12}
$$
Indeed this bounds the omitted power uniformly on each small control neighborhood by (10). The sum of these errors is $o(\delta)$.

We record a Lipschitz estimate uniform in the array length. View $R_i^+$ as one function of the array centered at $i$, using coordinates $\alpha_{i+k}$ and $q_{i+k}$ on the integer line. For all arrays with masses in $[1/2,2]$ and $0\le q_i\le2\delta$, changing to a second array in the same bounds changes this remainder by at most
$$
 C\delta\sum_{k\in\mathbb Z}2^{-|k|}
                   (|\Delta\alpha_{i+k}|+|\Delta q_{i+k}|).        \tag{13}
$$
Here $\Delta$ denotes the difference of the two arrays at corresponding coordinates. Also $R_i^-$ is this same function of the reflected array, with $\alpha_{i+k}$ replaced by $\alpha_{i-k}$ and $q_{i+k}$ by $q_{i+1-k}$.

To prove (13), use relative controls near the positive single-line optimum. The contribution of a line $l$ places away per unit mass depends on the product $p$ of the $l$ gaps $q$ between the centers. For either direction its kernel and first two control derivatives are $O(p)$ and their first $p$ derivatives are bounded. Indeed the tails are smooth functions of $p$ and $p^{1/r}$, with bounded relative controls. The optimizing controls therefore shift by $O(\delta)$ uniformly, by the geometric sum and the negative definite Hessian of the central line. For an array derivative of the optimized value, one need only differentiate at the optimizing controls since their gradient vanishes. The central mass derivative after subtracting the isolated term in (11) is $O(\delta^2)$ by stationarity. For either adjacent contribution, subtracting its value at the isolated controls leaves errors $O(\delta)$ in its gap and mass derivatives by the control shift. Each contribution $l\ge2$ places away has mass derivative $O((2\delta)^l)$ and gap derivatives bounded by $C(2\delta)^{l-1}$ on the intervening gaps, zero elsewhere. Summing for each coordinate gives (13) by integration along a segment of arrays. One can first use finite arrays and then pass to the uniformly converging limit. Zero gaps are allowed by continuity.

### Total variation rules out a first failure

Put
$$
      Q=\sum_{i=1}^{J-1}|q_{i+1}-q_i|,\qquad
      S=\sum_{i=1}^{J}|\alpha_i-\alpha_{i-1}|.
$$
The total variations on the extended line are $Q+q_1+q_J=Q+O(\delta)$ and $S$. Summing (13) first for shifts by one, then for reflections about $i$, gives
$$
 \sum_{i=1}^{J-1}\big(|R_i^+-R_{i-1}^+|+|R_i^+-R_i^-|\big)
                          \le C\delta(S+Q+\delta).                 \tag{14}
$$
Indeed for any fixed $k$ the sum over $i$ of differences of two translates costs at most the separation of the translates times the total variation. The separations for reflection are $2|k|$ and $|2k-1|$, summable against $2^{-|k|}$.

Subtract adjacent positive peak equations (11) for $1\le i<J$. The neighboring terms cost at most $C(Q+\delta+\delta S)$ in sum by the bounded derivatives and $L_\pm=O(\delta)$. Applying (12) and (14) and including the final mass difference separately yields
$$
      P_{\rm line} S \le C(Q+\delta+\delta S)+o(1).
$$
Here $|\alpha_J-\alpha_{J-1}|=o(1)$. Since $P_{\rm line}\to P_c>0$, this gives $S\le C Q+o(1)$.

Now subtract the negative peak from the positive at the same centers $1\le i<J$. The leading difference is
$$
       \alpha_{i+1}L(q_{i+1})-\alpha_{i-1}L(q_i).
$$
Since $L'$ is uniformly positive and masses bounded away from zero, its absolute value is at least
$c_*|q_{i+1}-q_i|-C\delta|\alpha_{i+1}-\alpha_{i-1}|$ for fixed $c_*>0$. Summing with (12) and (14) proves
$$
     c_* Q\le C\delta(S+Q+\delta)+o(\delta).
$$
Thus $Q=o(\delta)$, and $q_J\le q_1+Q=\delta^2+o(\delta)$ contradicts $q_J>\delta$. This proves the theorem.
