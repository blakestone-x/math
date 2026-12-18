# Fixed cofactors of repeated even Gutkin indices

No historical-priority claim is made. This uses the even-index endpoint congruence (3637), exact local packets (3638), and complementary deficiency argument (3642).

**Theorem.** Fix an even integer \(c\ge2\) and an odd prime \(p\nmid c\) with \(\gcd(c,p-1)=2\). Consider the reduced Gutkin polynomial \(Q_n\) at each index \(n=cp^A\), \(A\ge1\).

1. If \(p^A>4c^4\), then \(Q_n\) is irreducible when \(A\) is odd or \(c\) is not four times the square of an odd integer. If \(p>c\), every odd exponent works without a size restriction.
2. For \(c=4m^2\) with \(m\) odd and \(p>c+1\), the number of exponents \(A\le X\) for which the argument does not establish irreducibility is \(O_{c,p}(X^{\log_p(c+1)})\). In particular the proved exponents have density one in this thin sequence. This includes \(c=4\) and every fixed \(p\equiv3\bmod4\) with \(p\ge7\).

Neither assertion settles the general Gutkin conjecture. No condition at any prime dividing the fixed cofactor is used.

## One-prime exact complementary reduction

Suppose \(Q_n=FG\) for proper nonconstant positive-leading primitive factors with odd leads \(1<L\le M\), \(LM=n-1\). Put \(C=F(-1)\), \(K=G(-1)\), both positive, \(CK=n/2\). Write \(b=v_p(C)\) and \(j=\max(b,A-b)\ge A/2\). The 3637 congruences give \(n^2/C\mid L^n-1\) and \(n^2/K\mid M^n-1\). Since \(\gcd(n,p-1)=\gcd(c,p-1)=2\), both leads have order dividing two modulo \(p\). Odd LTE gives \(L\equiv\pm1\bmod p^{A-b}\) and \(M\equiv\pm1\bmod p^b\); transfer through \(LM\equiv-1\bmod p^A\) yields \(L\equiv\pm1\bmod p^j\). Exponent zero in either individual congruence requires no condition.

For any divisor \(D\mid n\) such that \(D\mid L^2-1\), put \(W=n/D\) and \(k=(L^2-1)/D\). Since \(L^2\le n-1\), \(1\le k<W\). The identity \(k(n-1)=W(L^2-1)-k\) gives \(L\mid W+k\), hence \(L\le2W-1\). Take \(D=p^j\), so \(W=cp^{A-j}\). Oddness and the sign congruence give \(L\ge2p^j-1\). Thus \(P=p^{2j-A}\le c\), already forcing \(P=1\) and \(A\) even if \(p>c\).

More generally write \(L=2\ell p^j+\sigma\) with \(\ell\ge1\) integer and \(\sigma\in\{-1,1\}\). The bounds \(L\le2c p^{A-j}-1\) and \(L\ge2\ell p^j-1\) give \(\ell P\le c\). Now \(4\ell^2 P n=c(2\ell p^j)^2\), while \(n\equiv1\bmod L\) and \(2\ell p^j\equiv-\sigma\bmod L\). Therefore
$$
L\mid c-4\ell^2P,\qquad |c-4\ell^2P|\le4c^2.
$$
If \(p^A>4c^4\), then \(p^j\ge p^{A/2}>2c^2\), so the integer \(L\ge2p^j-1\) exceeds \(4c^2\). This forces \(c=4\ell^2P\); as \(p\nmid c\), \(P=1\), \(A=2a\) and \(c=4m^2\) with \(m=\ell\). In this residual case put \(V=p^a\), \(U=mV=\sqrt n/2\). We necessarily have \(L=2U-1\), since the plus sign would exceed \(\sqrt{n-1}\). Thus \(M=2U+1\). Also \(b=a\) since \(j=a\), so \(V\le C\le(c/2)V\), the latter by \(K\ge V\).

## Exclusion of even m by the 2-adic endpoint congruence

