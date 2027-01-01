# Self-information large deviations for permutation order and the exact two-sided Shannon–Rényi crossover

Blake Stone — January 1, 2027

## Abstract

We prove that the self-information \(I_n=-\log\Pr(O_n=m)|_{m=O_n}\) of the order \(O_n\) of a uniform random permutation is exponentially equivalent to its log order and its log cycle-length product at scale \((\log n)^2\) and speed \(\log n\). This transfers the classical log-order large-deviation framework to the distinct information variable, with an exact joint logarithmic moment formula with the cycle count. In particular, if \(q_n\) approaches one from either side and \((1-q_n)\log n\to c\in\mathbb R\), then
\[
 \frac{H_{q_n}(O_n)}{(\log n)^2}
       \longrightarrow
 \begin{cases}(e^c-1-c)/c^2,&c\ne0,\\[2pt]1/2,&c=0.\end{cases}
\]
This is a full two-sided moving-parameter transition, not an interchange of the fixed-parameter limit and the Shannon limit. The proof combines exact conditioned Poisson cycle counts, superpolynomial control of repeated large-prime factors and small-prime logarithmic mass, Beker's elementary witness-divisibility estimate, and a cycle-index moment calculation. It also determines the full large deviation principle for self-information, jointly with the number of cycles. The classical order LDP due to O'Connell and Beker's Shannon asymptotic are explicitly prior.

## 1. Theorem and source scope

Let \(\pi_n\) be a uniform random permutation in \(S_n\), let \(C_j\) be its number of cycles of length \(j\), and set
\[
 K_n=\sum_{j=1}^n C_j,\quad V_n=\sum_{j=1}^n C_j\log j,\quad
 O_n=\operatorname{lcm}\{j:C_j>0\}.
\]
Write \(p_n(m)=\Pr(O_n=m)\) and let
\[
                    I_n=-\log p_n(O_n).
\]
The latter is the self-information (surprisal) of the *order value*, not the order's numerical logarithm, nor the self-information of its full cycle type. All logs here are natural. For \(q>0,\ q\ne1\), let
\[
 P_q(n)=\sum_{m:p_n(m)>0}p_n(m)^q,\quad
 H_q(O_n)=\frac{\log P_q(n)}{1-q};
 \qquad H_1(O_n)=E I_n.
 \tag{1}
\]
Define the entire continuous functions
\[
 A(c)=\int_0^1e^{cu}\,du,\quad F(c)=A(c)-1,\quad
 \Phi(c)=
 \begin{cases}F(c)/c=(e^c-1-c)/c^2,&c\ne0,\\1/2,&c=0.\end{cases}
 \tag{2}
\]

**Theorem 1.** For every \(\varepsilon>0\) and \(D>0\),
\[
 \Pr\left(
 \max\{|I_n-V_n|,\ |\log O_n-V_n|\}>
                  \varepsilon(\log n)^2\right)=O_{\varepsilon,D}(n^{-D}).
 \tag{3}
\]
In particular the three variables divided by \((\log n)^2\) are exponentially equivalent at speed \(\log n\). For every fixed real \(s,c\),
\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\frac1{\log n}
  \log E\exp\!\left(sK_n+\frac{cI_n}{\log n}\right)
 =e^s A(c)-1 .}
 \tag{4}
\]
The same log moment formula holds with \(I_n\) replaced by \(\log O_n\) or \(V_n\).

Consequently for every sequence \(q_n>0\) with \((1-q_n)\log n\to c\in\mathbb R\),
\[
 \boxed{\displaystyle
              \frac{H_{q_n}(O_n)}{(\log n)^2}\longrightarrow\Phi(c).}
 \tag{5}
\]
This includes \(q_n=1\) identically or on any subsequence, and approach from both sides. The convergence is uniform in the sense that if \((1-q_n)\log n\) remains in any fixed compact interval of \(\mathbb R\), then
\[
 H_{q_n}(O_n)/(\log n)^2
       =\Phi((1-q_n)\log n)+o(1)
\]
uniformly in the parameters on that interval.

