# Effective dyadic limit profile for Sun's signed Omega sum at \(a=2\)

Blake Stone — January 1, 2027

## Abstract

Let \(W(x)=\sum_{n\le x}(-2)^{\Omega(n)}\), where \(\Omega\) counts factors with multiplicity. We prove unconditionally a uniform signed period-two asymptotic for \(W(2^y)/2^y\), expressed by an explicitly and uniformly convergent series of dyadic-shell contributions. Its nonzero Fourier coefficients are exactly the values of the odd-part Dirichlet series on the boundary line at the odd dyadic harmonics, divided by \(\log2+i\pi n\). The normalized limit superior \(\alpha\) asked for in the 2024 Comparative Prime Number Theory Problem List is the exact supremum of this profile and is a computable real, with a terminating rational-enclosure algorithm and explicit convergence majorant. The profile also gives the logarithmic limiting distribution without any zeta-zero hypotheses. We do not compute the exact numerical value of \(\alpha\), prove \(\alpha<1\), or resolve Sun's conjecture.

## 1. Source and results

Hamieh, Kadiri, Martin and Ng, *Comparative Prime Number Theory Problem List*, June 28, 2024, Problem 16 (p.7), https://personal.math.ubc.ca/~gerg/papers/downloads/CPNTPL.pdf, asks for the exact value
\[
\alpha=\limsup_{x\to\infty}|W(x)|/x .
\tag{1}
\]
Johnston, Leong and Tudzi (JLT), *New bounds and progress towards a conjecture on the summatory function of \((-2)^{\Omega(n)}\)*, Experimental Mathematics 35(3) (2026), 453–479, DOI 10.1080/10586458.2025.2483942, arXiv:2408.04143v3, https://arxiv.org/pdf/2408.04143v3, prove \(\alpha\le2260\), and discuss obtaining an exact value in Corollary 1.3 and Section 5.1. Their source equation (5.3) points to the singularities of the full Dirichlet series at \(1+i(2j+1)\pi/\log 2\). The new result is the exact uniform signed profile, its effective truncation, and the harmonic coefficients, rather than a first bound or first recognition of binary periodicity.

The companion large-parameter and continuous-parameter papers prove the generalized eventual inequality for all real \(a\ge13/5\). In this endpoint paper we use no assertion of that inequality, and no Riemann hypothesis.

Put \(U(x)=\sum_{m\le x,\ m\ {\rm odd}}(-2)^{\Omega(m)}\). For \(1\le t<2\) and each integer \(k\ge0\), define
\[
C_k(t)=(-2)^{-k}\,[U(2^kt)-U(2^k)]
       +(-2)^{-(k+1)}[U(2^{k+1})-U(2^kt)] .
\tag{2}
\]
Let
\[
F(t)=\frac{2}{3t}\left(1+\sum_{k=0}^{\infty}C_k(t)\right).
\tag{3}
\]
The series of shell functions \(C_k\) converges absolutely in the uniform norm, although the original series formed by taking absolute values term by term over odd integers would diverge at this endpoint.

**Theorem 1.** Uniformly for \(1\le t<2\),
\[
\frac{W(2^N t)}{(-1)^N 2^N t}=F(t)+o(1)\quad(N\to\infty).
\tag{4}
\]
The error has an explicit computable modulus of convergence. In particular
\[
\boxed{\alpha=\sup_{1\le t<2}|F(t)|}
\tag{5}
\]
is a computable real: for every positive rational error tolerance there is a terminating rational-enclosure algorithm whose upper and lower bounds differ by less than that tolerance. No practical running-time bound or numerical determination of (1) is claimed.

Define the period-two function
\[
P(y)=(-1)^{\lfloor y\rfloor}F(2^{y-\lfloor y\rfloor})
\qquad(y\in\mathbb R).
\tag{6}
\]
It is bounded, measurable, and right-continuous with left limits, and satisfies \(P(y+1)=-P(y)\). The normalized original sum satisfies \(W(x)/x=P(\log_2x)+o(1)\).

