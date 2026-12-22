# Exact left-extrapolation cancellation and tilted stationary speed identities

These are new identities for the fine-width investigation. They do not prove the desired order-\(1/L\) block correction; the needed additional rate and uniform integrability estimates are stated below.

## 1. Signed two-phase trim moment about the effective left zero

Use the exact stationary local-wave family of 4349. In the coordinate whose even support minimum is zero, the point masses are \(E_0=a/3+b/9=1/2-b/6\), \(E_j=(a+bj)4^{-j}\) at \(2j\) for j≥1, and \(O_j=(a/2+bj/2+b/4)4^{-j}\) at \(2j+1\). Let \(r=2a/b\), so \(b=9/(5+3r)\). The tilted interior point weight on the supported parity is \((b/2)(x+r)\). Its affine extrapolated zero is \(\ell=-r\); in the absolute/current mass frame with smaller minimum c+m it is \(\ell=c+m-r\).

The even-to-odd transition discards weights \(E_0/2\) at site −1 and \(2(1/4-E_0)\) at site 1. The odd-to-even transition discards weight \(1/4\) at 0. (Weights are additive masses per normalized population.) The sum of the two first moments about \(\ell=-r\) is
\[
 (r-1)E_0/2+(r+1)2(1/4-E_0)+r/4
 =\frac34r+\frac12-\Big(\frac32r+\frac52\Big)E_0
 =0 .
\tag{1}
\]
The last equality follows by inserting \(E_0=1/2-b/6\) and \(b(5+3r)=9\). Translation of the wave by c+m multiplies the weighted sums by \(2^{c+m}\) and shifts zero by the same coordinate, so (1) is unchanged up to that multiplicative factor. Equivalently, in the exact cycle, the effective affine intercept zero is also the center of the two-phase trimmed additive-weight distribution: the mean trimmed location is exactly \(-r\).

This implies a deterministic two-step eigenprojection boundary cancellation. For a real wavenumber \(\theta\to0\), use \(g_\theta(x)=2^x\sin(\theta(x-\ell))\). The untrimmed mean reproduction operator multiplies it by \(\cos\theta\), from mean tilted jumps ±1 equally likely. The sum of the two signed trim \(g_\theta\) contributions in the exact cycle is \(O(\theta^3)\), since each of the three discard sites lies bounded distance from \(\ell\) and the linear term cancels by (1). If the step-one and step-two corrections are propagated to the end of a two-step block, the older correction has an extra factor \(\cos\theta=1+O(\theta^2)\), which changes its \(O(\theta)\) value by only \(O(\theta^3)\). Thus the total two-step propagated trim correction still has vanishing linear coefficient. This concerns the **local boundary loss calculation**; the full infinite critical wave has infinite total additive mass, so no globally summable infinite-wave eigenprojection is claimed.

In actual stationary finite-N states the slope law and nonescape prove local convergence to this phase family, and conditional phase exchangeability makes the limiting signed first moment average zero whenever restricted to bounded local profiles. To turn this into an expected \(o(1/L^3)\) normalized one-step eigenprojection trim correction, one needs uniform integrability at least of the scaled discarded additive mass times the distance \(|X-\ell|\). The previously proved expectation convergence for scaled *raw* trim does not imply this weighted-distance uniform integrability. Atypical wide excursions or large positive cutoff marks could carry a first-moment contribution despite negligible raw trim expectation. One also needs a proof controlling changes of the effective moving \(\ell_t\) through diffusive blocks. These are genuine additional estimates; (1) alone does not compute a fine speed.

## 2. Exact tilted logarithmic speed equations