**Theorem 2 (information LDP).** The pair
\[
  \left(K_n/\log n,\ I_n/(\log n)^2\right)
\]
satisfies a full large deviation principle with speed \(\log n\) and good convex rate
\[
 \mathcal J(k,x)=\sup_{s,c\in\mathbb R}
             \{sk+cx-e^s A(c)+1\}.
 \tag{6}
\]
If \(k>0\), this is equivalently
\[
 \mathcal J(k,x)=k\log k-k+1+k\,\mathcal U^*(x/k),\qquad
 \mathcal U(c)=\log\int_0^1e^{cu}\,du,
 \tag{7}
\]
where \(\mathcal U^*\) denotes the Legendre transform. At \((k,x)=(0,0)\) the rate is one; if \(k<0\), or if \(k=0,x\ne0\), it is infinite. For \(k>0\), the rate is finite precisely for \(0<x<k\). The marginal rate for the self-information alone is \(F^*(x)\), the Legendre transform of \(F\). In particular its unique zero is at \(x=1/2\) and its value at \(x=0\) is one. The joint LDP can also include the two equivalent order/product variables: its rate is (6) on their diagonal equality and infinity off it.

The historical distinction matters. Neil O'Connell [O96] obtained the log-order LDP and a joint order/cycle-count version, using Feller coupling and exponential equivalence to independent Poisson log products. The present result concerns the distinct self-information of the distribution \(p_n\), including its full exponential moment asymptotic. We prove the needed normalization directly from the cycle index. Adrian Beker [B26] gives exact fixed-parameter order entropy asymptotics for \(1\le q\le\infty\), including Theorem 1.9, \(H_1(O_n)\sim(\log n)^2/2\). We explicitly credit that Shannon case. The fixed-\(q\) results do not by themselves give the two-sided moving-parameter window (5). We use Beker's actual Lemma 2.15 (p.8) in a different way, and give its short argument below.

## 2. Exact cycle facts

For a cycle type \((a_1,\ldots,a_n)\) satisfying \(\sum ja_j=n\), the uniform permutation probability is
\[
                     \prod_{j=1}^n\frac1{j^{a_j}a_j!}.
 \tag{8}
\]
This follows by ordering all \(n\) elements, dividing by cyclic rotations within each cycle and by relabelings of the cycles of each same length. It implies the two exact facts used below.

First, independent Poisson variables \(Z_j\) of means \(1/j\) for \(1\le j\le n\), conditioned on \(\sum_{j=1}^n j Z_j=n\), have the law of the uniform permutation cycle counts. The unconditional Poisson probability of a specific vector is \(e^{-H_n}\prod j^{-a_j}/a_j!\), where \(H_n=\sum_{j\le n}1/j\). Summing (8) over all cycle types gives one, so the conditioning event has probability \(e^{-H_n}\), exactly. Thus any event concerning the independent Poisson variables with superpolynomially small probability is still superpolynomially unlikely after conditioning, since \(e^{H_n}=O(n)\).

Second, the cycle count has generating function
\[
 E z^{K_n}=\prod_{j=1}^n\left(1+\frac{z-1}{j}\right)\qquad(z>0).
 \tag{9}
\]
For example the cycle index gives the coefficient of \(\exp(z\sum_{j\ge1}u^j/j)=(1-u)^{-z}\) at \(u^n\), yielding (9). In particular for \(z\ge1\), \(E z^{K_n}\le e^{(z-1)H_n}\). For every \(D\) one can choose a sufficiently large fixed \(K_0\) such that \(\Pr(K_n>K_0\log n)=O_D(n^{-D})\), via Markov with any fixed \(z>1\). For the much larger cutoff \(L_n=\lceil(\log n)^2\rceil\), using \(z=\log n\) gives
\[
 \Pr(K_n>L_n)\le \exp[-(\log n)^2\log\log n+O((\log n)^2)] .
 \tag{10}
\]
This cutoff controls errors at individual order probabilities even when their logarithms have order \((\log n)^2\).

