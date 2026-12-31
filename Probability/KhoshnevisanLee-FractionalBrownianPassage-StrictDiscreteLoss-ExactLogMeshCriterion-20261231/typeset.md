# Strict loss under exponential sampling of fractional Brownian passage times, and an exact logarithmic mesh criterion

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Khoshnevisan and Lee ask in Open Problem 4.2 of arXiv:2506.15949v2 whether the exponent for fractional Brownian motion remaining within a critical curved boundary is unchanged when observations are restricted to the times \(e^n\). We prove that it is strictly smaller at every positive boundary level and every Hurst index in \((0,1)\). In fact, every missed interval of positive logarithmic length contributes a uniformly positive cost if the interval is sufficiently separated from the observation times. A complementary Gaussian-correlation argument proves an exact criterion for arbitrary deterministic observation sequences: the continuous exponent persists precisely when the proportion of elapsed logarithmic time occupied by gaps of any fixed positive logarithmic length tends to zero. Consequently the sampling sequences \(\exp(n^q)\) retain the continuous exponent for all \(0<q<1\), extending the sufficient range in the source.

## 1. Model, source, and statements

Let \(B_H=\{B_H(t):t\geq0\}\) be standard fractional Brownian motion of Hurst parameter \(H\in(0,1)\), namely the centered continuous Gaussian process with covariance
\[
 E B_H(t)B_H(s)=\frac{t^{2H}+s^{2H}-|t-s|^{2H}}2 .
\]
For \(c>0\) define the source's continuous critical-boundary passage time
\[
 T_c=\inf\{t\geq1:|B_H(t)|>ct^H\}.
\]
The precise source is Davar Khoshnevisan and Cheuk Yin Lee, *On the passage times of self-similar Gaussian processes on curved boundaries*, arXiv:2506.15949v2, 30 October 2025, https://arxiv.org/pdf/2506.15949v2. Theorem 1.1(3), Proposition 2.5 and §3.1 establish
\[
 {\mathbb{P}}(T_c>t)=t^{-\lambda_H(c)+o(1)},\qquad t\longrightarrow\infty,
 \tag{1}
\]
where \(\lambda_H\) is finite, continuous on \(c>0\), and positive there. The source's §4 explicitly specializes to fractional Brownian motion. Its Proposition 4.1 defines
\[
 T_c^*=\inf\{e^n:n\in\mathbb{N},\ |B_H(e^n)|>ce^{nH}\}
\]
and proves \({\mathbb{P}}(T_c^*>e^n)=\exp[-n(\lambda_H^*(c)+o(1))]\). Its Open Problem 4.2 asks if \(\lambda_H^*(c)=\lambda_H(c)\) for all \(c>0\). The immediately preceding elementary inequality is \(\lambda_H^*(c)\leq\lambda_H(c)\).

**Theorem 1 (negative answer to Open Problem 4.2).** For every \(H\in(0,1)\) and every \(c>0\),
\[
 \lambda_H^*(c)<\lambda_H(c).
 \tag{2}
\]
More generally, let \(\lambda_{H,a}(c)\) be the passage exponent per unit of logarithmic time when sampling at \(\exp(ja)\), \(j=0,1,2,\ldots\), for fixed \(a>0\). There is a constant \(K_H>0\), independent of \(a,c\), such that
\[
 \lambda_H(c)-\lambda_{H,a}(c)\ \geq\
 -\frac1a\log\left[2\Phi\left(\frac{c}{\sqrt{K_H}(1-e^{-a/2})^H}\right)-1\right]>0,
 \tag{3}
\]
where \(\Phi\) is the standard normal distribution function.

There is an exact converse to the obstruction behind (3). Let \(1\leq t_1<t_2<\cdots\), with \(t_n\to\infty\), be deterministic sampling times. Write \(s_j=\log t_j\). For the statements below one can insert \(s_0=0\) if zero is not already a sample; finite initial changes do not affect the limiting exponent. To simplify notation, take \(s_0=0\), \(0<s_1<s_2<\cdots\) and let \(g_j=s_j-s_{j-1}\). Put
\[
 D_n(c)={\mathbb{P}}\{|B_H(e^{s_j})|\leq ce^{Hs_j},\ j=0,\ldots,n\},
 \qquad
 b_n(\delta)=\frac{\sum_{j=1}^n g_j\,1_{\{g_j\geq\delta\}}}{s_n}.
 \tag{4}
\]