Write \(v_N^{\rm int}\) for the stationary front speed per generation in integer coordinates. For a real exponent s in an open interval around \(s_0=\ln2\), define
\[
 W_s=\sum_i e^{s X_i},\quad U_s=\sum_{\rm candidates}e^{sX},\quad T_s=\sum_{\rm selected}e^{sX},
 \qquad m(s)=\tfrac14e^s+e^{-s}.
\]
Here the candidates are the actual offspring families before selection, and selection keeps the N rightmost. Because every family is nonempty and bounded, for \(s>0\) the ratios \(T_s/W_s\) and \(U_s/W_s\) are bounded above and below by positive constants on any compact s-interval; all logs below are integrable. Conditional \(E U_s=m(s) W_s\). Define the conditional reproduction and trim terms
\[
 D_N(s)=-E[\ln(U_s/(m(s)W_s))\mid{\rm cloud}],\qquad
 Q_N(s)=E[\ln(U_s/T_s)\mid{\rm cloud}].
\]
Both are nonnegative. Stationarity of the cloud relative to the front, and translation of \(W_s\) by \(e^{s\Delta F}\), give for every s in this interval the exact identity
\[
 s\,v_N^{\rm int}=\ln m(s)- E[D_N(s)+Q_N(s)].
\tag{2}
\]
Indeed \(\ln T_s-\ln W_s=s(F_{t+1}-F_t)\) plus the change in the log of the tip-relative tilted mass, whose mean vanishes by stationarity. This relative mass lies between 1 and N for \(s>0\).

The functions in (2) can be differentiated any fixed finite number of times at \(s_0\) under expectation for fixed N: derivatives of log sums of exponentials are cumulants of the coordinate distribution with normalized weights; after removing the common tip shift their absolute values at each fixed order are bounded by constants times powers of the initial span plus the bounded offspring jump extension. The stationary span has all finite moments via the geometric reset event (bounded jump growth, uniformly positive chance depending on N to force one rightmost root's double-bright descendants to fill the population), as in the ordinary-gap proof. Since \(m(s_0)=1,m'(s_0)=0,m''(s_0)=1\), this yields
\[
 E[D_N'(s_0)+Q_N'(s_0)]=-v_N^{\rm int},\qquad
 E[D_N''(s_0)+Q_N''(s_0)]=1 .
\tag{3}
\]
Higher derivatives have the corresponding derivatives of \(\log m\) on the right (the critical mean law is \(\cosh(s-s_0)\)).

Let \(p_i=e^{s_0X_i}/W_{s_0}\), \(\bar X=\sum p_iX_i\). Each family has total marked critical additive multiplier \(A_i=2b_i+d_i/2\) and its s-derivative \(B_i=2b_i-d_i/2\), where \(b_i,d_i\) count bright/dark children. At \(s_0\),
\[
 D_N'(s_0)=\bar X-
 E\left[\frac{\sum_i p_i(X_i A_i+B_i)}{\sum_i p_i A_i}
                  \mid{\rm cloud}\right].
\tag{4}
\]
For the trim term, \(Q_N'(s_0)=E[\bar X_{\rm pre}-\bar X_{\rm selected}\mid{\rm cloud}]\le0\), since discarding leftmost particles increases the weighted mean. The second derivatives of the log masses are the corresponding weighted coordinate variances, so
\[
 D_N''(s_0)=1+\mathrm{Var}_{\rm current}(X)
                  -E[\mathrm{Var}_{\rm pre}(X)\mid{\rm cloud}],\qquad
 Q_N''(s_0)=E[\mathrm{Var}_{\rm pre}(X)-\mathrm{Var}_{\rm selected}(X)\mid{\rm cloud}].
\]
Their expectation sum is one by stationarity (the variance is invariant under translation). Although this particular second-derivative identity is a tautological stationary conservation once written in variances, it provides an exact quantitative test for proposed next-order rare/typical decompositions.

For the twin laws, \(A_i\) has the same two-point distribution in both models, \(4\) with probability \(1/7\) and \(1/2\) with probability \(6/7\). Furthermore the conditional derivative mean \(E[B_i\mid A_i]\) agrees exactly: at \(A_i=4\) it is 3 in either twin (A has bright/ dark combinations (2,0), (1,4); B has (2,0), (0,8)), and at \(A_i=1/2\) it is \(-1/2\). Hence \(D'_N(s_0)\), as a function of a fixed current normalized profile, is shared by the two models, although their stationary profiles differ. The second marked derivative is \(A_i\) itself, also shared, but the conditional variance of \(B_i\) given \(A_i=4\) differs (A: 3, B: 7), so second-order reproduction derivatives can distinguish the laws even on a common cloud. Formula (2) is exact and avoids zeros of complex projections; its differentiated versions are not yet quantitative asymptotics in N. In particular the finite-N span moment justification does not yield uniform bounds on those derivatives at the precision of the fine correction.


These identities precede the derived global adaptive-center estimate and the direct derivative hierarchy in the companion notes. Their local cancellation alone makes no quantitative stationary moving-center claim.