For complex \(s\) with real part greater than 1, let
\[
H(s)=\sum_{m\ {\rm odd}}(-2)^{\Omega(m)}m^{-s}
=\prod_{p>2}(1+2p^{-s})^{-1}.
\tag{7}
\]
It has a continuation to the closed line \(\Re s=1\) given in Section 2 below.

**Theorem 2.** For the period-two Fourier convention \(\widehat P(n)=\tfrac12\int_0^2P(y)e^{-i\pi n y}\,dy\), one has
\[
\boxed{\widehat P(n)=
\begin{cases}
0,&n\text{ even},\\[2mm]
\dfrac{H(1+i\pi n/\log 2)}{\log 2+i\pi n},&n\text{ odd}.
\end{cases}}
\tag{8}
\]
All odd coefficients refer to the ordinary convergent odd-part Dirichlet series on that line, not to an absolutely convergent Euler product there. Under logarithmic averaging, the limiting law of \(W(x)/x\) is the law of \(P(Y)\) for \(Y\) uniform on \([0,2)\). Every fixed nonnegative absolute moment and every fixed integer ordinary moment converges to the corresponding moment of this bounded law. In particular the law is symmetric.

The proof uses only explicit classical Möbius bounds and the source's own absolute Dirichlet-factor estimate. This is an exact structural reduction of (1), not an answer in closed form or a certified numerical estimate below 1.

## 2. Effective bound on odd-part cancellation

We first record the needed input with precise attribution. JLT's \(H\), as in (7), is factored in their Section 2:
\[
H(s)=\zeta(s)^{-2}G(s),\qquad
G(s)= (1-2^{-s})^{-2}
   \prod_{p>2}\bigl[(1-p^{-s})^{-2}(1+2p^{-s})^{-1}\bigr].
\tag{9}
\]
Indeed multiplication by \(\zeta(s)^{-2}\) cancels the artificial \(p=2\) factor completely and leaves exactly (7). JLT Lemma 2.1, equations (2.5)–(2.11), establish the absolute convergence of the odd-prime factor in \(\Re s>\log 2/\log 3\); since the cancelling \(p^{-s}\) term is zero, the other prime factors of the absolute series have summable \(O(p^{-2\sigma})\) tails in that range. Their equations (2.31) and Proposition 2.3, equation (2.15), give the concrete bound for the coefficients \(g(d)\) of \(G\):
\[
\sum_{d\ge1}|g(d)|d^{-22/25}
\le(1-2^{-22/25})^{-2}\cdot5.4772<35 .
\tag{10}
\]
The last inequality follows from \(2^{-22/25}<3/5\), because \(22/25>3/4\) and \(2^{3/4}>5/3\) by taking fourth powers; thus the bound is \(5.4772\cdot25/4<35\). We use (9)–(10) as prior inputs, not new analytic factorization results. This also explicitly accounts for the \(p=3\) absolute-series restriction and the absence of any \(p=2\) singularity in the odd part.

A second prior input is E. S. Lee and N. Leong, *New explicit bounds for Mertens function and the reciprocal of the Riemann zeta-function*, arXiv:2208.06141v4, https://arxiv.org/pdf/2208.06141v4, Theorem 1.1 and the first row of Table 1. They establish a bound \(0.4188\,x\exp(-0.1148\sqrt{\log x})\) for \(x\ge\exp(363.11)\). The weaker bound
\[
|M(x)|\le10x\exp(-\sqrt{\log x}/10)\qquad(x\ge1)
\tag{11}
\]
therefore holds throughout: above the threshold it weakens both constants, and below the threshold it follows from \(|M(x)|\le x\) and \(10\exp(-\sqrt{363.11}/10)>1\). Here \(M(x)=\sum_{n\le x}\mu(n)\).

