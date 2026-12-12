# The next binary digit of every nonzero A292180 term

Let \(a(n)\) denote [Paul D. Hanna's A292180](https://oeis.org/A292180/internal), and let \(\sigma\) be the sum-of-divisors function. [Batch 895](https://github.com/blakestone-x/math/blob/b8a4b692a89a4599a915380f59aafabb83ef7f11/notes/Fathom-proof-batch-2026-12-10-895utc.md) proves the exact valuation at multiples of four. [Batch 901](../../notes/Fathom-proof-batch-2026-12-10-901utc.md) completes the exact valuation at odd indices. The exact valuation gives the first nonzero binary digit; here we determine the next. The argument below includes the ingredients it needs from the odd-index proof. Hanna's original odd-square parity conjecture was already [proved by Volkopat](https://lefttosolve.com/p/oeis-a292180); no new solution of that conjecture is claimed.

**Theorem.** Write \(n=2^b m\) with \(m\) positive and odd, let \(s_2(x)\) count the 1-bits of \(x\), and put \(k=\#\{p\mid m:p\equiv3\pmod4,\ v_p(m)\ {\rm odd}\}\). Then:
- For \(b=0\),
  \[
  \frac{a(m)}{4\sigma(m)}\equiv (-1)^{s_2(\lfloor k/2\rfloor)}\pmod4.
  \]
- For \(b=1\), \(a(n)=0\) exactly, as already recorded by the entry.
- For \(b\ge2\),
  \[
  \frac{a(n)}{4n\sigma(m)}\equiv 2^{b-1}-1\pmod4.
  \]

The quotients and congruences are in \(\mathbb Z_2\); integrality over the ordinary integers is not asserted. The odd-index sign is not constant: \(a(21)=1408\), \(\sigma(21)=32\), and the quotient equals 11. When \(m\) is odd, multiplying the first right side by \(m\pmod4\) gives the normalization \(a(m)/(4m\sigma(m))\) if desired.

## Odd indices: the two-variable kernel

Let \(c_d(j)=[y^j]((1+y)/(1-y))^d\). The bilateral terms at \(d,-d\) in Hanna's series give \(a(n)=2\sum_{dj=n,\ d+j\ {\rm even}}c_d(j)\). The mixed coefficient of \(x^dy^j\) in \(-\log(1-x-y-xy)\) is \(c_d(j)/d\). Project onto monomials whose two exponents are odd by averaging the four sign choices with their signs. With \(Q=(1-x^2)(1-y^2)\), the odd-odd part is
\[
\tfrac14\log\frac{Q+4xy}{Q-4xy}
 =\tfrac12\sum_{\substack{r\ge1\\r\ {\rm odd}}}\frac{(4xy)^r}{rQ^r}.
\]
Write \(F_h(x)=\prod_{i=1}^h(x^2-(2i-1)^2)/(2h)!\), including \(F_0=1\). Extracting the mixed odd coefficient by the binomial theorem gives
\[
\frac{c_d(j)}{2d}=\sum_{h\ge0}\frac{F_h(d)F_h(j)}{2h+1}.
\]
Indeed the term \(r=2h+1\) uses
\(\binom{(d+2h-1)/2}{2h}=2^{-2h}F_h(d)\), and its \(j\)-analogue. When summing over positive divisors of \(m\), we may truncate this identity at \(h=(m-1)/2\), because \(F_h(d)=0\) for \(2h\ge d+1\). We only use each fixed polynomial under translations below; we do not use a truncated identity for nonintegral inputs.

## A derivative parity lemma

Call the \(n\)-th derivative at \(t=0\) the \(n\)-th jet. For any odd 2-adic unit \(d\), all jets \(f_n\) of \(F_h(d e^t)\) are 2-adic integers with
\[
 f_n\equiv {\bf1}_{n=h}\pmod2 .
\]
To see this, use \(F_h(x)=2^{2h}[u^{2h}](1+u)^{(x+2h-1)/2}\). Upon differentiating \(n\) times, the coefficient to extract is
\[
 2^{2h}(1+u)^{(d+2h-1)/2}
 \sum_{j=0}^n {n\brace j}(d/2)^j\log^j(1+u).
\]
Here \({n\brace j}\) are Stirling numbers of the second kind, from the exponential generating function for \((e^t-1)^j/j!\). The binomial prefactor has integral 2-adic coefficients. For each tuple of positive log exponents \(a_1,\ldots,a_j\) of sum at most \(2h\), the denominator from \(2^{-j}\prod a_i^{-1}\) has valuation at most \(j+\sum_i(a_i-1)=\sum_i a_i\le2h\). Equality in both inequalities requires the sum to be \(2h\) and every \(a_i\) to be 1 or 2. Thus the parity is \([u^{2h}]T_n(u+u^2)\), where \(T_n(z)=\sum_j{n\brace j}z^j\). Over \(\mathbb F_2\), \(T_0=1\) and \(T_{n+1}=z(T_n+T'_n)\). Write \(T_n(u+u^2)=E(u^2)+uO(u^2)\); substitution in this recurrence shows its successor's even part is \(u^2 E(u^2)\). Thus the even part is \(u^{2n}\), proving the lemma.

For \(h\ge1\), let \(G_{h,m}(t)=F_h(e^t)F_h(m e^{-t})\). Choose the sign of \(m\) to give \(q=\pm m\equiv1\pmod4\). Since \(F_h\) is even and \(L=\log q\in4\mathbb Z_2\), all jets of \(F_h(m e^{-t})\) agree modulo four with those of \(F_h(e^{-t})\): the Taylor shift has nonconstant coefficients \(L^i/i!\in4\mathbb Z_2\) tending to zero. These identities can be checked on the finite sums of exponentials defining each polynomial. The derivative parity lemma and the Leibniz rule show that every jet of the product is even: two odd factors can occur only at order \(2h\), where \(\binom{2h}{h}\) is even.

We need the parity of the jets of \(G_{h,m}/2\). We may replace \(m\) by 1 modulo four in the product jets before dividing by two. The resulting product is even as a function of \(t\), so its odd-order jets vanish. In its order-\(2v\) derivative, pair the terms at \(j\) and \(2v-j\). For \(j<v\) the two signed terms agree, and after division by two their product contains an even factor, because both indices cannot be \(h\). The middle term divided by two is \((-1)^v\binom{2v}{v}f_v^2/2\) for \(v>0\); when \(v=0\) it is also even since \(f_0\) is even. The valuation \(v_2\binom{2v}{v}=s_2(v)\) shows that the only odd jet occurs when \(v=h\) and \(h\) is a power of two. Thus the jets of \(G_{h,m}/2\) reduce modulo two to the indicator of order \(2h\) for a power of two \(h\), and to zero at all orders otherwise.

## Normalized divisor averaging

Use \(D=d/dt\). For an odd prime \(p\), let \(T\) act on these even-in-each-argument kernels by multiplying the first argument by \(p\) and the second by \(p^{-1}\). Equivalently \(T\) translates \(t\) by \(\log(\pm p)\), choosing the sign to lie in \(1+4\mathbb Z_2\). The operator
\[
 {\cal A}_{p,e}=\frac{\sum_{i=0}^{e}(pT)^i}{\sum_{i=0}^{e}p^i}
\]
preserves sequences of integral jets. Its precise action modulo two is \(I+D\) when \(p\equiv3\pmod4\) and \(e\) is odd, and \(I\) otherwise.

Indeed write \(e+1=2^v w\) with \(w\) odd. Factor the numerator into \(\prod_{j=0}^{v-1}(1+(pT)^{2^j})\) and an odd-length geometric sum with ratio \((pT)^{2^v}\); factor the denominator the same way with \(T=I\). Every translation by an element of \(4\mathbb Z_2\) is \(I\) modulo two on integral jets, so the normalized odd-length factor reduces to \(I\). Put \(a=2^j,\ q=p^a,\ \ell=\log(\pm q)\), again with the \(1\pmod4\) sign. The normalized two-term factor is
\[
 I+\frac{q}{1+q}\sum_{i\ge1}\frac{\ell^iD^i}{i!}.
\]
For \(q\equiv3\pmod4\), \(v_2(\ell)=v_2(1+q)\ge2\) (from the logarithm series). Only the coefficient of \(D\) is odd: for \(i\ge2\), \(i v_2(\ell)-v_2(i!)-v_2(1+q)\ge i-1\). For \(q\equiv1\pmod4\) we have \(v_2(1+q)=1\), \(v_2(\ell)\ge2\), so all correction coefficients are even. All series converge on integral jets. The exceptional case occurs only at \(j=0\) for a prime \(p\equiv3\pmod4\), and only when \(v\ge1\). This proves the assertion.

Apply the product of normalized operators for \(p^e\Vert m\) to \(G_{h,m}/2\) at \(t=0\). Its value is exactly
\(\sum_{\delta\mid m}\delta F_h(\delta)F_h(m/\delta)/(2\sigma(m))\).
Modulo two the operator is \((I+D)^k\), so the value is \(\binom{k}{2h}\) for a power of two \(h\), and zero otherwise. In the odd-kernel expansion the factors \(2h+1\) are odd and the \(h=0\) contribution after normalization is 1. Therefore
\[
 \frac{a(m)}{4\sigma(m)}\equiv 1+
  2\sum_{h=1,2,4,\ldots}\binom{k}{2h}\pmod4.
\]
Only \(2h\le k\) matters, within the finite cutoff since \(k\le m-1\) (also at \(m=1\)). By the binary binomial identity, the sum modulo two counts the 1-bits of \(k\) except its units bit. This proves the stated sign.

## Multiples of four

Use the even-even kernel in [batch 895](https://github.com/blakestone-x/math/blob/b8a4b692a89a4599a915380f59aafabb83ef7f11/notes/Fathom-proof-batch-2026-12-10-895utc.md):
\[
 \frac{a(2^bm)}{4(2^bm)\sigma(m)}
 =\sum_{k=1}^{b-1}2^{k-1}\frac1{\sigma(m)}\sum_{\delta\mid m}\delta
 \sum_{r\ge1}\lambda_r P_r(2^{k-1}\delta)P_r(2^{b-k-1}m/\delta),
\]
where \(P_r(x)=\prod_{i=1}^{r-1}(x^2-i^2)\), \(\lambda_1=1\), and \(v_2(\lambda_r)=2s_2(r-1)-v_2(r)\). For odd \(r\ge3\) this is at least two. For \(4\mid r\) use \(s_2(r-1)\ge v_2(r)\ge2\); if \(r\equiv2\pmod4\) and \(r>2\), \(r-1\) has at least two 1-bits. Thus only \(\lambda_2\) has valuation exactly one.

Every normalized monomial moment \(\sum_{\delta\mid m}\delta^{2i+1}(m/\delta)^{2j}/\sigma(m)\) is an odd 2-adic unit by the primewise geometric-sum calculation in 895 (for odd exponent \(E\), the geometric sum has the same valuation as at \(E=1\)). Consequently every normalized polynomial moment in this formula is integral. For \(r=2\), all \(k\ge2\) give another factor of two. At \(k=1\) the polynomial is \((\delta^2-1)((2^{b-2}m/\delta)^2-1)\). Each pair of monomials differing by the factor \(\delta^2\) has the same coefficient modulo two and the same normalized-moment parity; hence their difference vanishes modulo two. Only \(r=1\) remains modulo four, yielding \(2^{b-1}-1\) as claimed.

## Replay

Run `python3 check-next-digit.py`. The checker compares the odd and even conclusions to an exact recurrence from the original generating function, tests the mod-four product jets independently using the expanded polynomials, and exercises the odd-index formula at large indices with many qualifying primes. The checks are diagnostics; the proofs have no cutoff.
