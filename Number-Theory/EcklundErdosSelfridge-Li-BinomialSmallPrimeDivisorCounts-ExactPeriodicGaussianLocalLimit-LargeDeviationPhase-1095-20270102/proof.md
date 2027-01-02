# Joint prime-digit phases and a full periodic probability law for small-prime divisor counts of binomial coefficients

Blake Stone — January 2, 2027. Probabilistic companion to our exact Erdős–Selfridge inverse-density phase results.

## Scope and model

For deterministic \(k\to\infty\), let \(y=y(k)\to\infty\) be a real cutoff. Let \(n\) have the uniform distribution over any complete period of the divisibility indicators
\[
   \bigl(\mathbf1_{p\mid \binom nk}:p\le y,\ p\text{ prime}\bigr),
\]
using representatives \(n\ge k\). These indicators are periodic in n, by Lucas/Kummer, so this is equivalently their joint ordinary natural-density model when k,y are fixed before the top index tends to infinity. We then let k,y tend to infinity in that exact model. This is **not** an assertion that the same law holds in short intervals in n whose lengths are smaller than the full period, nor a pointwise estimate on any deterministic first good index.

Write
\[
 S=S(k,y)=\#\{p\le y:p\mid\binom nk\},\quad N=\pi(y),
\quad q_p=\prod_{j\ge1}(1-a_{j-1}(k,p)/p),
\]
where the \(a_i\) are the base-p digits of k. The known Kummer residue counts and CRT, used in [SSW] and our prior density-surrogate work [E],[F],[M], give exact independence of the N Bernoulli indicators, with success probability \(b_p=1-q_p\). The contribution here is to identify the deterministic empirical law of those Bernoulli parameters and thus the entire limiting fluctuation and large-deviation phase, not to claim the independent-array CLT as a new probabilistic principle.

## 1. Main statements

Assume \(\log k/\log y\to\beta\in[1,\infty)\). Define the following probability model Q, representing a typical **no-divisibility probability**, and let all the uniforms listed below be independent.

* If \(\beta\) is nonintegral, \(m=\lfloor\beta\rfloor\), set
\[
                  Q=\prod_{j=1}^m U_j,\qquad U_j\sim{\rm Unif}(0,1).
\]
* If \(\beta=m\) is an integer and \(c=y/k^{1/m}\to c_*\in(0,\infty)\), take \(T\sim{\rm Unif}(0,1)\) and set
\[
        Q=\left(1-\{c_*^{-m}T^{-m}\}\right)
                       \prod_{j=1}^{m-1}U_j.                     \tag{1}
\]
* If \(\beta=m,\ c\to0\), set Q as a product of m independent uniforms, as in the first case.
* If \(\beta=m,\ c\to\infty\), set Q as a product of m−1 independent uniforms (an empty product is one).

In every case,
\[
          \frac1N\sum_{p\le y}\delta_{q_p}
                          \Longrightarrow {\cal L}(Q).          \tag{2}
\]
More precisely the same limit holds jointly with \(p/y\) and the digit-probability factors themselves: the oscillatory factors are independent uniforms independent of the macroscopic prime scale T, and the critical finite-c factor is the deterministic function of T in (1). In the endpoint c→∞ the last factor is 1. For moving c with no limit in the integer-exponent regime, (2) holds along every c-subsequence with a limit in the compactification \([0,\infty]\).

Unless \(Q=1\) identically (only the \(m=1,c\to\infty\) case), write
\[
 a=1-\mathbb E Q,\qquad v=\mathbb E[Q(1-Q)]>0,\qquad
 \Lambda(\theta)=\mathbb E\log(Q+(1-Q)e^\theta).
\]
Then the exact mean \(\mu=\sum b_p\) and variance \(\sigma^2=\sum q_p b_p\) satisfy
\[
                 \mu/N\to a,\qquad \sigma^2/N\to v.              \tag{3}
\]
In the product-of-\(m\)-uniform phase these constants are \(a=1-2^{-m}\) and \(v=2^{-m}-3^{-m}\); in the critical finite-c phase replace \(2^{-m}\) and \(3^{-m}\) by respectively
\[
   2^{-(m-1)}\int_0^1(1-\{c_*^{-m}t^{-m}\})\,dt,\quad
   3^{-(m-1)}\int_0^1(1-\{c_*^{-m}t^{-m}\})^2\,dt.             \tag{4}
\]
In the all-but-last product phase with m≥2 use m−1 in the first formula.