We also use the following Beker witness-divisibility bound, explicitly credited as [B26, Lemma 2.15]:
\[
 \Pr(K_n=\ell,\ d\mid O_n)\le \ell^{\omega(d)}/d
       \qquad(\ell,d\ge1).
 \tag{11}
\]
Here \(\omega(d)\) is the number of distinct prime factors. For completeness, reveal the cycle containing the least remaining point, remove it, and continue. Conditional on the remaining set size \(r>0\), the next length is uniform in \(\{1,\dots,r\}\); the remaining permutation is again uniform. This follows from exactly \((r-1)!\) permutations having the chosen point in a cycle of any prescribed length \(j\in[1,r]\). If the maximal prime powers of \(d\) are \(p_i^{a_i}\), the event in (11) requires an assignment of each of them to a witness position among the \(\ell\) revealed cycles. There are \(\ell^{\omega(d)}\) assignments. For a fixed assignment let \(d_j\) be the product of the powers assigned to cycle \(j\), with empty product one; then \(\prod_jd_j=d\). At each step, conditional on the past and a positive remainder, the probability of a positive cycle length divisible by \(d_j\) is at most \(1/d_j\). If the remainder is already zero the required positive-length event is impossible. Iterating conditional bounds and disregarding the additional stop-at-\(\ell\) requirement proves probability at most \(1/d\) per assignment. The union bound gives (11). The proof is included to preserve the precise quantifiers and to make the subsequent use self-contained.

## 3. Superpolynomial control of the log-order loss

We prove a slightly stronger version of the standard log-product versus log-order comparison that will also allow the information bound via (11). Fix any constant \(B>3\), let \(y=(\log n)^B\), and for an integer \(m\ge1\) denote its large-prime part by
\[
 m_{>y}=\prod_{\substack{p>y\\p\text{ prime}}}p^{v_p(m)}
\]
(the empty product is one). We claim that for every \(\varepsilon>0\) and \(D>0\),
\[
 \Pr\big(V_n-\log (O_n)_{>y}>\varepsilon(\log n)^2\big)
                         =O_{\varepsilon,D,B}(n^{-D}).
 \tag{12}
\]
Since the difference is nonnegative and \((O_n)_{>y}\le O_n\le e^{V_n}\), this implies the corresponding log-order bound.

Work first with the independent \(Z_j\)'s before the conditioning of Section 2. Their total number \(K=\sum_j Z_j\) is Poisson with mean \(H_n\). Conditional on \(K=k\), the lengths of the \(k\) cycles in an arbitrary uniform order are iid random variables \(J_1,\dots,J_k\) with
\[
                \Pr(J_i=j)=1/(j H_n),\quad1\le j\le n.
 \tag{13}
\]
This is the elementary conditional multinomial law of independent Poisson counts, valid whether or not lengths coincide. For every prime power \(p^a\le n\),
\[
 \Pr(p^a\mid J_i)=\frac{H_{\lfloor n/p^a\rfloor}}{p^a H_n}
                        \le 1/p^a .
 \tag{14}
\]
For any prescribed probability exponent \(D\), we may discard \(K>K_0\log n\) with probability \(O(n^{-D-2})\) by choosing \(K_0\) large enough using the Poisson exponential moment. In the next estimates condition on \(k\le K_0\log n\), uniformly over such \(k\).

Consider, first, the small-prime contribution to the log product:
\[
 S_{\rm small}=\sum_{i=1}^k \log\!\prod_{p\le y}p^{v_p(J_i)}.
\]
The independent summands divided by \(\log n\) lie in \([0,1]\). By (14), the expected value of each unscaled summand is at most
\[
 \sum_{p\le y}\sum_{a\ge1}\frac{\log p}{p^a}
     =\sum_{p\le y}\frac{\log p}{p-1}
     \le\sum_{j=2}^{\lfloor y\rfloor}\frac{\log j}{j-1}
     =O((\log y)^2).
 \tag{15}
\]
Even the crude all-integer bound on the right is sufficient; no prime number theorem is necessary in this argument. For a random variable \(U\in[0,1]\), convexity gives \(E e^{sU}\le1+(e^s-1)EU\). Take \(s=\tfrac12\log\log n\), apply this to the normalized summands, and use Markov's inequality. For any \(\xi>0\),
\[
 \begin{split}
 \Pr(S_{\rm small}>\xi(\log n)^2\mid K=k)
 &\le \exp\left[
   -s\xi\log n
   +O\left(k(e^s-1)\frac{(\log y)^2}{\log n}\right)\right]\\
 &\le \exp[-\tfrac12\xi\log n\log\log n
                  +O_{B,K_0}(\sqrt{\log n}(\log\log n)^2)]
      =n^{-\omega(1)} .
 \end{split}
 \tag{16}
\]
Here \(n^{-\omega(1)}\) means decay faster than any fixed inverse power, uniformly in \(k\le K_0\log n\).

