# A strictly improved unconditional upper bound for the actual Erdős–Selfridge function

Blake Stone — January 2, 2027.

## Abstract

The classical 1974 upper bound of Ecklund, Erdős and Selfridge for the least integer \(g(k)>k+1\) such that no prime \(p\le k\) divides \(\binom{g(k)}k\) is \(g(k)\le\exp((1+o(1))k)\). We improve its exponential coefficient unconditionally: for every sufficiently large k,
\[
                          g(k)\le \exp(0.804\,k).
\]
More precisely the asymptotic upper coefficient is at most the explicit convergent series constant in Theorem 1 below, approximately 0.803413. Unlike estimates of the inverse density of admissible residues, this result concerns the **actual deterministic first index**, not a model or heuristic. The mechanism is to fix the lower base-p digit for most primes but leave it free at carefully selected low-cost primes, then use two separate Bonferroni truncations for the lower and upper digit restrictions. The two layers have different moduli, and the smaller upper-digit mass costs only o(k) in the exponent. We credit Yang's earlier eventual lcm theorem and Davis's exact exception classification and multiplier sieve; the written Davis argument already implies a smaller coefficient than one, though the direct quantitative consequence described below is much weaker than 0.804. The original conjectural scale \(\log g(k)\asymp k/\log k\) is not proved.

## 1. The historical bound and statement

For a positive integer k define
\[
 g(k)=\min\{n\in\mathbb Z:n>k+1,\quad
                      p\nmid\binom nk\text{ for every prime }p\le k\}.
\]
This is the exact definition in Ecklund–Erdős–Selfridge [EES] and the current Erdős Problem 1095, including the exclusion of \(n=k+1\) when \(k+1\) happens to be prime. The classical unconditional upper bound is \(g(k)\le \exp((1+o(1))k)\). For explicit attribution, in the actual 1974 article [EES, printed p.648, equation (8)] the authors use \(L_k=\operatorname{lcm}(1,\ldots,k)\), \(P_\ell=\prod_{p\le\ell}p\) and \(\ell=\lfloor6k/\log k\rfloor\) to prove for all sufficiently large k
\[
                           g(k)<k^2 L_k P_\ell.
\]
This gives the quoted upper bound by the PNT. Their much smaller exponential-in-\(\pi(k)\) conjecture, and the later actual-minimum lower bound of Konyagin, are distinct. Our earlier related manuscripts [D],[F],[M] established exact asymptotics for the *inverse density* of admissible residue classes, and [SSW] already considered its relation to the actual minimum under a uniformity heuristic. The following theorem is unconditional and does not rely on that heuristic or on any of the earlier density asymptotics.

**Theorem 1.** For every \(r>1+e\), set \(\delta=1/r\), and define
\[
\begin{split}
 s(\delta)&=\sum_{j=1}^\infty
                   \left(\frac1j-\frac1{j+\delta}\right),\\
 b(\delta)&=\sum_{j=1}^\infty
              \left(\log(1+\delta/j)-\frac{\delta}{j+\delta}\right).
\end{split}                                                     \tag{1}
\]
Then
\[
 \limsup_{k\to\infty}\frac{\log g(k)}{k}
 \le 1-s(\delta)+r b(\delta)
 =1-\sum_{j=1}^\infty\left(\frac1j-r\log(1+1/(rj))\right).         \tag{2}
\]
Consequently, by taking \(r\downarrow1+e\),
\[
 \boxed{\limsup_{k\to\infty}\frac{\log g(k)}k
    \le C_*:=1-\sum_{j\ge1}\left(\frac1j-
       (1+e)\log\left(1+\frac1{(1+e)j}\right)\right)
    <0.804.}                                                    \tag{3}
\]
The series in (3) is positive-term after the leading 1, absolutely convergent, and the constant is approximately \(0.803413\). The strict numerical inequality \(C_*<0.804\) is certified below without relying on floating-point numerics. In particular the actual minimum is at most \(\exp(0.804 k)\) for every sufficiently large integer k.

Since \(\log L_k=\psi(k)=(1+o(1))k\) by the PNT, (3) also implies \(g(k)<L_k\) for every sufficiently large k. In the original 1974 article [EES, printed p.649], the authors explicitly leave that comparison unproved. But [Y] has already established the eventual inequality, and [CD] subsequently claims the sharp exceptional set \(\{2,3,6\}\). Neither comparison is a new result of this paper.

