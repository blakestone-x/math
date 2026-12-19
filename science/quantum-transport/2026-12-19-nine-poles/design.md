# Beating the global reciprocal power limit with nine resonances

**Proposed computer-assisted result.** Each thermal lead has one channel and each of two floating Fermi probes has one channel. All four ports are elastic at the scattering matrix. Each probe separately balances particle and energy current. At temperatures 2 and 1 and the exact heat of the maximum-power direct engine, [the global reciprocal supremum](../2026-12-19-two-probe-optimum/optimum.md) is below $0.370380774062$. A directional rational unitary of determinant degree nine gives
$$
                 \boxed{0.37042612<P<0.37042614}.
$$
It has nine distinct simple poles, a constant background, and no unmeasured channels. Two more examples increase the margin. The comparison is against reciprocal routing with unrestricted dependence on energy. The new devices are directional.

| Integer data | Gross power at exact heat | Smallest half-width | Peak delay upper bound |
|:--|:--|--:|--:|
| [Degree 9](degree9.json) | $(0.37042612,0.37042614)$ | 0.173 | 25.412 |
| [Degree 11](degree11.json) | $(0.37232848,0.37232850)$ | 0.115 | 41.111 |
| [Degree 13](degree13.json) | $(0.37282781,0.37282783)$ | 0.106 | 48.069 |

The [independent partial-fraction proof](residues.md) gives these power intervals. The proof below uses real-axis quadrature, with slightly wider enclosures. It also covers an interval of uniform self-return errors at fixed physical resonance frequencies. The [search](search.md) found no degree-eight win. Minimality is open. All three designs lie below the [unrestricted directional maximum](../2026-12-19-directional-maximum/README.md).

## 1. Fixed hardware and state convention

Use $k_B=h_{\rm Planck}=1$. Order the ports $H,A,B,C$, and the five state coordinates $y=(v,a,b,d,e)$. In each design file, divide the five integers under **state** by $10^{15}$ to obtain a center $y_0=(v_0,a_0,b_0,d_0,e_0)$. Use the **fixed** energy coordinate $x=E-2v_0$. The four logits and occupations are
$$
 z=(v_0+x/2,\ a+bx,\ d+ex,\ 2v_0-v+x),\qquad
                     f_i=(1+\exp z_i)^{-1}.
$$
Thus the hot lead has chemical potential zero, and the cold lead has chemical potential $v$. The first probe has temperature $1/b$ and chemical potential $2v_0-a/b$, with analogous formulas for the second. The poles stay fixed in $E$ while the voltage is adjusted. The integer center provides the starting point for a proved local solution.

Read each matrix row of **cayley** as four consecutive real-imaginary pairs divided by **scale**, which equals 1000. Denote the resulting skew-Hermitian matrix by $K$. Let $\Pi$ be the permutation matrix that sends the input columns $B,C,H,A$ into rows $H,A,B,C$, respectively. Start with
$$
                       S_0=(I-K)^{-1}(I+K)\Pi .
$$
For $j=1,\ldots,n$ let $c_j,\gamma_j$ be the corresponding entries of **center** and **width** divided by **scale**. Read row $j$ of **vector** as four real-imaginary pairs giving the column vector $u_j$, with any common nonzero scaling. In file order apply
$$
       S_j(x)=
       \left(I-\frac{2\mathrm i\gamma_j}{x-c_j+\mathrm i\gamma_j}
                 \frac{u_j u_j^\dagger}{u_j^\dagger u_j}\right) S_{j-1}(x).
                                                               \tag{1}
$$
Use $S=S_n$ and $T_{ij}=|S_{ij}|^2$, from input $j$ to output $i$. Each factor acts as the identity off one line and by the scalar allpass $(x-c_j-\mathrm i\gamma_j)/(x-c_j+\mathrm i\gamma_j)$ on that line. Hence $S$ is unitary on the real axis and contractive in the open upper half-plane. The determinant is a unit constant times the product of these scalar factors. The listed poles are distinct and none cancel. The pole energies in physical coordinates are $2v_0+c_j-\mathrm i\gamma_j$.

Each rank-one factor can be implemented algebraically as a basis change, a scalar allpass and the inverse basis change. Three two-mode unitary rotations suffice to align a normalized four-vector with a coordinate direction. A general constant four-by-four unitary needs at most six such rotations and diagonal phases by triangular elimination. This gives an upper count $6n+6$ two-mode rotations plus phases and $n$ resonances in a one-way cascade. It leaves the physical cost of one-way routing, phase settings, port matching and thermalization unspecified. It does not show that a network built only from reciprocal elements can realize this four-port response.

