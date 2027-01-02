# An orthogonal Bernoulli kernel lower sieve for the actual Erdős–Selfridge minimum: exp(0.665 k)

Blake Stone — January 2, 2027.

## Abstract

Let \(g(k)>k+1\) be the least integer \(n\) such that no prime \(p\le k\) divides \(\binom nk\), the actual deterministic Erdős–Selfridge minimum. Their 1974 exponential upper bound has coefficient one. Recent Yang and Davis work improves on the historical lcm threshold, and our immediately preceding split-Bonferroni companion further proves an unconditional coefficient below 0.804. We strengthen this to
\[
                          g(k)\le\exp(0.665k)
\]
for every sufficiently large integer k. The limiting upper coefficient is at most \(1-\gamma-2\log\Gamma(3/2)=0.6643488\ldots\). A finite product-measure orthogonal kernel approximates the indicator of no bad events; squaring its normalization and multiplying by one minus the number of occurring events yields a pointwise lower polynomial with strictly positive auxiliary mean. Separate base-p digit layers reduce the main degree cost to asymptotically twice the lower-layer mean. Exact period estimates then transfer the auxiliary mean to a deterministic finite progression. This is not the conjectural upper scale \(\exp(O(k/\log k))\), an actual-minimum asymptotic, or first strict improvement on the historical coefficient one.

## 1. Statement and prior boundary

For integers \(k\ge1\), use the historical definition
\[
g(k)=\min\{n\in\mathbb Z:n>k+1,\quad
                 p\nmid\binom nk\text{ for every prime }p\le k\}.
\]
The restriction \(n>k+1\) is included. 

**Theorem 1.** Unconditionally,
\[
 \boxed{\limsup_{k\to\infty}\frac{\log g(k)}k
 \le 1-\sum_{j\ge1}\left(\frac1j-2\log\left(1+\frac1{2j}\right)\right)
 =1-\gamma-2\log\Gamma(3/2)<0.665.}                              \tag{1}
\]
This is an upper bound, not an equality assertion for the actual limiting exponential order.

The original Ecklund–Erdős–Selfridge article [EES, p.648 equation (8)] gives \(g(k)<k^2 L_kP_\ell\) for large k, where \(L_k=\operatorname{lcm}(1,\ldots,k)\), \(\ell=\lfloor6k/\log k\rfloor\), \(P_\ell=\prod_{p\le\ell}p\), yielding \(\exp((1+o(1))k)\) by PNT. The later Yang September 2026 eventual lcm improvement and Cinna Davis's directly checked actual lcm classification with exceptions \(\{2,3,6\}\) are explicitly prior. In particular Davis's modified lcm multiplier/CRT Bonferroni argument for the top band \(p>31k/32\) supplies a strict exponential improvement through its estimates; we claim neither first \(g<L_k\) nor the first strict coefficient below one. Our preceding [B] proves a stronger all-band split-digit upper bound with coefficient 0.803413..., hence eventual \(\exp(0.804 k)\). This paper replaces [B]'s Bonferroni approximation by a different lower polynomial and sharper degree cost. The finite product-space kernel and general square-sieve concept are classical tools; the new application is the exact split-modulus estimate giving (1).

## 2. Arithmetic setup imported from the split-digit proof

Fix \(0<\delta<1\), eventually set \(\delta=1/2\). Following [B, §§2–3], put \(Y=k^{2/3}\), and choose the omitted lower-digit set and fixed modulus
\[
 {\cal O}=\{p:Y<p\le k,\ p\text{ prime},\ \{k/p\}\le\delta\},
 \quad
 L_0=\prod_{p\le Y}p^{1+\lfloor\log_p k\rfloor}
              \prod_{\substack{Y<p\le k\\p\notin{\cal O}}}p.         \tag{2}
\]
Our actual candidate integers are \(n=k+L_0 t\) for \(t=1,\ldots,T\), with integer T chosen later. Since \(L_0>1\) eventually, every candidate is strictly larger than k+1.