The earlier multiplier sieve is an essential methodological antecedent. In [CD, multiplier sieve and infinite range], the choice \(B=L_k C/D\), with \(C=\prod_{p\le k/192}p\) and \(D=\prod_{31k/32<p\le k}p\), leads to bad-event mass at most \(M=0.00182k/\log k\) for large k, and a one-family Bonferroni cutoff \(R\) the least odd integer at least \(5M\). Its error is at most \(2k^{2R}/T\); the other error is at most \(e^{-3M}\). Although they take \(T=\lfloor D/C\rfloor\), their written argument works unchanged with \(T=\lceil e^{0.019k}\rceil\) for sufficiently large k: it remains below \(D/C\), and \(2R\log k+2M+\log4\le(0.0182+o(1))k\). Thus their proof already *implies* the strict coefficient bound
\[
\limsup_{k\to\infty}\frac{\log g(k)}k
\le 1+\frac1{192}-\frac1{32}+0.019
<0.993
\]
by the PNT and \(n=tB-1\). We explicitly credit this implicit quantitative antecedent as well. The improved coefficient (3) is a substantially sharper bound than this consequence. Our differences are the omission of suitable primes across all fractional-part bands rather than a single top band, exact independence within each omitted prime's pair of digits, and separate truncations with separately costed period powers, which quantitatively save the upper-digit truncation in the leading exponent.

The proof is a single explicit choice of a structured arithmetic progression followed by rigorous counting within a finite part of that progression. All counting errors are bounded in terms of actual moduli, not an independence assumption about an arbitrary partial period.

## 2. Fixing lower digits selectively

Fix \(0<\delta<1\) for the moment. In base p write the digits of k as \(a_0(k,p),a_1(k,p),\ldots\). Lucas's theorem gives the equivalence
\[
                 p\nmid\binom nk
 \quad\Longleftrightarrow\quad
 \text{every base-p digit of n is at least its corresponding digit of k},
                                                               \tag{4}
\]
for n≥k. Digits of k beyond its expansion are zero, so impose no condition. The same equivalence follows from Kummer's no-borrow rule.

Let \(Y=k^{2/3}\), and consider primes \(p\le k\). The primes \(p>Y\) have \(p^2>k\), and hence exactly two potentially relevant digits:
\[
             a_0=k-p\lfloor k/p\rfloor,\qquad
             a_1=\lfloor k/p\rfloor.
\]
For these primes omit the lower-digit fixing precisely at
\[
           {\cal O}(k)=\{p:Y<p\le k,\quad \{k/p\}\le\delta\}.
                                                               \tag{5}
\]
Define the positive integer
\[
 L_0=
     \prod_{p\le Y}p^{1+\lfloor\log_p k\rfloor}
     \prod_{\substack{Y<p\le k\\p\notin{\cal O}(k)}}p.             \tag{6}
\]
Take
\[
                          n=k+L_0 t,\qquad t=1,2,\ldots,T,
                                                               \tag{7}
\]
where T will be chosen below. For all large k, \(L_0>1\) (already p=2 occurs), so every n in (7) is strictly greater than k+1.

For \(p\le Y\) the residue of n modulo \(p^{1+\lfloor\log_p k\rfloor}\) equals k, so all relevant digits match exactly and (4) always holds.

For \(p>Y\) not omitted, \(p\) divides \(L_0\) exactly once. Thus the lower digit of n equals \(a_0\). Its second digit satisfies
\[
   \lfloor n/p\rfloor
       \equiv a_1+(L_0/p)t\pmod p,
\]
and \(L_0/p\) is a unit modulo p. The only remaining obstruction is the upper-digit bad event (second digit of n \(<a_1\)), which is periodic in t modulo p and has fraction \(a_1/p\) of residues.

For \(p\in{\cal O}(k)\), \(p\nmid L_0\), so (7) parametrizes all n residues modulo \(p^2\) bijectively as t varies modulo \(p^2\). The two digits of n are then independently uniform on \(\{0,\ldots,p-1\}\). The lower-digit bad event is periodic in t modulo p with fraction \(a_0/p=\{k/p\}\le\delta\). The upper-digit bad event is periodic modulo \(p^2\) with fraction \(a_1/p\), and these two events are exactly independent over the common p²-period. This independence holds even when the events are represented by different but overlapping periods. It follows simply from the uniform pair of digits, not from an approximation about t in any finite range.