The proper delay matrix $-\mathrm i S^\dagger S'$ is a sum of unitary conjugates of positive rank-one matrices with eigenvalues $2\gamma_j/((x-c_j)^2+\gamma_j^2)$. The table uses the conservative operator norm bound $\sum_j 2/\gamma_j$ in inverse energy units, equivalently the bound on $\|S'\|$. Equalities of energies in (1) refer to the ideal model and are not manufacturing tolerances.

## 2. Currents and reference heat

Write $j=(I-T)f$, and denote the four integrals of $j_i$ by $J_i$ and of $xj_i$ by $L_i$. Define
$$
     P(y)=vJ_H,\qquad Q(y)=L_H+2v_0J_H,\qquad
     F(y)=(J_A,L_A,J_B,L_B,Q(y)-Q_0)
$$
with
$$
       Q_0=1.5209250684555,\qquad |Q_*-Q_0|\le \epsilon_Q=5\cdot10^{-13}.
$$
The checker verifies this enclosure independently. For the direct maximum-power problem the positive stationary voltage $u$ is the unique positive root of $\log(1+e^{-u})=u/(1+e^u)$, as recalled in the [direct comparison](../2026-12-19-local/frontier.md). Use
$$
            Q_*=2u\log(1+e^{-u})-3\operatorname{Li}_2(-e^{-u}).
$$
The replay isolates $u$ between 1.144554440911904 and 1.144554440911907. It bounds $e^{-u}$ by the alternating series through degrees 31 and 32, rounds outwards on a $10^{-24}$ grid, then uses the alternating logarithm and dilogarithm series through terms 60 and 61. The positive functions $\log(1+t)$ and $-\operatorname{Li}_2(-t)$ increase in $t=e^{-u}$. All comparisons are rational.

For the local inverse $Y$ use the five rows of **fixed_inverse** divided by $10^8$. The separate **inverse** matrix corresponds to translating the poles with bias as used during optimization. That variant is also checked in the independent proof. All self-return calculations here use fixed absolute energies.

## 3. Verified quadrature

The [integer checker](certify.py) and [log](certify.txt) cover the residuals $F$, their derivatives, power, and derivative bounds over a state box. We detail the error estimates because a small extra power margin could otherwise be an integration artifact.

Put
$$
              w=(1.40,0.95,0.16,0.23,0.04),\quad \rho=0.013,\qquad
              \|h\|_w=\max_j |h_j|/w_j .
$$
Use the full box $\|y-y_0\|_w\le\rho$. Throughout that box all logit intercepts are between 0 and 2 and slopes are in $[1/2,1]$. For $x=t+\mathrm i s$, $|s|\le1/16$, analytically continue the probability entries by $S_{ij}(x)\overline{S_{ij}(\overline x)}$. One factor is bounded by one, and the other by
$$
             \prod_j\frac{\gamma_j+1/16}{\gamma_j-1/16}<30 .
$$
Positivity of all denominators and this comparison are checked. Every logit has imaginary part at most $1/16$. Thus $|f_i|,|1-f_i|,|1-2f_i|\le1$. The moduli of $f_i-\mathbf1_{t<0}$ and its first two logit derivatives are bounded by $8e^{-|t|/2}$, from the two Fermi tails. The analytic row-sum identity permits the common step subtraction in estimates.

Every scalar integrand for $F$, $P$ and their first and second directional derivatives is therefore bounded in modulus by
$$
                    30000(1+|t|)^3 e^{-|t|/2}.                    \tag{2}
$$
Here directions may have ordinary or weighted maximum norm at most one. To see the constants, each row of $I-T$ has absolute sum at most 121, each logit derivative has modulus at most $2(1+|t|)$ and heat or moment weights at most $4(1+|t|)$. For power use $v<1.6$, $|\dot v|\le1.4$ and the product rule. These bounds also justify differentiating under the integral.

Apply the infinite trapezoid rule with spacing $1/160$. The integral of (2) along either horizontal boundary is below $10^7$. Thus the error is below
$$
                 \frac{2\cdot10^7}{\exp(20\pi)-1}<10^{-18}.
$$
For example, shift the Fourier contour to the appropriate boundary for each nonzero frequency in Poisson summation and sum the two geometric series. The omitted nodes with $|t|>128$ cost less than $10^{-15}$ by the decreasing tail bound integrated from 128, using $\exp(64)>10^{27}$. The checker includes rational exponential lower bounds. This argument applies to the **signed analytic derivatives** for each admissible state and direction. We take absolute values of real node contributions only after this error estimate.

### Node arithmetic

At an integer node $k=160x$ use Cramer's rule on Gaussian integers for the constant background. For the $j$th factor, clear the denominator
$$
           (u_j^\dagger u_j)\big(G k-160 G c_j+160\mathrm i G\gamma_j\big)