For \(\mu_2=\mu*\mu\), let \(M_2(x)=\sum_{n\le x}\mu_2(n)\). The exact Dirichlet hyperbola formula is
\[
M_2(x)=2\sum_{d\le\sqrt x}\mu(d)M(x/d)-M(\sqrt x)^2 .
\tag{12}
\]
This counts ordered pairs with product at most \(x\) by selecting the coordinates at most \(\sqrt x\), subtracting their overlap. The argument applies for real \(x\ge1\). Using (11), \(\sum_{d\le\sqrt x}1/d\le1+\tfrac12\log x\), and \(x/d\ge\sqrt x\), we obtain
\[
|M_2(x)|\le120 x(1+\log x)e^{-\sqrt{\log x}/15}.
\tag{13}
\]
For the first term the denominator \(10\sqrt2<15\) in the exponent suffices, and for the second the exponent is even stronger. We also have the elementary bound \(|M_2(x)|\le x(1+\log x)\) by counting all ordered pairs.

By (9), uniqueness of the absolutely convergent Dirichlet series in \(\Re s>1\) gives the exact coefficient convolution and hence \(U(x)=\sum_{d\le x}g(d)M_2(x/d)\). Split the sum at \(d=\sqrt x\). For the smaller divisors use (13), \(\log(x/d)\ge\tfrac12\log x\), \(15\sqrt2<22\), and \(\sum |g(d)|/d<35\). For the larger divisors use the elementary bound and (10); indeed \(d^{-1}\le d^{-22/25}x^{-3/50}\) there. Thus
\[
|U(x)|\le35x(1+\log x)\left(120e^{-\sqrt{\log x}/22}+x^{-3/50}\right).
\tag{14}
\]
Writing \(z=\sqrt{\log x}\ge0\), the quadratic \(z/22-3z^2/50\) is at most \(50/(12\cdot22^2)<1/2\). It follows that \(x^{-3/50}\le 2e^{-\sqrt{\log x}/22}\). We conclude the explicit bound
\[
\boxed{|U(x)|\le4300x(1+\log x)e^{-\sqrt{\log x}/22}\quad(x\ge1).}
\tag{15}
\]
This bound is far from numerically optimal. The source's own Proposition 2.10, equation (2.40), already gives \(|U(x)|\le3541.86x/(\log x)^{1.35}\) for \(x\ge e^{1000}\). That also suffices for the convergence and computability below. We supply (15) only to make the elementary improvement in the effective decay and the exact constants transparent.

## 3. Uniform convergence at the critical parameter

For each shell of odd integers \(2^k<m\le2^{k+1}\), the quantity \(\lceil\log_2(m/t)\rceil\) is \(k\) for \(m\le2^kt\), and \(k+1\) otherwise. Its contribution to the phase numerator in (3) is exactly (2), because
\[
(-2^{-1})^{D_t(m)}
=(-2)^{\Omega(m)-\lceil\log_2(m/t)\rceil}.
\tag{16}
\]
The integer \(m=1\) is the separate constant term.

From (15) each of the four contributions in (2), in absolute value, is bounded by the appropriate scale times \(4300(k+2)e^{-\sqrt{k}/30}\); we have used \(1+(k+1)\log2\le k+2\) and \(\sqrt{\log2}/22>1/30\), which follows already from \(\log2>3/5\). More explicitly for all \(1\le t<2\), \(2^k\le2^kt\le2^{k+1}\), so the factors from the endpoint ratios are \(t,1,1,t/2\), whose sum is at most \(5\). Thus
\[
\|C_k\|_\infty\le21500(k+2)e^{-\sqrt{k}/30}.
\tag{17}
\]
The series of these bounds is convergent by the integral test. Consequently the series in (3) converges uniformly and absolutely in the shell norm. Every individual \(C_k\) has finitely many jumps and is right-continuous with left limits. These properties pass to uniform limits; multiplying by \(1/t\) preserves them.