Let \({\cal L}\) be the family of lower-digit bad events for omitted primes, and \({\cal U}\) the family of upper-digit bad events for every prime p>Y. No further events are needed. By the CRT, under uniform t over a full common modulus
\[
 \prod_{Y<p\le k,\ p\notin{\cal O}(k)}p
       \prod_{p\in{\cal O}(k)}p^2
\]
all these events are jointly independent: distinct p's have independent residue coordinates, and the two events at an omitted prime are independent within that coordinate as established above. In particular the two **families** of events are independent in this exact auxiliary model. Let \(B_{\cal L},B_{\cal U}\) denote the sums of the respective bad-event probabilities. Then
\[
\begin{split}
 B_{\cal L}&=\sum_{p\in{\cal O}(k)}\{k/p\},\\
 B_{\cal U}&=\sum_{Y<p\le k}\frac{\lfloor k/p\rfloor}{p}
       \le k\sum_{j>Y,\ j\in\mathbb N}j^{-2}
       =O(k^{1/3})=o(k/\log k).                                \tag{8}
\end{split}
\]
The upper bound also shows each member of the upper family has bad-event probability at most \(k/Y^2=k^{-1/3}\). Thus eventually every individual bad-event probability in both families is at most \(\delta\).

## 3. Prime sums for the omitted set

Let \(L=\log k\). The two deterministic prime sums we need are
\[
       \sum_{p\in{\cal O}(k)}\log p=(s(\delta)+o(1))k,\qquad
       B_{\cal L}=(b(\delta)+o(1))\,k/L.                        \tag{9}
\]
We derive both from the ordinary PNT; no short-interval result or singular prime-phase estimate is involved.

Put \(t=p/k\in(0,1]\). For every fixed \(a\in(0,1)\), the omitted condition \(\{1/t\}\le\delta\) on \([a,1]\) is a finite union of closed or half-open intervals, obtained from the bands
\[
                \frac1{j+\delta}\le t\le\frac1j,
                        \qquad j=1,2,\ldots .                 \tag{10}
\]
The convention at any band boundary changes at most finitely many primes in this compact range, harmless for either normalization. The weighted PNT \(\vartheta(x)\sim x\) gives the first limit on this compact range as its total interval length. For the second, the PNT \(\pi(x)\sim x/\log x\) implies weak convergence of the finite measures
\((L/k)\sum_{ak<p\le k}\delta_{p/k}\)
to ordinary Lebesgue measure on \([a,1]\). This follows first on intervals and then for bounded piecewise continuous functions by interval approximation. The function \(\{1/t\}\mathbf1_{\{1/t\}\le\delta}\) is bounded and piecewise continuous there, so the limiting integral is the integral of \(1/t-j\) over each band in (10).

The omitted part \(p<ak\) contributes at most \(\vartheta(ak)= (a+o(1))k\) to the first sum, and at most \(\pi(ak)=(a+o(1))k/L\) to the second, since fractional parts are bounded by one. For fixed a and large k the cutoff Y<ak, so removing p≤Y makes no difference on the compact range. Letting \(a\downarrow0\) after taking the k limit completes both integrals and yields (9) with
\[
 \sum_{j\ge1}\left(\frac1j-\frac1{j+\delta}\right)
   \quad\text{and}\quad
 \sum_{j\ge1}\int_{1/(j+\delta)}^{1/j}(1/t-j)dt
    =\sum_{j\ge1}\left(\log(1+\delta/j)-\frac{\delta}{j+\delta}\right).
\]
Both series converge absolutely, e.g. the interval lengths are \(O_\delta(j^{-2})\) and the nonnegative integrand in each interval is bounded by \(\delta\). Both are strictly positive for \(\delta>0\).

For the base modulus (6), writing the contribution of the first factor relative to the single-prime product gives the exact logarithmic relation
\[
 \log L_0=\vartheta(k)-\sum_{p\in{\cal O}(k)}\log p
                +\sum_{p\le Y}\lfloor\log_p k\rfloor\log p.
\]
The last sum is at most \(\pi(Y)\log k=O(k^{2/3}\log k)=o(k)\), even using \(\pi(Y)\le Y\). Thus
\[
                         \log L_0=(1-s(\delta)+o(1))k.        \tag{11}
\]
All these estimates are for the actual deterministic primes as k ranges through every large integer.

## 4. Two-layer Bonferroni inequality