By Lucas's digit criterion (equivalently Kummer's no-borrow rule), a prime p does not divide \(\binom nk\) iff every base-p digit of n is at least the corresponding digit of k. For \(p\le Y\) all relevant digits agree automatically by (2). For \(p>Y\), \(p^2>k\); the only possibly nonzero digits of k are \(a_0=k-p\lfloor k/p\rfloor\) and \(a_1=\lfloor k/p\rfloor\).

If \(p>Y\) is not omitted, p divides \(L_0\) exactly once, making the lower digit equal to \(a_0\). The upper digit of n is congruent to \(a_1+(L_0/p)t\bmod p\), so its bad event (digit below \(a_1\)) is periodic modulo p with fraction \(a_1/p\). If p is omitted, \(L_0\) is a unit modulo \(p^2\), so a complete uniform \(p^2\)-period of t makes the two n digits independent uniform. Their lower and upper bad events have fractions \(\{k/p\}\), \(a_1/p\) and individual periods p, \(p^2\) respectively. These are exactly independent on the **full** \(p^2\)-period, even though the periods overlap. CRT gives independent coordinates at distinct primes. Thus there are two families \({\cal L},{\cal U}\) of lower bad events at omitted primes and upper bad events at every prime p>Y, jointly independent under the full common CRT period
\[
   \prod_{\substack{Y<p\le k\\p\notin{\cal O}}}p
       \prod_{p\in{\cal O}}p^2.
\]
This auxiliary independence is exact; we do not assert it for the finite candidate interval.

Write \(B_{\cal L},B_{\cal U}\) for sums of bad-event probabilities, and N for the number of all events. Then
\[
 B_{\cal L}=\sum_{p\in{\cal O}}\{k/p\},\quad
 B_{\cal U}=\sum_{Y<p\le k}\frac{\lfloor k/p\rfloor}{p}
   \le k\sum_{j>Y}j^{-2}=O(k^{1/3}),\quad
 N\le2\pi(k)=O(k/\log k).                                      \tag{3}
\]
Each upper bad probability is at most \(k/Y^2=k^{-1/3}\), so every individual probability is at most \(\delta\) for sufficiently large k. Define
\[
 s(\delta)=\sum_{j\ge1}(1/j-1/(j+\delta)),\quad
 b(\delta)=\sum_{j\ge1}(\log(1+\delta/j)-\delta/(j+\delta)).
\]
The elementary PNT estimates from [B, §3], recalled here, give
\[
 B_{\cal L}=(b(\delta)+o(1))k/\log k,\qquad
 \log L_0=(1-s(\delta)+o(1))k.                                 \tag{4}
\]
Indeed upon scaling \(t=p/k\), the omitted condition is the union of the bands \(1/(j+\delta)\le t\le1/j\), up to measure-zero boundaries. On any fixed compact subinterval of \((0,1]\) there are finitely many bands; the weighted PNT gives their total log-weight as k times their total length, while the ordinary PNT replaces \(\{1/t\}\mathbf1_{\{1/t\}\le\delta}\) by its integral in the normalization \(k/\log k\). The j-th integral is \(\log(1+\delta/j)-\delta/(j+\delta)\). The omitted region \(t<a\) costs at most \((a+o(1))k\) in log-weight and \((a+o(1))k/\log k\) primes for fixed a, so send a down to zero after the k-limit. Extra log-weight for p≤Y from the powers in (2) is at most \(\pi(Y)\log k=o(k)\). This proves (4), with convergent positive series whose terms are \(O_\delta(j^{-2})\). Neither the prior density asymptotics nor the uniform-residue heuristic about actual g are used.

## 3. Exact finite Bernoulli product kernel

### 3.1. Orthogonality and the normalization

Let \({\cal A}\) be any finite collection of independent Bernoulli indicators \(X_i\) in the auxiliary model, with means \(b_i\in[0,\delta]\), \(q_i=1-b_i>0\), \(B=\sum b_i\), and all-zero probability \(P=\prod q_i\). For integer degree \(d\ge0\), define the real polynomial
\[
 K_d(x)=\sum_{\substack{S\subseteq{\cal A}\\|S|\le d}}
                          \prod_{i\in S}\frac{b_i-x_i}{q_i}.       \tag{5}
\]
If d exceeds the family size, this is the entire sum; the empty product equals one.