**Theorem A (periodic Gaussian and local limits).** Centering and scaling by the exact \(\mu,\sigma\),
\[
       (S-\mu)/\sigma\Longrightarrow{\cal N}(0,1),\qquad
 \sup_{\ell\in\mathbb Z}
      \left|\sigma\mathbb P(S=\ell)
                    -(2\pi)^{-1/2}e^{-(\ell-\mu)^2/(2\sigma^2)}\right|
                  \longrightarrow0.                             \tag{5}
\]
This assertion also holds in the degenerate \(Q=1\) phase with its smaller exact variance scale given in Theorem C below. Leading mean asymptotics such as (3) are not substituted for the exact centering in (5).

**Theorem B (periodic large deviations and endpoint atoms).** In every nondegenerate phase, \(S/N\) satisfies a large-deviation principle at speed N with rate
\[
       I(x)=\sup_{\theta\in\mathbb R}(\theta x-\Lambda(\theta))
                      \quad (0\le x\le1),
\]
and \(I(x)=+\infty\) off \([0,1]\). The rate is finite and continuous on \([0,1]\), strictly convex on its interior, and zero precisely at a. Furthermore the two endpoint atom rates, not merely bounds for their neighborhoods, are
\[
 \frac1N\log\mathbb P(S=0)\to \mathbb E\log Q,\qquad
 \frac1N\log\mathbb P(S=N)\to \mathbb E\log(1-Q).                \tag{6}
\]
These are \(-I(0)\) and \(-I(1)\). In particular the first endpoint agrees with the previously established inverse-density asymptotic [F],[M], explicitly credited; the second endpoint requires independent log-integrability control proved below.

**Theorem C (large-cutoff Poisson-scale phase).** For arbitrary \(y/k\to\infty\), without an upper growth restriction, let
\[
                  H=k\log(\log y/\log k).
\]
Then \(H\to\infty\), \(\mu\sim H,\ \sigma^2\sim H\), and (5) holds with exact centering and variance. For every fixed real \(\theta\),
\[
             H^{-1}\log\mathbb E e^{\theta S}\to e^\theta-1.
\]
The variables \(S/H\) obey a large-deviation principle at speed H with rate
\[
       J(x)=x\log x-x+1\quad(x\ge0),\qquad
       J(x)=+\infty\quad(x<0),
\]
with \(0\log0=0\), and \(H^{-1}\log\mathbb P(S=0)\to-1\). This is a Poisson **cumulant/rate** phase with a growing mean; no approximation in total variation by an actual Poisson law is asserted. It includes the \(m=1,c\to\infty\) regime as well as the polynomial exponents \(\beta<1\), and then supersedes the degenerate \(N\)-scale limit Q=1.

## 2. Exact finite independence; reduction to phase coordinates

For each p let \(d_p=1+\lfloor\log_p k\rfloor\), and use the period \(M=\prod_{p\le y}p^{d_p}\). Lucas's theorem says p does not divide the coefficient iff each of the first \(d_p\) digits of n is at least the corresponding digit of k. Each of those digits is independently uniform in a complete residue system modulo \(p^{d_p}\). By CRT the residues at different primes are independent. Thus the exact Poisson-binomial distribution and generating function are
\[
      \mathbb E z^S=\prod_{p\le y}(q_p+(1-q_p)z),               \tag{7}
\]
with the asserted formulas for the mean and variance. This is simply the known residue-counting mechanism: no independence approximation in n is made.