This is the key step saving an additional leading exponential factor relative to treating both digits as one bad event modulo \(p^2\).

### 4.1. One-family brackets and exact auxiliary means

For any finite family \({\cal A}\) of events with indicators \(X_i\in\{0,1\}\), put
\(I_{\cal A}=\prod_{i\in{\cal A}}(1-X_i)\), the indicator that no event occurs. For odd \(R\ge1\) define
\[
 L_{\cal A}=\sum_{\substack{S\subseteq{\cal A}\\|S|\le R}}
                     (-1)^{|S|}\prod_{i\in S}X_i,\qquad
 U_{\cal A}=\sum_{\substack{S\subseteq{\cal A}\\|S|\le R+1}}
                     (-1)^{|S|}\prod_{i\in S}X_i.
\]
These are the standard odd/even Bonferroni brackets: pointwise
\[
           L_{\cal A}\le I_{\cal A}\le U_{\cal A}.
                                                               \tag{12}
\]
Indeed if exactly b events occur, the partial sum is \(\sum_{j=0}^R(-1)^j\binom bj\), equal to zero for \(R\ge b>0\), one for b=0, and to \((-1)^R\binom{b-1}{R}\) for \(b>R\). The even version gives the other inequality. Truncation beyond the number of events is simply the full expansion. In particular \(U_{\cal A}\ge0\).

In the exact independent auxiliary model above, let \(b_i=\mathbb E X_i\), \(B=\sum b_i\), and \(P=\prod(1-b_i)>0\). Then \(\mathbb E I_{\cal A}=P\), and the difference of the expected brackets is the elementary symmetric polynomial of degree \(R+1\) in the bad probabilities:
\[
 \mathbb E(U_{\cal A}-L_{\cal A})
             =\sum_{|S|=R+1}\prod_{i\in S}b_i
             \le \frac{B^{R+1}}{(R+1)!}.                       \tag{13}
\]
The inequality follows by expanding \(B^{R+1}\): each distinct-product term occurs \((R+1)!\) times and all other terms are nonnegative.

Assume all \(b_i\le\delta\). Then by monotonicity of the function
\(-\log(1-u)/u=\int_0^1(1-su)^{-1}ds\) for \(u\in[0,1)\),
\[
       P\ge e^{-c_\delta B},\qquad
       c_\delta=\frac{-\log(1-\delta)}{\delta}.                 \tag{14}
\]
Choose now \(r>1+e\) and \(\delta=1/r\). Then
\[
          r\log(r/e)>r\log\!\left(\frac r{r-1}\right)=c_\delta,
                                                               \tag{15}
\]
because \(r-1>e\). Let \(K=K(r)>0\) be a fixed integer large enough that \((e/r)^K\le1/20\). In each family choose R to be the least positive odd integer with \(R\ge rB+K\). Then
\[
                    R=rB+O_r(1),\qquad R+1\ge rB+K.
\]
If B=0 all bad-event probabilities vanish and (13) is zero. Otherwise the factorial estimate \(d!\ge(d/e)^d\) with \(d=R+1\) yields
\[
 \frac{B^d}{d!}
      \le(eB/d)^d\le(e/r)^{rB+K}
      \le \tfrac1{20}\,e^{-c_\delta B}
      \le\tfrac1{20}P.                                       \tag{16}
\]
Here the middle inequality uses (15) and the choice of K. Thus both expectation deficits in (12) are at most \(P/20\):
\[
               P-P/20\le\mathbb E L_{\cal A}\le P
               \le\mathbb E U_{\cal A}\le P+P/20.
                                                               \tag{17}
\]
All these estimates hold in particular when B is small, or the number of events is smaller than the selected truncation length.

Apply this construction separately to \({\cal L}\) and \({\cal U}\), with their own B's and truncation lengths \(R_{\cal L},R_{\cal U}\). Write their P's as \(P_{\cal L},P_{\cal U}\).

### 4.2. A valid lower polynomial for no bad event in either family