The centered factors satisfy
\[
 \mathbb E_{\rm per}(b_i-X_i)/q_i=0,\qquad
 \mathbb E_{\rm per}((b_i-X_i)/q_i)^2=b_i/q_i.
\]
For two unequal index subsets, a coordinate present in exactly one gives a centered factor independent of all the others, so the corresponding monomials in (5) are orthogonal. Thus
\[
   \mathbb E_{\rm per}K_d(X)^2
          =\sum_{|S|\le d}\prod_{i\in S} b_i/q_i=K_d(0)\ge1.      \tag{6}
\]
No division by \(b_i\) occurs, so zero probabilities cause no difficulty. Even an empty family has the same identities.

Let \(W_{\cal A}=\sum_{i\in{\cal A}}X_i\) and \(\tau=\mathbb P_{\rm per}(W_{\cal A}>d)\). Multiplying the last expression in (6) by \(P\) gives precisely the probability of at most d bad events:
\[
 P K_d(0)=\sum_{|S|\le d}\prod_{i\in S}b_i\prod_{i\notin S}q_i
                      =1-\tau.                                \tag{7}
\]
Normalize \(Q_d(x)=K_d(x)/K_d(0)\). Equations (6)–(7) then give
\[
 Q_d(0)=1,\qquad
 \mathbb E_{\rm per} Q_d(X)^2=P/(1-\tau),\qquad
 \mathbb E_{\rm per}(Q_d(X)^2\mathbf1_{\{X\ne0\}})
                      =P\tau/(1-\tau).                         \tag{8}
\]
This is the exact product-measure reproducing-kernel identity we need. Orthogonal kernels and classical square sieve weights are established mechanisms; (5)–(8) are included to derive the exact useful truncation normalization without an imported generalized sieve formula.

### 3.2. Two-degree truncation and a valid lower polynomial

Fix \(\alpha>0\) and put \(\lambda=\log(1+\alpha)>0\). Apply this kernel separately to \({\cal L},{\cal U}\), choosing
\[
 d_{\cal A}=\left\lceil(1+\alpha)B_{\cal A}
                          +4\log k/\lambda\right\rceil
                    \quad({\cal A}={\cal L},{\cal U}).           \tag{9}
\]
The extra log slack handles even bounded or zero mean families. In the auxiliary exact product measure, exponential Markov gives
\[
\begin{aligned}
 \tau_{\cal A}&\le e^{-\lambda d_{\cal A}}
                 \prod_{i\in{\cal A}}(1+b_i(e^\lambda-1))\\
          &\le \exp(-\lambda d_{\cal A}+\alpha B_{\cal A})
           \le k^{-4},                                       \tag{10}
\end{aligned}
\]
since \((1+\alpha)\log(1+\alpha)>\alpha\). This includes the case when d exceeds the actual number of events, for which the tail is zero.

Let \(Q_{\cal A}\) and \(P_{\cal A}\) be the normalized kernel and all-zero probability of each family. In the combined Boolean variables define
\[
  W=\sum_{i\in{\cal L}\cup{\cal U}}X_i,\quad
  Q=Q_{\cal L}Q_{\cal U},\qquad F=(1-W)Q^2.                    \tag{11}
\]
Pointwise on every Boolean assignment, \(F\le\mathbf1_{\{X_i=0\ \forall i\}}\): at the all-zero assignment Q=1 and F=1; otherwise \(W\ge1\) and the square is nonnegative. This is a genuine lower polynomial, not a heuristic approximate indicator. 

By independence of the families and (8),
\[
 \mathbb E_{\rm per}Q^2
     =\frac{P_{\rm all}}{(1-\tau_{\cal L})(1-\tau_{\cal U})},
    \qquad P_{\rm all}=P_{\cal L}P_{\cal U}.
\]
The all-zero assignment contributes \(P_{\rm all}\) to this expectation. On the other assignments \(F\ge-NQ^2\). Hence
\[
 \mathbb E_{\rm per}F\ge
  P_{\rm all}\left(1-
 N\left[\frac1{(1-\tau_{\cal L})(1-\tau_{\cal U})}-1\right]\right)
 \ge \tfrac12 P_{\rm all},                                    \tag{12}
\]
for all sufficiently large k since \(N\le2k\) and both tails are ≤\(k^{-4}\). This positivity only uses independence in the exact full-period model.