Next consider the logarithmic loss from repeated prime factors \(p>y\) when taking the lcm instead of the product. Call a cycle \(J_i\) bad if it shares any prime \(p>y\) with an earlier cycle. Given all earlier lengths, their total number of distinct primes above \(y\) is at most
\[
 (i-1)\log n/\log y\le K_0(\log n)^2/\log y.
\]
By (14) and the union bound, the conditional probability of this bad event is at most
\[
 u_n=K_0(\log n)^2/(y\log y) =O((\log n)^{2-B}).
 \tag{17}
\]
For any fixed collection of \(l\) distinct indices, the probability that all their bad events occur is at most \(u_n^l\), by iterative conditioning in their temporal order. Thus for \(l=\lceil\xi\log n\rceil\) the probability at least \(l\) cycles are bad is at most
\[
 \binom{k}{l}u_n^l\le 2^{K_0\log n}u_n^l
                  =n^{-\omega(1)}
 \tag{18}
\]
if \(l\le k\), and zero otherwise. At each added cycle, the log product minus log lcm increments from the large-prime factors by
\(\sum_{p>y} \min\{v_p(J_i),\max_{h<i}v_p(J_h)\}\log p\). This increment is zero for a nonbad cycle and at most \(\log n\) otherwise. Therefore (18) bounds the probability that the large-prime repeated-factor loss exceeds \(\xi(\log n)^2+O(\log n)\).

The total difference between log product and log large-prime lcm is exactly the sum of the entire small-prime contribution and this repeated large-prime loss. Take sufficiently small \(\xi>0\) in (16),(18), include the discarded Poisson count tail, and obtain \(O(n^{-D-2})\) for arbitrary \(D\). Conditioning on \(\sum jZ_j=n\) costs \(e^{H_n}=O(n)\) and gives (12) (choose an extra power if necessary). This proof independently supplies the strong probability statement in the needed form, and explicitly uses exactly the original permutation law after conditioning.

## 4. Exponential equivalence of order surprisal and log product

The upper bound on the information is immediate from (8): the probability of the realized order is at least the probability of the realized full cycle type. Thus
\[
        0\le I_n\le V_n+\sum_j\log(C_j!)
                         \le V_n+K_n\log K_n .
 \tag{19}
\]
For any target \(D\), by (9) we may fix \(K_0\) so that \(K_n\le K_0\log n\) except on an event \(O(n^{-D})\). On this good event the extra term in (19) is \(O_{K_0}(\log n\log\log n)=o((\log n)^2)\). This proves the required upper deviation control, and also gives the universal deterministic bound \(I_n\le2K_n\log n\) because \(V_n\le K_n\log n\) and \(K_n\le n\).

For the matching lower estimate, take \(y=(\log n)^B\) with \(B>3\), to be chosen larger if necessary. Let \(d=m_{>y}\) for any attained order \(m\). Since every prime factor of \(d\) exceeds \(y\),
\[
                    \omega(d)\le\log d/\log y.
\]
For \(d=1\) both sides are zero, and the ensuing estimates still apply. Use (11) for \(\ell\le L_n=\lceil(\log n)^2\rceil\) and (10) for the tail of the number of cycles:
\[
 \begin{split}
 p_n(m)
 &\le \Pr(d\mid O_n,\ K_n\le L_n)+\Pr(K_n>L_n)\\
 &\le L_n d^{-1+\rho_n}
       +\exp[-(\log n)^2\log\log n+O((\log n)^2)],
       \qquad \rho_n=\frac{\log L_n}{\log y}\to\frac2B .
 \end{split}
 \tag{20}
\]
The event used here is divisibility by \(d\), not exact equality with \(m\); the inequality thus remains valid for every order.

