# A245212: a stronger quantitative exceptional-set bound

Let \(U(n)=n\tau(n)\), \(H(n)=\sum_{d\mid n}d\tau(d)\), and
\(\sigma(n)=\sum_{d\mid n}d\), where \(\tau(n)\) counts the positive
divisors. This appendix strengthens the [density-one theorem](https://github.com/blakestone-x/math/blob/3a7645f1ce143e4afc7140596110759d316b9157/A245212/manuscript.tex#L24-L79) for [Krizek's second divisor-moment identity](https://oeis.org/A245212). It is independent of the exact fixed-exponent certificates.

**Theorem.** For any fixed integers \(A,B,C\) with \(A\ne0\), write
\[
E_{A,B,C}(X)=\#\{1\le n\le X:AU(n)=BH(n)+C\sigma(n)\}.
\]
As \(X\to\infty\),
\[
E_{A,B,C}(X)\ll X\exp\!\left(-\frac{1}{100}
                    \frac{\log\log X}{\log\log\log X}\right).
\]
The threshold for sufficiently large \(X\) may be ineffective. In
particular, the estimate for \((A,B,C)=(2,1,1)\) counts the entire
equality set, which includes the powers of two; it does not prove the
unrestricted conjecture.

## 1. Uniform witness mass and overlap

All logarithms are natural. For sufficiently large \(X\), put
\[
L=\log\log X,\quad Y=\lfloor L/100\rfloor,\quad
y=e^Y,\quad k=2\lceil10L\rceil,\quad z=X^{1/(10k)},\quad
J=\log\log z-\log\log y=L-\log(10k)-\log Y.
\]
In particular \(z>y\), \(0.9L\le J\le L\), and \(100Y\le L\le200Y\).
Let \(\mathcal L\) be the primes in \([Y,2Y]\), and let
\(M=|\mathcal L|\). The prime number theorem gives, for large \(Y\),
\[
\frac{Y}{2\log Y}\le M\le\frac{2Y}{\log Y}.
\]
Take \(Y>\max(4,|A|)\). For each \(\ell\in\mathcal L\), use the two
sets of primes \(y<p\le z\) in the reduced classes
\(-2^{-1}\bmod\ell\) and \(-1\bmod\ell\), respectively. A prime in one
of these sets dividing \(n\) is a witness for that class. Exact
exponent one will be imposed in Section 3.

For a reduced residue \(a\bmod q\) and \(q\le4Y^2\), the standard
log-power form of [Siegel-Walfisz (Theorem 10.11)](https://kskedlaya.org/ant/chap-errorbounds2.html)
gives
\(\pi(t;q,a)=\operatorname{Li}(t)/\varphi(q)+O(t(\log t)^{-3})\)
uniformly for \(y\le t\le z\): indeed
\(q\le4Y^2\le Y^3\le(\log t)^3\). Partial summation gives
\[
\sum_{\substack{y<p\le z\\p\equiv a\pmod q}}\frac1p
  =\frac{J}{\varphi(q)}+O(Y^{-2}).
\]
The main term follows by integrating \(1/(t\log t)\); the error
contains two endpoint contributions \(O(Y^{-3})\) and the integral
\(O(\int_y^\infty dt/[t(\log t)^3])=O(Y^{-2})\). The constants are
uniform in both modulus and residue.

Thus each individual witness class has reciprocal mass at least
\(44\) and at most \(500\) for large \(X\): the main term is at least
\(0.9L/(2Y)\ge45\) and at most \(L/(Y-1)\le400\). For two chosen
classes belonging to distinct \(\ell,\ell'\), their intersection is
one reduced class modulo \(\ell\ell'\) by the Chinese remainder
theorem, and hence has reciprocal mass at most \(900/Y\). Here
\(\varphi(\ell\ell')=(\ell-1)(\ell'-1)\ge Y^2/4\), giving main term
at most \(800/Y\), and the same uniform error is \(O(Y^{-2})\).

Put \(s=\lceil M/2\rceil\). For any \(s\) distinct \(\ell\)'s, choose
one class at each; write \(\mathcal P\) for the union of the chosen
prime sets and \(\mu(\mathcal P)=\sum_{p\in\mathcal P}1/p\).
The first two inclusion-exclusion terms, applied with weights
\(1/p\), yield
\[
44s-\frac{900}{Y}\binom{s}{2}
  \le\mu(\mathcal P)\le 500s.
\]
In particular \(20s\le\mu(\mathcal P)\le1000Y/\log Y\) for
sufficiently large \(X\): the overlap term is at most
\(900s/\log Y=o(s)\).

## 2. A simultaneous missing-witness bound

For any such union \(\mathcal P\), the number of \(n\le X\) divisible
by none of its primes is bounded above by the even Bonferroni
truncation
\[
\sum_{j=0}^{k}(-1)^j
 \sum_{\substack{S\subseteq\mathcal P\\|S|=j}}
   \left\lfloor\frac{X}{\prod_{p\in S}p}\right\rfloor.
\]
The empty product is \(1\). Within each order \(j\), the products are
distinct positive integers at most \(z^j\). Thus replacing all floors
by their real arguments costs at most \((k+1)z^k=(k+1)X^{1/10}\)
in absolute value. After replacement the truncated sum divided by
\(X\) exceeds \(\prod_{p\in\mathcal P}(1-1/p)\) by at most the
\((k+1)\)-st elementary symmetric sum of the \(1/p\)'s. This follows
by applying the consecutive even and odd Bonferroni bounds to
independent events of probabilities \(1/p\). The symmetric sum is
at most \(\mu(\mathcal P)^{k+1}/(k+1)!\), by expansion of the
\((k+1)\)-st power of the sum. Consequently the count is at most
\[
X e^{-20s}
+X\left(\frac{e\mu(\mathcal P)}{k+1}\right)^{k+1}
+(k+1)X^{1/10}.
\]
All bounds are uniform in the chosen classes. Since
\(\mu(\mathcal P)=O(L/\log L)\) and \(k+1\ge20L\), the middle term
divided by \(X\) is at most
\((\log L)^{-(k+1)/2}\) for large \(X\).

For a given \(n\), call \(\ell\) bad when at least one of its two
classes supplies no witness. If at least \(s\) primes are bad, choose
exactly \(s\) and a missing class at each. Then \(n\) avoids every
prime in the corresponding union \(\mathcal P\). There are at most
\(\binom Ms2^s\le3^M\) choices. In the total bound from these choices,
the principal term is at most \(X e^{-8M}\), since
\(20s-M\log3\ge(10-\log3)M>8M\). Both remaining terms are
\(o(Xe^{-8M})\), using \(M=O(L/\log L)\) and \(\log X=e^L\).
Thus the number of \(n\le X\) with at least \(s\) bad primes is
\(O(X e^{-8M})\).

## 3. Exponent-one witnesses, \(\tau\), and the surviving-subset count

The number of \(n\le X\) divisible by \(p^2\) for any prime \(p>y\)
is at most \(X\sum_{m>y}m^{-2}=O(Xe^{-Y})\). Off this set, all the
witnesses have exact exponent one. Further remove the multiples of
\(m^{Y-1}\) for any integer \(m\ge2\); their number is at most
\[
X\sum_{m\ge2}m^{1-Y}
 \le X\left(2^{1-Y}+\frac{2^{2-Y}}{Y-2}\right)
 =O(X2^{-Y}).
\]
Every exponent \(e\) of each remaining \(n\) then satisfies
\(e+1\le Y-1\). Hence no \(\ell\in\mathcal L\) divides
\(\tau(n)=\prod_{p^e\parallel n}(e+1)\).

If \(n\) also lies outside the bad-prime exceptional set, it has at
least \(M-s+1\ge s\) good \(\ell\)'s. At such an \(\ell\), a witness
in the first class contributes the factor \(H(p)=1+2p\) to \(H(n)\),
and a witness in the second contributes \(\sigma(p)=1+p\) to
\(\sigma(n)\), by multiplicativity and exact exponent one. It
follows that \(\ell\) divides both \(H(n)\) and \(\sigma(n)\). If the
equality holds, then \(\ell\mid AU(n)\); since \(\ell>|A|\) and
\(\ell\nmid\tau(n)\), this forces \(\ell\mid n\).

The good primes can depend on \(n\). To count the equalities,
therefore choose a subset of exactly \(s\) of them and sum over all
such subsets, rather than treating the product as fixed for all
\(n\). For each subset its distinct-prime product is at least \(Y^s\)
and divides \(n\), so the number of such \(n\le X\) is at most
\[
X\binom MsY^{-s}\le X2^M Y^{-M/2}\le Xe^{-Y/8}.
\]
For the last inequality use \(\log Y\ge4\log 2\) and
\(M\ge Y/(2\log Y)\).

Combining the four sets gives
\[
E_{A,B,C}(X)\ll X\left(e^{-8M}+e^{-Y}+2^{-Y}+e^{-Y/8}\right).
\]
Since \(Y\ge L/200\) for large \(L\), the first term has
\(8M\ge 4Y/\log Y\ge L/(50\log L)\); the other three exponents are
positive constants times \(Y\). This proves the stated bound with
\(1/100\). The numerical exponent coefficient does not specify an
effective cutoff in \(X\).