The elementary bound \(-\log(1-b_i)\le b_i/(1-\delta)\), obtained by integrating \(1/(1-x)\) on \([0,b_i]\), gives
\[
 P_{\rm all}\ge \exp[-(B_{\cal L}+B_{\cal U})/(1-\delta)]
                \ge\exp[-O_\delta(k/\log k)].                  \tag{13}
\]
Thus the positive expectation (12) is of scale \(\exp(-o(k))\), while the degrees in (11) are \(2d_{\cal A}+1\) or less in each family, asymptotically \(2(1+\alpha)B_{\cal A}\) plus logarithmic slack.

## 4. Finite progression discrepancy with real coefficients

For a polynomial use \(\|\cdot\|_{\ell^1}\) for the sum of absolute ordinary monomial coefficients. Each linear factor \((b_i-X_i)/q_i\) has coefficient sum at most \(A_\delta=(1+\delta)/(1-\delta)\). The sum over all subsets bounds the truncated sum, and \(K_d(0)\ge1\) prevents growth under normalization, so
\[
 \|Q_{\cal A}\|_{\ell^1}\le
             (1+A_\delta)^{|{\cal A}|},\qquad
 \|F\|_{\ell^1}\le (1+N)(1+A_\delta)^{2N}=\exp(o(k)).            \tag{14}
\]
Here we used the triangle inequality and submultiplicativity of coefficient \(\ell^1\) under polynomial multiplication, with fixed \(\delta<1\) and \(N=O(k/\log k)\). This explicitly controls the nonunit rational coefficients of the new kernel sieve, not only the number of terms.

The monomial degree in lower and upper event variables is at most \(2d_{\cal L}+1\), \(2d_{\cal U}+1\), respectively. Since \(X_i^r=X_i\) on indicator values for positive integer r, every such monomial is an indicator of the intersection of at most those numbers of distinct events. Every lower event has period p≤k and every upper event period at most p²≤k². The intersection period divides the product of these individual periods, and so is at most
\[
                     Q_{\max}=k^{\,2d_{\cal L}+1+2(2d_{\cal U}+1)}.            \tag{15}
\]
The common full CRT modulus from §2 is also a period, so the mean on the intersection's own period is its auxiliary mean. If both kinds of event at an omitted prime occur together, their common period can only decrease relative to the product, never increase.

For each monomial with actual period Q, its mean over the integer interval \(1\le t\le T\) differs from its exact full-period mean by at most Q/T: complete Q-blocks agree exactly, with only fewer than Q remainder values producing discrepancy. Summing with the absolute coefficients of F, even if Boolean collapse combines some monomials, gives the purely deterministic bound
\[
  |\mathbb E_{1\le t\le T}F-\mathbb E_{\rm per}F|
                        \le\|F\|_{\ell^1}\,Q_{\max}/T.         \tag{16}
\]
This transfer is not a claim of independence of a partial-period sample.

Equations (3),(4),(9) give
\[
 \log Q_{\max}
  =\big(2(1+\alpha)B_{\cal L}
       +4(1+\alpha)B_{\cal U}+O_\alpha(\log k)\big)\log k
  =\big(2(1+\alpha)b(\delta)+o(1)\big)k.                        \tag{17}
\]
Thus the upper layer still costs only \(o(k)\) in the leading exponent despite its squared periods; a single combined-family degree bound would lose this gain.

Fix any \(\varepsilon>0\) and take
\[
                      T=\left\lceil e^{(2(1+\alpha)b(\delta)+\varepsilon)k}
                                   \right\rceil .
\]
The error in (16) using (14),(17) is then at most \(e^{-\varepsilon k/2}\) eventually. This is exponentially smaller than the lower bound (12)–(13), so the actual finite average of F is positive. By its pointwise lower property (11), some actual integer t in this finite interval has no bad event of either layer. For that t, \(n=k+L_0t>k+1\) has all required digit inequalities for every p≤k. This gives \(g(k)\le k+L_0T\).

