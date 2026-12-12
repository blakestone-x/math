# The mean number of ordered solutions is the same for every fixed shift

For a fixed integer \(k\ge1\), write
\[
 C_k(n)=\#\{(a,b)\in\mathbb Z_{>0}^2:n(n+k)=a(a+k)+b(b+k)\}.
\]
Pairs are ordered; a diagonal pair counts once. For every fixed \(k\ge1\),
\[
 \sum_{1\le n\le X}C_k(n)=\frac{2}{\pi}X\log X+O_k(X).
\]
Equivalently, the mean is \((2/\pi)\log X+O_k(1)\). The leading term is independent of the shift, for both odd and even shifts. This is a specialization of the classical quadratic divisor-sum method; see [Kostadinka Lapkova’s discussion of the quadratic divisor problem](https://doi.org/10.1007/s00605-017-1061-y) for related methods and older references. No priority, uniform-in-\(k\) error bound, or error-term improvement is asserted.

## Reduction to divisors supported on primes \(1\bmod4\)

Set \(M=n^2+(n+k)^2\). Let \(Q(n)\) be the product of the full prime powers in \(M\) whose primes are \(1\bmod4\). Completing squares gives \(x=2a+k,\ y=2b+k,\ x^2+y^2=2M\). For odd \(k\), \(2M\equiv2\bmod4\) forces \(x,y\) odd; for even \(k\), \(2M\equiv0\bmod4\) forces both even. Thus the parity condition on \(x,y\) is automatic and positivity of \(a,b\) is equivalent to both \(x,y>k\).

By Jacobi's two-square theorem, \(2M\) has \(4\tau(Q(n))\) signed ordered representations, since its primes \(3\bmod4\) have even exponents. There are either zero or four axial representations. On the nonaxial representations each positive ordered pair admits four sign choices. For each prescribed positive \(x\le k\) at most one positive \(y\) can occur, and the same applies with the roles reversed. Therefore
\[
 C_k(n)=\tau(Q(n))+O(k+1)
\]
uniformly in \(n\). For the original shift five the [exact formula](README.md) is \(\tau(M)-2\).

The discarded prime powers are bounded uniformly in \(n\). Indeed, divide both \(n,n+k\) by \(g=\gcd(n,k)\). Their resulting coprime sum of two squares has no prime divisor \(3\bmod4\), and its power of 2 is at most \(2\). Since \(g\mid k\), this gives \(1\le M/Q(n)\le2k^2\). In particular \(c_k n\le\sqrt{Q(n)}\le C_k' n\) for positive constants depending only on \(k\).

## The residue count and its constant

Let \(\rho_k(d)\) count roots of \(M(n)\equiv0\bmod d\) if every prime divisor of \(d\) is \(1\bmod4\), and be zero otherwise. Put \(\rho_k(1)=1\). The function is multiplicative. For \(p\equiv1\bmod4\), let \(v=v_p(k)\). The identity \(2M=(2n+k)^2+k^2\) gives
\[
 \rho_k(p^m)=
 \begin{cases}
 p^{\lfloor m/2\rfloor}, & 1\le m\le 2v,\\
 2p^v,& m>2v .
 \end{cases}
\]
In the first range one solves \(y^2\equiv0\bmod p^m\). In the second, \(y\) must have valuation exactly \(v\), and division by \(p^{2v}\) gives two simple roots modulo \(p^{m-2v}\), each with \(p^v\) lifts in the original variable.

Write \(F_v(x)=\sum_{m\ge0}\rho_k(p^m)x^m\) at the fixed prime. The ordinary factor is \(F_0(x)=(1+x)/(1-x)\). At \(x=1/p\) even the singular primes give exactly the same value:
\[
 F_v(1/p)=1+2\sum_{r=1}^v p^{-r}+\frac{2p^{-v-1}}{1-p^{-1}}
 =\frac{1+p^{-1}}{1-p^{-1}} .
\]
For \(\Re(s)>1\), the Euler product is therefore
\[
 \sum_{d\ge1}\frac{\rho_k(d)}{d^s}
 =\frac{\zeta(s)L(s,\chi_4)}{\zeta(2s)}\,B_k(s),\qquad
 B_k(s)=\frac{1}{1+2^{-s}}\prod_{\substack{p\mid k\\p\equiv1(4)}}
 \frac{F_{v_p(k)}(p^{-s})}{F_0(p^{-s})}.
\]
Here \(\chi_4\) is the nonprincipal character modulo four. Each finite-prime correction has an absolutely convergent coefficient series at \(s=1/2\): as a function of \(x\) its denominator is at most \(1+x\), with polynomial numerator. Also \(B_k(1)=2/3\), independent of \(k\).

For completeness, the hyperbola method and bounded partial sums of \(\chi_4\) give \(\sum_{d\le T}(1*\chi_4)(d)=(\pi/4)T+O(\sqrt T)\). Indeed the sum with the \(\chi_4\) variable at most \(\sqrt T\) equals \(T\sum_{m\le\sqrt T}\chi_4(m)/m+O(\sqrt T)\); the rest and the hyperbola overlap are \(O(\sqrt T)\). Convolving with \(\mu\) on squares and with the coefficients \(b(j)\) of \(B_k\) now gives
\[
 \sum_{d\le T}\rho_k(d)=\frac{1}{\pi}T+O_k(\sqrt T\log(2T)).
\]
The error follows from \(\sum_{h\le\sqrt T}1/h\ll\log(2T)\) and \(\sum_j|b(j)|/\sqrt j<\infty\). Extending the main term to the whole series costs \(O_k(\sqrt T)\) by \(\sum_{h>Y}h^{-2}=O(\min(1,1/Y))\). Its coefficient is \((\pi/4)\zeta(2)^{-1}(2/3)=1/\pi\). Partial summation yields
\[
 \sum_{d\le Y}\rho_k(d)/d=(1/\pi)\log Y+O_k(1).
\]

## Summing the divisor pairs

Pair divisors of \(Q(n)\) above and below its square root. The possible central unpaired divisor changes the sum by at most \(X\). Put \(Y=C_k'X\). For \(d\le Y\) supported on split primes, the number of \(n\le X\) with \(d\mid M(n)\) and \(d\le\sqrt{Q(n)}\) is \(X\rho_k(d)/d+O_k(\rho_k(d))\). Before the square-root condition, this is the usual residue-class count. Removing the condition costs only the solutions with \(n<d/c_k\), at most \(O_k(\rho_k(d))\), by the bound on \(\sqrt{Q(n)}\). Consequently the divisor pairs contribute
\(2X\sum_{d\le Y}\rho_k(d)/d+O_k(X)=(2/\pi)X\log X+O_k(X)\).
The bounded loss from axes and positivity costs \(O_k(X)\) as well. This proves the formula.

## The shift-five companion and its odd terms

For \(k=5\), the number \(C_5(n)=\tau(M)-2\) is odd exactly when \(M\) is square, since divisors pair off unless \(M\) is a square. Modulo five, \(M\equiv2n^2\) forces \(5\mid n\). Put \(n=5h\); then \(M=25(h^2+(h+1)^2)\), and the square condition becomes \((2h+1)^2-2z^2=-1\). Thus the indices with an odd number of ordered solutions are exactly five times the positive terms of [OEIS A001652](https://oeis.org/A001652), starting \(15,100,595,3480\). For example at \(n=15\) the three ordered positive pairs are \((6,13),(10,10),(13,6)\).

[Reproducibility](verify-shift-mean.py): exact counts for both parities of shifts, local root counts at prime powers, and the Pell odd indices are checked separately. Finite checks are not used in the asymptotic proof.
