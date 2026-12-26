# Uniform exact cumulant calibration and mixed-power crossover scales for extinction-prone birth–death chains

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [calibration-formal-audit.md](calibration-formal-audit.md), [calibration-independent-audit.md](calibration-independent-audit.md). Frozen pre-status SHA-256 95f9b9e1b1c09acd46dd6b45f75df266ed93af01414e6006b44b3eeed026fafd. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate companion 2026-12-26 to the all-order weights and crossover-law theorem, parent exact SHA73837214e5cf04a48a3383eaca9438e813bd86417a99a3a2d610f7a344697fa6. Same source and program, not another named-solve count. Source Hathcock–Strogatz PRL128 (2022) 218301, arXiv:2103.08522v3, final discussion PDF p5 explicitly asks for mixed decay \(m^p+\epsilon m^q\) crossover. Single-power laws and constant-rate leading cumulant orders already source-known; the new result is a uniform bounded-error all-order weighted trace approximation for arbitrary monotone waiting profiles and its explicit mixed-power scale calibration, including changing \(\epsilon_N\). No independent novelty claim for classical spectral sum or Toeplitz Fourier trace calculations.

## 1. Exact constant and uniform finite-size error

In the parent finite birth–death model started at N, with absorbing 0, reflecting N, set \(r_i=r\) for \(1\le i<N\), \(r_N=0\), where fixed \(0\le r<1\). Let all waiting times \(t_i=(b_i+d_i)^{-1}>0\) be nonincreasing in i. For an arbitrary fixed cumulant order \(k\ge1\) put
\[
C_k(r)=\frac1{2\pi}\int_{-\pi}^{\pi}\left(\frac{1+r}{1-2\sqrt r\cos\theta+r}\right)^k\,d\theta.
\]
Then for every N and every such waiting vector,
\[
\boxed{\kappa_k(T)=(k-1)!\left[C_k(r)\sum_{i=1}^N t_i^k+O_{k,r}(t_1^k)\right].}
\tag{1}
\]
In particular the error bound is uniform over arbitrary changing parameters in the rate mixture, and the leading relative error is \(O_{k,r}(t_1^k/\sum t_i^k)\). The same proof extends to general finite positive waiting vectors with the error replaced by \(O_{k,r}(t_{\max}^{k-1}\operatorname{TV}_0(t))\), where \(\operatorname{TV}_0(t)\) is the total variation of its two-sided zero extension. No uniform-in-\(r\uparrow1\) or uniform-in-order \(k\to\infty\) claim.

The parent has \(\kappa_k(T)=(k-1)!\operatorname{Tr}(A^k)\), where its symmetric Green matrix (9) has
\[
A_{ij}=\sqrt{t_it_j}\ b_{ij},\qquad
b_{ij}=\frac{\sqrt{(1+r_i)(1+r_j)}}{1-r}
(1-r^{\min(i,j)})\,r^{|i-j|/2}.
\tag{2}
\]
Here \(r_N=0\) affects only the prefactor when a last coordinate occurs; the segment products from i to j−1 use ratios below N. Formula (2) follows because \(F_i=(1-r^i)/(1-r)\) for all \(i\le N\), including the reflecting endpoint. If \(r=0\), \(A=\operatorname{diag}(t_i)\), \(C_k=1\) and (1) is exact, so we assume \(0<r<1\).