**Theorem 2 (exact logarithmic-mesh criterion).** The following are equivalent.

(i) For every \(c>0\), \(-\log D_n(c)/s_n\to\lambda_H(c)\).

(ii) For at least one \(c>0\), \(-\log D_n(c)/s_n\to\lambda_H(c)\).

(iii) For every \(\delta>0\), \(b_n(\delta)\to0\).

Furthermore for every \(\delta,c>0\), a number \(q_{H,\delta,c}\in(0,1)\) independent of the sampling times satisfies
\[
 \lambda_H(c)+\frac{\log D_n(c)}{s_n}
 \ \geq\ \frac{-\log q_{H,\delta,c}}{\delta}\,b_n(\delta)+o(1).
 \tag{5}
\]
In particular failure of (iii) prevents equality of the limiting exponent, if it exists, at every positive \(c\).

The conclusion (i) is exactly the asymptotic formula (4.4) in the source. Its Examples 4.4–4.6 give several sufficient sampling sequences; Example 4.5 proves (4.4) for \(t_n=\exp(n^q)\) when \(0<q<2H/(1+2H)\). Theorem 2 extends this to every \(0<q<1\), with no restriction involving \(H\). It also determines completely when the equality holds for arbitrary deterministic increasing unbounded observation sequences. The statements are for fBm, not all self-similar Gaussian processes with only one-sided conditional variance control.

## 2. Lamperti transform and a uniform two-sided conditional variance bound

Write
\[
 Y(u)=e^{-Hu}B_H(e^u),\qquad u\in\mathbb{R}.
\]
By self-similarity this is a centered stationary continuous Gaussian process of unit variance. Define \(C_L(c)={\mathbb{P}}(\sup_{0\leq u\leq L}|Y(u)|\leq c)\). By Proposition 2.5 of the source, the continuous survival event itself obeys
\[
 -L^{-1}\log C_L(c)\longrightarrow\lambda_H(c).
 \tag{6}
\]
This formulation avoids any ambiguity about a first strict crossing at a right endpoint. Equivalently, for a deterministic right endpoint \(e^L>1\), the event \(T_c>e^L\) differs from the closed-band event only if \(|Y(L)|=c\): continuity and the definition as an infimum of strict crossing times imply this assertion. The latter boundary event has probability zero. Finiteness of (6) implies \(C_1(c)>0\), by monotonicity in interval length.

We use the classical two-sided strong local nondeterminism of fBm; the next proof is supplied to make the precise global form and normalization explicit. Pitt's 1978 result, cited as [88] in §3.1 of the source, is the classical antecedent.

**Lemma.** For some \(K_H\in(0,1]\), any finite list \(u_1,\ldots,u_m\) at distance at least \(h>0\) from \(u\) satisfies
\[
 \operatorname{Var}(Y(u)\mid Y(u_1),\ldots,Y(u_m))
 \ \geq\ K_H(1-e^{-h})^{2H}.
 \tag{7}
\]
There is no restriction to earlier times or to bounded logarithmic horizons.

*Proof.* The following integral identity holds for arbitrary \(x,x_1,\ldots,x_m>0\) and real coefficients \(A_j\):
\[
 E\left|B_H(x)-\sum_j A_j B_H(x_j)\right|^2
 =
 c_H\int_{\mathbb{R}}
 \left|(e^{ix\xi}-1)-\sum_j A_j(e^{ix_j\xi}-1)\right|^2
 |\xi|^{-1-2H}\,d\xi .
 \tag{8}
\]
Indeed the integral with a single \((e^{ix\xi}-1)\) is finite for \(0<H<1\), positive when \(x\ne0\), and scales as \(|x|^{2H}\). Choose \(c_H>0\) to give unit variance at \(x=1\). The squared distance between two of these functions is the single-term integral for their difference in arguments. Taking real scalar products and polarizing gives exactly the fBm covariance, proving (8).