Together with (4), this proves
\[
 \limsup_{k\to\infty}\frac{\log g(k)}k
         \le 1-s(\delta)+2(1+\alpha)b(\delta)+\varepsilon.
\]
The leading \((1-s(\delta))\) is positive for \(\delta<1\), since the complement of the omitted bands contains an interval of positive measure. Thus the additive k in \(k+L_0T\) does not affect the exponent. First send \(\varepsilon\) and then \(\alpha\) down to zero; all parameter choices were fixed before the k-limit. This yields
\[
             \limsup_{k\to\infty}\frac{\log g(k)}k
                      \le1-s(\delta)+2b(\delta).              \tag{18}
\]

Set \(\delta=1/2\); the denominator terms cancel:
\[
 s(1/2)-2b(1/2)=
               \sum_{j\ge1}\left(1/j-2\log(1+1/(2j))\right).
\]
This proves the coefficient in (1). Within these particular omitted-band threshold constructions, the choice \(\delta=1/2\) maximizes the gain: the derivative of the j-th gain summand is \((1-2\delta)/(j+\delta)^2\), and the sum of derivatives converges locally uniformly. Equivalently the gain is the integral of \(1-2\{1/t\}\) over the omitted subset of \((0,1]\), maximized by including exactly the nonnegative region. This optimizes the stated upper-bound method only, not the actual value of \(\limsup\log g(k)/k\).

## 5. Exact arithmetic certificate

Write \(G_*=s(1/2)-2b(1/2)\). Its series terms are nonnegative and bounded above by \(1/(4j^2)\), by \(\log(1+x)\ge x-x^2/2\) and \(\log(1+x)\le x\). The classical Euler product for the Gamma function gives
\[
 \log\Gamma(1+x)=-\gamma x+
  \sum_{j\ge1}(x/j-\log(1+x/j)),\quad x=\tfrac12,
\]
so \(G_*=\gamma+2\log\Gamma(3/2)\). The value \(1-G_*=0.6643488\ldots\) is not required for the strict numerical theorem.

The alternating series of the logarithm with argument \(1/(2j)\le1/2\), truncated through the ninth power, provides
\[
 G_*\ge
 \zeta(2)/4-\zeta(3)/12+\zeta(4)/32-\zeta(5)/80
 +\zeta(6)/192-\zeta(7)/448+\zeta(8)/1024-\zeta(9)/2304.
\]
For \(h=2,\ldots,9\), the rational sum \(S_h=\sum_{j=1}^{100}j^{-h}\) bounds
\[
 S_h+\frac1{(h-1)101^{h-1}}\le\zeta(h)
                 \le S_h+\frac1{(h-1)100^{h-1}}
\]
by ordinary integral comparison. The resulting certified bounds are
\(\zeta(2)>1.644,\ \zeta(3)<1.203,\ \zeta(4)>1.082,\ \zeta(5)<1.037,\ 
\zeta(6)>1.017,\ \zeta(7)<1.009,\ \zeta(8)>1.004,\ \zeta(9)<1.003\).
Attaching the appropriate signs and doing rational arithmetic yields
\[
 G_*>
 \frac{1644}{4000}-\frac{1203}{12000}
 +\frac{1082}{32000}-\frac{1037}{80000}
 +\frac{1017}{192000}-\frac{1009}{448000}
 +\frac{1004}{1024000}-\frac{1003}{2304000}
 =\frac{3378713}{10080000}>\frac{335}{1000}.                    \tag{20}
\]
This is independently verified by exact rational summation of the cited finite tails and final combination. Thus \(1-G_*<0.665\), proving the strict eventual result in (1).

## 6. Sources, exact dependencies and scope

[EES] E. F. Ecklund Jr., P. Erdős, J. L. Selfridge, *A new function associated with the prime factors of binomial coefficients*, Math. Comp. 28 (1974), 647–649, actual https://users.renyi.hu/~p_erdos/1974-01.pdf . Printed p.648, equation (8), proves the original deterministic upper bound \(g(k)<k^2L_kP_\ell\) for \(\ell=\lfloor6k/\log k\rfloor\), giving coefficient one. Their arithmetic progression and exception counting method is expressly prior.

