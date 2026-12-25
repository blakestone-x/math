# Student extremes across every degree-of-freedom regime: two maxima, a symmetry-breaking transition, and ranking-selection efficiency

Candidate research manuscript, December 25, 2026. Independent audit and priority remain outstanding.

## 1. Original questions and main results

Royi Jacobovic, *Asymptotic comparison of two-stage selection procedures under quasi-Bayesian framework*, arXiv:1812.10742v1 (27 December 2018), Section 4, printed p. 8, asks explicitly for limiting distributions of the maximum of iid Student variables with a row-dependent number of degrees of freedom tending to infinity, and the maximum of iid sums of two independent such variables. The same discussion asks when condition 4 of Theorem 2 holds and what the limiting ratio of the two critical values is. We give proofs for both distributional questions for every rate of increase of the degrees of freedom, obtain the critical-value ratio, and derive the actual expected-sample-size efficiency directly from the source's definitions. Priority distinction: the single-Student all-rate Gumbel limit with the same exact-quantile scale was already proved by mjkang-estrella in a merged LeftToSolve Lean proof on December 9, 2026, PR #232036, reviewed December 18–20. Our Section 2 is an independent analytic derivation and supplies an explicit asymptotic center; the distinct contributions sought here are the summed-Student limit and its full interpolation, the critical-value ratio, condition 4 and the corrected expected-count efficiency. The efficiency formula in the last line of its Theorem 2 omits both the square and the potentially different expectation factors in its preceding displayed asymptotics.