Let \(\psi\) be a real smooth function compactly supported in \((-1,1)\) with \(\psi(0)=1\), and set \(r=\min(x,\min_j|x-x_j|)>0\), where the empty minimum is infinity. Take \(\psi_{x,r}(z)=\psi((z-x)/r)\). This function is zero at 0 and all \(x_j\), and equals one at \(x\). With Fourier transform convention \(\widehat f(\xi)=\int e^{-iz\xi}f(z)\,dz\), the integral of the expression inside the absolute value in (8) against \(\widehat\psi_{x,r}(\xi)\) is \(2\pi\) by Fourier inversion. Cauchy–Schwarz gives
\[
 (2\pi)^2
 \leq
 \int|F(\xi)|^2|\xi|^{-1-2H}\,d\xi
 \int|\widehat\psi_{x,r}(\xi)|^2|\xi|^{1+2H}\,d\xi ,
\]
where \(F\) is the expression in (8). The second integral is
\[
 r^{-2H}\int|\widehat\psi(\eta)|^2|\eta|^{1+2H}\,d\eta.
\]
The latter integral is finite and positive. Combining with (8), then taking the infimum over all linear predictors \(\sum_j A_j B_H(x_j)\), gives the conditional variance bound \(K_H r^{2H}\) for \(B_H(x)\), reducing \(K_H\) to at most one if necessary. Conditional variance has this least-squares characterization for a Gaussian vector, even if the covariance of its predictors is singular.

Now take \(x=e^u,x_j=e^{u_j}\). If \(|u-u_j|\geq h\), then \(|x-x_j|/x=|1-e^{u_j-u}|\geq1-e^{-h}\). Hence \(r/x\geq1-e^{-h}\). Multiplication of the predictor coordinates by their nonzero Lamperti scaling factors does not change their span, and multiplication of the predicted coordinate by \(e^{-Hu}\) multiplies its variance by \(e^{-2Hu}\). This yields (7). \(\square\)

A normal random variable with variance at least \(v>0\) and arbitrary mean has probability at most \(2\Phi(c/\sqrt v)-1\) of lying in \([-c,c]\). For fixed variance this interval probability is maximized by zero mean (differentiate the normal CDF expression, or use symmetry and monotonicity of the density); at zero mean it decreases with variance. The conditional distribution in (7) is Gaussian, with possibly data-dependent mean but deterministic conditional variance. Consequently its closed-band conditional probability is almost surely bounded by
\[
 Q_H(h,c)=2\Phi\!\left(c/[\sqrt{K_H}(1-e^{-h})^H]\right)-1,
 \qquad 0<Q_H(h,c)<1.
 \tag{9}
\]

## 3. Filling missing intervals: necessity and strict loss

We first prove a finite-grid inequality. Suppose \(0=s_0<\cdots<s_n=L\), and mark \(M\) additional times in \([0,L]\), pairwise at distance at least \(h>0\), each at distance at least \(h\) from every original grid time. The simultaneous event at the original grid and all added times has probability at most \(D_n(c)Q_H(h,c)^M\). Indeed condition successively on the entire original grid vector and the values of the previous added times. The conditional probability of the next added value in the band is at most (9). Multiply by the indicator of all prior constraints and use conditional expectation, repeatedly. No independence of the missing values and no Markov property are being assumed. The simultaneous event contains the continuous closed-band event, so
\[
 C_L(c)\leq D_n(c)Q_H(h,c)^M.
 \tag{10}
\]
For fixed spacing \(a>0\), inserting one midpoint per gap gives \(M=n\), \(h=a/2\), \(L=na\).

