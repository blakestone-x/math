# The two models have different leading running maxima at absolute heights

For the stationary lattice twins of [4311](../4311-finite-height-boundary-barrier/theorem.md), use \(L=\log_2 N\), \(\kappa=\pi^2/2\), \(C_i\) from [4315](../4315-selected-seed-reach/reach-constants.md), and \(D_i\) from [4324](../4324-stationary-terminal-mass-law/theorem.md). Then
\[
 \frac{D_A}{D_B}>1.048>1.043>\frac{C_A}{C_B},
 \qquad
 \frac{C_A}{D_A}<\frac{C_B}{D_B}.
\]
In particular, fix \(b>0\) and integral thresholds \(k_N\) with \(k_N-2\log_2L\to z\) along a sequence. The stationary probability of avoiding \(k_N\) up to \(\lfloor bL^2\rfloor\) tends to
\[
 \frac12\log_2\frac{4(1+\lambda_i)}{1+4\lambda_i},
 \qquad
 \lambda_i=\frac{C_i}{2\kappa D_i}(1-e^{-\kappa b})\,2^{-z}.
\]
This probability is strictly greater in A than in B. Thus A is less likely to record a running hit at those absolute thresholds, despite the larger unselected first-hit constant \(C_A\). This does not assert a difference in stationary speeds, a comparison for arbitrary thresholds or starts, or any pathwise ordering. The leading joint law at distinct deterministic even diffusive observation times is common to the two models; the displayed distinction concerns maxima **within** a window.

## Finite terminal recurrences

Write \(g_{j,n}^{(i)}=2^j\Pr_i(M_n\ge j)\) for the unrestricted terminal maximum, \(V_j^{(i)}=\sum_{n\equiv j\ (2)}g_{j,n}^{(i)}\), and \(D_i=\lim_{j\to\infty}V_j^{(i)}\). The initial value is \(2^j\mathbf1_{j\le0}\). We use only \(j\equiv n\pmod2\). For \(b=g_{j-1,n-1}\), \(d=g_{j+1,n-1}\), write \(B=2^{1-j}b\), \(D=2^{-1-j}d\) (single-child bright and dark success probabilities), \(H=-6+D(4-D)\), \(P=4+DH\), \(c_4=dDH/2\). The new \(g_{j,n}\) is \((b+d)/2\) plus the applicable correction
\[
 -\frac3{14}bB+\frac{c_4-BdP/2}{28}\quad(A),\qquad
 -\frac7{28}bB+\frac{2c_4-dDP^2/2}{56}\quad(B).
\]
These follow by expanding the independent child products and using \(1-(1-D)^4=DP\) and \(1-(1-D)^8=2DP-(DP)^2\). The exact map is nondecreasing and 1-Lipschitz in the sup norm on the admissible box for its two \(g\)-inputs: each success derivative is bounded by the expected count of that child type, and the factors \(2^{\pm1}\) convert both derivatives to at most \(1/2\). The actual output belongs to \([0,\min(1,2^j)]\) by the critical additive martingale. Clipping to that interval cannot increase absolute error.

Use \(T=60000\), \(t_0=12000\), \(r=14\), and spatial boundaries \(-80,2600\), set to zero in the finite checker. At the lower boundary the omitted value is at most \(2^{-80}\). At the upper boundary, many-to-one at time \(n\) and \(2^{j-S_n}\le1\) for \(S_n\ge j\) give \(g_{j,n}\le\Pr(S_n\ge j)\le e^{-j^2/(2n)}\) for \(j>0\), where \(S_n\) is a simple symmetric walk. The latter is the Chernoff bound from \(\cosh t\le e^{t^2/2}\). Hence the upper boundary error through \(T\) is \(<10^{-23}\).

### IEEE-754 error budget for the accompanying checker

All powers of two are initialized by doubling or halving, with any subnormal scale loss at most \(2^{-1074}\). The only large intermediate scales are at most \(2^{81}\), and their products giving \(B,D\) are at most one (the inputs are clipped). With \(u=2^{-52}\), their absolute errors are \(<2u\), including the underflow contribution. All remaining operations evaluate the written polynomials with ordinary binary64 basic arithmetic; no floating-point transcendental functions are used. Here are conservative absolute error bounds in units of \(u\), treating the stored \(b,d\) as exact inputs for one step:
\[
\begin{array}{c|rrrrrr}
\text{quantity}&H&P&c_4&BdP/2&dDP^2/2&\text{new }g\text{ before clipping}\\
\text{error bound}/u&32&64&48&64&512&4096
\end{array}
\]
For instance \(4-D\) costs at most \(7u\), including the error of \(D\); multiplication by \(D\) then costs less than \(22u\) (compare products with \(D\le1,\,4-D\le4\)), and subtracting six costs at most \(7u\), giving the \(H\) bound. For \(P\) use \(|H|\le6\) and \(D\le1\); for the product terms use \(b,d,B,D\in[0,1]\), \(|H|\le6\), and \(|P|\le4\). The squared \(P\) itself incurs less than \(560u\), and multiplying by \(dD/2\le1/2\) leaves room for the \(512u\) bound. These estimates include the single rounded arithmetic operation at each node and the rational floating coefficients. The last allowance \(4096u<10^{-12}\) dominates the errors of additions, positive bounded products, divisions and both corrections after the preceding bounds. Any subnormal basic-operation loss is negligible under these strict allowances.