Assume \(m\) is even and put \(u=v_2(m)\ge1\). Since \(U=mV\) and \(V\) is odd, both \(L+1\) and \(M-1\) equal \(2U\) and have valuation \(u+1\); the other two neighbors of these leads have valuation 1. With \(s=v_2(n)=2u+2\), the elementary 2-adic LTE identity of 3637 gives
$$
v_2(L^n-1)=v_2(M^n-1)=s+(u+1)=3u+3.
$$
The corresponding divisibilities \(n^2/C\mid L^n-1\) and \(n^2/K\mid M^n-1\) therefore give \(v_2(C),v_2(K)\ge 2s-(3u+3)=u+1\). Their sum, however, is \(v_2(n/2)=s-1=2u+1\), impossible. Thus only odd \(m\) remains.

## Rare exponents in the exceptional square cofactors

Fix \(c=4m^2\) and the prime \(p\) as above. Assume \(p>c+1\), as asserted in part 2. (Under the gcd assumption, \(p>c\) is equivalent here, since \(p=c+1\) would give \(\gcd(p-1,c)=c\ge4\).) We henceforth treat only \(A=2a\) with large \(a\) and the remaining candidate just proved.

Let \(d=\deg F\), \(t=n/2-d\), \(x=2U\). The exact 3637 bound gives \(R_n\le\rho=F(1)n^d/(L^nC)\le1\), with \(R_n=(1-1/n^2)(1-1/n)^{-n}/3>1/3\). Since \(1\le F(1)\le n(n^2-1)/6<n^3\) and \(V\le C\le(c/2)V=m x\), we have
$$
t\log n=-n\log(1-1/x)-\log C+\log F(1)-\log\rho.
$$
Using \(x<-x^2\log(1-1/x)<x+1\), and \(0\le-\log\rho<\log 3\) gives
$$
\frac{U}{\log(2U)}-\frac12-\frac{\log m}{\log n}<t<\frac{2U+1}{\log n}+4.
$$
In particular \(t/V=f(a)+O_c(1/V)\), where \(f(a)=m/\log(2m p^a)\).

The exact local packets of 3638 at \(p\mid n\) have total base degree \(cp-2\). Indeed the base degrees contributed by the residues \(+1,-1\) are \(p-3,p+1\); other residue orders contribute \(p\sum_{e\mid c,\,e>2}\varphi(e)=p(c-2)\). At each level \(i=2,\ldots,2a\) the total multiple of \(\varphi_i=(p-1)p^{i-1}\) is \(c\); an allowable subfactor has an integer multiple \(c_i\) between zero and \(c\). Thus
$$
t=cp/2-e_0+\sum_{i=2}^{2a}(c/2-c_i)(p-1)p^{i-1},\qquad 0\le e_0\le cp-2.
$$
If the largest nonzero digit is at \(J\), then its absolute contribution minus all lower possible contributions gives \(|t|\ge(p-1-c/2)p^{J-1}\), since \(|cp/2-e_0|\le cp/2\) and \(\sum_{i=2}^{J-1}\varphi_i=p^{J-1}-p\). This coefficient is positive by \(p>c+1\).

Now take \(a\in[B,2B]\) for large \(B\). Since \(t/V=O_{c,p}(B^{-1})\), every nonzero digit in \(t/V\), indexed by \(r=a+1-i\) and multiplied by \((p-1)p^{-r}\), obeys \(r\ge \lfloor\log_p B\rfloor-O_{c,p}(1)\). This follows from the maximum \(J\) bound and holds trivially for no nonzero digits. Truncate at \(r_1=\lceil2\log_p B\rceil\). The tail is at most \((c/2)p^{-r_1}=O_c(B^{-2})\); the base term \((cp/2-e_0)/V\) and height error are exponentially small in \(B\). Thus \(f(a)\) must lie within \(O_{c,p}(B^{-2})\) of a center specified by the retained digits, of which there are at most \(O_{c,p}((c+1)^{\log_p B})\), because each digit has only \(c+1\) choices. Finally \(|f'(y)|=m\log p/(\log(2m)+y\log p)^2\) is bounded below by a positive constant depending only on c,p times \(B^{-2}\) on \([B,2B]\). Each center therefore accounts for only \(O_{c,p}(1)\) integer exponents in that range. Summing over dyadic blocks gives the claimed exceptional exponent bound, with exponent \(\log_p(c+1)<1\). No assertion is made about what happens at any particular survivor of this sieve.

The historical source [BFLT 1999](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf) proves a density-one result in the index itself; such a result does not imply either the eventual theorem or density one on an exponentially sparse fixed-cofactor prime-power sequence.