Define the signed product
\[
  F=L_{\cal L} U_{\cal U}+U_{\cal L} L_{\cal U}
                                  -U_{\cal L}U_{\cal U}.       \tag{18}
\]
Unlike the product of the two odd lower brackets, this polynomial is genuinely a pointwise lower bound for the conjunction, even if one or both lower brackets are negative. To check this directly, let
\(L_{\cal A}=I_{\cal A}-e_{\cal A}\) and
\(U_{\cal A}=I_{\cal A}+f_{\cal A}\)
with both error quantities nonnegative by (12). Substitution into (18) gives exactly
\[
 F=I_{\cal L} I_{\cal U}
       -e_{\cal L} I_{\cal U}-e_{\cal U} I_{\cal L}
       -e_{\cal L}f_{\cal U}-e_{\cal U}f_{\cal L}
       -f_{\cal L}f_{\cal U}
     \le I_{\cal L} I_{\cal U}.                             \tag{19}
\]
Every deficit on the right is nonnegative; no sign convention or cancellation assumption is necessary.

In the full-period auxiliary model the two families are independent, as verified in §2, so expectation of each term in (18) factors. From (17), the first two product expectations are each at least \((1-1/20)P_{\cal L}P_{\cal U}\); the negative third is at worst \(-(1+1/20)^2P_{\cal L}P_{\cal U}\). Thus
\[
  \mathbb E_{\rm per} F
   \ge \big[2(1-1/20)-(1+1/20)^2\big]P_{\cal L}P_{\cal U}
   \ge \tfrac12 P_{\cal L}P_{\cal U}.                         \tag{20}
\]
By (8),(9),(14) this is at least \(\tfrac12\exp(-O_r(k/\log k))\).

We have thereby controlled the auxiliary mean of a polynomial in bad-event indicators in which at most \(R_{\cal L}+1\) lower events and at most \(R_{\cal U}+1\) upper events appear in any product. The different moduli of these two types are crucial to the finite-interval error next.

## 5. Transfer to an actual range of t: no full-period assumption

Fix any \(\varepsilon>0\). For each k choose the integer
\[
               T=\left\lceil\exp((r b(\delta)+\varepsilon)k)\right\rceil .
\]
This is a deterministic finite interval length. It is not generally a complete common CRT period; the following bound is what justifies the transfer.

Expand the signed polynomial (18). Each of its first two terms and its third term is a sum of monomials in the event indicators with coefficients \(\pm1\). Each monomial is the indicator of a specified intersection of at most \(R_{\cal L}+1\) lower events and \(R_{\cal U}+1\) upper events. It has a period Q dividing the product of those events' individual periods. Each lower period is p≤k, each upper one is at most p²≤k². Even when both types occur at the same prime their common period may be smaller than the product, but never larger. Therefore
\[
         Q \le k^{R_{\cal L}+1+2(R_{\cal U}+1)}.               \tag{21}
\]
For any periodic indicator with actual period Q, its mean on \(t=1,\ldots,T\) differs from its full-period mean by at most \(Q/T\): partition the interval into complete Q-blocks and a remainder of length less than Q, whose contribution discrepancy is at most that length divided by T. Its full-period mean is also its auxiliary mean, because Q divides the full common modulus in §2 (one may take the least common period of the chosen events). This is a purely deterministic counting estimate; it does not assert independence on the finite interval.

The total number of terms in the expansion (18), counting repetitions separately, is at most
\(3\cdot2^{|{\cal L}|+|{\cal U}|}\le3\cdot2^{2\pi(k)}=\exp(o(k))\),
by the PNT. By the triangle inequality and (21),
\[
 |\mathbb E_{1\le t\le T}F-\mathbb E_{\rm per}F|
   \le \frac{3\cdot 2^{2\pi(k)}\,
               k^{R_{\cal L}+1+2(R_{\cal U}+1)}}{T}.            \tag{22}
\]
The log of the numerator is at most
\[
  o(k)+ (rB_{\cal L}+O_r(1)+2rB_{\cal U}+O_r(1))\log k
       = (r b(\delta)+o(1))k
\]
by (8),(9). In particular the upper event group costs only o(k), despite its larger individual moduli. Consequently (22) is at most \(\exp(-\varepsilon k/2)\) for all sufficiently large k. This is exponentially smaller than the positive lower bound in (20), which has exponent \(O_r(k/\log k)\). We have proved
\[
                        \mathbb E_{1\le t\le T}F>0.
\]
By (19), the mean of the actual nonnegative indicator \(I_{\cal L}I_{\cal U}\) is then positive as well. Thus there is at least one integer \(1\le t\le T\) for which no lower or upper bad event occurs. For that t the index (7) is strictly bigger than k+1 and every base-p digit condition (4) is met, including the automatically fixed primes p≤Y.