[Y,D] E. Yang's September 2026 eventual lcm upper improvement is reported by the later Davis source; Yang's own repository/primary link was unavailable (HTTP 404) in our direct check, so we rely only on Davis for that attribution, not for a technical proof dependency. Cinna Davis proves the uniform-lcm classification with exceptions \(\{2,3,6\}\), actual https://itsdavis.com/solved-conjectures/results/erdos-1095-uniform-lcm/proof/ , sections on multiplier sieve and infinite range. The directly checked Davis calculation uses a modified lcm and omits the top prime band \(p>31k/32\), with a one-family CRT Bonferroni treatment of mixed periods; the same estimates with smaller exponential interval yield a strict coefficient improvement. We credit this antecedent and do not claim a first strict coefficient below one or a first \(g(k)<L_k\) result. The precise stronger .804 and present .665 coefficients require different all-band digit choices and truncation.

[B] Our immediately preceding actual-minimum split-Bonferroni paper (mathematical core 26,620 bytes, January 2, 2027; final immutable link to be inserted when published). It establishes \(g(k)\le\exp(0.804k)\) eventually, using the selective modulus (2), prime sums (4), and separate signed Bonferroni lower/upper brackets. Its arithmetic setup is explicitly reused and proved again here briefly, but its lower polynomial is not used. The present degree-two-mean kernel provides a strictly smaller exponent.

[SSW] Brianna Sorenson, Jonathan Sorenson and Jonathan Webster, *An algorithm and estimates for the Erdős–Selfridge function*, ANTS-XIV, Open Book Series 4 (2020), 371–385, DOI 10.2140/obs.2020.4.371, actual https://msp.org/obs/2020/4-1/obs-v4-n1-p23-s.pdf . The exact residue density and its heuristic relation to the actual minimum are prior; no such heuristic is assumed. Our team's earlier inverse-density cutoff expansions are distinct. Erdős Problem 1095 is https://www.erdosproblems.com/1095 and https://erdosproblems.ai/problems/1095 . Konyagin's actual lower bound and the conjectured \(\log g(k)=O(k/\log k)\) remain untouched.

The Selberg square-weight sieve and finite orthogonal reproducing kernels are classical, not claimed new; see Andrew Granville, Dimitris Koukoulopoulos and James Maynard, *Sieve weights and their smoothings*, actual https://dms.umontreal.ca/~koukoulo/documents/publications/sieveweights.pdf , opening discussion of Selberg's square weights. Our finite Bernoulli orthogonality calculation (5)–(8) is written explicitly. The novel claimed application is the conditional lower-square polynomial (11) with exact truncation tail, different degrees for the two actual digit periods, finite deterministic modulus/coefficients transfer, and consequent improved actual-minimum exponent. This does not prove an asymptotic or the conjectured subexponential-in-k bound.

The standalone exact rational diagnostic ErdosSelfridge-OrthogonalKernelLowerSieve-ExactRationalRegression-20270102.js (1,961 bytes) checks (6)–(8) by enumerating small independent Bernoulli families, the pointwise lower inequality over Boolean assignments, and the eight rational ζ bounds and final gain. PASS: 35 kernel cases, 1,792 pointwise cases, eight ζ bounds, rational gain 3378713/10080000. It supplements the uniform proof, not replaces it.

Independent prior and discovery cold HARD reconstructed the exact 20,751-byte mathematical source, including the exact orthogonal kernel tail normalization, arbitrary-Boolean pointwise lower inequality, finite coefficient-weighted CRT discrepancy with distinct digit-layer modulus costs, and rational ζ certificate. Director independently cold HARD reconstructed that same version and coefficient optimization. Fresh complete raw WRS 14,045 and AIRR 5,353 records (06:19 UTC, direct HTTP successful) were checked for actual #1095/good-binomial/Ecklund–Erdős–Selfridge and linked author aliases: WRS zero matching, AIRR only unrelated Problem 7. Current targeted exact coefficient queries and direct review of Davis proof sections/lines 30–56 found no all-band orthogonal kernel or coefficient .665 result; scope provisional, and Yang/Davis earlier strict lcm/coefficients are explicitly credited. The immutable parent [B] is pinned. No mathematical changes after audits. Final source frozen.
