# Exponential stabilization via opposite tilts

**AI-assisted proof proposal for independent review, 13 December 2026.** This proof extends the preliminary estimates and reversible comparison in [the action reconstruction](../action-rate/INDEPENDENT-RECONSTRUCTION.md). It replaces its weighted commutator estimate and choice of a vanishing tilt. All implicit constants below are uniform in large $T$. Dependence on a fixed positive $\beta$ is marked when needed.

## Claim and reduction

For the same finite clamped scalar lists and lattice radii as in that reconstruction, set
$$
 E_i=\int_0^1(k_i^{-2}|w_i''|^2+2|w_i'|^2+k_i^2|w_i|^2),\qquad
 P(T)=\inf\left\{\sum E_i/8+\int_0^1(e^{-T}+\sum w_i^2)^{-1}\right\}.
$$
Then for some $c>0$,
$$
 P(T)=4T+C+O(e^{-cT}).
$$
Here $C$ is the existing action limit in the chosen dimension. Consequently, in the original conversion with $b=B^2/2$, $w e^w=b\exp(C/4-1)/16$ and $w>0$, the normalized error obeys
$$
 \frac{B}{16\sqrt{S(B)}}=\tfrac12\sqrt{w^2+2w}+O(B^{-\epsilon})
$$
for some $\epsilon>0$. No optimal exponent is claimed.

Here $S(B)$ is the optimal physical flux denoted by $M(B)$ in [the real-variable proof](REAL-VARIABLE-PROOF.md), which also treats more general radius sets. Use an attained finite minimizer, available by the compact convex hull argument of the reconstruction. On each half use distance $r$ to its wall,
$$
 l=\log 2,\quad x=-\log r,\quad y_i=\log k_i,\quad p=(1-2e^{-x})^2,\quad
 v_i=w_i^2/r,\quad v=\sum v_i,\quad a=v+e^{x-T},\quad I=[l,T].
$$
Write $p^2v_i=0$ for $x<l$. The following estimates are the preliminaries of the reconstruction, equations (2)–(4) and their accompanying bounds. In
$$
 d_i=E_i/8-\sum_{\rm walls}\int_l^\infty p^2v_i\,dx
$$
each $d_i$ is nonnegative, $\sum d_i\le C_0$, and $\sum_{y_i\in J}E_i\le C_0$ for every unit interval $J$. Moreover $v$ is uniformly bounded and Hölder-$1/2$ on $[l,\infty)$, $a$ is bounded below on $[l,\infty)$, and $a$ is bounded and Hölder-$1/2$ on $I$. The component estimate is $v_i\lesssim E_i e^{-|x-y_i|}$.

For each wall put $u(z)=z^2e^{-z}/\sqrt2$ and let $f_i(z)=\sqrt{k_i}\,p w_i$ at $z=k_i r$, extended by zero. Its energy projection on $u$ has coefficient $\gamma_i$, possibly different at the two walls. With $\mathcal E(f)=\int_0^\infty(|f''|^2+2|f'|^2+|f|^2)$,
$$
 \mathcal E(f_i)+\gamma_i^2\lesssim E_i,\qquad \mathcal E(f_i-\gamma_i u)\lesssim d_i .
$$
Set
$$
 K(s)=4e^{-3s-2e^{-s}},\quad \mu=\sum_i(\gamma_i^2/8)\delta_{y_i},\quad
 \lambda=\mu-dy,\quad h_i(s)=p^2v_i(y_i+s)-\gamma_i^2 K(s)/8.
$$
Here $p$ in the definition of $h_i$ is evaluated at $y_i+s$. The kernel has integral one. Consequently on the whole line
$$
 W=p^2v-1=K*\lambda+\sum_i h_i(\cdot-y_i).
$$

## Variation with the reciprocal of a hyperbolic cosine

Put $S=T/2$, $0<\beta\le 1/32$, $\rho=e^{-\beta S}$, and
$$
 m(x)=(e^{\beta(x-S)}+e^{-\beta(x-S)})^{-1},\quad m_i=m(y_i),
 \quad D=\sum_i m_i d_i,\qquad
 G=K*(m\lambda)+\sum_i m_i h_i(\cdot-y_i).
$$
In particular $G=p^2v_m-K*m$, where $v_m=\sum m_i v_i$. We have $m(y)\le e^{\beta|x-y|}m(x)$ and $|G|\lesssim m$ by unit band masses and component decay. On $I$ define $A=(a+1)/a^2$ and extend $A$ constantly on each complementary half-line. Uniformly,
$$
 c_0\le A\le C_0,\qquad \|A\|_{C^{0,1/2}}\le C_0.
$$
We claim
$$
 D+\sum_{\rm walls}\int_{\mathbb R} A W G\,dx\lesssim \rho/\beta.       \tag{1}
$$

Indeed decrease each original square by the fraction $\tau m_i$, and at each wall add the profiles $\sqrt8e^{-y/2}u(e^y r)\chi(r)$ with squared-amplitude weights $\tau m(y)dy$, $y\ge0$. The smooth cutoff $\chi$ is one for $r\le1/4$ and zero near $1/2$. Round the radius only, to a nearest positive integer to $e^y$. As in the original variation, each added profile costs $O(e^{-y})$ in $d$ by cutoff and rounding and by $\int e^{-s}K(s)\,ds<\infty$. Thus the cost in $d$ is $O(\tau\rho)$ since $m(y)\le\rho e^{\beta y}$. For each fixed $T,\tau\in[0,1/2]$ the continuum has finite energy. Truncation and then Riemann sums split at the finitely many rounding discontinuities give admissible finite comparisons. The densities converge in $L^1(dr)$ by the energy bound and the reciprocal is Lipschitz there as a scalar function for fixed molecular floor. Multipliers of squares are implemented by square roots on profiles.

The net density removed per $\tau$ is $\widetilde G=v_m-\chi^2 K*(m\mathbf1_{[0,\infty)})$, with $|\widetilde G|\lesssim m$. The perturbed $a$ is at least $a/2$, so differentiation under the integral is valid. The energy derivative is $-D+O(\rho)-\sum_{\rm walls}\int_l^\infty p^2\widetilde G$, and the reciprocal derivative is $\sum_{\rm walls}\int_l^\infty a^{-2}\widetilde G$. Optimality gives
$$
 D+\sum_{\rm walls}\int_l^\infty (p^2-a^{-2})\widetilde G\lesssim \rho .
$$
For $x\ge l$, $|\widetilde G-G|\lesssim e^{-x}m(x)$ by $1-p^2=O(e^{-x})$, the cutoff, and the right tail of $K$ on the omitted $y<0$. On $I$,
$$
 p^2-a^{-2}-AW=p^2-1+A[(1-p^2)v+e^{x-T}].
$$
The two errors cost $O(\rho)$ upon integration, using $m(x)\le \min(\rho e^{\beta x},\rho e^{\beta(T-x)})$. The discarded or added terms outside $I$ cost $O(\rho/\beta)$ by boundedness and the integrated weight. This proves (1).

## The Fourier identity

Use $\widehat f(\xi)=\int e^{-i x\xi}f(x)\,dx$ and denote the multiplier with symbol $\langle\xi\rangle=(1+\xi^2)^{1/2}$ by $J$. Write $\|f\|_{H^s}=\|J^s f\|_2$. For $t\in\{\beta,-\beta\}$ put
$$
 g_t=e^{t(x-S)/2}G,\qquad
 a_t(\xi)=2^{-t}\frac{\Gamma(3+t/2+i\xi)}{\Gamma(3-t/2+i\xi)},\qquad L_t=a_t(D_x).
$$
We have the exact decomposition in local distributions
$$
 W=\sum_{t=\pm\beta} e^{t(x-S)/2}(L_tg_t+R_t),                    \tag{2}
$$
where
$$
 \begin{split}
 R_t&=\sum_i m_i e^{t(y_i-S)/2} r_{it}(\cdot-y_i),\\
 r_{it}(s)&=e^{-ts/2}h_i(s)-L_t(e^{t(\cdot)/2}h_i)(s).
 \end{split}
$$
For the kernel part use the finite signed measures $\nu_t=e^{t(y-S)/2}m(y)\lambda$. The contribution to $g_t$ equals $(e^{t(\cdot)/2}K)*\nu_t$. Direct substitution of $2e^{-s}$ gives $\widehat K(\xi)=2^{-1-i\xi}\Gamma(3+i\xi)$. Hence $L_t$ carries that convolution to $(e^{-t(\cdot)/2}K)*\nu_t$. These tilted kernels are Schwartz, and a finite measure has bounded Fourier transform. No inverse multiplier is applied to an arbitrary function. Multiplication by the outer exponential in (2) now gives $K*(e^{t(y-S)}m(y)\lambda)$, absolutely convergent by the kernel tails. The sum over signs recovers $K*\lambda$. For each $h_i$ the two terms defining $r_{it}$ give exactly the same recombination by translation invariance. The estimates below ensure all remaining products in (2) are locally in $L^2$.

## Multiplier estimates and coercivity

Uniformly for $|t|\le1/32$,
$$
 \big|a_t(\xi)\langle\xi\rangle^{-t}-1\big|\lesssim |t|,\qquad
 |a_t(\xi)-1|+|a_t'(\xi)|\lesssim
 |t|\langle\xi\rangle^{1/32}(1+\log\langle\xi\rangle).              \tag{3}
$$
Indeed $\log a_t=-t\log2+\int_{-t/2}^{t/2}\psi(3+s+i\xi)\,ds$, using the holomorphic logarithm of Gamma on the right half-plane and its logarithmic derivative $\psi$. On $2\le\Re z\le4$, $\psi(z)=\log z+O(1)$ and $|\psi'(z)|\lesssim1$. To see this, use $\psi(z)=\lim_{n\to\infty}(\log n-\sum_{j=0}^{n-1}(z+j)^{-1})$ from Euler's limit formula. The difference between the sum and $\int_0^n(z+s)^{-1}ds$ is bounded by $\int_0^\infty(2+s)^{-2}ds$. Differentiating the series gives the second bound. This proves (3), including the derivative estimate.

For $|s|\le1/8$,
$$
 \|J^s A J^{-s}-A\|_{L^2\to L^2}\lesssim |s|.                    \tag{4}
$$
Here and below $A$ denotes multiplication. For $0<q\le1/4$, multiplication by $A$ is bounded on $H^q$ by the difference quotient characterization and the Hölder bound. The integral involving $|A(x+h)-A(x)|^2$ is bounded by $C\int\min(|h|,1)|h|^{-1-2q}dh$ for each fixed $q$. By duality the same holds on $H^{-q}$. For precision about uniformity near zero, interpolate the bounds at $q=0,\pm1/4$ or argue as follows. Pair $J^z A J^{-z}$ against two $L^2$ functions of compact Fourier support by moving the left power to the test function. Use the conjugate exponent on the test function in the conjugate-linear slot. The resulting scalar function is entire, bounded on the closed strip $|\Re z|\le1/4$ for each such pair, with boundary bounds $C\|f\|_2\|g\|_2$ by the fixed endpoint estimates and unitarity of imaginary powers. The three-lines theorem and Cauchy's derivative estimate on the smaller strip give (4) by density, with constant independent of $A,T$ in the stated class.

For $f=J^{t/2}g$,
$$
 \Re\langle L_tg,A g\rangle
 =\Re\langle (J^{-t}L_t)f,(J^{t/2} A J^{-t/2})f\rangle
 \ge(c_0-C\beta)\|g\|_{H^{t/2}}^2 .                              \tag{5}
$$
Use (3), (4), and positivity of $A$. The pairing holds by duality on $H^{-t/2},H^{t/2}$ and agrees with the usual integral for our functions. In particular no positivity of $L_t$ as a physical convolution is needed.

## Profile residuals

We claim the signed errors in (2) satisfy
$$
 \|R_t\|_{H^{1/8}}\lesssim\beta\sqrt D .                           \tag{6}
$$
For a clamped $f$ with $\mathcal E(f)<\infty$ write $b_f(s)=f(z)/\sqrt z$, $z=e^{-s}$. Supremum estimates on $f,f'$ at $z\ge1$ and integration from zero at $z\le1$ give
$$
 |b_f|\lesssim\sqrt{\mathcal E(f)}\min(z,z^{-1/2}),\qquad
 |b_f'|\lesssim\sqrt{\mathcal E(f)}
 \begin{cases}z&z\le1,\\ \sqrt z&z\ge1.\end{cases}
$$
Since $h_i=b_{f_i-\gamma_i u}b_{f_i+\gamma_i u}$,
$$
 |h_i(s)|\lesssim M_i e^{-|s|},\qquad |h_i'(s)|\lesssim M_i,
 \qquad M_i=\sqrt{E_i d_i}.
$$
The derivative estimate need not decay. Nevertheless, for $j=0,1,2$ and $|\theta|\le1/64$,
$$
 \|s^j e^{\theta s}h_i\|_{H^{1/4}}\lesssim M_i .                   \tag{7}
$$
Indeed use a smooth partition of unity on translates of $[-1,1]$. The term at integer $n$ has $L^2$ norm at most $C(1+|n|)^2 e^{-(1-1/64)|n|}M_i$ and $H^1$ norm at most $C(1+|n|)^2 e^{|n|/64}M_i$. Interpolate and sum the resulting geometric decay. In particular all $g_t\in H^{1/4}$ for each finite list.

Split $r_{it}$ into $(e^{-ts/2}-e^{ts/2})h_i$ and $(1-L_t)(e^{ts/2}h_i)$. For the first term integrate the derivative in $\theta$ in (7), also after multiplying by $s$. For the second use (3), since the symbol and its first derivative for $1-L_t$ are bounded by $C\beta\langle\xi\rangle^{1/8}$. Multiplication by $s$ differentiates the Fourier transform once. This yields
$$
 \|r_{it}\|_{H^{1/8}}+\|s r_{it}\|_{H^{1/8}}\lesssim \beta M_i.
$$
Differentiating also the symbol of $J^{1/8}$ shows $\|\langle s\rangle J^{1/8} r_{it}\|_2\lesssim\beta M_i$. To sum, apply pointwise Cauchy–Schwarz to $J^{1/8}R_t$ with first factors $\sqrt{E_i}/\langle x-y_i\rangle$. Their squared sum is uniformly bounded by unit masses. Omitting zero-energy components, integration gives
$$
 \|R_t\|_{H^{1/8}}^2
 \lesssim\sum_i\frac{m_i^2e^{t(y_i-S)}}{E_i}\|\langle s\rangle J^{1/8}r_{it}\|_2^2
 \lesssim \beta^2\sum_i m_i d_i,
$$
since $m_i e^{t(y_i-S)}\le1$. This proves (6) without an exponential commutator bound on arbitrary data.

## Closing the argument

Pair (2) with $A G$. The terms on the right after transferring the outer exponential to $G$ are integrable by Cauchy–Schwarz, since $g_t\in H^{1/4}$, $L_tg_t\in L^2$, and (6) holds. The original integral is absolutely convergent by $|G|\lesssim m$. For $N^2=\sum_{\rm walls}\sum_{t=\pm\beta}\|g_t\|_{H^{t/2}}^2$, (1), (5) and (6) imply
$$
 D+(c_0-C\beta)N^2\le C\rho/\beta+C\beta\sqrt D\,N .
$$
The last pairing uses $\|A g_t\|_{H^{t/2}}\lesssim\|g_t\|_{H^{t/2}}$ and $1/8\ge-t/2$. Fix $\beta>0$ sufficiently small independent of $T$. Then
$$
 D+N^2\lesssim_\beta e^{-\beta T/2}.                               \tag{8}
$$

On $[T/4,3T/4]$ we obtain $\sum_{y_i\in[T/4,3T/4]}d_i\lesssim_\beta e^{-\beta T/4}$. Also $\|L_tg_t+R_t\|_{H^{-t/2}}\lesssim_\beta e^{-\beta T/4}$. For each $x_0$ in that interval, test (2) with $\varphi_\delta(x)=\delta^{-1}\varphi((x-x_0)/\delta)$ for a smooth nonnegative unit-integral bump on $(-1,1)$, $0<\delta\le1$. Its product with the outer exponential has $H^{t/2}$ norm at most its $H^1$ norm, bounded by $C e^{\beta T/8}\delta^{-3/2}$. The uniform Hölder estimate on $W$ now yields
$$
 |W(x_0)|\lesssim_\beta \delta^{1/2}+e^{-\beta T/8}\delta^{-3/2}.
$$
Taking $\delta=e^{-\beta T/16}$ proves $v=1+O_\beta(e^{-\beta T/32})$ uniformly on the central interval, because $1-p^2=O(e^{-T/4})$ there. Thus equation (9) of the action reconstruction holds with $e^{-cT}$ on the right. For any $0\le n_i\le1$, the masked residual $\sum n_i h_i(x-y_i)$ is uniformly $O(e^{-cT})$ on $[7T/24-1,17T/24+1]$ by the envelope, splitting into the central band and its complement and using Cauchy–Schwarz with unit energy masses.

For clarity, the remaining comparison uses no further frequency estimate. For $|h|\le T/24$ use the reconstruction's retained fractions $\phi_{5T/12}$ and $(1-\phi_{7T/12})\mathbf1_{y\ge T/3}$, where $\phi_s(y)=e^{-2e^{y-s}}$. Translate the second by $h$ after wall localization and add continuum weight $(\phi_{7T/12+h}-\phi_{5T/12})\mathbf1_{y\ge T/3}$. Its proof bounds the increase in total $d$ and the discrepancy on the two outer portions by $O(e^{-cT})$ independently of the central rate. On the middle it uses only the just-proved projected and masked bounds and the exact identity
$$
 K*(\phi_s\lambda)(x)=(1+e^{x-s})^{-3}(K*\lambda)(x-\log(1+e^{x-s})).
$$
The shifted observations all lie in the enlarged band above. The new middle defect therefore costs $O(Te^{-cT})=O(e^{-c'T})$. Nonnegativity of the old middle defect gives $P(T+h)-4(T+h)\le P(T)-4T+O(e^{-c'T})$. Swap parameters for $|h|\le T/30$ and chain the estimates along $(1+1/30)^jT$ and a final partial step. This proves the stated action claim. In the fixed-budget dual formula (11) of the reconstruction the relevant range $\log b\le u\le64\log b$ gives $T=\log(b/u)$, hence $e^{-c'T}=O(b^{-c'/2})$ uniformly there. The same maximization and normalization prove the displayed physical rate.