Now restrict to \(K_n\le K_0\log n\) as above. Then for \(m=O_n\), \(\log d\le V_n\le K_0(\log n)^2\). The first term of (20) is at least \(e^{-K_0(\log n)^2}\) for all sufficiently large \(n\), whereas the second term is smaller than this by a factor tending to zero, uniformly in such \(d\). Consequently for this order
\[
 \begin{split}
 I_n
 &\ge (1-\rho_n)\log (O_n)_{>y}-\log(2L_n)\\
 &\ge V_n-\left[V_n-\log(O_n)_{>y}\right]
              -\rho_n V_n-\log(2L_n).
 \end{split}
 \tag{21}
\]
Choose \(K_0\) first according to the desired probability exponent, and then \(B\) so large that \(\rho_n K_0\le\varepsilon/3\) for large \(n\). The difference in square brackets in (21) is at most \((\varepsilon/3)(\log n)^2\) except on a superpolynomially unlikely event, by (12); here \(B\) is now fixed. The last term is \(o((\log n)^2)\). Combining with (19) proves \(\Pr(|I_n-V_n|>\varepsilon(\log n)^2)=O(n^{-D})\). The same estimate for \(|\log O_n-V_n|\) follows from (12). Because \(\varepsilon,D\) were arbitrary, (3) follows. The constants used in the probability estimates are allowed to depend on both parameters; the order of choosing \(K_0\) and then \(B\) is important.

## 5. Exact log moment of cycle product and count

This calculation is elementary and makes the normalization of the log large-deviation speed explicit. Fix real \(s,c\), let \(z=e^s>0\) and \(a=c/\log n\). For this \(n\), hold \(a\) fixed and consider the coefficients
\[
 M_j=[u^j]\exp\left(z\sum_{\ell\ge1}\ell^{a-1}u^\ell\right),
       \qquad j\ge0.
\]
By (8) they are nonnegative and
\[
                 M_n=E\exp(sK_n+cV_n/\log n).
 \tag{22}
\]
Differentiating the formal series gives
\[
                     nM_n=z\sum_{\ell=1}^n \ell^a M_{n-\ell}.
 \tag{23}
\]
For \(1\le\ell\le n\), \(e^{-|c|}\le\ell^a\le e^{|c|}\). On setting \(u=e^{-1/n}\), the positive coefficients bound \(\sum_{j<n}M_j\le e\sum_{j\ge0}u^j M_j\). Thus (23) gives
\[
 M_n\le \frac{ze^{|c|+1}}n
         \exp\left(z\sum_{\ell\ge1}\ell^{a-1}e^{-\ell/n}\right).
 \tag{24}
\]
The sum in the exponential is \(A(c)\log n+O_c(1)\). Indeed up to \(n\), replacing the exponential by one incurs at most \(e^{|c|}\sum_{\ell\le n}1/n=O_c(1)\). Beyond \(n\), write \(\ell^a=n^a(\ell/n)^a\) and use \(|a|\le |c|\) eventually; the exponential decay on bands of width \(n\) bounds this tail by \(O_c(1)\). Finally \(\sum_{\ell\le n}\ell^{a-1}\) differs by \(O_c(1)\) from its integral from 1 to \(n\), by eventual monotonicity (\(a<1\)), and the integral equals \(\log n\int_0^1 e^{cv}\,dv\). This proves the claimed estimate and yields
\[
 \limsup_{n\to\infty}\frac{\log M_n}{\log n}\le z A(c)-1.
 \tag{25}
\]

For the lower bound take \(b=\lfloor n/(\log n)^2\rfloor\), and restrict the generating series to lengths \(\ell\le b\). Its total mass evaluated at \(u=1\) is
\[
 \exp\left(z\sum_{\ell\le b}\ell^{a-1}\right).
\]
The normalized coefficients are the law of the total length of independent Poisson counts with means \(z\ell^{a-1}\) for \(\ell\le b\). Their expected total length is \(\sum_{\ell\le b}z\ell^a=O_{s,c}(b)=o(n)\). Hence by Markov the sum of restricted coefficients at total length at most \(\lfloor n/2\rfloor\) is \((1-o(1))\exp(z\sum_{\ell\le b}\ell^{a-1})\). The full coefficients \(M_j\) dominate the restricted ones termwise. Also \(\sum_{\ell\le b}\ell^{a-1}=A(c)\log n+O_c(\log\log n)\), by the preceding integral calculation and removing the interval from \(b\) to \(n\). Applying the lower estimate \(\ell^a\ge e^{-|c|}\) in (23) gives
\[
 M_n\ge \frac{ze^{-|c|}}n\sum_{j\le\lfloor n/2\rfloor}M_j
     \ge \frac{ze^{-|c|}}n(1-o(1))
              \exp[zA(c)\log n+O_{s,c}(\log\log n)].
 \tag{26}
\]
Combining (25)–(26) proves
\[
 \lim_{n\to\infty}\frac1{\log n}\log E e^{sK_n+cV_n/\log n}
                     = e^s A(c)-1 .
 \tag{27}
\]
This is the normalization we need; the log product is exactly the sum of logarithms of cycle lengths, with no extra factor of two.