Therefore \(g(k)\le k+L_0T\). By (11) and the chosen T,
\[
          \limsup_{k\to\infty}\frac{\log g(k)}k
                 \le1-s(\delta)+r b(\delta)+\varepsilon.
\]
The coefficient \(1-s(\delta)\) is positive: it is the complement of the omitted interval mass in \((0,1]\), whose complement has positive measure when \(\delta<1\). Thus the additive k term indeed makes no difference in the logarithmic limit (or use the maximum of the two terms). Letting \(\varepsilon\downarrow0\) proves the first inequality in (2). Since \(r\delta=1\), the summands simplify exactly to the equality in (2). This completes the actual existence proof.

## 6. The limiting coefficient and an exact arithmetic certificate

For any r>1+e we have already proved (2). Each summand of the final series is
\(1/j-r\log(1+1/(rj))>0\) and is at most \(1/(2rj^2)\) by \(\log(1+x)\ge x-x^2/2\). Thus the series is locally uniformly convergent in r near \(1+e\); let \(r\downarrow1+e\) to obtain the exact \(C_*\) upper bound in (3). This limiting argument is only in a fixed auxiliary scalar parameter of the already proved inequality, not a uniform analytic assumption about r varying with k.

Here is a short exact certificate for the strict bound \(C_*<0.804\). Use the single rational \(r=93/25\), \(\delta=25/93\). It obeys \(r>1+e\), since \(e<2.72\) by the elementary factorial series. For example sum the exponential series through n=6 and bound the remaining tail by \(1/7!\) times the geometric sum with ratio \(1/8\). The resulting rational upper bound is below \(68/25=2.72\).

The alternating series for the logarithm on \(0\le x\le\delta<1\) gives
\[
 \frac1j-r\log(1+\delta/j)
  \ge \frac{\delta}{2j^2}-\frac{\delta^2}{3j^3}
          +\frac{\delta^3}{4j^4}-\frac{\delta^4}{5j^5}.
\]
Summation yields a lower bound on the subtracted gain in (2). The elementary certified bounds
\[
       \zeta(2)>1.644,\qquad \zeta(3)<1.203,\qquad
       \zeta(4)>1.082,\qquad \zeta(5)<1.037
\]
can be obtained using the finite sums \(S_h=\sum_{j=1}^{100}j^{-h}\) and
\[
 S_h+\frac1{(h-1)101^{h-1}}
    \le\zeta(h)\le S_h+\frac1{(h-1)100^{h-1}}.
\]
These rational inequalities follow from monotone integral comparison of the tail; checking the given short rational bounds involves only rational summation. Substituting them with the appropriate signs gives the exact rational bound
\[
 \frac{\delta}2\frac{1644}{1000}
 -\frac{\delta^2}3\frac{1203}{1000}
 +\frac{\delta^3}4\frac{1082}{1000}
 -\frac{\delta^4}5\frac{1037}{1000}
  =\frac{1173914833}{5984416080}
  >\frac{196}{1000}.                                          \tag{23}
\]
Thus the coefficient at this one admissible r is at most
\(1-1173914833/5984416080=0.8038380\ldots<0.804\).
The same strict inequality applies to the limit r↓1+e, since each summand is decreasing in r: write it as
\(\int_0^{1/j}(1-(1+t/r)^{-1})\,dt\) or differentiate directly. Equivalently the gain increases as \(\delta\) increases. A direct integral identity in that last observation is \(1/j-r\log(1+1/(rj))=\int_0^{1/j} t/(r+t)\,dt\), and makes monotonicity immediate. This proves the numerical bound and therefore the asserted \(\exp(0.804k)\) estimate.

For reference the convergent series constant in (3) is also
\(1-\gamma-(1+e)\log\Gamma(1+1/(1+e))\) by the classical Euler product for the Gamma function. The approximately 0.803413 value quoted above can equivalently be obtained by summing the positive series with elementary integral bounds on its \(O(j^{-2})\) tail. Neither the Gamma identity nor floating-point evaluation is needed for (23).

## 7. Simpler one-group fallback

