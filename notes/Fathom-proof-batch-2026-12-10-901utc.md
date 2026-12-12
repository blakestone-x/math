# Proof batch 901: exact 2-adic valuations for every nonzero term of A292180

**Theorem.** Let \(a(n)\) be [Paul D. Hanna's A292180](https://oeis.org/A292180/internal), and write \(n=2^b m\) with \(m\) odd and positive. If \(b=1\), \(a(n)=0\). Otherwise
\[
v_2(a(n))=b+2+v_2(\sigma(m)).
\]
Equivalently, for \(n\not\equiv2\pmod4\), the term has exactly as many powers of two as \(4n\sigma(n)\), since \(\sigma(2^b)\) is odd. The case \(b\ge2\) is [batch 895](Fathom-proof-batch-2026-12-10-895utc.md). The exact zeros were noted in the OEIS entry. This manuscript proves the remaining case \(b=0\). It strengthens, and does not claim priority for, [Volkopat's previously verified odd-square parity theorem](https://lefttosolve.com/p/oeis-a292180).

## The odd-odd coefficient kernel

Let \(c_d(j)=[y^j]((1+y)/(1-y))^d\). For odd \(m\), pairing positive and negative indices in Hanna's generating function gives
\[
a(m)/4=\sum_{dj=m} d\,\frac{c_d(j)}{2d}.
\]
For odd \(d,j\), the kernel has the finite expansion
\[
\frac{c_d(j)}{2d}=\sum_{h\ge0}\frac{F_h(d)F_h(j)}{2h+1},\qquad
F_h(z)=\frac{\prod_{i=1}^{h}(z^2-(2i-1)^2)}{(2h)!}.
\tag{1}
\]
In fact the mixed \((d,j)\) coefficient of \(-\log(1-x-y-xy)\) is \(c_d(j)/d\). In the projection odd in each variable, the products for the equal-sign and opposite-sign terms of the logarithm are respectively \(Q-4xy\) and \(Q+4xy\), where \(Q=(1-x^2)(1-y^2)\). Their logarithmic difference yields
\[
\tfrac12\sum_{\substack{r\ge1\\ r\text{ odd}}}\frac{(4xy/Q)^r}{r}.
\]
Writing \(r=2h+1\) gives a factor \(\binom{(d+2h-1)/2}{2h}\) and its \(j\)-analogue. Each is \(2^{-2h}F_h\) at the indicated argument. This proves (1); the product vanishes at a positive odd integer \(z<2h+1\).

## An odd central-factorial jet lemma

For any odd positive integer \(d\), write \(J_{h,n}(d)\) for the \(n\)-th derivative at zero of \(F_h(d\exp t)\). Then
\[
J_{h,n}(d)\in\mathbb Z_2,\qquad J_{h,n}(d)\equiv [n=h]\pmod{2}.
\tag{2}
\]
To prove this, put \(\alpha=(d+2h-1)/2\). Using the coefficient identity for the binomial polynomial and expanding the exponential in \((\exp t-1)\), the derivative is
\[
J_{h,n}(d)=
2^{2h}[u^{2h}](1+u)^\alpha
\sum_{k=0}^n S(n,k)(d/2)^k\log^k(1+u),
\]
where \(S(n,k)\) is a Stirling number of the second kind. A logarithm monomial with \(k\) indices \(a_1,\ldots,a_k\ge1\) has total degree \(A=\sum a_i\le2h\). Its power-of-two denominator, including \(2^k\), has valuation \(k+\sum v_2(a_i)\le A\). This proves integrality. Equality at \(2h\) requires \(A=2h\) and every \(a_i\in\{1,2\}\), because \(v_2(a)\le a-1\) and equality holds only there. The binomial prefactor therefore contributes only its constant term to the reduction modulo 2. Signs and \(d^k\) reduce to 1. The derivative modulo 2 is consequently \([u^{2h}]T_n(u+u^2)\), with \(T_n(z)=\sum_k S(n,k)z^k\).

Over \(\mathbb F_2\), set \(G_n(u)=T_n(u+u^2)=E_n(u^2)+u\,O_n(u^2)\). The recurrence \(T_{n+1}=z(T_n+T_n')\) and \((u+u^2)'=1\) give \(G_{n+1}=(u+u^2)(G_n+G_n')\); its even part is \(u^2E_n(u^2)\). Starting from \(G_0=1\), the even part is \(u^{2n}\), proving (2).

For \(h\ge1\), define \(B(t)=F_h(d\exp t)F_h(j\exp(-t))\) with \(d,j\) positive odd. By (2) all its jets are even: in the product rule the only possibly nonzero term modulo 2 is at derivative \(2h\), and its coefficient is \(\binom{2h}{h}\), which is even.

## Divisor averaging preserves even jets

Work with analytic exponential polynomials in \(t\) over \(\mathbb Q_2\), on \(t\in4\mathbb Z_2\). Their Taylor expansions use derivatives and factorials. The space of functions whose every jet at zero lies in \(2\mathbb Z_2\) is preserved by translations by any \(\ell\in4\mathbb Z_2\), by the Taylor series on every derivative. In fact for \(a\ge1\) and an odd prime \(p\), choose \(q\) to be whichever of \(p^a\) or \(-p^a\) is 1 modulo 4, and let \(\ell=\log q\). Then \(v_2(\ell)=v_2(q-1)\ge2\) and \(v_2(\ell)\ge v_2(1+p^a)\). The normalized operator
\[
\frac{I+p^a T_\ell}{1+p^a}
=I+\frac{p^a}{1+p^a}\sum_{n\ge1}\frac{\ell^n}{n!}\partial_t^n
\tag{3}
\]
therefore preserves even jets: its displayed Taylor multipliers are integral and tend to zero in the 2-adic norm. Indeed \(v_2(n!)\le n-1\), and \(v_2(1+p^a)\le v_2(\ell)\). Here \(T_\ell\) denotes translation by \(\ell\). Multiplication by \(p^a\) of the first argument and \(p^{-a}\) of the second has exactly this translation on \(B\), since \(F_h\) is even.

For each \(p^e\Vert m\), the local divisor sum is \(\sum_{i=0}^{e}(p T)^i\), where \(T\) is the shift for \(p\). Write \(e+1=2^v u\) with \(u\) odd. Factor this sum as
\[
\prod_{k=0}^{v-1}(I+(p T)^{2^k})
\ \sum_{j=0}^{u-1}(p T)^{2^v j}.
\]
Its scalar normalization at \(T=I\) is \(\sigma(p^e)\). After normalization each dyadic factor preserves even jets by (3). The final sum has an odd scalar normalization, so it also preserves even jets. The translations commute for different primes; applying all normalized factors to \(B(t)=F_h(e^t)F_h(m e^{-t})\) and evaluating at \(t=0\) proves
\[
\frac1{\sigma(m)}\sum_{d\mid m}d\,F_h(d)F_h(m/d)\in2\mathbb Z_2
\quad(h\ge1).
\]
Combining this with (1), and using \(F_0=1\), gives \(a(m)/(4\sigma(m))\equiv1\pmod2\). The sum over \(h\) can be truncated uniformly over the finitely many divisors of \(m\), so this needs no interchange of infinite averages. This completes the odd case.

## Diagnostics

`python3 tools/check-a292180-odd-valuation.py` tests the odd kernel against exact recurrence coefficients, computes jets directly as derivatives of polynomials in \(\exp t\), and checks exact valuations at all odd indices through 16,384 and eight large odd indices with high divisor-sum valuations. These are diagnostics, not bounds in the theorem.