## 6. Transfer of moments, critical entropy, and large deviations

Exponential equivalence alone is not always sufficient to transfer unbounded exponential moments. Here (19) gives a simple uniform tail device. Deterministically \(V_n,\log O_n,I_n\) all lie in \([0,2K_n\log n]\). For each fixed \(s,c\), their exponentials in (4) are therefore bounded by \(e^{(|s|+2|c|)K_n}\). The square of this bound has polynomially growing expectation by (9).

Fix \(\varepsilon>0\). On the good event in (3), the exponential integrands with \(I_n\) and \(V_n\) differ by at most the multiplicative factor \(n^{|c|\varepsilon}\) in either direction. On the bad event their expectations are smaller than any prescribed negative power of \(n\), by Cauchy–Schwarz, (9), and the arbitrarily large inverse-power probability in (3). This also holds for \(\log O_n\). In detail, choose the exponent \(D\) in (3) greater than twice the desired error exponent plus the polynomial exponent from \(E e^{2(|s|+2|c|)K_n}\). The expectations of the removed bad portions are then \(O(n^{-A_0})\) for arbitrarily large fixed \(A_0\). The product moment in (27) has a finite fixed logarithmic exponent, so choose \(A_0\) still larger to make these errors negligible relative to it. Comparing good portions and taking logarithms, the limsup and liminf for \(I_n\) differ from \(e^s A(c)-1\) by at most \(|c|\varepsilon\). Send \(\varepsilon\downarrow0\). This proves (4) and its log-order version. It does not assume that conditioning on a rare event leaves the usual cycle law unchanged.

For fixed real \(c\ne0\), take \(q_n=1-c/\log n\), which is positive for sufficiently large \(n\). Exactly
\[
 P_{1-c/\log n}(n)=E e^{cI_n/\log n}.
\]
Equation (4) with \(s=0\) and (1) therefore give
\[
 H_{1-c/\log n}(O_n)/(\log n)^2\longrightarrow F(c)/c.
\]
To treat moving \(c_n=(1-q_n)\log n\to c\) and the endpoint \(c=0\), use monotonicity of Rényi entropy in \(q>0\), including its continuous Shannon value at one. For completeness this follows from the convexity in \(q\) of \(\log\sum_m p_n(m)^q\): its divided difference from \(q=1\) is nondecreasing, and its negative is the entropy. For any \(\delta>0\) with \(c-\delta,c+\delta\ne0\), bracket \(q_n\) eventually between \(1-(c+\delta)/\log n\) and \(1-(c-\delta)/\log n\). Monotonicity sandwiches the normalized entropy between the fixed-\(c-\delta\) and fixed-\(c+\delta\) limits. Send \(\delta\downarrow0\), using the continuity of \(\Phi\) at every real \(c\), including \(\Phi(0)=1/2\) from its Taylor series. This gives (5) even at the exact Shannon parameter. The Shannon value is a rederivation of Beker's prior theorem, not a novelty assertion. Uniformity on compact windows follows by contradiction and taking a convergent subsequence of the bounded values \(c_n\). This avoids an unjustified exchange of a fixed-\(q\) limit with a varying parameter limit.

