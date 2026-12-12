# A quantitative exceptional-set bound for A245212

This is a quantitative appendix to the [density-one argument](https://github.com/blakestone-x/math/blob/3a7645f1ce143e4afc7140596110759d316b9157/A245212/manuscript.tex#L26-L85). It is separate from the exact \(v_2(n)=36\) support exclusions.

Write
\[
U(n)=n\tau(n),\qquad
H(n)=\sum_{d\mid n}d\tau(d),\qquad
\sigma(n)=\sum_{d\mid n}d.
\]
These functions are multiplicative. For fixed integers \(A,B,C\), \(A\ne0\), let \(E_{A,B,C}(X)\) count the positive integers \(n\le X\) satisfying \(AU(n)=BH(n)+C\sigma(n)\).

**Theorem.** There is an absolute \(c>0\) such that, for all sufficiently large \(X\) (with threshold allowed to depend on \(A\)),
\[
 E_{A,B,C}(X)\ll X\exp(-c\sqrt{\log\log X}).
\]
In particular this bounds the entire equality set \(2U=H+\sigma\) in [A245212](https://oeis.org/A245212). It does not decide whether any non-power of two lies in that equality set. The asymptotic use of Siegel–Walfisz does not give an effective numerical cutoff in this argument.

## 1. Uniform reciprocal mass in the witness classes

Take \(L=\log\log X\), \(Y=\lfloor\sqrt L\rfloor\), \(y=e^Y\), \(k=2\lceil10L\rceil\), and \(z=X^{1/(10k)}\). Assume \(X\) is large enough that \(Y>\max(3,|A|)\) and \(z>y\). Use every prime \(\ell\in[Y,2Y]\), and, for each \(\ell\), the following two reduced classes of primes in \((y,z]\):
\[
 p\equiv -2^{-1}\pmod\ell,\qquad p\equiv -1\pmod\ell.
\]
For any one class let \(\mathcal P\) be its finite set of primes, and \(\mu=\sum_{p\in\mathcal P}1/p\). The prime-counting form of [Siegel–Walfisz (Theorem 10.11)](https://kskedlaya.org/ant/chap-errorbounds2.html) applies uniformly throughout the interval since \(\ell\le2Y\le(\log t)^2\) for \(t\ge y\). Partial summation of
\[
 \pi(t;\ell,a)=\frac{\operatorname{Li}(t)}{\ell-1}
   +O(t/(\log t)^3)
\]
gives
\[
 \mu=\frac{\log\log z-\log\log y}{\ell-1}+O(1).
\]
The normalized endpoint errors are bounded, and the integrated error is dominated by the convergent integral \(\int_y^\infty dt/(t(\log t)^3)\). Here \(\log\log z=L-\log(10k)\) and \(\log\log y=\log Y\). Uniformly over the classes, \(Y/3\le\mu\le2Y\) for sufficiently large \(X\).

## 2. Most integers have an exponent-one witness from every class

For a fixed set \(\mathcal P\) above, even Bonferroni truncation over divisibility events \(p\mid n\) gives the upper bound
\[
 \#\{n\le X:p\nmid n\ \forall p\in\mathcal P\}
 \le \sum_{j=0}^{k}(-1)^j
       \sum_{\substack{T\subseteq\mathcal P\\|T|=j}}
       \left\lfloor\frac{X}{\prod_{p\in T}p}\right\rfloor .
\]
At each order the products are distinct integers not exceeding \(z^k\), so replacing floors by \(X/\prod_{p\in T}p\) costs at most \((k+1)z^k=(k+1)X^{1/10}\). For the truncated reciprocal sum apply the same two consecutive Bonferroni bounds to independent Bernoulli events of probabilities \(1/p\). Its excess above \(\prod_{p\in\mathcal P}(1-1/p)\) is at most the elementary symmetric sum of order \(k+1\), bounded by \(\mu^{k+1}/(k+1)!\). Since \(k\asymp L\) and \(\mu\le2Y\), this is \(o(e^{-Y})\) by the factorial bound. The product is at most \(e^{-\mu}\), giving \(O(Xe^{-Y/3})\) integers missing the given class. Summing over at most \(4Y\) classes gives \(O(XY e^{-Y/3})\).

Discard also the integers divisible by \(p^2\) for some prime \(p>y\). Their number is at most \(X\sum_{m>y}m^{-2}=O(Xe^{-Y})\). Thus outside these two exceptions, every witness class supplies a prime divisor of exact exponent one. The values \(H(p)=1+2p\) and \(\sigma(p)=1+p\) then imply that each selected \(\ell\) divides both \(H(n)\) and \(\sigma(n)\).

## 3. Simultaneous obstructions force a large divisor

Discard integers divisible by \(p^{Y-1}\) for any prime \(p\). There are at most
\[
 X\sum_{m\ge2}m^{1-Y}\ll X2^{-Y}
\]
such integers, by an integral bound on the tail. In every remaining integer \(n=\prod p^{e_p}\), \(e_p+1<Y\), so none of the primes \(\ell\in[Y,2Y]\) divides the product \(\tau(n)=\prod_p(e_p+1)\).

If an integer outside all the discarded sets satisfies the equality, then every selected \(\ell\) divides \(AU(n)\); since \(\ell>|A|\), it divides \(U(n)\). As it does not divide \(\tau(n)\), it divides \(n\). Hence the product \(M=\prod_{Y\le\ell\le2Y,\ \ell\ {\rm prime}}\ell\) divides \(n\). The prime number theorem gives \(\log M\ge Y/2\) for all sufficiently large \(Y\), so there are at most \(Xe^{-Y/2}\) such multiples. Adding the three discarded counts and absorbing the \(Y\) factor, then using \(Y\sim\sqrt{\log\log X}\), proves the theorem.

**Scope of the improvement.** This argument uses simultaneous divisibility by all obstruction primes in the moving interval. It provides an asymptotic decay rate, not a proof of the Krizek equivalence on every integer, a numerical exception list, or a priority claim.