For comparison, the single-family multiplier-sieve approach of [Y,CD] can be adapted to our all-band omission and already yields a lower coefficient than their stated choices. This fallback is an adaptation of that antecedent, not a novel general sieve or the first strict coefficient improvement. In the same construction (5)–(8) take \(r=15/4,\delta=2/15\) and treat **all** bad events together in one Bonferroni family; all remain independent in the full CRT model, even the two at an omitted prime. Every bad probability is eventually at most \(1/7\), so its product P is at least \(\exp(-7 B/6)\), where \(B=B_{\cal L}+B_{\cal U}\). The strict inequality \(r\log(r/e)>7/6\) is elementary: \(\log(15/4)>1+14/45\) follows, for instance, from the first three positive terms in \(2\operatorname{arctanh}(11/19)\). Its odd truncation at \(R=rB+O(1)\) has positive expected lower polynomial by the same bound (13). Now the worst period of a term is \(k^{2R}\) even without separating the digit types, so choose \(T=\lceil\exp((2r b(\delta)+\varepsilon)k)\rceil\). The same counting-error argument applies. Since \(2r=1/\delta\), the resulting coefficient is
\[
     1-\sum_{j\ge1}
                  \left(1/j-\delta^{-1}\log(1+\delta/j)\right).
\]
The first two alternating terms give gain at least
\(\delta\zeta(2)/2-\delta^2\zeta(3)/3>0.1\) using the rational bounds in §6. Thus this simpler direct odd-Bonferroni proof already yields \(g(k)\le \exp(0.9k)\) eventually. The split-layer lower polynomial (18) is the sharper mechanism that further improves this to (3).

## 8. Sources and precise prior scope

[EES] E. F. Ecklund Jr., P. Erdős, J. L. Selfridge, *A new function associated with the prime factors of \(\binom nk\)*, Mathematics of Computation 28 (1974), 647–649, actual https://users.renyi.hu/~p_erdos/1974-01.pdf . Their original definition and conjectural exponential-in-\(\pi(k)\) upper estimate are on p.648, equation (5); their actual unconditional bound is precisely equation (8), printed p.648, \(g(k)<k^2 L_kP_\ell\) with \(\ell=\lfloor6k/\log k\rfloor\). This primary was directly read. Their proof already uses short arithmetic progressions with a partially fixed lcm and counts exceptions; that broad method is credited. Their bound implies \(\log g(k)/k\le1+o(1)\). The present result substantially improves the exponential coefficient; it is neither the first unconditional exponential upper bound nor the first strict improvement over coefficient one (see [CD] and the direct comparison in §1).

Problem 1095 actual source https://www.erdosproblems.com/1095 and exact current registry https://erdosproblems.ai/problems/1095 . The registry records the EES upper bound and Konyagin's 1999 actual lower bound \(\exp(c(\log k)^2)\), and retains the stronger conjectural \(k/\log k\) scale as open. We claim no improvement to the actual lower bound. The source exclusions n>k+1 are observed explicitly in (7).

[SSW] Brianna Sorenson, Jonathan Sorenson and Jonathan Webster, *An algorithm and estimates for the Erdős–Selfridge function*, Open Book Series 4 (2020), 371–385, DOI 10.2140/obs.2020.4.371, actual https://msp.org/obs/2020/4-1/obs-v4-n1-p23-s.pdf . They give exact residue counts under the Kummer criterion and the surrogate inverse density; their stronger order prediction for the actual minimum uses the expressly stated uniform distribution heuristic. No such hypothesis is used here. Earlier Erdős–Lacampagne–Selfridge 1988 and Lukes–Scheidler–Williams 1997 residue-counting/tabulation antecedents are fully credited by [SSW] and in the related own papers.

[D] Our earlier inverse-density all-logarithmic-order paper, immutable main e959c5eba2f4885c2d358b7b4e8542a799e583b1, https://raw.githubusercontent.com/blakestone-x/math/e959c5eba2f4885c2d358b7b4e8542a799e583b1/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialGoodPrimeFactors-ExactDensitySurrogateAllLogOrders-1095-20270102/proof.md . [F] and [M], fixed and moving cutoff phase papers, immutable main bc91010f808102e8eadc9362443273d80d451c93, https://raw.githubusercontent.com/blakestone-x/math/bc91010f808102e8eadc9362443273d80d451c93/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialSmallPrimeCutoffDensity-ReciprocalPowerPhaseTransitions-1095-20270102/proof.md and https://raw.githubusercontent.com/blakestone-x/math/bc91010f808102e8eadc9362443273d80d451c93/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialPrimeFreeDensity-FullMovingCutoffCrossover-LogarithmicallySlowPrimePhases-1095-20270102/proof.md . All these are surrogate-density results and explicitly do not claim a deterministic least-index bound. The current proof does not invoke their density asymptotics or high derivative estimates; it relies only on classical PNT, Lucas/Kummer, CRT and finite Bonferroni inequalities. The new actual-index input is the selective lower-digit modulus and especially the valid signed product of separate lower/upper digit Bonferroni brackets, followed by exact finite interval error estimation. The \(\exp(0.804k)\) bound is not the conjectural \(\exp(O(k/\log k))\) bound, and we make no claim of solving the complete #1095 asymptotic problem.