To relate to \(W\), write \(x=2^Nt\). The geometric odd-part decomposition gives the exact identity
\[
\frac{W(x)}{(-1)^N x}=
\frac{U(x)}{3(-1)^Nx}
+\frac{2}{3t}\sum_{\substack{m\le x\\m\ {\rm odd}}}(-2^{-1})^{D_t(m)}.
\tag{18}
\]
The finite sum contains \(m=1\), every complete shell \(k<N\), and only the initial part \(2^N<m\le x\) of shell \(N\). Its latter initial part is \((-2)^{-N}[U(x)-U(2^N)]\) and is bounded by \(12900(N+2)e^{-\sqrt N/30}\) by (15). The first term of (18) is uniformly \(o(1)\) by (15). Equations (17)–(18) prove (4), including uniformity up to the open endpoint \(t=2\). They also give an explicit uniform error bound: let \(R_N=21500\sum_{k\ge N}(k+2)e^{-\sqrt{k}/30}\); then the error in (4) is at most \(R_N\) plus \(12900(N+2)e^{-\sqrt N/30}\) and \(4300(N+2)e^{-\sqrt N/30}/3\). Any overestimation here is harmless. Each bound is effective.

Taking the supremum in \(t\) gives the upper comparison in (5), whereas fixing any phase \(t\) and letting \(N\to\infty\) yields the reverse comparison. In particular no absolute convergence of the odd-part series over individual \(m\) is needed to make this conclusion.

## 4. Explicit rational enclosures for \(\alpha\)

For an integer \(K\ge1\), truncate after the shells \(0,\ldots,K-1\), i.e. to \(m\le2^K\) odd, and set
\[
F_K(t)=\frac{2}{3t}\sum_{\substack{m\le2^K\\m\ {\rm odd}}}(-2^{-1})^{D_t(m)}.
\tag{19}
\]
By (17), \(\|F_K-F\|_\infty\le R_K\). To evaluate
\[
\alpha_K=\sup_{1\le t<2}|F_K(t)|
\tag{20}
\]
exactly, list all odd integers through \(2^K\), factor them (by any finite method), and compute the rational breakpoints \(m/2^{\lfloor\log_2 m\rfloor}\) of the individual terms, together with the initial phase 1. The finite numerator is constant on each successive half-open interval, including its left endpoint, by the ceiling definition, and \(1/t\) decreases there. Thus (20) is the maximum of finitely many rational values at the left endpoints. It is a finite exact rational computation, not a supremum search over unknown real phases.

For a completely rational convergence modulus choose \(K=J^2\) with integer \(J\ge1\). Grouping the remaining \(k\)'s into square blocks \(j^2\le k<(j+1)^2\), and using \(e^{-1/30}\le30/31\), gives
\[
 R_{J^2}\le
 21500 \sum_{j\ge J}(2j+1)((j+1)^2+1)(30/31)^j
 =:E_J .
\tag{21}
\]
The polynomial-times-geometric sum on the right is an exact rational function of \(J\) and \((30/31)^J\), which can be computed by differentiating a geometric series up to order three or expanding \(j=J+\ell\). In either form \(E_J\to0\) as \(J\to\infty\). We obtain the certified enclosure
\[
|\alpha-\alpha_{J^2}|\le E_J .
\tag{22}
\]
Given any positive rational tolerance \(\epsilon\), increase \(J\) until \(2E_J<\epsilon\), then compute (20) and return \([\max(0,\alpha_{J^2}-E_J),\alpha_{J^2}+E_J]\). This is a terminating arithmetic algorithm with interval width less than \(\epsilon\). It proves computability of the precise real number in (1) even though the stated leading bounds make the algorithm impractically large. In particular (22) does not by itself establish that this number is smaller than 1.

## 5. Exact Fourier spectrum and distribution

Define \(f(u)=(-1)^{\lfloor u\rfloor}2^{-\{u\}}\) for real \(u\), where \(\{u\}=u-\lfloor u\rfloor\). This is period two and changes sign under translation by one. For \(y=N+\log_2 t\) with \(N\) integer and \(1\le t<2\), an elementary rearrangement of the floor identity in (16) gives
\[
(-1)^N F_K(t)=
\frac23\sum_{\substack{m\le2^K\\m\ {\rm odd}}}
\frac{(-2)^{\Omega(m)}}{m}\,f(y-\log_2m).
\tag{23}
\]
Indeed \(\lfloor y-\log_2m\rfloor=N-\lceil\log_2(m/t)\rceil\), and the sign and power of two in each term match. This finite identity is valid for every real \(y\), including jump endpoints. By the uniform convergence proved above, the right side converges uniformly on the period to \(P(y)\), and hence \(P\) is bounded and right-continuous with left limits. The normalized sum's approximation by \(P(\log_2x)\) follows from (4).

