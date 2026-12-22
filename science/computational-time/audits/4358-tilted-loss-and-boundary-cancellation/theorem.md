# Exact leading near-critical tilted loss split and derivative hierarchy

Use the [stationary slope and phase law](../4349-exact-stationary-wave-law/theorem.md), scaled raw and logarithmic trim uniform integrability and [exact critical mean loss split](../4350-leading-speed-exact-split/theorem.md). Let \(s_0=\ln 2\), \(v_N^{\rm int}\) be front speed per generation in integer lattice units, so \(L^2s_0v_N^{\rm int}\to-\kappa\), \(L=\log_2N,\ \kappa=\pi^2/2\). Keep the finite-N tilted notation of the preceding exact identity:
\[
 W_s=\sum_{\rm selected}e^{sX},\quad U_s=\sum_{\rm candidates}e^{sX},\quad
 T_s=\sum_{\rm next\ selected}e^{sX},\quad
 m(s)=e^s/4+e^{-s}=\cosh(s-s_0),
\]
and conditional \(D_N(s)=-E\ln(U_s/(m(s)W_s))\), \(Q_N(s)=E\ln(U_s/T_s)\) (conditional on the old cloud). Discarded total at s is \(D_s^{\rm raw}=U_s-T_s\), and its fractional ratio to the old mass is \(r_s=D_s^{\rm raw}/W_s\). Write \(r=r_{s_0}\), \(u=U_{s_0}/W_{s_0}\) and \(d=r/u\). At criticality the realized scaled log trim \(L^2\ln(U_{s_0}/T_{s_0})\) and scaled fractional trim \(L^2 r\) converge in law to the same variable Y, with support \([\pi^2/6,\pi^2/3]\), mean \(\kappa/2\), and uniform integrability. Indeed expectation convergence of the realized log trim and its distribution convergence gives UI; \(L^2r\le4L^2\ln(U/T)\) gives the second UI.

## 1. Full leading tilt law

For every fixed real \(z\), put \(s_N=s_0+z/L\). Then
\[
 \boxed{\quad
 L^2 E Q_N(s_N)\longrightarrow\frac{\pi^2+z^2}{2(1+e^z)},\qquad
 L^2 E D_N(s_N)\longrightarrow\frac{e^z(\pi^2+z^2)}{2(1+e^z)} .
 \quad}
\tag{T}
\]
This is the leading tilt-scale law, not a next-order stationary speed expansion.

**Typical critical-to-tilted ratios.** Use the old mass-centered coordinate c. With critical normalized weights \(p_i=2^{X_i}/W_{s_0}\), the sine-profile law and \(c=F-L+O_P(1)\) imply
\[
 \frac{W_{s_N}}{e^{zc/L}W_{s_0}}
 =\sum p_i e^{z(X_i-c)/L}\ \to\
 M(z)=\frac{\pi}{2}\int_0^1 e^{zy}\sin(\pi y)\,dy
 =\frac{\pi^2(1+e^z)}{2(\pi^2+z^2)}
\tag{1}
\]
in probability. Exponentially tilted tests do not require an unstated moment convergence: the weighted depth \(j=F-X\) in the critical cloud obeys \(\Pr_p(j>t)\le N2^{-t}\) deterministically (relative mass ≥1) and therefore all fixed exponential moments of \(j/L\) outside \(j/L>1+\epsilon\) vanish as N→∞. Apply this to justify unbounded test control for z<0; z≥0 is bounded in the depth coordinate.

The critical trimmed weighted distribution measured in the old mass frame has upper cutoff bounded in probability and left geometric tails. Specifically, for any large fixed M the proper local profile implies \(H_N(M)<.8-\delta\) with high probability for some fixed \(\delta>0\); by conditional concentration the realized discarded sites then lie at or below c+M except exponentially small probability. Their raw normalized critical weight below \(c-M'\) is at most \(7N2^{c-M'}\); its weighted location moments with factors \(|X-c|^k\) or \(e^{|z||X-c|/L}\) on that tail are bounded by the corresponding negative-side geometric series, uniformly for large L. The total critical discarded weight normalized by \(N2^c\) equals \(\xi L^2 r\) and converges in law along subsequences to \(\xi Y\) with \(\xi\in[1,2]\); in particular it is bounded away from zero in probability. The occasional zero-trim event has probability tending to zero. Hence the discarded-weight moment
\[
 E_{\rm trim,crit} e^{z(X-c)/L}\to1
\]
in probability (negative tail geometric bound handles z<0), proving
\[
 L^2 r_{s_N}\ \Rightarrow\ Y/M(z).
\tag{2}
\]