Set \(h(z)=\frac{1+r}{1-r}r^{|z|/2}\). Then \(0\le b_{ij}\le h(i-j)\), and
\[
0\le1-\frac{b_{ij}}{h(i-j)}
\le r^{\min(i,j)}+1_{\{i=N\text{ or }j=N\}}.
\tag{3}
\]
This follows since the additional prefactor \(\sqrt{(1+r_i)(1+r_j)}/(1+r)\) lies in \((0,1]\) and equals 1 away from N. For fixed offsets \(z_1=0,z_2,\dots,z_k\in\mathbb Z\), \(z_{k+1}=z_1\), put \(i_\ell=m+z_\ell\). The trace expansion is over m and offsets for which all \(i_\ell\in[1,N]\). Replacing each \(b_{i_\ell i_{\ell+1}}\) by \(h(z_{\ell+1}-z_\ell)\) changes the cycle product by at most
\[
\prod_{\ell=1}^k h(z_{\ell+1}-z_\ell)
\sum_{\ell=1}^k \left[r^{\min(i_\ell,i_{\ell+1})}+1_{\{i_\ell=N\text{ or }i_{\ell+1}=N\}}\right]
\]
by telescoping a product of factors in \([0,1]\). The waiting product \(\prod t_{i_\ell}\) is at most \(t_{\max}^k\). At fixed offsets, sum over admissible m of each geometric term at most \(r/(1-r)\), since exponent \(m+\min(z_\ell,z_{\ell+1})\) takes distinct positive integers. Each specified last-index condition holds at at most two m per edge. Thus total trace error O_{k,r}(t_max^k) after summing the offsets, because \(\sum_{\mathbf z}\prod h(z_{\ell+1}-z_\ell)<\infty\). This absolute bound applies at all N, including N=1.

Extend waiting t by zero outside \([1,N]\). After that replacement the trace expression is
\[
\sum_{\mathbf z}\prod_{\ell=1}^k h(z_{\ell+1}-z_\ell)\sum_{m\in\mathbb Z}\prod_{\ell=1}^k t_{m+z_\ell}.
\tag{4}
\]
For fixed offsets compare the inner sum to \(\sum_m t_m^k\). Telescoping the product, bounding other factors by \(t_{\max}\), and using the elementary translation total variation inequality,
\[
\sum_m\left|\prod_\ell t_{m+z_\ell}-t_m^k\right|
\le t_{\max}^{k-1}\sum_\ell \sum_m |t_{m+z_\ell}-t_m|
\le t_{\max}^{k-1}\operatorname{TV}_0(t)\sum_\ell |z_\ell|.
\tag{5}
\]
The inequality \(\sum_m|t_{m+z}-t_m|\le |z|\sum_m|t_{m+1}-t_m|\) follows by repeated adjacent telescoping and translation. For a decreasing positive finite sequence extended by zeros its total variation is exactly \(2t_1\).

The weighted offset sum with the extra factor \(\sum|z_\ell|\) is finite: writing increments \(d_\ell=z_{\ell+1}-z_\ell\), \(\sum d_\ell=0\), and each \(|z_\ell|\le\sum_j|d_j|\), bound by the unconstrained increments product, \(\sum_d h(d)\) and \(\sum_d |d|h(d)\), both finite. Hence (5) yields the claimed uniform error. For a general sequence \(\operatorname{TV}_0(t)\ge2t_{\max}\), so this also absorbs the first boundary error.

The leading coefficient is the convolution value
\[
\sum_{\mathbf z}\prod_\ell h(z_{\ell+1}-z_\ell)
=(h^{*k})(0)
=\frac1{2\pi}\int_{-\pi}^{\pi}\widehat h(\theta)^k d\theta
=C_k(r),
\]
by absolute Fourier convergence and geometric series giving \(\widehat h=(1+r)/(1-2\sqrt r\cos\theta+r)\). This proves (1). For instance
\[
C_1=(1+r)/(1-r),\qquad C_2=((1+r)/(1-r))^3.
\]
The second comes directly from \(\sum_z h(z)^2\); these constants are consistent with classical constant-rate drift and source single-power analyses.

## 2. Explicit mixed-power cumulant crossover scales