Finally apply the standard Gärtner–Ellis theorem to \((K_n/\log n,I_n/(\log n)^2)\) at speed \(\log n\), whose scaled cumulant is (4). The limiting cumulant \(e^s A(c)-1\) is finite and smooth on the whole \(\mathbb R^2\); exponential tightness follows from its finite exponential bounds in each coordinate. Thus the full LDP has good rate (6). For \(k>0\) optimize over \(s\), obtaining \(e^s=k/A(c)\), and then over \(c\) to get (7). The endpoint claims follow directly from the uniform \([0,1]\) log-mgf \(\mathcal U\): for \(k>0\) the Legendre transform is finite for \(0<x/k<1\) and infinite on and outside the two endpoints, since \(\mathcal U(c)=\log A(c)\sim-\log|c|\) as \(c\to-\infty\), and \(\sim c-\log c\) as \(c\to\infty\). At \(k=0\) send \(s\to-\infty\) in (6), giving rate one for \(x=0\) and infinity for \(x\ne0\). For \(k<0\) the same limit gives infinity. The self-information marginal follows by setting \(s=0\) in (4) and applying scalar Gärtner–Ellis; its unique minimum is \(F'(0)=1/2\) and \(F^*(0)=1\) because \(F(c)\downarrow-1\) as \(c\to-\infty\). The enlarged joint LDP follows by the exponential equivalence (3) and the usual exponential-equivalence principle, comparing \((K,I,\log O,V)\) to \((K,I,I,I)\) with the displayed normalizations. The log-order/product LDPs and their cycle-count versions are classical [O96]; the information version and the two-sided entropy window are the new assertions.

## 7. Prior scope and references

- [B26] Adrian Beker, *The Rényi entropy of the order of a random permutation*, arXiv:2605.15063v1 (May 2026), https://arxiv.org/pdf/2605.15063v1. Actual Lemma 2.15 on PDF p.8 states \(\Pr(c(\pi_n)=\ell,m\mid\operatorname{ord}(\pi_n))\le \ell^{\omega(m)}/m\); its simple reveal-and-assign proof is credited and reproduced in the precise form (11). Corollary 1.8 and Theorem 1.9 p.4 give the fixed \(q>1\) and Shannon asymptotics. The prior results are not claimed anew.
- [O96] Neil O'Connell, *A Large Deviation Principle for the Order of a Random Permutation*, HP Laboratories Bristol technical report HPL-BRIMS-96-18 (July 1996), https://shiftleft.com/mirrors/www.hpl.hp.com/techreports/96/HPL-BRIMS-96-18.pdf. Theorem 1, Lemmas 1–3 and Section 4 analyze log-order large deviations and the joint order/cycle-count problem via Feller coupling and exponential equivalence to independent Poisson log products. This is explicitly prior for log order; the distinct variable here is the surprisal under the order's probability mass function. We evaluate the log moment normalization directly in (22)–(27), rather than relying on a reported scaling convention.
- Richard Arratia and Simon Tavaré's classical permutation-cycle Poisson approximation and the Erdős–Turán log-order normal law, cited in O'Connell, are foundational prior. We use the exact finite conditional-Poisson identity from the cycle index instead of any approximate coupling.
- Blake Stone, *The Rényi entropy of permutation order below one: exact asymptotic and a prime-cofactor saddle*, January 1, 2027, [immutable manuscript](https://github.com/blakestone-x/math/blob/1d661126090e92289529113f08fdde4653c91c29/Probability/Beker-PermutationOrder-RenyiBelowOne-ExactPrimeCofactorSaddleAsymptotic-20270101/paper.md), and the Hartley moving-window companion, treat different parameters. The present proof does not assume those estimates uniformly near one, and is independent of their saddle proofs.
- Standard Gärtner–Ellis theorem and exponential-equivalence principle; e.g. A. Dembo and O. Zeitouni, *Large Deviations Techniques and Applications*, 2nd edition. They are used only after establishing the exact scaled cumulants and probability estimates.

The only novelty claim is the self-information exponential equivalence, its complete joint large-deviation/pressure statement, and the exact two-sided entropy interpolation in the moving Shannon window. The previously established log-order LDP, cycle-product pressure and Shannon entropy asymptotic are properly distinguished. Broad own-repository searches for Beker Shannon transition, near-Shannon permutation-order Rényi and information tilted cycle product found only unrelated entropy work and the already-existing fixed-order permutation collision and sub-Shannon manuscripts. Current external searches returned Beker's fixed-parameter entropy work and O'Connell's historical log-order deviations, not the moving self-information result. Independent raw/current scope review found no exact matching result beyond the credited antecedents.