$$
where $G=1000$. The remaining matrix is a Gaussian integer polynomial of degree at most one. Squared amplitude numerators and the common denominator have degree at most $2n$. The checker evaluates them exactly by forward differences initialized by $2n+1$ consecutive samples. The working denominators do not depend on any temperature.

Quantize probabilities downward at scale $S_{\rm int}=10^{32}$. For a real logit $z$ approximate $\exp(-|z|/256)$ by 36 alternating terms after the constant, flooring successive magnitude terms to this scale. The argument magnitude is at most one. The error is at most $(1+\sum_{j=1}^{36}j)/S_{\rm int}$ by the alternating remainder and propagation of term errors. Eight squarings with floors, the rational Fermi formula and one product give errors below $2\cdot10^5/S_{\rm int}$ for $f$ and $g=f(1-f)$. Each squaring amplifies the preceding error by at most two since the starting approximation is checked to be in $[0,1]$.

All accumulations thereafter are exact at their indicated scales. Before moment and logit weights, a row sum of differences or derivative coefficients has error below $10^7/S_{\rm int}$ by the three off-diagonal pairs. Even after multiplying by $132^3$ and the grid length below 257, this is below $10^{-16}$, with ample allowance for the smaller weights used in the derivative estimates. We use $10^{-14}$ as a common error for each center residual, Jacobian entry, power and its gradient entries. This includes the fixed linear combinations in $Q$ and $P$.

## 4. Enclosing second derivatives and solving the ideal problem

For a unit direction in the weighted norm, the four logit perturbations at a real node are bounded by
$$
       p(x)=(0,\ w_2+w_3|x|,\ w_4+w_5|x|,\ w_1)
$$
using one-based indices in $w$. Hence a logit shift in the box is at most $0.28$ on the grid. Since $|(\log g)'|\le1$ and $|f''|\le g$ on the real axis, both $|f'|$ and $|f''|$ there are bounded by $1.4g$ evaluated at the center. The bound $e^{0.28}<1.4$ follows already from the geometric majorant $1/(1-0.28)$.

For each residual component use the grid sum of
$$
    1.4\sum_j |(I-T)_{ij}|\,g_j(y_0)\,p_j(x)^2
$$
times the absolute energy or moment weight in that component. Add $10^{-10}$ for the preceding quadrature and arithmetic errors. This bounds the bilinear second derivative on weighted unit vectors over the entire box. Denote the five resulting bounds by $H_i$. The corresponding bound $H_P$ for power uses $1.6$ times the bound on $J_H''$ plus $2w_1$ times the bound on $J_H'$, using $p_j$ to the first power for the latter. The checker verifies $H_i,H_P<160$. Therefore the bounds in the ordinary maximum norm are below $160/(0.04)^2=100000$, and the ordinary gradient norm of power stays below 1000 on the smaller box of radius $10^{-10}$ using the center gradient check.

Use $F_0,J_0$ for rational approximations to the residual and its Jacobian at $y_0$. Use $P_0,g_0$ for power and its gradient there. Each component error is at most $\eta=10^{-14}$. Write $e_5$ for the last coordinate vector. On the ordinary maximum-norm box of radius $r=10^{-10}$ the map
$$
                y\longmapsto y-Y(F(y)-(Q_*-Q_0)e_5)
$$
has center displacement and Lipschitz constant bounded by
$$
 \begin{aligned}
   d_0 &= \|Y F_0\|_\infty+\|Y\|_\infty(\eta+\epsilon_Q),\\
   L_0 &= \|I-YJ_0\|_\infty+\|Y\|_\infty(5\eta+100000r).
 \end{aligned}
$$
The replay checks $L_0<0.01$ and $d_0+L_0 r<r$. The matrix $Y$ is nonsingular since $YF'(y_0)$ is within one of the identity. Contraction thus gives a genuine local solution with power between $P_0\pm(\eta+1000r)$. The independent smaller boxes in the partial-fraction proof lie inside this one.

## 5. Uniform self-return at continuous strength

Consider an energy-independent probability $\delta$ of returning the carrier to the **same** input port,
$$
                    T_\delta=(1-\delta)T+\delta I .
$$
This can describe a common fraction of attempts blocked and returned before scattering. The model assumes no energy transfer to the blocker and no coherent interference between blocked and transmitted attempts. It excludes absorption, extra channels, parasitic heat and independent link errors. A single coherent four-by-four matrix for this mixture is not claimed. The passive rational four-port is the unperturbed device of (1).

All currents at fixed state scale by $1-\delta$. Thus the probe balances are unchanged, and the heat equation before scaling requests $Q_*/(1-\delta)$. We prove a power advantage over the ideal global reciprocal bound at **every** return fraction in the indicated intervals, with the bias and balanced probe states adjusted to keep heat exact. All poles, widths, mixing vectors and the constant background remain fixed.