For \(X=y,L=\log X,Y=X/L^5\), when \(\log k/L\to\beta\in[1,\infty)\), the primes p≤Y account for \(o(N)\) of the primes. On p≥Y the relevant digit factors have
\[
             a_{j-1}/p=\lfloor p\{k/p^j\}\rfloor/p              \tag{8}
\]
as in [F]. If \(m=\lfloor\beta\rfloor\), all higher digit factors j≥m+1 are uniformly \(1+o(1)\), using \(k/p^{m+1}=o(1)\) from [M, §1]. Also the rounding error in (8) is uniformly at most 1/Y, so for bounded continuous test functions the empirical law of the full product q_p reduces to the joint law of \(\{k/p\},\ldots,\{k/p^m\}\), together with p/X. That joint law is the genuinely arithmetic input of this companion.

## 3. Joint prime phases, including mixed critical frequencies

### 3.1. Any combination with an oscillatory lower index

Suppose \(\log k/\log X\to\beta\) and fix integers \(h_1,\ldots,h_m\), not all zero. Let \(j_0\) be the smallest active index. When \(j_0<\beta\), we claim
\[
 \sum_{\substack{p\in[aX,bX]\\p\ {\rm prime}}}
 e\!\left(k\sum_{j=j_0}^m h_j/p^j\right)=o(X/\log X)           \tag{9}
\]
for every fixed \(0<a<b<\infty\); in applications b≤1. The claim remains true if some larger active indices have zero or negative exponent gap. Only the first active term needs a positive gap.

Here are the exact modifications to the already proved scalar prime phase lemma [F, §2]. Work on dyadic intervals \(p\asymp P\), \(P\asymp X\), with k between \(P^{j_0+\epsilon_0}\) and \(P^{\beta_2}\) for fixed \(\epsilon_0>0,\beta_2<\infty\). The phase is now \(f(t)=k\sum h_j t^{-j}\). In the Type I inner derivative of any fixed order s, the leading term \(h_{j_0}k a^{-j_0}v^{-j_0}\) has derivative magnitude comparable to \((k/P^{j_0})/N_{\rm in}^s\) when \(v\asymp N_{\rm in}=P/a\). Every later term has relative bound \(O(P^{-1})\), with constants depending only on the fixed character and s. The derivative therefore has one sign and the same amplitude range as in [F].

For Type II, on a dyadic pair \(a_i\asymp M_1, v\asymp N_1\), \(M_1N_1\asymp P\), the correlation derivative of \(f(a_1v)-f(a_2v)\) has leading term of size
\[
 \asymp \frac{k}{P^{j_0}}\frac{|a_1-a_2|}{M_1}
                        N_1^{-s}.
\]
The mean value estimate \(|a_1^{-j}-a_2^{-j}|\asymp_j |a_1-a_2|M_1^{-j-1}\) holds for every j and distinct same-dyad a's. Thus each later derivative term has relative size \(O(P^{-1})\) even for arbitrarily close pairs: the common difference factor cancels in the ratio. Use the same close-pair exclusion \(|a_1-a_2|<M_1P^{-2u}\) and choice \(u<\epsilon_0/8\) from [F]; on all remaining pairs the amplitude is ≥a fixed power of P. The sign and comparability needed for Heath-Brown's higher derivative bound are therefore valid with the same choices of derivative order and short intervals, and the weighted Vaughan/Cauchy argument of [F] applies verbatim after these checked derivative substitutions. It yields a fixed polynomial saving over P/log P, proving (9). The same derivative comparison already occurs in our earlier comparable-prime all-arity result [P]; we credit that mechanism.

In the noninteger phase all nonzero characters of the m-dimensional torus have \(j_0<\beta\). Weyl's criterion applied to (9) yields joint uniform distribution of all m coordinates on the torus. Applying (9) on every fixed macroscopic interval \([aX,bX]\) and using the PNT counts in those intervals gives joint convergence with p/X to the independent uniform scale T. One can, for instance, first test products of interval indicators in t and torus trigonometric polynomials, then approximate bounded continuous functions uniformly on the compact product; endpoints a=0 are handled by the \(O(a)\) fraction of primes there. This proves the first phase. The same argument gives the first m−1 coordinates and independent scale whenever \(\beta=m\), regardless of the last coordinate's behavior.

### 3.2. Critical compact and large-c regimes