**Uniform integrability.** This does not follow merely from (2). Write old tip F, next tip F' with \(|F'-F|\le1\) (every parent has a child). The old normalized critical weighted mean depth obeys
\[
 E_p(F-X)=H_2(p)-\log_2W_{\rm rel}\le L,
\]
where \(H_2\) denotes base-two entropy and \(W_{\rm rel}\ge1\). For z≥0, \(E_p e^{-z(F-X)/L}\ge e^{-z}\) by Jensen, while \(E_{\rm trim}e^{-z(F'-X)/L}\le1\). Comparing the two s-weight sums after factoring their critical tip exponent gives \(r_{s_N}\le C_z r\).

For z<0, let \(a=|z|\), and on nonzero trim let \(j'=F'-X\) have the discarded critical weighted distribution. Its deterministic tail satisfies
\[
 \Pr_{\rm trim}(j'>t)
 \le \min(1,14N2^{-t}/r)
\tag{3}
\]
because there are at most 7N discarded candidates, their raw total is \(rW_{s_0}\), and \(2^{F'-F}\le2\). Put \(h=\log_2(14N/r)>0\) (r≤4). Integrating this tail bound gives, for L sufficiently large,
\[
 E_{\rm trim}e^{a j'/L}
 \le e^{ah/L}\biggl(1+\frac{a/L}{\ln2-a/L}\biggr)
 \le C_z r^{-a/(L\ln2)}.
\]
The old depth exponential denominator is ≥1; the old/new tip factors differ by \(e^{O(z/L)}\). Thus \(r_{s_N}\le C_z r^{1-\beta_N}\) with \(\beta_N=a/(L\ln2)\). If r=0 both trims vanish. Consequently
\[
 L^2r_{s_N}\le C_z L^{2\beta_N}(L^2r)^{1-\beta_N}
             \le C'_z(1+L^2r),
\tag{4}
\]
since \(L^{2\beta_N}\) is uniformly bounded and \(0<1-\beta_N\le1\) eventually. UI at criticality transfers by this domination.

**Log versus fractional trim.** At \(s_N>0\) in a compact interval around \(s_0\), the ratios \(U_s/W_s,T_s/W_s\) are bounded above and below by deterministic positive constants: one child of each parent gives a lower comparison \(e^{-s}W_s\), and the total candidates are bounded by \(8e^s W_s\). Thus the realized log trim \(q_s=\ln(U_s/T_s)\) obeys \(0\le q_s\le C r_s\), uniformly. The untrimmed ratio \(U_{s_N}/W_{s_N}\to1\) in probability: its conditional mean \(m(s_N)\to1\), variance is bounded by a constant times the sum of squared normalized s-weights, and the maximal such weight is \(1/(W_{\rm rel} E_p e^{-zj/L})\le C_z/W_{\rm rel}\to0\) by the same denominator bounds and reciprocal tightness of \(W_{\rm rel}/L^2\). Therefore \(L^2(q_{s_N}-r_{s_N})\to0\) in probability by Taylor on the fixed compact ratios, since \(L^2r_{s_N}\) is tight and \(r_{s_N}\to0\). Equation (4) yields UI of \(L^2q_{s_N}\). Its mean limit is
\[
 L^2 E Q_N(s_N)=L^2 E q_{s_N}\to E Y/M(z)=\kappa/[2M(z)] .
\]
Insert (1) and \(EY=\kappa/2\) for the first formula (T). The exact identity \(s_N v_N^{\rm int}=\ln m(s_N)-E[D_N(s_N)+Q_N(s_N)]\), together with \(L^2\ln\cosh(z/L)\to z^2/2\), \(L^2s_N v_N^{\rm int}\to-\kappa\), gives the second formula. In particular the two leading loss proportions at tilt z are \(1/(1+e^z)\) for trim and \(e^z/(1+e^z)\) for reproduction.

## 2. Independent full fixed-order derivative hierarchy

For every fixed integer \(k\ge1\),
\[
 \boxed{\quad
 L^{2-k} E Q_N^{(k)}(s_0)\longrightarrow
       (\kappa/2)(1/M)^{(k)}(0),\qquad
 L^{2-k} E D_N^{(k)}(s_0)\longrightarrow
       (\kappa/2)(e^z/M(z))^{(k)}\big|_{z=0}.
 \quad}
\tag{H}
\]
This is proved by direct moments, not differentiation through convergence (T), which would require extra uniformity.

For a realization with nonzero trim, use the postselection tip F' as coordinate origin. Let \(P_{\rm trim}(h)=E_{\rm trim}\exp[-h j'/L]\), \(P_{\rm post}(h)=E_{\rm post}\exp[-h j'/L]\) under the respective critical weighted distributions; both equal one at h=0. The exact realized trim log ratio after varying s by h/L is
\[
 \ln(U_{s_0+h/L}/T_{s_0+h/L})
 =\ln(U_{s_0}/T_{s_0})
   +\ln\left(1-d+d\,\frac{P_{\rm trim}(h)}{P_{\rm post}(h)}\right).
\tag{5}
\]
Here \(d=D_{s_0}^{\rm raw}/U_{s_0}=r/u\), from the decomposition of the preselection normalized weights into postselection and discarded components. Note \(u\in[1/2,4]\), \(d\le 1-1/8\). If no trim, set all derivatives zero.

The postselection critical weighted depth law is stationary, hence its scaled-depth moments of every fixed order converge in probability to those of the sine density: apply the deterministic count tail bound as in (1). The discarded critical weighted depth \(j'/L\) tends to 1 in all such moments in probability, because \(F'-c=L+O_P(1)\) and the critical trimmed position relative to c is tight in all fixed weighted moments by the proper local cutoff and left geometric bounds (and denominator bounded away from zero in probability). Thus the Taylor coefficients at zero of \(P_{\rm post}\) converge to those of \(M(-h)\), and those of \(P_{\rm trim}\) to \(e^{-h}\). The quotient in (5) has coefficients tending to those of \(e^{-h}/M(-h)=1/M(h)\) by sine symmetry. Also \(u\to1\) in probability and \(L^2d\Rightarrow Y\). Differentiating (5) k times at zero, its log series has leading term d times the kth derivative of that quotient; the other terms involve powers \(d^j,\ j\ge2\), times polynomials in its first k coefficients, so after multiplication by \(L^2\) they vanish in probability. Since physical differentiation with respect to s is \(L^k\) times differentiation with respect to h, this proves the in-law limit of \(L^{2-k}\) times the realized kth trim derivative.

To justify its expectation convergence, use the deterministic weighted depth moments from (3). In absolute integer (unscaled) units the postselection depth kth moment is \(\le C_k(L+1)^k\) (tail \(N2^{-t}\) from total relative mass≥1). The discarded depth kth moment is \(\le C_k(L+1+\ln_+(1/r))^k\) by (3); both estimates follow by integrating \(k t^{k-1}\min(1,CN2^{-t}/r)\), with r factor absent in the postselection case. Quotient and logarithm derivative polynomials at zero give the uniform deterministic bound
\[
 |\partial_s^k \ln(U_s/T_s)|_{s=s_0}
 \le C_k d\,(L+1+\ln_+(1/r))^k.
\tag{6}
\]
One way to see it without controlling derivatives away from zero is to use the formal Taylor coefficients of the mgf quotient in (5) in the *unscaled* coordinate: its denominator constant coefficient is one, and the kth coefficient is a sum of products of mgf coefficients whose total degree in the depths is k (recursive power-series inversion). Each such term is bounded by \(C_k(L+1+\ln_+1/r)^k\) by the separate moment bounds of each order. The log has constant argument one and all positive-order coefficients multiplied by d; its kth derivative is a finite sum of powers \(d^j\), \(1\le j\le k\), times such products; \(d\le1\) gives (6).

Since \(d\le2r\), scaling (6) by \(L^{2-k}\) bounds it by
\[
 C_k L^2 r+C_k L^{2-k}r(\ln_+(1/r))^k
\]
for \(L\ge1\). The first sequence is UI. The second tends to zero in \(L^1\): for k=1 use concavity of \(r\ln(C/r)\) and \(Er=O(L^{-2})\), giving \(L E[r\ln_+(1/r)]=O(\ln L/L)\). For k≥2 use \(r(\ln_+1/r)^k\le C_k\sqrt r\), so the expectation is \(O(L^{1-k})\to0\). This proves UI of the realized scaled derivatives and hence the first formula of (H). For fixed N differentiation and expectation of conditional realized trim interchanges by the geometric span reset moment bound (the exact tilted hierarchy note); the same is true for the reproduction derivatives.

Lastly differentiate the exact speed identity k times at s₀. For k=1, its left side is \(v_N^{\rm int}=O(L^{-2})\) and scaled L tends to zero. For k=2 the left side vanishes and \((\ln m)''=1\); for k≥3 the left vanishes and fixed cumulants of \(\ln\cosh\) times \(L^{2-k}\) tend to zero. Thus the sum of scaled expected trim and reproduction derivatives has limit \(1_{\{k=2\}}\). Since
\[
 \frac\kappa2\,\frac{1+e^z}{M(z)}=\frac{\pi^2+z^2}{2},
\]
its kth derivative for k≥1 is also \(1_{\{k=2\}}\), yielding the second formula in (H).

In particular \(L E Q_N'(s_0)\to-\kappa/4\), \(L E D_N'(s_0)\to\kappa/4\), and \(E Q_N''(s_0), E D_N''(s_0)\to1/2\). The direct singleton first-derivative formula agrees: realized \(Q'_N=-d(\bar X_{\rm post}-\bar X_{\rm trim})\), with separation nonnegative and scaled by L tending to 1/2. Family derivative mark also satisfies \(E[B_i\mid A_i]=A_i-1\) in both twins (conditional variance differs). None of these leading laws controls the rate of convergence in (T) or (H), and none determines the finer stationary speed.


Independent cold reconstruction checked the tilted mass bounds and UI, exact finite-population stationarity identity, derivative formula and all fixed-order moment bounds. These limits are established directly, not by differentiating through an unproved asymptotic expansion.