Fix \(0\le p<q\), order \(k\ge1\), total rates \(f_N(i^p+\epsilon_N i^q)\) for arbitrary positive \(f_N\), nonnegative \(\epsilon_N\), constant ratio r except reflecting endpoint. All waiting profiles are nonincreasing, hence (1) gives the exact uniform approximation
\[
\kappa_k(T)=(k-1)!f_N^{-k}
\left[C_k(r)S_{N,k}+O_{k,r}((1+\epsilon_N)^{-k})\right],
\quad
S_{N,k}=\sum_{i=1}^N i^{-kp}(1+\epsilon_N i^{q-p})^{-k}.
\tag{6}
\]
In particular whenever the displayed sum divided by \((1+\epsilon_N)^{-k}\) diverges, this is an exact leading equivalent. Below we give its full asymptotics.

### Regime A: \(\epsilon_N\to0\), let \(\Delta=q-p>0\), \(L_N=\epsilon_N^{-1/\Delta}\) (infinity if zero), \(\ell_N=N/L_N\).

If \(kp<1\), 
\[
S_{N,k}\sim I_{N,k}:=\int_0^N x^{-kp}(1+\epsilon_N x^\Delta)^{-k}\,dx.
\tag{7}
\]
The integrand decreases and is integrable near zero. Monotonicity sandwiches the discrete sum between integrals differing by at most a constant depending only on \(kp\) (integral on [0,1] bounded by \(1/(1-kp)\), plus an endpoint term). \(S_{N,k}\to\infty\) by convergence on every fixed finite prefix to \(i^{-kp}\), whose infinite sum diverges. Thus the absolute bounded error is relative o(1), uniformly across all crossover ratios \(\ell_N\). When \(\epsilon_N=0\) the integral is exactly \(N^{1-kp}/(1-kp)\); otherwise
\[
I_{N,k}=L_N^{1-kp}\int_0^{\ell_N}
y^{-kp}(1+y^\Delta)^{-k}\,dy.
\tag{8}
\]
This yields the following explicit regimes, with no requirement of a fixed joint limit of the two scales beyond the indicated case:
- If \(\ell_N\to0\), \(S_{N,k}\sim N^{1-kp}/(1-kp)\).
- If \(\ell_N\to\ell\in(0,\infty)\), (8) with upper limit \(\ell\) gives the constant.
- If \(\ell_N\to\infty,\ kq<1\), then \(S_{N,k}\sim L_N^{1-kp}\ell_N^{1-kq}/(1-kq)\).
- If \(\ell_N\to\infty,\ kq=1\), then \(S_{N,k}\sim L_N^{1-kp}\log\ell_N\).
- If \(\ell_N\to\infty,\ kq>1\), then \(S_{N,k}\sim L_N^{1-kp}\Delta^{-1}B((1-kp)/\Delta,k-(1-kp)/\Delta)\), by the beta-integral substitution \(z=y^\Delta\). Both parameters are positive exactly under these strict assumptions.
The first case follows from uniform convergence of \((1+y^\Delta)^{-k}\) to 1 on the shrinking interval; large-\(\ell\) cases follow by the elementary tail equivalent \(y^{-kq}\). Formula (8) itself remains valid if \(\ell_N\) oscillates.

If \(kp=1\), the near-zero integral instead starts at 1; monotone sum comparison changes by O(1). For \(x\in[1,\min(N,L_N)]\), the integrand differs from \(x^{-1}\) by at most \(C_k x^{-1}(x/L_N)^\Delta\), whose integral is uniformly bounded. If \(N>L_N\) the remaining integral is bounded by \(\int_{L_N}^\infty x^{-1}(x/L_N)^{-k\Delta}dx=1/(k\Delta)\). Therefore
\[
S_{N,k}=\log(\min(N,L_N))+O_{k,p,q}(1)
\tag{9}
\]
as both N,L_N→∞, with obvious exact pure-power interpretation if \(L_N=\infty\). The minimum also tends to infinity.

If \(kp>1\), dominated convergence gives \(S_{N,k}\to\zeta(kp)\), but one must **not** use \(C_k(r)\zeta(kp)\) as the exact leading cumulant: the boundary error in (6) is now of the same order. The actual finite leading limit of the scaled cumulant is instead the trace of the infinite Green operator with pure p weights, as below.

### Regime B: \(\liminf\epsilon_N>0\).

