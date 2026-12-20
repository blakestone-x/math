# Prescribing a scalar lead current along the realized dynamics

## 1. A simultaneous realization

Under the hypotheses of [the fixed-lead realization](arbitrary.md), let $R$ be any real $C^1$ function on a neighborhood of the same box $Q$. One can impose, **on the same graph over $Q$**, both
$$
 \|G_{\rm dev}-G\|_{C^1}<\epsilon,\qquad
 \|a J_H+b-R\|_{C^1}<\epsilon                                   \tag{1}
$$
for constants $a\ne0,b$, where $J_H$ is the actual outgoing particle current at the first lead. This includes a pure thermal gradient at zero voltage and an isothermal nonzero voltage. The proximity, power, reciprocity and finite-device conclusions of the fixed-lead theorem all hold. The readout is an affine calibration of one existing current. It requires no extra lead and introduces no forcing. The constants can be very large, so this result has no uniform noise margin in physical units.

We use the notation of that proof, with $X$ the vector of first-layer coordinates. We reserve $\rho_i$ for its **state scales** and use $p_i(x)$ for a fraction of hot weight.

## 2. One extra last-layer probe

Use a common list of exponential monomials to approximate the field and the observable. Thus alongside the approximation of $G$ in that proof take
$$
       R_0(X)=b_0+A_*(\exp(WX)-\mathbf1).
$$
We can require at least one nonzero entry in the row $A_*$. If necessary append a repeated monomial with cancelling coefficients. Add a last-layer variable
$$
             Z_*'=M(-Z_*+A_* V)
$$
with no outgoing logical term. For large fixed $M$ the same triangular graph argument approximates both $G$ by the reduced field and $R$ by $b_0+Z_*$ in $C^1$. Fix $M$ with strict error slack.

Take the new pin $r_*=-1$ and scale $\rho_*=\delta^{1/4}$. For unequal temperatures, choose its reference slope $B_*$ strictly between the $V$ and ordinary $Z$ slopes. At equal temperatures keep the same prescription $B_i=1+d/(N|r_i|)$ on **all** probes. As before, first work in the unreflected orientation. Use the same external pinning at the new probe. Receive signed terms at $*$ from $V_j$ with $K_j=M A_{*j}\ne0$ at the same positions $x=2r_j$ or $r_j/2$ as before, according to the sign. The contact constants are now
$$
             q_e=\frac{K_j \rho_*}{B_* t_* t_j \rho_j}
                       =O(\delta^{5/4}),\qquad
             t_i=\frac{x-r_i}{r_i}.
$$
Here $\rho_j=\delta$, $t_j=1$ or $-1/2$, and $t_*\asymp\delta^{-2}$. The linear receiver term tends to $K_j V_j$ and the source effect is $O(q_e)$, with first derivatives. The equal-temperature reverse exponential is still suppressed since $\rho_*|Z_*|<d/2$ on the boxes for small $\delta$. Thus all field and graph arguments apply, including strict proximity to the specified temperatures and potentials. The scale chosen here will single out this probe even when the lead temperatures agree.

## 3. The state-dependent current

Set $Y_i=\rho_i u_i$, where $u_i$ denotes the individual layer coordinate. Before any width scaling, use outgoing particle residuals $P_i$ and internal parts $P_i^{\rm int}$. Write
$$
 p_i(x)=\frac{F(N[a_i^*+d_i(x-r_i)])-f_C(x)}{f_H(x)-f_C(x)}.