When \(\beta=m,c\to c_*\in(0,\infty)\), the last fraction is exactly \(\{c^{-m}(p/X)^{-m}\}\). On any fixed interval \(p/X\in[a,1]\), this converges uniformly to \(\{c_*^{-m}t^{-m}\}\) away from arbitrarily small neighborhoods of the finitely many threshold values where \(c_*^{-m}t^{-m}\) is an integer; those neighborhoods have arbitrarily small normalized prime counts by PNT. The limiting map is continuous except on a null set. The joint convergence of the first m−1 torus coordinates and t therefore gives the full joint model (1) with this deterministic last coordinate. When m=1 the first list of coordinates is empty and this is just the macroscopic PNT plus the same threshold argument.

When \(c\to\infty\) with \(\beta=m\), the phase \(c^{-m}t^{-m}\to0\) uniformly on each \([a,1]\). Thus the last digit factor tends to one in empirical probability, and the first m−1 coordinates still converge jointly uniform by (9). The fraction of primes t<a tends to a and then can be made arbitrarily small. This proves the large-c phase, including the empty product case.

### 3.3. Critical c→0, including arbitrarily slow phases

When \(c\to0,\beta=m\), put \(A=k/X^m\to\infty\) with \(A=X^{o(1)}\). Every character having an active index j<m is handled by (9), even if it also has an active last coordinate j=m. The only missing characters are the ones purely in the last coordinate.

For \(A>(\log X)^{400}\), [M, §2.2] gives the actual subpower prime sum estimate on each dyadic interval uniformly for harmonics up to its twentieth log power, and in particular saves all necessary logs for any fixed nonzero character of the last coordinate. Its proof uses the classical second derivative and close-pair divisor square bounds rather than assuming a positive fixed exponent gap. It applies to all fixed macroscopic subintervals and proves the required pure last-coordinate cancellation.

For \(A\le(\log X)^{400}\), fix \(0<a<b\le1\) and any fixed nonzero integer h. The phase \(e(h A t^{-m})\) on \([a,b]\) is bounded and has total variation \(O_{a,b,h,m}(A)\) since the derivative magnitude is \(O_{a,b,h,m}(A)\). The classical strong PNT with partial summation thus compares its normalized prime sum to the ordinary continuous integral \(\int_a^b e(h A t^{-m})dt\) with error \(o(1)\), uniformly over this polylogarithmic amplitude range. Indeed on \(p\in[aX,bX]\), \(d{\rm Li}(p)=dp/\log p\) and \((\log X)/\log p=1+O_{a,b}(1/\log X)\). The Stieltjes PNT error after multiplication by \(\log X/X\) is at most \(O(\log X(1+A)e^{-d\sqrt{\log X}})\). The continuous integral tends to zero as \(A\to\infty\): substitute \(v=A t^{-m}\), and the bounded primitive of \(e(hv)\) gives by integration by parts \(O_{a,b,h,m}(1/A)\) against the decreasing smooth weight \(A^{1/m}v^{-1-1/m}/m\) on the corresponding interval \(v\asymp_{a,b}A\). Thus the missing pure-last characters vanish in both amplitude regimes. Weyl's criterion on macroscopic intervals gives all m coordinates jointly uniform, independent of t, including when A oscillates across the chosen threshold (both bounds hold on their respective subsequences). This proves the last outstanding phase.

Together §2 and §§3.1–3.3 establish (2) and the joint digit assertion for every case. For c with no limit the same reasoning applies along all convergent c-subsequences, as asserted.

## 4. Exact endpoint logarithms

For bounded continuous functions of q, (2) suffices. But (6) requires uniform integrability of both endpoint logarithms, which cannot be deduced solely from weak convergence. The log q endpoint is already established by independent singular estimates in [F],[M]:
\[
               \sum_{p\le X}-\log q_p
                 =\log\widehat g(k;X).
\]
In the product-uniform phases its normalized limit is the number of factors (each \(\mathbb E[-\log U]=1\)); in the compact critical phase it is \(m-1+C_m(c_*)\) by the exact critical integral. In the large-c phase it is m−1. These are exactly \(\mathbb E[-\log Q]\), including zero when Q=1. We now prove the missing other endpoint for every **nondegenerate** phase.

