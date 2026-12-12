# Proof batch 895: exact 2-adic valuation of A292180 on multiples of four

**Theorem.** For the sequence [A292180 of Paul D. Hanna](https://oeis.org/A292180/internal), let \(n=2^b m\) with \(m\) odd and \(b\ge2\). Then
\[
v_2(a(n))=b+2+v_2(\sigma(m)).
\]
In particular \(v_2(a(2^b))=b+2\) for every \(b\ge2\). This gives exact valuations for all multiples of four, even when \(v_2(\sigma(m))\) is arbitrarily large. The formula for general odd \(n\) is not asserted. See [batch 894](Fathom-proof-batch-2026-12-10-894utc.md) for the all-index congruence modulo 64 and credit for the previously solved odd-square conjecture.

## Even-even coefficient kernel

For positive \(d,j\), set \(c_d(j)=[y^j]((1+y)/(1-y))^d\). Pairing the positive and negative indices in Hanna's series gives \(a(n)=2\sum_{dj=n,\ d+j\ {\rm even}}c_d(j)\). The mixed coefficients of \(-\log D(x,y)\), where \(D(x,y)=1-x-y-xy\), are \(c_d(j)/d\): indeed
\[
-\log D(x,y)=-\log(1-y)-\log\!\left(1-x\frac{1+y}{1-y}\right).
\]
These are identities of formal power series over \(\mathbb Q\). Average over the four independent sign changes of \((x,y)\) to extract even-even coefficients. With \(Q=(1-x^2)(1-y^2)\), the products of the two pairs with equal/opposite signs are \(Q-4xy\) and \(Q+4xy\). Their total product is \(Q^2-16x^2y^2\), so after discarding terms depending only on one variable the even-even part is
\[
-\tfrac14\log\!\left(1-\frac{16x^2y^2}{(1-x^2)^2(1-y^2)^2}\right).
\]
Thus, for \(d=2u,\ j=2v\) with \(u,v\ge1\),
\[
\frac{c_{2u}(2v)}{2u}
=\sum_{r\ge1}\frac{16^r}{4r}
   \binom{u+r-1}{2r-1}\binom{v+r-1}{2r-1}.
\]
The sums are finite by the usual zero convention. Define \(P_r(z)=\prod_{i=1}^{r-1}(z^2-i^2)\), with \(P_1=1\). Since \(\binom{u+r-1}{2r-1}=uP_r(u)/(2r-1)!\), we may write
\[
c_d(j)=d^2j\,U(u,v),\qquad
U(u,v)=\sum_{r\ge1}\lambda_r P_r(u)P_r(v),
\qquad
\lambda_r=\frac{2^{4r-4}}{r((2r-1)!)^2}.
\]
Here \(\lambda_1=1\), and \(\lambda_r\in2\mathbb Z_2\) for every \(r\ge2\). In fact, Legendre's factorial formula gives
\[
v_2(\lambda_r)=2s_2(2r-1)-2-v_2(r)
             =2s_2(r-1)-v_2(r),
\]
where \(s_2\) counts 1-bits. If \(r\) is even, \(r-1\) ends in at least \(v_2(r)\) ones, so the valuation is at least one. If \(r\ge3\) is odd the valuation is at least two.

## The divisor sum preserves the leading digit

Write \(d=2^k\delta\) for every contributing factorization, with \(1\le k<b\) and \(\delta\mid m\). For \(e=m/\delta\) we get
\[
\frac{a(n)}{4n}
=\sum_{k=1}^{b-1}2^{k-1}\sum_{\delta\mid m}
\delta\,U(2^{k-1}\delta,2^{b-k-1}e).
\]
Put \(s=v_2(\sigma(m))\). For all nonnegative \(i,\ell\) the integer
\[
\sum_{\delta\mid m}\delta^{2i+1}(m/\delta)^{2\ell}
\]
has valuation exactly \(s\). To see this, factor the sum into prime-power factors. For \(p^t\Vert m\) its local factor is an odd unit times \(\sum_{h=0}^t p^{h E}\), with odd, possibly negative \(E=2i+1-2\ell\). Reversing the summation if \(E<0\) changes only an odd unit, so assume \(E>0\). If \(t+1\) is odd the sum is odd; otherwise the 2-adic lifting-the-exponent formula for the geometric sum gives \(v_2(p^E+1)+v_2(t+1)-1\), which equals \(v_2(p+1)+v_2(t+1)-1\) since \(E\) is odd. This is exactly the valuation for exponent \(E=1\), i.e. that of \(\sigma(p^t)\).

For \(r\ge2\) expand \(P_r(2^{k-1}\delta)P_r(2^{b-k-1}e)\) as an integer combination of \(\delta^{2i}e^{2\ell}\). The divisor sum of each term after multiplication by \(\delta\) is divisible by \(2^s\); its coefficient \(\lambda_r\) supplies one more power of two. A common finite truncation is allowed, since \(P_r(u)=0\) for \(r>u\). The \(r=1\) term contributes \((2^{b-1}-1)\sigma(m)\), of valuation exactly \(s\). Consequently \(v_2(a(n)/(4n))=s\), as claimed.

## Independent diagnostic

Run `python3 tools/check-a292180-even-valuation.py`. It checks the local valuation and kernel identity against exact differential recurrence coefficients, then validates the stated valuation on the 2,048 multiples of four up to 8,192. The proof is not restricted to this range.