For completeness, the discrete exponent per logarithmic unit exists. For the stationary process \(Y\), define \(p_n={\mathbb{P}}(|Y(ja)|\leq c,\ j=0,\ldots,n)\). The Gaussian correlation inequality (Royen) applied to the constraints on \(j=0,\ldots,n\) and those on \(j=n,\ldots,n+m\) gives \(p_{n+m}\geq p_n p_m\) by stationarity, despite the common endpoint. These probabilities are positive, as follows from (6). Thus \(-\log p_n\) is a nonnegative subadditive sequence, and Fekete's lemma gives the finite limit \(\lambda_{H,a}(c)=\lim_n -\log p_n/(na)\). Removing or inserting the initial constraint at 0 changes \(\log p_n\) by at most a constant: one inequality is inclusion and the other follows from Gaussian correlation applied to that single extra constraint. Therefore for \(a=1\) this is precisely \(\lambda_H^*(c)\) of the source, regardless of whether its convention for \(\mathbb{N}\) includes 0. Taking negative logarithms in (10) and invoking (6) now proves (3) and (2).

For an arbitrary grid and fixed \(\delta>0\), in each gap \((s_{j-1},s_j)\) of length \(g_j\geq\delta\), put
\[
 m_j=\lfloor 2g_j/\delta\rfloor,\qquad
 s_{j-1}+\delta/4+\ell\delta/2,\quad
 \ell=0,\ldots,m_j-1 .
\]
The first and last added points are at least \(\delta/4\) from the endpoints. Within each gap the spacing is \(\delta/2\); across gaps the added points are at least \(\delta/2\) apart, because any intervening original grid time separates them. Hence \(h=\delta/4\) is admissible in (10). Since \(g_j/\delta\geq1\), \(\lfloor 2g_j/\delta\rfloor\geq g_j/\delta\). Thus the total number satisfies \(M\geq s_n b_n(\delta)/\delta\). Define \(q_{H,\delta,c}=Q_H(\delta/4,c)\), apply (10), divide its negative logarithm by \(s_n\), and use (6). This proves (5), and immediately (ii) implies (iii).

## 4. Dense in elapsed logarithmic time is sufficient

Here we use the Gaussian correlation inequality again, this time to patch the closed-band event rather than to discard observations. For clarity, the finite-dimensional theorem asserts \(\mu(A\cap B)\geq\mu(A)\mu(B)\) for centered Gaussian \(\mu\) and symmetric convex sets \(A,B\). It applies to any finite family by induction. The corresponding assertion for finitely many closed absolute-value or path-supremum constraints on a continuous Gaussian process follows by taking nested finite dense sets of times and passing to the decreasing-event limits. Linear differences of Gaussian coordinates are allowed; degenerate finite-dimensional laws follow either by restriction to their support or by the same theorem there. This is precisely the classical Gaussian correlation result, also used in the source's continuous exponent argument.

Fix \(\epsilon>0\), and put
\[
 p(g,\epsilon)={\mathbb{P}}\left(\sup_{0\leq u\leq g}|Y(u)-Y(0)|\leq\epsilon\right)
 \quad(g>0).
\]
A key elementary estimate is
\[
 \eta_\epsilon(\delta)=
 \sup_{0<g\leq\delta}\frac{-\log p(g,\epsilon)}{g}
 \longrightarrow0\quad(\delta\downarrow0).
 \tag{11}
\]
Here is a direct verification. For \(0<t\leq1\), write
\[
 Y(t)-Y(0)=
 e^{-Ht}[B_H(e^t)-B_H(1)]+(e^{-Ht}-1)B_H(1).
\]
By the \(L^2\) triangle inequality, the fBm increment variance formula and elementary bounds on \(e^t-1\) and \(1-e^{-Ht}\), the \(L^2\) norm is bounded by \(C_H t^H\). Stationarity then gives the same bound \(C_H|u-v|^H\) on every log interval with \(|u-v|\leq1\).