For all primes p and k≥1, some digit of k in base p is nonzero. Hence
\[
          1-q_p\ge 1/p,\qquad 0\le-\log(1-q_p)\le\log p.        \tag{10}
\]
In particular p≤Y=X/L^5 contributes \(O(YL)=o(N)\) to the endpoint logarithm. For every relevant level j, \(1-q_p\ge a_{j-1}/p\), because q_p is a product of factors in [0,1]. Thus
\[
  -\log(1-q_p)>s\quad\Longrightarrow\quad
       \{k/p^j\}<e^{-s}+1/p                                  \tag{11}
\]
by (8).

If there is any fixed positive-gap digit level (for all nondegenerate phases except the m=1 critical case), use \(j=1<\beta\). On dyads p≥Y/2 the scalar positive-gap discrepancy [F, eq.(5)] bounds the proportion in (11) by \(O(e^{-s}+1/P+P^{-\eta})\), relative to P/log P, for a fixed \(\eta>0\). This is uniform in intervals of fractional parts of arbitrary length and over all dyads for these exponent margins. Integrating from \(s=S_0\) to \(\log(2P)\), multiplying by P/log P, and allowing also the endpoint value \(S_0\mathbf1_{-\log(1-q_p)>S_0}\), bounds the sum of the excess tail of \(-\log(1-q_p)\) by
\[
 O\bigl((1+S_0)e^{-S_0}P/\log P\bigr)+o(P/\log P)
\]
for each fixed \(S_0\); the little-oh is uniform on all dyads \(P\gg X/L^5\), because the power saving absorbs log factors. Geometric dyadic summation and (10) for small p gives uniform integrability as \(S_0\to\infty\).

If \(\beta=m=1,c\to0\) with \(A>L^{400}\), the same argument uses the log-only discrepancy [M, §2.3], whose absolute error \(O(P/(\log P)^{20})\) still absorbs the log factor in (10). There is no positive-gap estimate being assumed here.

It remains to justify the endpoint when \(\beta=m=1\) and either \(c\) stays in a compact positive interval, or \(c\to0\) with \(A\le L^{400}\). We give a uniform tail bound stronger than a mere \(O(1/A)\) discrepancy, since such a discrepancy times L need not vanish for slowly growing A. In both regimes \(A=k/X\) is bounded below by a fixed positive constant eventually, and is at most a fixed log power. On the range \(Y\le t\le X\), the phase \(k/t\) has \(O(L^{405})\) unit bands. For any \(0<\epsilon<1\) the real length of the subset with \(\{k/t\}<\epsilon\) is \(O(X\epsilon)\), uniformly in these A. To prove this, put \(u=t/X\). Under \(v=A/u\) the normalized Lebesgue density on \(v\ge A\) is \(A v^{-2}\). On bands \([r,r+1)\) with \(r\ge\max(1,\lfloor A\rfloor)\), the mass of \(v\in[r,r+\epsilon)\) is at most \(A\epsilon/r^2\). Summing such r gives \(O(\epsilon)\) for A≥2, and a bound uniform for A in a compact interval below 2. If A<1 the initial band below 1 has density ≤1/A bounded by the fixed positive lower bound on A; its intersection with fractional part <ε has mass \(O(\epsilon)\) as well. This proves the real-length estimate (restriction to \(u\ge Y/X\) can only reduce it).

Strong PNT applied to the \(O(L^{405})\) intervals describing this subset gives a prime count
\[
       O(\epsilon X/L)+O(X L^{405}e^{-d\sqrt L})
\]
with uniform constants, including arbitrary small ε; boundary primes can be added with \(O(L^{405})\) count. By (11) with \(j=1\), take \(\epsilon=e^{-s}+1/Y\) (if ≥1 use the trivial full prime count). Thus integration up to L again proves uniform integrability: the PNT error times L is \(o(N)\), and \(X/(YL)\) times L is only a log power, negligible relative to N. This handles the entire slow critical case, without imposing any rate on \(A\to\infty\).