[J] Jan Jarosz, recent computational and statistical-model note, November 2026, https://isitsolved.com/journal/b4cf5fef5a92 . The note predicts the inequality for every k≥7 and gives computational evidence. The earlier [Y,CD] proofs are credited independently; our asymptotic argument makes no first-priority claim for that finite-exception assertion.

[Y] Ethan Yang, September 2026 manuscript and Lean development, https://github.com/ethn-y/erdos-1095-lean ; as recorded independently by https://erdosproblems.ai/problems/1095 (status section) and [CD], this proves the eventual lcm comparison using a modified lcm and a truncated sieve. The source link is https://github.com/ethn-y/erdos-1095-lean/blob/main/paper/main.tex , also identified in the direct review https://itsdavis.com/solved-conjectures/results/erdos-1095-uniform-lcm/review/ . The original GitHub endpoint currently returns 404 in direct requests, so we cannot independently inspect the exact original version or Lean verification; we credit the reported result and method, and do not assert that it lacks an implicit quantitative consequence.

[CD] Cinna Davis, *The exact exceptions to the Erdős–Selfridge least-common-multiple bound*, https://itsdavis.com/solved-conjectures/results/erdos-1095-uniform-lcm/proof/ , actual entire proof directly read (multiplier sieve, infinite range, finite interval certificates, individual witnesses). Its claimed exceptional set is exactly 2, 3 and 6, building on [Y]. The asymptotic argument and explicit constants also imply the conservative coefficient below 0.993 as derived in §1; our split-digit method is a quantitative improvement over that concrete antecedent, not a new resolution of the lcm question. The earlier source pin for the reviewed research artifact is https://github.com/1337isnot1337/solved-conjectures/tree/091356b04/research/erdos-1095-uniform-lcm . We did not independently replay its finite certificates or Lean development.

## Independent verification and scoped priority

Direct primary verification: the original [EES] PDF was reopened, including printed pp.648–649, the actual equation (8), the explicitly unproved lcm comparison, and the definition with n>k+1. Current registry and recent publication screening at 06:19 UTC on January 2, 2027 initially found the classical coefficient one, heuristic predictions and related finite work. The subsequent direct registry and Davis proof review identified the exact prior lcm theorem and one-family multiplier sieve documented above; the scope is narrowed accordingly. No exact all-band split-digit coefficient 0.804 or stronger explicit coefficient was located. The inaccessible Yang original is a stated screening limitation. Current exact sources included https://erdosproblems.ai/problems/1095, https://grandchallenge.ai/MATH-PROGRAMME/erdos/problems/1095/ and [J]. A fresh download of the full WRS (14,045 records; 5,935,640 bytes) and AIRR (5,353 records; 27,790,974 bytes) screened Ecklund–Erdős–Selfridge, Sorenson–Webster, good-binomial, least-small-prime-factor and #1095 variants: no relevant match (one unrelated AIRR Problem 7). The repository's independent canonical-tree gate at bc91010f808102e8eadc9362443273d80d451c93 found the already-credited surrogate density and cutoff results only, not the actual-minimum upper estimate. Scoped GREEN, not an exhaustive priority claim.

Independent cold reconstruction of the exact 26,620-byte mathematical draft: Director, combinatorics and discovery reviewers all returned HARD. They independently checked the selective CRT lower-digit modulus, simultaneous independent digits even with overlapping periods, prime-band asymptotics and small-prime overhead, odd/even bracket estimates, exact signed product and expectation, finite interval discrepancy and positive mean, and the certified numerical bound. Discovery independently replayed the Fraction-based zeta interval certificates. The separate exact Python diagnostic `EcklundErdosSelfridge-ActualUpperBound-ExactRationalAndDigitVerifier-1095-20270102.py` checks the strict rational gain, 14,400 bracket cases and 2,462 representative local digit-pair cases. This finite diagnostic is not a substitute for the proof. The historical eventual-lcm corollary and editorial source receipts are the only additions after those cold reviews.