By the 1-Lipschitz bound, projection, and boundary bounds, every computed lattice value at time \(n\le T\) is within \((n+1)10^{-12}\) of the exact value. Summing these errors over the \(30000\) even times costs less than \(0.000901\). Summation rounding costs less than \(0.000001\) by using at most \(30000\) terms bounded by one. The computed values verified by the checker are \(3.601854688\ldots\) for A and \(3.359780292\ldots\) for B; in particular the exact partial sums satisfy
\[
 V_{14}^{A,\le T}>3.600,\qquad V_{14}^{B,\le T}<3.362.
\]
For B at \(t_0\), let \(M_0=\sum_{j\ \mathrm{even}}g_{j,t_0}\) and \(M_1=\sum_{j\ \mathrm{even}}j_+g_{j,t_0}\). The omitted initial negative tail is bounded by \(2^{-79}\) in \(M_0\) and zero in \(M_1\). The positive Gaussian tail from \(2600\) is below \(10^{-100}\) in both moments: consecutive upper bounds for \(j\,e^{-j^2/24000}\) decrease by a factor at most \(0.82\) there, and the first such term is less than \(10^{-118}\). The per-entry recursion errors summed with weights \(1\) and \(j_+\) cost less than \(0.000017\) and \(0.0203\), respectively. The arithmetic rounding in these moment sums costs less than \(0.000001\): the worst intermediate positive sum is at most \(2600^2/4\) and there are fewer than \(1400\) terms. Thus the checked approximations \(0.01319828\ldots,1.650815\ldots\) imply \(M_0<0.014\) and \(M_1<1.7\).

## An effective infinite temporal tail

For \(n>T\) even, put \(a=\lceil(3/2)\log_2n\rceil\), fixed through the backward walk from time \(n\) to \(t_0\). The success recursion is at most simple symmetric averaging at every position. Stop at \(-a\): the boundary contribution is at most \(2^{-a}\le n^{-3/2}\), and the remainder is the tilted walk's killed convolution with the exact \(g_{\cdot,t_0}\). At elapsed duration \(m=n-t_0\), the killed kernel from positive distance \(x\) to \(y\) above one absorbing wall is bounded by \(2xy\,m^{-3/2}\). Indeed reflection subtracts \(p_m(x+y)\) from \(p_m(|x-y|)\); telescope adjacent allowed parities, using
\[
 p_m(q)-p_m(q+2)=p_m(q)\frac{2(q+1)}{m+q+2},
 \qquad \max_q p_m(q)\le m^{-1/2}.
\]
The binomial mass bound follows, for even times, from the central-binomial recurrence and induction \(p_{2j}(0)\le(2j+1)^{-1/2}\); odd times follow by the next ratio. The arithmetic sum of \(q+1\) in the telescoping difference is \(xy\). The bound remains valid when some summands are zero outside the walk's range.

Consequently, using \(x=14+a\), \(y=j+a\le j_++a\), and even parity at \(t_0\),
\[
 g_{14,n}^B\le n^{-3/2}+2(14+a)(M_1+aM_0)(n-t_0)^{-3/2}.
\]
On \(48000\,2^\ell\le n-t_0<48000\,2^{\ell+1}\), one has \(n\le108000\,2^\ell\) and \(a\le26+2\ell\); the number of even points is at most \(48000\,2^\ell/2\). The sum of the wall term is bounded by \(2/\sqrt{60000}<0.009\). The remainder is less than
\[
 \frac1{219}\sum_{\ell\ge0}(0.71)^\ell
       (82.56+5.248\,\ell+0.056\,\ell^2)<1.516.
\]
Here \(1/\sqrt{48000}<1/219\), \(1/\sqrt2<0.71\), and the three geometric sums are smaller than \(3.45,\,8.45,\,50\). The checker uses rational cross-products for these arithmetic comparisons. Thus \(D_B\le V_{14}^B<3.362+0.009+1.516<4.9\).

## Strict comparison and consequence

Every individual terminal term of A is at least that of B by the exact family operator order proved in 4311 and iterated from identical terminal data. Therefore the **difference** of temporal tails is nonnegative; it need not be computed. With \(\Delta_j=V_j^A-V_j^B\), the propagation estimate of 4324 gives
\[
 D_A-D_B\ge (1-56\,2^{-14})\Delta_{14}
 >0.99(3.600-3.362)=0.23562.
\]
In particular \(D_A/D_B>1+0.23562/4.9>1.048\). The certified \(C_i\) bounds of 4315 give \(C_A/C_B<1.043\) by direct rational comparison, proving the sign.

Finally, by the [one-window theorem](../4323-stationary-excursion-time/theorem.md), conditional avoidance is asymptotically \(\exp[-(C_i/2)(1-e^{-\kappa b})W2^{-k_N}]\). At the stated thresholds the [stationary mass law](../4324-stationary-terminal-mass-law/theorem.md) gives \(W2^{-k_N}\Rightarrow 2^{-z}E\,2^U/(\kappa D_i)\), with \(E\) unit exponential independent of \(U\) uniform on \([0,2]\). Averaging its bounded exponential gives \(\frac12\int_0^2(1+\lambda_i2^u)^{-1}du\), the displayed formula, strictly decreasing in \(\lambda_i\).

There is a microscopic interpretation of the reversed ratio. For one unrestricted seed, let \(Z_r\) count the generations \(n\equiv r\pmod2\) with \(M_n\ge r\). A first hit of \(r\) must be at the aligned parity, so \(\Pr(Z_r>0)=p(r)\). Thus
\(\mathbb E[Z_r\mid Z_r>0]=V_r/(2^rp(r))\to D_i/C_i\).
The aligned occupancy mean conditional on hitting is larger in A than in B. This is an occupation identity, not an independence or regeneration claim.

The companion finite checker requires IEEE-754 binary64 round-to-nearest basic operations (Node 20+); the infinite error bounds and comparison are analytic. The recurrence, reflection kernel, exact arithmetic guards and error budget were independently checked. Internal mathematical verification is not external peer review.