Now (2) applied to the bounded continuous truncation \(\min(-\log(1-q),S_0)\), extended continuously at q=1, and the preceding uniform-integrability bounds imply
\[
         \frac1N\sum_{p\le X}-\log(1-q_p)
                    \longrightarrow\mathbb E[-\log(1-Q)].
\]
The limit is finite by those same bounds. The exact Bernoulli product (7) gives both endpoint probabilities and hence (6). In the compact critical m=1 model the thresholds with \(Q=1\) occur at countably many t, a null set; the proof establishes integrability despite arbitrarily close seams.

## 5. Fluctuations and large deviations in the nondegenerate phases

All nondegenerate Q above satisfy \(0<Q<1\) almost surely: this is immediate for products of positive uniforms, and the extra critical factor is positive and below one except at the countably many integral threshold t. Consequently \(a\in(0,1),v>0\). The exact product (7) and bounded continuous empirical parameter convergence give (3) and the normalized log moment-generating convergence
\[
       \Lambda_k(\theta):=N^{-1}\log\mathbb E e^{\theta S}
         \ \longrightarrow\
            \Lambda(\theta)=\mathbb E\log(Q+(1-Q)e^\theta)
                                                               \tag{12}
\]
for every fixed real θ. The first two derivatives of the summand as a function of θ are the tilted success probability and its variance, continuous bounded functions of q for fixed θ even at q=0,1. Thus their normalized sums also converge to the corresponding derivatives of Λ, by dominated differentiation or directly by empirical convergence.

For completeness, the standard independent-array CLT and local limit can be verified in a few lines. Whenever \(\sigma^2\to\infty\), for bounded Bernoulli summands the third centered absolute moment is at most the variance. Hence the Lyapunov ratio is at most \(1/\sigma\), proving the CLT (or the Berry–Esseen bound \(O(1/\sigma)\) by the usual independent-sum inequality). For the lattice local limit, if \(\varphi_k(u)\) is the centered characteristic function of \((S-\mu)/\sigma\), the product identity gives
\[
 |\varphi_k(u)|\le
       \exp\!\left[-2\sigma^2\sin^2(u/(2\sigma))\right]
                   \le e^{-2u^2/\pi^2}
                      \quad(|u|\le\pi\sigma).
\]
The first inequality follows from \(|\mathbb E e^{itB}|^2=1-4b(1-b)\sin^2(t/2)\) and \(1-x\le e^{-x}\); the second from \(\sin v\ge2v/\pi\) for \(0\le v\le\pi/2\). The CLT gives \(\varphi_k(u)\to e^{-u^2/2}\) pointwise, so extend it by zero outside its inversion range and use dominated L1 convergence. Lattice Fourier inversion then yields (5), uniformly in \(\ell\) because the oscillatory factor has modulus one. This is a standard proof, not an additional novel probabilistic result.

