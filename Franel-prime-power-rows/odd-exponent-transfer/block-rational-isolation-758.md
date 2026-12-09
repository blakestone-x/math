# Prime isolation for nonintegral rational zeros in every low-multiplier block

This extends the prime-isolation method of [multiplier one](transfer-rational-zeros.md) and [multiplier two](multiplier-two-rational-all-odd-754.md). The conclusion here concerns **nonintegral rational** exponents, not all possible integer zeros.

Let \(p\) be odd, \(P=p^q\), \(U=P/p\), \(1\le a<p\), \(0\le b<a\), and \(T=\binom{a-1}b\). Set \(R=2^{a(P-U)}\). Use the normalized block interpolation
\[
 H_{P,b}(z)=\sum_{k=0}^{P-1}(-1)^k
 \left\langle\frac{\binom{aP-1}{bP+k}}T\right\rangle^z,\qquad
 D_{P,b}(z)=H_{P,b}(z)-R^zH_{U,b}(z),
\]
where angle brackets denote the principal part of a \(p\)-adic unit. The ratios are \(p\)-units and reduce to \((-1)^k\) by Lucas. The normalization \(R\) is principal. Interpret the definition with \(U=1\) literally at bottom depth.

**Theorem.** If some prime \(\ell\) satisfies \(aP/(a+1)<\ell<P\), \(\ell^2>aP-1\), and \(\ell\nmid p-1\), then for **every** block \(b\) the discrepancy \(D_{P,b}\) has no zero in \((\mathbb Q\setminus\mathbb Z)\cap\mathbb Z_p\). For each fixed \(a<p\), the prime conditions hold for all sufficiently large \(q\), by the prime number theorem in a fixed-ratio interval. In particular for \(a=3,4,5\) and \(a<p\) they hold at every \(q\ge2\): [Nagura's theorem](https://doi.org/10.3792/pja/1195570997) applies at \(x=aP/(a+1)\), with \(6x/5\le P\), except possibly for \(p=5,q=2\), where \(\ell=23\) works for both possible \(a\).

## The valuation support translates, but its size and sign do not

Put \(\delta=P-\ell\), an even positive number (the inequalities force \(\ell>2\)). Then \(a\delta<\ell\). The prime \(\ell\) is absent from the parent row because \(aU\le aP/(a+1)<\ell\), and from \(T\) and \(R\). For the child row there are no higher \(\ell\)-power terms in Legendre's factorial valuation because \(\ell^2>aP-1\). Write \(j=bP+k\) with \(0\le k<P\). The only relevant floors are
\[
 \left\lfloor\frac{aP-1}{\ell}\right\rfloor=a,\quad
 \left\lfloor\frac j\ell\right\rfloor=b+\mathbf1_{k\ge\ell-b\delta},\quad
 \left\lfloor\frac{aP-1-j}\ell\right\rfloor=a-b-\mathbf1_{k\ge(a-b)\delta}.
\]
These follow from \(a\delta<\ell\) and \(0\le k<\ell+\delta\). Thus valuation one occurs on the half-open interval
\[
 (a-b)\delta\ \le k <\ \ell-b\delta,
\]
and valuation zero elsewhere. The interval starts even and has the same odd positive length \(\ell-a\delta\) on every block. Its signed principal-unit summands at any \(z\in\mathbb Z_p\) have sum \(1\bmod p\), so do not cancel.

## Rational exponents

Suppose \(z=m/d\) is in lowest terms, \(d>1\), \(p\nmid d\). Over \(K=\mathbb Q(\mu_{\mathrm{lcm}(d,p-1)})\), choose the principal \(d\)th roots \(x_\lambda\) of \(\langle\lambda\rangle\) for all primes \(\lambda\) involved. Let \(E_0=K(x_\lambda:\lambda\ne\ell)\). The separation above gives \(D_{P,b}(z)=L_0+x_\ell^m L_1\) with \(L_0,L_1\in E_0\) and \(L_1\ne0\), since the isolated interval's actual sum is \(1\bmod p\). A zero would put \(x_\ell^m\in E_0\). The monomial eigenvectors in the Kummer radicals spanning \(E_0/K\) then supply a monomial \(B\) in the other radicals with the same character as \(x_\ell^m\), so \(x_\ell^m/B\in K\). At an integer-normalized valuation of \(K\) above \(\ell\), apply the valuation to the \(d\)th power of this quotient. All other radicals have \(d\)th powers of valuation zero there (their Teichmüller parts are roots of unity); the \(\ell\)-radical has \(d\)th power of valuation \(e_\ell\), the ramification index. Consequently \(d\mid m e_\ell\), and coprimality gives \(d\mid e_\ell\). As \(\ell\nmid p-1\), the cyclotomic index is 1 if \(\ell\nmid d\), or has \(\ell\)-adic valuation \(v_\ell(d)-1\) otherwise. Neither permits the divisibility, proving the theorem.

The [checker](verify-block-rational-isolation-758.js) tests 29,719,244 literal factorial valuations and the exact signed noncancellation on 3,296 blocks. Its [output](verify-block-rational-isolation-758.out) separates audited parameters from small cases where its prime selection does not meet the hypothesized inequalities.