With the stated Fourier convention,
\[
\widehat f(n)=
\begin{cases}0&n\ {\rm even},\\
\displaystyle\int_0^12^{-u}e^{-i\pi n u}\,du
=\dfrac{3/2}{\log2+i\pi n}&n\ {\rm odd}.
\end{cases}
\tag{24}
\]
The even case vanishes because the second unit interval cancels the first. The coefficient of the translate \(f(y-\log_2m)\) is \(e^{-i\pi n\log_2m}\widehat f(n)\). Thus for odd \(n\) the \(K\)-th partial profile has coefficient
\[
\frac{1}{\log2+i\pi n}
\sum_{\substack{m\le2^K\\m\ {\rm odd}}}
(-2)^{\Omega(m)}m^{-1-i\pi n/\log2}.
\tag{25}
\]
The bound (15) implies ordinary convergence of this Dirichlet series by summation by parts: \(U(x)x^{-s}\to0\), and the tail integral \(\int_1^\infty |U(x)|x^{-2}\,dx\) is finite. The same majorant is uniform for \(s\) in a compact set with \(\Re s\ge1\), so the values approached from \(\Re s>1\) agree by dominated convergence. Equation (9) then identifies the sum with \(H(1+i\pi n/\log2)\), because the zeta function has no zeros on \(\Re s=1\); at \(s=1\) its reciprocal has a zero, not a singularity. Taking Fourier coefficients of the uniform limit (23) proves (8).

Finally the right-continuous regulated function \(P\) is Riemann integrable on the period, and \(W(x)/x\) is uniformly close to \(P(\log_2x)\) at large \(x\). For any continuous bounded test function \(\phi:\mathbb R\to\mathbb R\), uniform continuity on their bounded range and the log-coordinate change give
\[
\lim_{X\to\infty}\frac1{\log X}\int_1^X
\phi(W(x)/x)\frac{dx}{x}
=\frac12\int_0^2\phi(P(y))\,dy .
\tag{26}
\]
Indeed \(y=\log_2x\) turns the expression into the Cesàro average over a growing interval; bounded early ranges vanish, and each complete length-two period has the same integral. There are at most two units remaining at the right endpoint, producing a vanishing normalized error. Equation (26) also holds with each ordinary or absolute power as test function, since the approximating and limiting variables are uniformly bounded. The sign relation \(P(y+1)=-P(y)\) proves symmetry of the limit law. This is a logarithmic limiting distribution claim only, not an unqualified natural-density limit for the signed arithmetic sum.

The elementary Fourier identification (8) supplies the amplitudes of the period-two oscillations suggested by the boundary-line poles in the source's (5.3), while the uniform dyadic-shell convergence handles the jump discontinuities directly without a formal contour-residue inversion.

## 6. Boundaries

This note establishes an exact effective representation of the critical limit superior and the full periodic profile. The cited JLT factorization, odd-sum cancellation and the Lee–Leong Mertens estimates are prior; the new step is the uniform dyadic-shell profile and its exact rational supremum algorithm at the absolute-convergence endpoint, together with explicit Fourier coefficients and logarithmic limiting law. We do not report a numerical enclosure that distinguishes \(\alpha\) from 1. The elementary convergence majorants are too coarse for that purpose at feasible cutoffs, and a much sharper effective tail or a different analytic argument would be required. Sun's original eventual inequality, the explicit threshold \(x\ge3078\) in the source Conjecture 1.1, and the remaining low-parameter part of generalized Conjecture 1.4 are not settled here.