For the LDP, Λ is smooth and strictly convex since its second derivative is the expectation of the strictly positive tilted variance for \(0<Q<1\). The derivative increases from zero to one as θ goes from \(-\infty\) to \(+\infty\), by dominated convergence. Thus the Legendre transform has unique optimal finite θ for every \(x\in(0,1)\), and is strictly convex there with zero at \(\Lambda'(0)=a\). At x=0, \(I(0)=-\lim_{\theta\to-\infty}\Lambda(\theta)=-\mathbb E\log Q\) by monotone convergence, and at x=1 subtract θ in (12) and send θ→+\infty to obtain \(I(1)=-\mathbb E\log(1-Q)\). Both are finite by §4. Convexity and lower semicontinuity of the Legendre transform imply continuity up to these finite endpoints: convexity bounds the limsup at each endpoint by the endpoint value using chords to a fixed interior point, and lower semicontinuity bounds the liminf.

The standard Gärtner–Ellis theorem gives the LDP (the limiting cumulant is finite differentiable on all R, and the support is restricted to [0,1]). Alternatively, the exponential tilting proof is direct. For an interior x choose θ with \(\Lambda'(\theta)=x\) and tilt by \(e^{\theta S}/\mathbb E e^{\theta S}\). Under this tilt all summands remain independent Bernoulli, the average mean tends to x and variance of S/N≤1/(4N) tends to zero. Thus every fixed neighborhood of x has tilted probability tending to one, yielding the lower exponential bound \(-I(x)\) after shrinking that neighborhood and the factor \(e^{-\theta S}\). Open relative neighborhoods of endpoints contain interior points and continuity of I transfers the bound. The upper bound is the usual exponential Markov inequality on neighborhoods using arbitrary θ, followed by a finite cover of the compact interval [0,1]; optimize θ at each point, including arbitrarily large finite θ to approximate endpoints. The rate is +∞ outside support. This proves Theorems A,B without an extra probabilistic assumption.

## 6. The above-k Poisson-scale phase

When y/k→∞, \(H=k\log(\log y/\log k)\) tends to infinity and \(H/(k/\log k)\to\infty\) by [M, Theorem 2] (elementarily \(\log y/\log k=1+\log(y/k)/\log k\)). The primes p≤2k number \(O(k/\log k)=o(H)\), so their contributions to any bounded per-prime statistic or fixed-real-θ log moment-generating function are \(o(H)\). For p>2k the Bernoulli success parameter is exactly \(b_p=k/p\), since only the first digit of k is nonzero. Ordinary PNT and partial summation, as in [M, §3], give uniformly for y≥2k
\[
 \sum_{2k<p\le y}k/p=H+O(k/\log k),\qquad
 \sum_{p>2k}(k/p)^2=O(k/\log k).
\]
Consequently \(\mu\sim H,\sigma^2\sim H\), and for every fixed θ
\[
 \log\mathbb E e^{\theta S}
   =\sum_{2k<p\le y}\log(1+(e^\theta-1)k/p)+O_\theta(k/\log k)
   =(e^\theta-1)H+O_\theta(k/\log k).
\]
The expansion is justified uniformly on \(0\le k/p<1/2\) by the bounded second derivative of \(\log(1+(e^\theta-1)b)\) in b for fixed real θ. The same estimate by differentiation, or the explicit tilted Bernoulli formula, gives normalized tilted mean and variance tending to \(e^\theta\). Thus (5) holds by the preceding CLT/local-limit argument since \(\sigma^2\to\infty\), and the limiting cumulant for speed H is \(\Lambda_{\rm P}(\theta)=e^\theta-1\). Its Legendre transform is exactly \(J(x)\) displayed above. It is finite and continuous for x≥0, and for interior x>0 the independent tilted array has variance O(H), so the same exponential-tilt lower bound applies. Upper bounds use exponential Markov, plus exponential tightness for the unbounded state space: for any fixed θ>0, \(\mathbb P(S/H>K)\le\exp[-H(\theta K-\Lambda_{\rm P}(\theta)+o(1))]\), whose rate tends to \(-\infty\) as K→∞. This proves the full LDP. The zero-atom rate is already exactly [M, Theorem 2], namely \(-H(1+o(1))\) in its logarithm. The degenerate \(m=1,c\to\infty\) N-scale case is therefore refined at its actual mean scale, not treated as a nondegenerate Gaussian with vanishing normalized variance. This completes Theorem C.

## Prior, dependencies, and exact scope

[SSW] Brianna Sorenson, Jonathan Sorenson and Jonathan Webster, *An algorithm and estimates for the Erdős–Selfridge function*, Open Book Series 4 (2020), 371–385, DOI 10.2140/obs.2020.4.371, exact Kummer residue product and fixed-k density theorem, actual https://msp.org/obs/2020/4-1/obs-v4-n1-p23-s.pdf . See the earlier Lukes–Scheidler–Williams and Erdős–Lacampagne–Selfridge antecedents credited in [E],[M]. The known finite CRT independence is explicitly reused rather than claimed new.

[L] Eric Li, *Erdős Problem 684 at Density One: Small-prime Parts of Binomial Coefficients and Gaussian Fluctuations*, arXiv:2606.08216v1, actual https://arxiv.org/abs/2606.08216 . Theorem 1.3 and Lemmas7.1–7.3 study Gaussian fluctuations of \(\log u(n,k)=\sum_{p\le k}v_p(\binom nk)\log p\), in finite dyadic top-index samples for \(k=O(\log X)\), using CRT comparisons and carry-level estimates. Our observable instead counts distinct small-prime divisors, our model is exact complete-period top-index averaging followed by k-growth, and the new content is joint prime-base digit phases, the full parameter law and its large-deviation/local-limit consequences for moving polynomial cutoffs and the above-k phase. No claim is made to improve Li's finite-window result or settle his original pointwise #684 problem.

[E] Original inverse-density all-log orders, immutable main e959c5eba2f4885c2d358b7b4e8542a799e583b1, https://raw.githubusercontent.com/blakestone-x/math/e959c5eba2f4885c2d358b7b4e8542a799e583b1/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialGoodPrimeFactors-ExactDensitySurrogateAllLogOrders-1095-20270102/proof.md .

[F] Fixed reciprocal-power cutoff phase theorem, immutable main bc91010f808102e8eadc9362443273d80d451c93, https://raw.githubusercontent.com/blakestone-x/math/bc91010f808102e8eadc9362443273d80d451c93/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialSmallPrimeCutoffDensity-ReciprocalPowerPhaseTransitions-1095-20270102/proof.md . Scalar positive-gap prime phase and singular digit-log transfer; exact fixed-c integral.

[M] Full moving cutoff phase theorem, immutable main bc91010f808102e8eadc9362443273d80d451c93, https://raw.githubusercontent.com/blakestone-x/math/bc91010f808102e8eadc9362443273d80d451c93/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialPrimeFreeDensity-FullMovingCutoffCrossover-LogarithmicallySlowPrimePhases-1095-20270102/proof.md . Subpower pure-last prime estimate, log-only Type II divisor weights and large-cutoff inverse-density calculation.

[P] Earlier all-fixed-arity first-column law, immutable a726c7ff0f9675ef9e0d44cad6ccc02e34d19781, https://raw.githubusercontent.com/blakestone-x/math/a726c7ff0f9675ef9e0d44cad6ccc02e34d19781/Number-Theory/ErdosSzekeresOnishiDavisCuiYang-BinomialGCD-AllFixedComparablePrimeArity-ExactFirstMinimizingColumnLaw-NonlinearPrimePhases-700-20270102/proof.md . The leading inverse-power derivative and same-dyad difference comparison are prior own methods; this proof checks their extension to arbitrary positive gaps and mixed critical character combinations by importing the explicit close-pair treatment in [F].

The ordinary independent-array Gaussian and local limit, Cramér/Gärtner–Ellis tilting arguments, PNT and phase equidistribution criteria are classical tools. Our precise new scope is the explicit prime-base joint distribution and resulting full periodic fluctuation/cumulant/endpoint law, not the discovery of these tools. The first good n of Erdős #1095 remains open. Current prior and independent cold receipts pending.
**Prior and verification:** live full-record WRS 14,045 and AIRR 5,353 (06:07 UTC January 2, 2027) screened broad binomial small-prime/cutoff/density/Kummer and Erdős–Selfridge/Sorenson-Webster aliases; no matching count law (adjacent Sun hypergeometric cutoff and unrelated binomial recurrence only). Current targeted search returned exact primary Li arXiv:2606.08216 weighted logarithmic small-prime part finite-window result, classical fixed-k density/prime-divisor work, and no matching joint prime-digit parameter or full periodic fluctuation/endpoint law. Li Theorem 1.3 and Lemmas 7.1–7.3 expressly credited. Director checked full canonical tree at bc91010f808102e8eadc9362443273d80d451c93 broad BinomialSmallPrimeDivisor/Binomial-PeriodicGaussian aliases zero; two cutoff parents are explicitly pinned and credited. Comb and discovery independent cold HARD both on the exact 28,201-byte mathematical baseline, including mixed characters, last-only slow phase transfer, uniform integrability of log(1−q) even at slowly moving critical amplitudes, exact-centering local Gaussian, LDP endpoints and Poisson cumulant. No mathematical changes after this baseline; bibliography and pins only.

**Director cold HARD on entire 29,857-byte candidate**, including mixed-index prime phase derivative comparison, pure last critical subpower estimate, exact CRT independence, uniform real-band bound for the singular log(1−q) tail, Gaussian local Fourier domination and full LDP/endpoint and above-k Poisson-cumulant scale. Final frozen January 2, 2027, 06:16 UTC; no asserted deterministic first-index or short-top-interval transfer.