$$
After subtraction of a state-independent constant, the $h\to0$ limit of the hot current on the intercept graph is
$$
        J=\sum_i\left[p_i(r_i)(P_i^{\rm int}-P_i)
                +p_i'(r_i)\frac{D_iY_i}{N r_i}\right].            \tag{2}
$$
Indeed, the affine interpolant of $p_i$ on $r_i\pm h$ has constant and linear coefficients tending to $p_i(r_i),p_i'(r_i)$ in the centered variable. Its negative acts on the external particle and centered first-moment residuals, as in [the pinning identity](interior.md). The latter residual tends to $D_i(d_i-b_i)$ and its constant part may be removed. The particle equation for inventory $-sN a_i/b_i$ gives on the limiting graph
$$
                NP_i=-B_i Y_i'/b_i^2
$$
in time $t/(sN)$. These limits hold in $C^1$ on compact sets of all layer coordinates. To justify the particle identity through the limit, use $C^2$ convergence of the fast graph at fixed $N,\delta$ and $C^1$ convergence of the induced field before differentiating the inventory. This avoids multiplying a mere graph error by $h^{-2}$. All constants removed from the current can depend on the chosen parameters, including $h$.

Take $N\to\infty$ at fixed $\delta$, then $\delta\to0$. For each fixed $\delta$, the internal currents and full particle residuals are $O_\delta(1/N)$ with one derivative, by the transfer formulas and the particle equation. Also $d_i=B_i+O_\delta(1/N)$.

### Unequal temperatures

Put $u=s/T_H$. At each pin the vacancy of the cold lead is exponentially smaller than the effective vacancy, itself exponentially smaller than the hot vacancy. Thus
$$
 \log p_i(r_i)=-N(B_i-u)|r_i|+O(1),\qquad
 \frac{p_i'(r_i)}{N p_i(r_i)}\longrightarrow B_i-u .
$$
For sufficiently small $\delta$ the exponent $(B_i-u)|r_i|$ is uniquely smallest at $*$. Hence at fixed such $\delta$,
$$
       \frac{J}{p_*(r_*)}\longrightarrow
                -\frac{M(B_*-u)}{B_*}\rho_* Z_*
$$
in $C^1$. This supplies a nonzero calibration.

### Equal temperatures

Let $K=(\mu_C-\mu_H)/(2s)>d>0$ and $D=e^K-e^{-K}$. At each pin the leading vacancy coefficients multiplying $e^{Nr_i}$ are $e^K,e^{-K},e^{-d}$ for $H,C$ and the effective contact respectively. Put
$$
 \gamma_i=d/|r_i|,\qquad
 \ell_i=\lim_{N\to\infty} N(d_i-B_i)
$$
at fixed $\delta$. The latter limit exists by the explicit internal contact weights. Differentiating $p_i$ gives
$$
 p_i(r_i)\longrightarrow\frac{e^{-d}-e^{-K}}{D},\qquad
 p_i'(r_i)\longrightarrow\frac{e^{-d}}{D}(\gamma_i+\ell_i).
$$
The common logarithmic derivative $N$ cancels, and errors in this approximation are exponentially small times polynomial factors at fixed $\delta$.

Now multiply (2) by $N$. The summed internal particle terms vanish in the limit since the limiting fractions are identical and the currents cancel pairwise. The full $NP_i$ remain bounded in the successive limits by the particle equation. The derivative terms become
$$
 \frac{e^{-d}}D\sum_i \lambda_i(-d+r_i\ell_i)Y_i,\qquad
  \lambda_i r_i\ell_i=\rho_i\theta_i-
                       \lim_{N\to\infty}\frac{N S_i^{\rm int}(a^*,B)}{r_i}.
                                                                    \tag{3}
$$
For a forward contact $j\to i$ the last limit without the minus sign receives the contribution $t_i q_e(1-\zeta_e)$ at $i$ and $-t_j q_e(1-\zeta_e)$ at $j$, using the limit of $q_e$ and
$$
              \zeta_e=e^{-d(1-\delta^2)(1+t_i)} .
$$
Indeed the reference occupation difference at the receiver is asymptotic to the source vacancy times $1-\zeta_e$. Closing contacts at $x=0$ have zero reference current.

For all ordinary probes, the terms in (3) are $O(1)$ in $C^1$ as $\delta\to0$. Indeed the factors $t_i q_e$ at receivers $U,V,Z$ are respectively $O(\delta^{-1}),O(\delta),O(1)$, and $Y_i$ at all three layers is $O(\delta)$. All $t_j q_e$ at sources are bounded. At the extra receiver, however,
$$
       t_* q_e=\frac{K_j\rho_*}{t_j\delta}
$$
in the $N$ limit. Therefore
$$
 \lim_{\delta\to0}\lim_{N\to\infty} \sqrt\delta\,N J
        =-\frac{e^{-d}}{D}\left(\sum_{K_j\ne0}\frac{K_j}{t_j}\right) Z_*
$$
in $C^1$. The sum is strictly positive by the choice of contact positions. This gives the desired calibration at equal temperatures too.

## 4. Passing to the device

Choose $\delta$ small, $N$ large, then $h$ small and positive. The calibrated observable on the intercept graph approximates $b_0+Z_*$ in $C^1$ to arbitrary accuracy. The field on that graph approximates the enlarged four-layer field in the same topology. Restrict both to the persistent attracting graph over $X$ to obtain (1), reserving slack for the final finite-device perturbations.

At fixed parameters all needed derivatives of the point currents are finite. The finite swaps or weak simple poles of [the fixed-lead proof](arbitrary.md) therefore preserve (1) by taking the errors sufficiently small relative to the chosen calibration. The common width factor is absorbed into $a$. Extra direct lead weights in the rational point limit only add a state-independent current absorbed into $b$. The energy reflection used to select electrical work sign reverses $J_H$ and is absorbed into the sign of $a$. This leaves the stated heat and power conclusions unchanged.