| Degree | Return fraction | Certified gross power above |
|--:|:--|--:|
| 9 | $0\le\delta\le0.00014$ | 0.37038802 |
| 11 | $0\le\delta\le0.0055$ | 0.37057882 |
| 13 | $0\le\delta\le0.007$ | 0.37051392 |

Define
$$
 \begin{aligned}
    R(\delta)&=10^{-9}+(Q_0+\epsilon_Q)\delta/(1-\delta),\\
    L&=I-YJ_0,\qquad c_0=\|F_0\|_\infty+\eta,\\
    D_i&=\sum_j |L_{ij}|w_j+\sum_k|Y_{ik}|\eta\sum_j w_j,\qquad
    M_i=\sum_k|Y_{ik}|H_k .
 \end{aligned}
$$
The checker verifies $R(\delta)<\rho$ at the respective right endpoints and, for every row $i$,
$$
 \begin{aligned}
   D_i+\rho M_i &<0.7w_i,\\
   |Y_{i5}|+D_i+\rho M_i/2 &< w_i,\\
   \|Y\|_\infty(c_0+\epsilon_Q)&<
                      10^{-9}(w_i-D_i-\rho M_i/2).
 \end{aligned}                                                     \tag{3}
$$
Consider the same fixed-point map as in Section 4, now with target change $Q_*/(1-\delta)-Q_0$. Its Lipschitz constant in the weighted norm on the box of radius $R(\delta)$ is below $0.7$ by the first line. Its displacement from the center anywhere on that box is bounded componentwise by
$$
 \|Y\|_\infty(c_0+\epsilon_Q)
       +|Y_{i5}|(R(\delta)-10^{-9})+D_i R(\delta)+M_i R(\delta)^2/2 .
$$
This follows by the second-order Taylor bound at the center. The last two lines of (3) make this less than $w_i R(\delta)$. Hence a local balanced solution exists and is unique in the stated box. At zero disturbance both constructions give the same solution since the Lipschitz bound applies on the entire weighted box of radius $\rho$. The [continuation analysis](cutoff.md) follows each branch farther to locate its first loss of advantage. The [global stability proof](stability.md) deals with arbitrary initial probe states at each selected bias.

To retain the small power margin, compute the row vector $\lambda=g_0Y$ and bound the variation of $P-\lambda F$. Put
$$
 \begin{aligned}
   m_0&=\sum_j |(g_0-\lambda J_0)_j|w_j
                           +(1+\|\lambda\|_1)\eta\sum_jw_j,\\
   M_0&=H_P+\sum_j|\lambda_j|H_j .
 \end{aligned}
$$
The replay verifies $m_0<10^{-5}$, $M_0<8.4$, $\|\lambda\|_1<2$, $0.06<\lambda_5<1$ and $c_0<10^{-12}$. Taylor's theorem gives
$$
 (1-\delta)P(y)\ \ge\
 (1-\delta)\left[
 P_0-10^{-11}+\lambda_5\frac{(Q_0-\epsilon_Q)\delta}{1-\delta}
                 -m_0R(\delta)-\frac{M_0}2 R(\delta)^2\right].       \tag{4}
$$
Indeed the new value of $F$ is the target change times $e_5$. The $10^{-11}$ allowance covers the power evaluation, $\lambda F(y_0)$ and the reference heat uncertainty before division. The right side is concave in $\delta$, since $(1-\delta)R(\delta)$ is affine and $(1-\delta)R(\delta)^2$ is convex. The two endpoint evaluations prove the table.

## 6. A falsification measurement

With the other two ports matched, transmit from probe port $A$ to cold port $C$, and repeat in reverse. In the ideal rational model at $x=1/2$ the checker verifies
$$
              T_{CA}>0.887,\qquad T_{AC}<0.005
$$
for all three devices. At degree nine the values are approximately $0.887136$ and $0.004530$. These are power fractions, with the output index first.

For an example test specification assume each reading has absolute error at most $0.001$ and the true energy differs from $2v_0+1/2$ by at most $10^{-5}$ in the stated units. The derivative of each probability is bounded by $2\|S'\|<98$ from the delay table. Even allowing uniform self-return up to $0.01$, a reading at or below $0.875$ from $A$ to $C$, or at or above $0.007$ in reverse, rules out the corresponding model under these error assumptions. The same bounds hold for a normalized spectral average supported inside that energy interval.

A passing result tests only a small part of the scattering data. It does not establish the power inequality on a bench. That requires independent control of the energy scale, all relevant transmissions, the lead states, both floating probe balances and the absence or accounting of additional heat and control costs.