One obtains \(E\sup_{0\leq u\leq g}|Y(u)-Y(0)|\leq C'_H g^H\) for \(0<g\leq1\) by the familiar dyadic chaining proof. In detail, use the dyadic meshes of \([0,g]\), compare each new mesh point with its predecessor at the previous mesh scale, and include the increment to \(g\) at level zero. At level \(k\) there are at most \(2^k+1\) such Gaussian increments, each of \(L^2\) norm at most \(C_H g^H2^{-kH}\) up to a constant independent of \(k,g\). The expected maximum of their absolute values is bounded by \(C g^H2^{-kH}\sqrt{k+1}\), via the Gaussian tail bound and integrating the union estimate (or its exponential-moment version). The series over \(k\) converges since \(H>0\). Every mesh-point difference telescopes as a sum of such increments, and continuity passes the supremum to the entire interval. This proves the expected supremum bound. The maximal variance of the centered increment process is at most \(C_H^2g^{2H}\). Applying Gaussian supremum concentration (the Borell–TIS inequality) to the process indexed by \(u\in[0,g]\) and its two signs, for small \(g\) with expectation at most \(\epsilon/2\) we get
\[
 1-p(g,\epsilon)\leq 2\exp(-c_H'\epsilon^2/g^{2H}).
\]
For small \(g\) the right side is below \(1/2\); use \(-\log(1-z)\leq2z\) for \(0\leq z\leq1/2\). The resulting upper bound on \(-\log p(g,\epsilon)/g\) tends to zero as \(g\downarrow0\), and therefore its supremum over \(0<g\leq\delta\) tends to zero. This proves (11).

A separate crude bound controls large gaps. By stationarity, Gaussian correlation over consecutive length-one closed-band intervals, and a possible last shorter interval, for every \(g>0\),
\[
 C_g(c+\epsilon)\geq C_1(c+\epsilon)^{\lceil g\rceil}.
 \tag{12}
\]
The constant on the right is positive as observed after (6). For \(g>\delta\), the cost \(-\log C_g(c+\epsilon)\) is at most
\[
 A(c+\epsilon)(1+\delta^{-1})g,\qquad
 A(c+\epsilon)=-\log C_1(c+\epsilon)<\infty .
 \tag{13}
\]

Assume (iii). Choose \(\delta\) small enough for the finite estimate (11), and require three kinds of constraints on the path over \([0,s_n]\):

* Every original observation has \(|Y(s_j)|\leq c\).
* On every short gap \(g_j\leq\delta\), the increments from its left endpoint obey \(\sup_{0\leq u\leq g_j}|Y(s_{j-1}+u)-Y(s_{j-1})|\leq\epsilon\).
* On every long gap \(g_j>\delta\), require the closed band \(\sup_{s_{j-1}\leq u\leq s_j}|Y(u)|\leq c+\epsilon\).

The first two constraints ensure the enlarged band on short gaps by the triangle inequality. The third ensures it on all other gaps, so their intersection is a subset of the continuous event at level \(c+\epsilon\). All are symmetric convex constraints of the Gaussian process. By correlation and stationarity,
\[
 C_{s_n}(c+\epsilon)
 \ \geq\
 D_n(c)\prod_{j:g_j\leq\delta}p(g_j,\epsilon)
 \prod_{j:g_j>\delta}C_{g_j}(c+\epsilon).
 \tag{14}
\]
Taking logarithms and using (11), (13), and (iii), the total gap cost divided by \(s_n\) is at most
\[
 \eta_\epsilon(\delta)+A(c+\epsilon)(1+\delta^{-1})b_n(\delta)
 =\eta_\epsilon(\delta)+o(1).
\]
Use (6) at level \(c+\epsilon\) in (14) and rearrange:
\[
 \liminf_n\frac{-\log D_n(c)}{s_n}
 \geq\lambda_H(c+\epsilon)-\eta_\epsilon(\delta).
\]
First let \(\delta\downarrow0\) by (11), then \(\epsilon\downarrow0\) by continuity of the source exponent. The reverse limsup inequality is automatic from \(D_n(c)\geq C_{s_n}(c)\) and (6). This proves (iii) implies (i); (i) implies (ii) trivially. Theorem 2 follows.

## 5. Consequences and scope

The criterion is invariant under adding or deleting finitely many sampling times: it changes the grid event probability by a multiplicative factor bounded away from zero, via Gaussian correlation with the omitted finite list of constraints, and the large-gap sum changes by at most a constant after the first altered segment. Reindexing likewise has no effect. In particular one can take \(s_0=0\) in (4) without changing the original problem, including when \(t_1>1\).

Whenever \(s_{j+1}-s_j\to0\), (iii) holds. In original time this condition is equivalent to \(t_{j+1}/t_j\to1\). For \(t_n=\exp(n^q)\), \(0<q<1\), its logarithmic gaps are asymptotic to \(qn^{q-1}\to0\). Thus all such sequences satisfy (4.4) of the source. At \(q=1\), there is a strict loss by Theorem 1. At \(q>1\), the number of observations is \(o(s_n)\); Gaussian correlation gives \(D_n(c)\geq{\mathbb{P}}(|Y(0)|\leq c)^{n+1}\), so the sampled exponent is zero, in contrast to the positive continuous exponent.

The mesh condition also permits arbitrarily large individual logarithmic gaps if their total occupied time is asymptotically negligible. Conversely a sequence with a positive proportion of elapsed time in fixed-size or larger gaps fails to give the continuous exponent even if it has arbitrarily many additional tightly clustered observations. The obstruction depends on elapsed logarithmic time, not a count of gaps.

For (i), one may also use arbitrary terminal times \(L\to\infty\) rather than only observation horizons. Indeed (iii) implies \(g_n/s_n\to0\): for fixed \(\delta>0\), a gap below \(\delta\) contributes a ratio at most \(\delta/s_n\); otherwise its ratio is at most \(b_n(\delta)\). Hence \(s_n/s_{n+1}\to1\). For \(s_n\leq L<s_{n+1}\) the sampled survival event is exactly the event through \(s_n\), and \(s_n/L\to1\). The normalized exponent at arbitrary \(L\) is therefore the same. Conversely equality at every terminal time implies equality along the observation horizons, so requires (iii).

The patch estimate (14) needs only a stationary continuous centered Gaussian transform whose increments have a local uniform \(L^2\) Hölder bound, whose continuous closed-band exponent exists finitely and is continuous in \(c>0\). Thus the sufficiency direction also applies to other such processes. The necessity direction requires the stronger uniform two-sided conditional variance property (7), or an appropriate analogous bound. We have proved this globally for fBm, as required by the literal §4 question. No claim is made for every Gaussian process satisfying the source's one-sided (slnd) assumption alone.

## References and attribution

* D. Khoshnevisan and C. Y. Lee, *On the passage times of self-similar Gaussian processes on curved boundaries*, arXiv:2506.15949v2 (30 October 2025), https://arxiv.org/pdf/2506.15949v2. Actual Theorem 1.1, Proposition 2.5, §3.1, Proposition 4.1, Open Problem 4.2 (p. 18), formula (4.4), and Example 4.5 (pp. 20–21) directly consulted. The continuous exponent and its continuity, discrete fixed-spacing exponent for \(a=1\), and the sufficient small-mesh examples are antecedents. The new statement is the strict inequality and necessary-and-sufficient elapsed-log-time mesh criterion.
* L. D. Pitt, *Local times for Gaussian vector fields*, Indiana Univ. Math. J. 27 (1978), 309–330. Classical fBm strong local nondeterminism, as credited in the source's §3.1. We gave a self-contained Fourier proof of the conditional variance estimate used here, not a new claim of fBm nondeterminism.
* T. Royen, *A simple proof of the Gaussian correlation conjecture extended to multivariate gamma distributions*, Far East J. Theor. Stat. 48 (2014), 139–145; arXiv:1408.1028, https://arxiv.org/abs/1408.1028. Classical correlation inequality. Gaussian concentration and chaining are standard antecedents; the source uses the same kind of increment estimates in Lemma 4.3. The specific change here is to multiply short-gap probabilities by correlation, instead of using a union bound on missed increments, while controlling arbitrary long gaps separately.
* Prior searches through 31 December 2026, exact source ID, current and historical title/problem searches and public proof registries revealed the source and adjacent persistence work, but no exact strict loss for its entire Hurst/level range or the elapsed-log-time criterion. This is a source-scoped novelty assessment, not a claim to originate either Gaussian correlation or strong local nondeterminism.