Let \(\nu=\nu_n\to\infty\) and let \(T_{\nu}\) have density
\[
f_\nu(x)=c_\nu(1+x^2/\nu)^{-(\nu+1)/2},\qquad c_\nu=\frac{\Gamma((\nu+1)/2)}{\sqrt{\pi\nu}\Gamma(\nu/2)}.
\]
By Stirling's formula \(c_\nu\to(2\pi)^{-1/2}\). Write \(\bar F_\nu(x)=\Pr(T_\nu>x)\) and \(\bar Q_\nu(x)=\Pr(T_\nu+T'_\nu>x)\) where \(T'_\nu\) is independent. Let \(M_{1,n},M_{2,n}\) denote respectively the maximum of \(n\) iid variables from these two distributions (no independence between the two maxima is needed). For \(n>2\), define the unique positive quantiles \(b_{1,n},b_{2,n}\) by
\[
n\bar F_\nu(b_{1,n})=1,\qquad n\bar Q_\nu(b_{2,n})=1.
\]
Both tend to infinity: \(T_\nu\Rightarrow N(0,1)\) by the standard normal/chi-square representation and concentration of chi-square divided by \(\nu\) (or convergence of densities); the sum tends to \(N(0,2)\), so any fixed positive threshold has a limiting positive tail probability.

**Theorem 1 (complete extreme-value laws; single-variable part independently rediscovered).** For every sequence \(\nu_n\to\infty\),
\[
\frac{M_{j,n}-b_{j,n}}{a_{j,n}}\Longrightarrow G,\quad j=1,2,\qquad \Pr(G\le z)=\exp(-e^{-z}),
\]
with explicit scale
\[
a_{1,n}=\frac{\nu+b_{1,n}^2}{\nu b_{1,n}},\qquad
a_{2,n}=\frac{b_{2,n}}{\nu H(b_{2,n}/\sqrt\nu)},\qquad
H(s)=\begin{cases}2s^2/(4+s^2),&0<s\le2,\\1,&s\ge2.\end{cases}
\]
In particular both scales are \(o(b_{j,n})\). The exact single-variable center can also be replaced, to \(o(a_{1,n})\) accuracy, by the explicit center
\[
\tilde b_{1,n}=\sqrt{\nu(e^{2t_n/\nu}-1)},\quad
t_n=L+\log(c_\nu/\sqrt\nu)-\frac12\log(1-e^{-2L/\nu}),\quad L=\log n.
\]
The scale evaluated at this approximate center is asymptotically equivalent.

**Theorem 2 (complete leading interpolation).** Put \(r=L/\nu\) and
\[
s_1(r)=\sqrt{e^{2r}-1},\qquad s_2(r)=\begin{cases}
2\sqrt{e^r-1},&0<r\le\log2,\\
e^r,&r\ge\log2.
\end{cases}
\]
For every sequence as above,
\[
b_{1,n}\sim\sqrt\nu\,s_1(r),\qquad b_{2,n}\sim\sqrt\nu\,s_2(r).
\]
The critical values \(h_n^1,h_n^2\) defined exactly as in Jacobovic, Section 2.2 at fixed confidence \(p\in(0,1)\) satisfy \(h_n^j\sim b_{j,n}\). Thus
\[
\frac{h_n^2}{h_n^1}=\Phi(r)+o(1),\qquad
\Phi(r)=\frac{s_2(r)}{s_1(r)}=\begin{cases}
2/\sqrt{e^r+1},&0<r\le\log2,\\
(1-e^{-2r})^{-1/2},&r\ge\log2.
\end{cases}
\]
The extension to \(r=0,\infty\) is continuous and strictly decreasing, with endpoints \(\sqrt2,1\). The ratio converges iff \(r\) has an extended limit in \([0,\infty]\). The condition 4 of Jacobovic's Theorem 2, namely convergence to finite limits of \(N_0(n)/(h_n^j/\Delta)^2\) for \(j=1,2\), holds exactly when \(r\) converges in \((0,\infty]\), because here \(\nu=N_0(n)-1\).

**Theorem 3 (actual expected-sample-size efficiency).** Under Jacobovic's quasi-Bayesian sampling model, let the positive population variances have common distribution \(V\), with \(0<\mathbb EV<\infty\). No independence of variances across populations is needed. Let \(\Delta>0\) be its fixed indifference parameter and \(N_0(n)=\nu_n+1\). The ratio of total expected sample counts of procedures 2 and 1 differs by \(o(1)\) from
\[
\mathcal E(r)=\frac{\mathbb E\max(1,V s_2(r)^2/\Delta^2)}
{\mathbb E\max(1,V s_1(r)^2/\Delta^2)}.
\]
The function extends continuously to \(r=0,\infty\) with value one at both endpoints. In particular this evaluates the limiting relative efficiency when \(r\) has an extended limit; more generally the efficiency exists precisely when \(\mathcal E(r_n)\) converges. The formula retains the first-stage floor; the ratio of critical values itself is not the expected-sample-size ratio.

## 2. Uniform transformed Student tail

Set \(t=\frac\nu2\log(1+x^2/\nu)>0\); then \(x=x_\nu(t)=\sqrt{\nu(e^{2t/\nu}-1)}\) and \(x'_\nu(t)=e^{2t/\nu}/(\sqrt\nu\sqrt{e^{2t/\nu}-1})\). Exactly, by substitution in the survival integral,
\[
\bar F_\nu(x_\nu(t))=\frac{c_\nu}{\sqrt\nu}\int_t^\infty e^{-u}g_\nu(u)\,du,\qquad
g_\nu(u)=(1-e^{-2u/\nu})^{-1/2}.
\]
Its logarithmic derivative has magnitude \(1/[\nu(e^{2u/\nu}-1)]\le1/(2u)\), and is negative. For \(w\ge0\),
\[
(1+w/t)^{-1/2}\le g_\nu(t+w)/g_\nu(t)\le1.
\]
The lower bound is at least \(1-w/(2t)\), by convexity of \(y\mapsto(1+y)^{-1/2}\). Integrating \(e^{-w}\) gives the uniform estimate
\[
\bar F_\nu(x_\nu(t))=(c_\nu/\sqrt\nu)e^{-t}g_\nu(t)(1+O(1/t)),\qquad t\to\infty, \tag{1}
\]
with relative error between \(-1/(2t)\) and zero. In particular for any bounded \(w\), the tail ratio at \(t+w\) versus \(t\) tends uniformly to \(e^{-w}\).

For \(L=\log n\), since \(\nu(1-e^{-2L/\nu})\) lies between positive constant multiples of \(\min(\nu,L)\), one has \(t_n-L=-\frac12\log\min(\nu,L)+O(1)\). Thus \(t_n\sim L\to\infty\); by the logarithmic derivative bound the ratio \(g_\nu(t_n)/g_\nu(L)\to1\). Formula (1) and the definition of \(t_n\) yield \(n\bar F_\nu(x_\nu(t_n+w))\to e^{-w}\). In particular the exact transformed quantile is \(t_n+o(1)\), by bracketing with \(w=\pm\epsilon\) for every \(\epsilon>0\).

For any \(t\sim L\), \(d\log x_\nu(t)/dt=1/[\nu(1-e^{-2t/\nu})]\) is \(O(1/\min(\nu,L))\). Also
\[
\frac{d}{dt}\log x'_\nu(t)=\frac{1}{\nu}-\frac{1}{\nu(e^{2t/\nu}-1)},
\]
whose absolute value is at most \(1/\nu+1/(2t)\). Thus \(x_\nu(t+w)=x_\nu(t)+x'_\nu(t)(w+o(1))\) for bounded \(w\), uniformly, and \(x'_\nu(t)=(\nu+x_\nu(t)^2)/(\nu x_\nu(t))\). Together with the tail ratio and iid maximum formula \((1-\bar F_\nu)^n\), this proves the first part of Theorem 1, the alternate center, and the scale equivalence. The leading single center is \(x_\nu(L)=\sqrt\nu s_1(r)\), because integrating \(d\log x_\nu/dt\) from \(L\) to \(t_n+o(1)\) changes it by \(O(\log\min(\nu,L)/\min(\nu,L))=o(1)\).

For use below, (1) implies the following elementary limits. If \(x\to\infty,\nu\to\infty\) and \(x/\sqrt\nu\to0\), then \(\log\bar F_\nu(x)/x^2\to-1/2\): \(t\sim x^2/2\) and \(c_\nu g_\nu(t)/\sqrt\nu\sim c_\nu/\sqrt{2t}\). If \(x/\sqrt\nu\to s>0\) finite, then \(\nu^{-1}\log\bar F_\nu(x)\to-\frac12\log(1+s^2)\), since \(g_\nu(t)\) bounded and \(t/\nu\to\frac12\log(1+s^2)\). If \(x/\sqrt\nu\to\infty\), for any fixed \(d>0\) equation (1) at \(x\) and \(dx\) gives
\[
\log\{\bar F_\nu(dx)/\bar F_\nu(x)\}
=-\frac\nu2\log\frac{1+d^2x^2/\nu}{1+x^2/\nu}+o(1).
\tag{2}
\]
In this last case \(g_\nu(t)\to1\) at both arguments, uniformly for fixed \(d\), so the difference of the multiplicative errors tends to zero; no claim of uniformity in \(d\to0\) is needed. In particular for \(0<d<1\) the ratio is at most \(\exp(\nu|\log d|+o(1))\), whereas for \(d>1\) it tends to zero.

## 3. Exact sum-tail logarithmic derivative and concentration of a rare pair

The following statement holds for every deterministic pair of sequences \(x\to\infty,\nu\to\infty\):
\[
-\frac{d\log\bar Q_\nu(x)}{d\log x}\ \sim\ \nu H(x/\sqrt\nu). \tag{3}
\]
The derivative is taken at fixed \(\nu\). To prove it, write \(T_1,T_2\) for independent \(T_\nu\) variables and substitute \(T_1=xu,T_2=xv\) in the tail integral. Differentiating under the integral over the fixed half-plane \(u+v>1\) gives exactly
\[
\frac{d\log\bar Q_\nu(x)}{d\log x}=2-(\nu+1)\mathbb E\left[\frac{T_1^2}{\nu+T_1^2}+\frac{T_2^2}{\nu+T_2^2}\,\middle|\,T_1+T_2>x\right]. \tag{4}
\]
This is legitimate for fixed \(x,\nu\), since the logarithmic derivative of the integrand is bounded in magnitude by \(2+2(\nu+1)\), and on any compact interval of log \(x\) the integrands are bounded by a constant multiple of that at its center by the same derivative bound. We prove the expectation asymptotic by three regimes, with all probabilities conditional on \(T_1+T_2>x\) when so stated.

### 3.1 Positive finite \(s=x/\sqrt\nu\to s_0\in(0,\infty)\)

The pair \(T_i/\sqrt\nu\) has joint density
\[
\nu c_\nu^2\exp[-(\nu+1)I(u,v)],\qquad I(u,v)=\tfrac12\log(1+u^2)+\tfrac12\log(1+v^2).
\]
On every fixed compact set, log density divided by \(\nu\) tends uniformly to \(-I\). The probability outside any box \([-R,R]^2\) is at most \(4\bar F_\nu(R\sqrt\nu)\) whose logarithm divided by \(\nu\) tends to \(-\frac12\log(1+R^2)\) by (1). These bounds establish the elementary Laplace principle for the moving half-plane \(u+v>x/\sqrt\nu\): an upper bound follows by integrating over a compact box with \(u+v\ge s_0-\epsilon\), and outside by the given tail bound, then \(\epsilon\downarrow0\), \(R\uparrow\infty\). The lower bound uses a fixed small ball inside \(u+v>s_0\) where \(I\) approaches the infimum on the closed half-plane, possible by continuity and arbitrarily small translation of any boundary minimizer into its interior. This argument works also for the upper bound restricted to any fixed closed set. Since \(I\) is coercive and the minimizers form a compact set, a uniform gap holds away from every neighborhood of the minimizers. Thus conditional on the half-plane event the pair concentrates in every neighborhood of its minimizing set, and
\[
-\nu^{-1}\log\bar Q_\nu(x)\to J(s_0),\qquad J(s)=\min_{u+v\ge s} I(u,v).
\]
To compute \(J\), any point with \(u<0\) can be improved to \((0,s)\) (and similarly \(v<0\)), because then \(v>s\). For both coordinates nonnegative and sum larger than \(s\), reduce coordinates to sum \(s\) strictly decreasing \(I\). On \(u+v=s\), \(u,v\ge0\), write \(p=uv\in[0,s^2/4]\). Then
\[
(1+u^2)(1+v^2)=1+s^2-2p+p^2=s^2+(p-1)^2.
\]
Consequently the minimizing pair is \(u=v=s/2\) if \(s\le2\), while for \(s>2\) the two minimizing pairs are the positive solutions \(u+v=s,uv=1\). Therefore
\[
J(s)=\begin{cases}\log(1+s^2/4),&s\le2,\\ \log s,&s\ge2.\end{cases} \tag{5}
\]
At the symmetric minimizing pair the bounded continuous function \(g(u,v)=u^2/(1+u^2)+v^2/(1+v^2)\) equals \(2s^2/(4+s^2)\); at either nonsymmetric pair \(uv=1\) it equals one. The formulas agree at the transition \(s=2\). Conditional concentration and boundedness give \(\mathbb Eg\to H(s_0)\), proving (3) under this limit, via (4). The proof does not require a nondegenerate Hessian and includes all critical drifts approaching \(s=2\).

### 3.2 Gaussian scale \(s=x/\sqrt\nu\to0\)

Now use the pair \(U_i=T_i/x\), whose joint density is \(x^2c_\nu^2\exp[-(\nu+1)I(su,sv)]\). Its log divided by \(x^2\) tends uniformly on compact sets to \(-(u^2+v^2)/2\) by \(\log(1+z)\sim z\). Outside \([-R,R]^2\), the probability is at most \(4\bar F_\nu(Rx)\), with rate \(R^2/2\) at speed \(x^2\) by (1). The preceding compact upper/lower argument on \(u+v>1\) applies verbatim, now with unique minimizer \((1/2,1/2)\) and rate \(1/4\). Hence
\[
\log\bar Q_\nu(x)\sim -x^2/4,\quad (U_1,U_2)\to(1/2,1/2)\ \text{in conditional probability}. \tag{6}
\]

For clarity, conditional second moments converge too, even when \(\nu/x^2\) grows arbitrarily quickly. For all large \(\nu\), \(c_\nu\le C\). When \(Kx\le |t|\le\sqrt\nu\), \(\log(1+t^2/\nu)\ge t^2/(2\nu)\), giving \(f_\nu(t)\le C e^{-t^2/4}\). For \(|t|>\sqrt\nu\), substitute \(t=\sqrt\nu\,y\) to obtain
\[
\int_{|t|>\sqrt\nu}\frac{t^2}{x^2}f_\nu(t)\,dt
\le C\frac{\nu^{3/2}}{x^2}2^{-\nu/4}
\]
for large \(\nu\): split \((1+y^2)^{-(\nu+1)/2}\le 2^{-\nu/4}(1+y^2)^{-\nu/4}\) for \(|y|\ge1\), and the remaining integral of \(y^2(1+y^2)^{-\nu/4}\) is bounded by an integrable fixed exponent for \(\nu\ge16\). The contribution for \(Kx\le |t|\le\sqrt\nu\) is at most \(C x^{-2}\int_{|t|\ge Kx}t^2e^{-t^2/4}dt\le C' x^{-2}e^{-K^2 x^2/8}\), by extracting half the exponent and integrating the rest. Dividing by \(\bar Q_\nu(x)\ge e^{-x^2}\) eventually (from (6)), both contributions tend to zero for any fixed \(K\ge4\), because \(x^2=o(\nu)\) and \(\log\nu=o(\nu)\).

These marginal truncated bounds imply conditional uniform integrability of \(U_1^2+U_2^2\): for example on \(U_1^2+U_2^2>2K^2\), at least one coordinate exceeds \(K\) absolutely, and the sum is at most twice the square of the larger coordinate; hence sum times the event is bounded by \(2\sum_i U_i^2 1_{\{|U_i|>K\}}\). Finitely many early members are irrelevant for the limiting expectation, and each eventually has finite second moment. Therefore
\[
\frac1{s^2}\mathbb E\left[\sum_{i=1}^2\frac{T_i^2}{\nu+T_i^2}\,\middle|\,T_1+T_2>x\right]
=\mathbb E\left[\sum_{i=1}^2\frac{U_i^2}{1+s^2U_i^2}\,\middle|\,T_1+T_2>x\right]\to1/2.
\]
The convergence follows by conditional convergence in probability and truncation by the uniformly integrable squares. In (4), the negative term is \(\sim x^2/2\to\infty\), so the constant two is negligible; this is (3), since \(\nu H(s)\sim x^2/2\).

### 3.3 Heavy-tail regime \(s=x/\sqrt\nu\to\infty\)

Write \(B=\{T_1+T_2>x\}\). Its probability is at least \(\bar F_\nu(x)/2\) by requiring \(T_1>x,T_2\ge0\). For any fixed \(0<d<1/2\), the event both \(|T_i|>dx\) has probability \(4\bar F_\nu(dx)^2=o(\bar F_\nu(x))\). Indeed by (1), with \(g_\nu\to1\) and \(c_\nu\) bounded above and below, the logarithm of the ratio is
\[
-\frac\nu2\{2\log(1+d^2s^2)-\log(1+s^2)\}-\tfrac12\log\nu+O(1)\to-\infty,
\]
as the expression in braces tends to infinity. On \(B\) at least one positive coordinate exceeds \(x/2\). If the smaller absolute coordinate is between \(\epsilon\sqrt\nu\) and \(dx\), then the larger positive one must exceed \((1-d)x\). The probability of this case is at most \(4\bar F_\nu((1-d)x)\bar F_\nu(\epsilon\sqrt\nu)\) by independence and symmetry. Formula (2) bounds its ratio to \(\bar F_\nu(x)\) by \(4\exp(\nu|\log(1-d)|+o(1))\bar F_\nu(\epsilon\sqrt\nu)\), which tends to zero for \(d\) chosen so \(|\log(1-d)|<\frac12\log(1+\epsilon^2)\), by the finite positive scale consequence of (1). This proves conditional convergence of the smaller absolute coordinate divided by \(\sqrt\nu\) to zero for every \(\epsilon>0\). The larger positive coordinate exceeds \(x/2\), so its corresponding summand in (4) tends conditionally to one. The smaller summand tends to zero; bounded convergence in probability yields conditional expectation tending to one. Equation (4) gives (3) as \(\nu\to\infty\), because \(H(s)=1\).

The three regimes prove (3) for arbitrary sequences \(x,\nu\to\infty\): every subsequence has a further subsequence on which \(x/\sqrt\nu\) converges in compactified \([0,\infty]\), and the ratio in (3) tends to one there.

## 4. All-regime sum Gumbel limit

Write \(b=b_{2,n}\), \(\kappa=\nu H(b/\sqrt\nu)\). Because \(b,\nu\to\infty\), \(\kappa\to\infty\): \(H(s)\) is bounded below by a fixed positive constant times \(\min(s^2,1)\). For any fixed \(z\), set \(b'=b(1+z/\kappa)>0\) eventually. The function \(H\) is continuous at 2 and on each smooth positive piece the derivative of \(\log H(s)\) with respect to \(\log s\) lies between 0 and 2; it is zero above 2. Hence for all \(y\) between \(b\) and \(b'\), \(H(y/\sqrt\nu)/H(b/\sqrt\nu)\to1\) uniformly. Equation (3), applied to any sequence of such \(y\) (each \(y\sim b\to\infty\)), gives uniform relative asymptotic of the log derivative on this interval: failure of uniformity would produce a contradicting sequence. Integration with respect to log \(y\) yields
\[
\log\{\bar Q_\nu(b')/\bar Q_\nu(b)\}
=-(1+o(1))\kappa\log(1+z/\kappa)\to-z.
\]
Since \(n\bar Q_\nu(b)=1\), the maximum law converges to \(\exp(-e^{-z})\). This proves the sum half of Theorem 1, including sequences crossing the symmetry-breaking point at any rate. Exact centering by the one-dimensional convolution quantile is specified; replacing it by a mere first-order equivalent is not asserted to preserve the Gumbel limit.

## 5. Leading sum quantile and critical values

If \(r=\log n/\nu\to r_0\in(0,\infty)\), (5) and monotonic bracketing with fixed \(s\) on either side of the unique solution \(J(s)=r_0\) show \(b_{2,n}/\sqrt\nu\to s_2(r_0)\). This applies unchanged at \(r_0=\log2\), where \(J(2)=\log2\) and \(J\) is continuous strictly increasing. If \(r\to0\), evaluate (6) at \(x=(2\pm\epsilon)\sqrt{\log n}\) (choose \(0<\epsilon<2\)). Then \(x\to\infty\), \(x/\sqrt\nu\to0\), and the sign of \(\log(n\bar Q_\nu(x))\) changes across the two values with diverging magnitude. Hence \(b_{2,n}\sim2\sqrt{\log n}\sim\sqrt\nu s_2(r)\).

If \(r\to\infty\), the single quantile \(b_1=b_{1,n}\) satisfies \(b_1/\sqrt\nu\to\infty\) and \(\bar F_\nu(b_1)=1/n\). For any \(0<\epsilon<1\), the event \(T_1+T_2>(1+\epsilon)b_1\) implies either some \(T_i>(1+\epsilon/2)b_1\), or both \(T_i>\epsilon b_1/2\). By (2), \(n\bar F_\nu((1+\epsilon/2)b_1)\to0\), while
\[
n\bar F_\nu(\epsilon b_1/2)^2
\le n^{-1}\exp(2\nu|\log(\epsilon/2)|+o(1))\to0
\]
because \(\nu=o(\log n)\). Conversely \(\bar Q_\nu((1-\epsilon)b_1)\ge\bar F_\nu((1-\epsilon)b_1)/2\); multiplying by \(n\) diverges by (2), since its log ratio divided by \(\nu\) tends to \(-\log(1-\epsilon)>0\). Thus \(b_{2,n}\sim b_1\sim\sqrt\nu e^r=\sqrt\nu s_2(r)\). The three regimes and subsequence compactification prove the unrestricted leading equivalents.

For source critical values, write \(G_\nu=1-\bar F_\nu\), and let \(T\) be independent of the row maxima. The first source equation is \(p=\mathbb E G_\nu(T+h)^n=\Pr(M_{1,n}-T\le h)\), while the second is \(p=[\Pr(T_1-T_2\le h)]^n=\Pr(M_{2,n}\le h)\), since \(T_2\) symmetric and independent. The distributions are continuous strictly increasing, so solutions are unique. Theorem 1 and \(a_{j,n}/b_{j,n}\to0\) give \(M_{j,n}/b_{j,n}\to1\) in probability. Also \(T/b_{1,n}\to0\) in probability because \(T_\nu\) is tight and \(b_{1,n}\to\infty\). Therefore quantiles at every fixed \(p\in(0,1)\) of these scaled variables tend to one, by bracketing again with \(1\pm\epsilon\). This proves \(h_n^j\sim b_{j,n}\).

The ratio follows by dividing and simplifying, and its continuous extension is strictly decreasing (each branch strictly decreasing and the common value at \(\log2\) is \(2/\sqrt3\)). Hence the ratio has a limit iff \(r\) does, on the compactified interval. Moreover
\[
\frac{N_0(n)}{(h_n^j/\Delta)^2}\sim\frac{\Delta^2}{s_j(r)^2}
\]
since \(N_0=\nu+1\). Both \(s_j\) increase continuously strictly from zero to infinity; the ratio for \(j=1\) has finite limit iff \(r\) converges in \((0,\infty]\), then so does the other. This proves the stated exact classification of the source condition 4.

## 6. Expected-sample-size ratio and clarification of Theorem 2 in the source

Source Section 2.2 specifies the per-population counts \(N^j_i(n)=\max\{N_0(n)+1,\lceil(h_n^j/\Delta)^2 S_i^2(n)\rceil\}\). Conditional on the population variance \(V_i\), \(S_i^2(n)\) has law \(V_i W_\nu\), where \(W_\nu=\chi_\nu^2/\nu\) has mean one and variance \(2/\nu\). Because the conditional law of \(W_\nu\) is independent of \(V_i\), we can realize their marginal joint law using an independent \(W_\nu\). Then
\[
\mathbb E|S_i^2(n)-V_i|\le\mathbb EV_i\sqrt{2/\nu}\to0.
\]
The total expected counts are \(n+1\) times the same per-population expectation (no interpopulation independence needed). If \(r\to r_0\in(0,\infty)\), the first-stage floor divided by \(\nu\) tends to one and \((h_n^j/\Delta)^2/\nu\to s_j(r_0)^2/\Delta^2\). The ceiling changes the normalized count by at most \(1/\nu\); the map \((a,b)\mapsto\max(a,b)\) is Lipschitz in the sum of absolute differences. L1 convergence and boundedness of \(\mathbb E S_i^2\) therefore give
\[
\mathbb E N_i^j(n)/\nu\to\mathbb E\max(1,V s_j(r_0)^2/\Delta^2).
\]
If \(r\to0\), the normalized floor tends to one and the expected stage-two term divided by \(\nu\) tends to zero, proving the ratio tends to one. If \(r\to\infty\), divide instead by \((h_n^j/\Delta)^2\): the normalized floor tends to zero and expected maximum tends to \(\mathbb EV>0\), so the efficiency tends to \((h_n^2/h_n^1)^2\to1\). The displayed \(\mathcal E(r)\) is continuous inside \((0,\infty)\) by dominated convergence on compact parameter intervals and tends to one at both boundaries by the same normalization argument, applied to its exact definition. Subsequence compactification gives the \(o(1)\) formula in Theorem 3 for arbitrary sequences.

The source defines efficiency in Section 2.3 as total expected counts ratio. Its Theorem 2 states each total is asymptotically \((n+1)(h_n^j/\Delta)^2\mathbb E Y_j\) where \(Y_j=\max(L_j,V)\), but the final displayed line claims the unsquared \(h_n^2/h_n^1\) limit. Direct division of the preceding two asymptotics instead gives \((h_n^2/h_n^1)^2\mathbb E Y_2/\mathbb E Y_1\), if the factors converge with nonzero finite denominator. This agrees with our formula after substituting \(L_j=\Delta^2/s_j(r_0)^2\). The source's fixed-degree case similarly has a square issue in its printed intermediate ratio; we make no new fixed-degree claim. Our derivation for growing degrees is independent of either source theorem's closing ratio and requires only finite first moment of the common variance distribution, rather than the fourth-moment-type assumption on the standard deviation made in the paper. The discrepancy is an algebraic correction, not an externally accepted erratum.

## 7. Literature and scope

Primary source R. Jacobovic, arXiv:1812.10742v1, https://arxiv.org/pdf/1812.10742, Section 2.2 (p.3 critical values and counts), Section 2.3 (p.4 definition of efficiency), Theorem 2 (p.6), Section 4 (p.8 open questions). Earlier R. Jacobovic and O. Zuk, *On the asymptotic efficiency of selection procedures for independent Gaussian populations*, arXiv:1707.00314, analyzes fixed degrees and motivates growing initial samples; that fixed-degree work is prior, not claimed here. Classical Gumbel/triangular-array extreme value methods, elementary Laplace principles, Student density, the normal/chi-square representation, and Stirling asymptotics are standard. The single-variable all-rate Gumbel theorem with exact quantile and scale was proved first in the December 9, 2026 merged Lean PR #232036 by mjkang-estrella (Claude Code, claude-opus-5-5), https://github.com/lefttosolve2/open-math-agents/pull/232036, merged commit 7d3ffb2. The actual proof at https://raw.githubusercontent.com/lefttosolve2/open-math-agents/main/proofs/arxiv-1812.10742.lean defines scaleFn ν x=x/ν+x⁻¹, exactly the scale in Theorem 1, and selects b by the exact 1/n-tail equation. Cameron-Lyons's December 18 review issue #315647, confirmed by CydeWeys on December 20, explicitly verifies statement fidelity and the hygiene-clean all-diverging-integer-df Gumbel proof: https://github.com/lefttosolve2/open-math-agents/issues/315647. The LeftToSolve API currently lists pending=true, solved=false (not an accepted status), but the actual GitHub PR is merged and the explicit reviews exist. We credit this earlier result irrespective of registry display. Its formal proposition covers the single-variable maximum, not the summed-Student law, the critical-value ratio, condition 4 or efficiency. Our Section 2 independently rederives the single-variable theorem and scale analytically, gives an explicit asymptotic center and permits positive real ν. No priority is claimed for the basic single-variable limit. The distinct candidate contribution is the growing-degree summed-Student triangular-array limit, bifurcation and actual sample-size ratio. Indexed searches on December 25, 2026 for the exact Jacobovic source, maxima with increasing degrees, sum of two Student triangular maxima, and related later papers found the original and ordinary fixed-degree/extreme-value background but no directly matching theorem. A second worker completed a direct World Research State gate on the same date: exact arXiv identifier 1812.10742 returned zero works, title/abstract search 'Student t maxima triangular array' returned zero, and full text 'Jacobovic Student maxima triangular array' returned zero matching pages across 12,635 PDF versions. Priority remains provisional for the distinct contributions. Our manuscript is not claimed formally verified or externally peer-reviewed; the earlier single-variable Lean proof is separately credited with its exact review status.