For \(kq\le1\),
\[
S_{N,k}\sim \epsilon_N^{-k}\sum_{i=1}^N i^{-kq}.
\tag{10}
\]
Indeed the term ratio after extracting \(\epsilon_N^{-k}\) is \((1+\epsilon_N^{-1}i^{-\Delta})^{-k}\to1\) uniformly as i→∞ (using the lower bound on \(\epsilon_N\)), and the comparison sum diverges. This includes finite positive parameter limit, arbitrary oscillation bounded away from zero, and infinity. If \(kq<1\) the sum is \(\sim N^{1-kq}/(1-kq)\), if \(kq=1\) it is \(\sim\log N\). The boundary error in (6) is relative o(1) since \((1+\epsilon_N)^{-k}\le\epsilon_N^{-k}\).

### Finite cumulants in a convergent-power regime

When \(\epsilon_N\to0,\ kp>1\), rescale waiting by \(f_N\); when \(\epsilon_N\to\epsilon\in(0,\infty)\), \(kq>1\), do the same; when \(\epsilon_N\to\infty,\ kq>1\), rescale by \(f_N\epsilon_N\). In each case let \(t_i^*\) be the limiting profile as in parent's (15). The scaled cumulant converges to
\[
(k-1)!\sum_{i_1,\dots,i_k\ge1}
t^*_{i_1}\cdots t^*_{i_k}
\prod_{\ell=1}^k b^\infty_{i_\ell,i_{\ell+1}},
\quad i_{k+1}=i_1,\qquad
b^\infty_{ij}=h(i-j)(1-r^{\min(i,j)}).
\tag{11}
\]
For clarity this series is finite and the convergence follows from dominated summation, even for \(k=1\): the rescaled waiting entries are uniformly bounded by \(C i^{-a}\) where \(a=p\) or \(q\) in the corresponding case and \(ka>1\). Extending by zero, cycle summands bounded by \(C^k\prod_{\ell}i_\ell^{-a}\prod h(i_\ell-i_{\ell+1})\); sum over base index at fixed offsets by generalized Hölder is \(\le C^k(\sum_i i^{-ka})\prod h\), and the offset sum is finite. For each fixed tuple, the reflecting endpoint is eventually not involved; pointwise convergence to (11). Thus for \(k\ge2\) (11) matches the infinite Green cumulants whenever the parent HS limit applies, and extends the actual cumulant convergence to any \(k\) with \(ka>1\), even in a Gaussian case where lower cumulants diverge. For \(k=1\) it is the exact finite limiting mean.

## 3. Consequences and scope

Equations (6)–(11) give the actual mean, variance and every fixed higher cumulant's leading scale and constant for all convergent \(\epsilon_N\) regimes, including the changing crossover \(N/L_N\) when \(\epsilon_N\to0\). In particular for every divergent-variance regime,
\[
\operatorname{Var}(T)\sim f_N^{-2}\left(\frac{1+r}{1-r}\right)^3 S_{N,2}.
\]
This quantifies the Gaussian law in the parent and supplies finite higher-cumulant limits even when the variance diverges. In the skewed mixed-rate law, summable variance has actual constant (11), not its bulk Toeplitz surrogate. Normalized cumulants follow by ratios of the exact leading equivalents, where each finite-limit constant is positive. Because the theorem retains the full finite-N trace error, it also applies to irregular nonincreasing waiting windows beyond two powers.

For an arbitrary oscillating \(\epsilon_N\), the finite-N calibration (6) is uniform; limiting statements apply on the appropriate parameter subsequences. The known source constant-rate and single-power results are not claimed new. The parent already addresses actual limiting shapes for uniformly subunit nonconstant ratios with a local limit; the stronger numerical calibration here assumes constant r except the prescribed reflecting endpoint. No arbitrary drifting \(r_N\to1\), nonmonotone mixed signs, or high-order joint \(k,N\) assertion. Same program, priority provisional, await independent reviews. No external edits.
