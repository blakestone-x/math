# A uniform logarithmic bound for two remaining odd-prime exponents

Let \(m\) be a fixed positive integer, and \(q<r\) distinct odd primes not dividing \(m\). For the identity
\[
 H(mq^f r^d)+\sigma(mq^f r^d)=2U(mq^f r^d)
\]
with positive \(f,d\), put \(H=H(m)\), \(S=\sigma(m)\), \(U=U(m)\), \(M=H+S\), \(R=q-1\), \(T=r-1\), and write \(\ell(x)=\lfloor\log_2 x\rfloor+1\) for the bit length of a positive integer. Assume just \(r\nmid2U\). Then
\[
 \min(f,d)<k,\qquad
 k=\min\{j\ge1:q^j>Mr^2[(K+1)(j+1)+2r+1]\},\qquad
 K=3+\ell(2M(q+r+1))+\ell(r).
 \tag{1}
\]
This removes any parity requirement or \(H/S\) ratio requirement from the basic logarithmic cutoff. Only finitely many largest primes can be exceptional for a given cofactor \(m\). It also works simultaneously over a bounded range of possible \(r\), by substituting its upper bound into \(K\) and the right side of (1).

## The fully frozen coefficient cannot vanish

Set \(X=q^f,Y=r^d,B=f+1,C=d+1\). After clearing the two local denominators the identity reads \(I XY+L X+N Y+E=0\), where
\[
\begin{aligned}
 I &= H q r(RB-1)(TC-1)+S q r R T-2U BC R^2 T^2,\\
 L &= q[H(RB-1)-SRT],\\
 N &= r[H(TC-1)-SRT],\qquad E=H+SRT>0 .
\end{aligned}
\]
Here \(H\ge S>0\). If \(I=0\), reduction modulo \(r\) gives \(r\mid BC\) (all of \(2U,R,T\) are units modulo \(r\)). At least one of \(L,N\) is negative, since \(X,Y,E>0\).

* If \(L<0\), then \(B<1/R+(S/H)T<r\), so \(C\ge r\). Consequently \(N\ge r S T(r-q)>0\) and \(|L|\le qSRT\). Also \(Y/X\ge r^{r-1}/q^{r-2}>r\). These bounds give \(NY>|L|X\), a contradiction.
* If \(N<0\), then \(C<1/T+(S/H)R<q\), so \(B\ge r\). Consequently \(L\ge qS(q-2)>0\), while
\[
 |N|\le rS[(q-3)(r-1)+1]<r^2S(q-2).
\]
  Moreover \(X/Y\ge q^{r-1}/r^{q-2}>r^2/q\), because \(q^r>r^q\) for \(r>q\ge3\) (the function \((\log x)/x\) decreases for \(x\ge3\)). Hence \(LX>|N|Y\), again a contradiction.

Thus \(I\ne0\). In fact this proof only uses primality of \(r\) and the ordinary prime-power formulas for the two local factors.

## Cutoff and uniform version

Prime-ray divisibility gives
\[
 Y\le 2M(r+f+1)X,\qquad X\le 2M(q+d+1)Y.
\]
The divisibility brackets cannot vanish in a solution, as in the [prime-ray theorem](https://github.com/blakestone-x/math/blob/e4f5c2489caca4624e5b0d4ecfe08abee8157e8f/A245212/prime-rays.tex). If \(s=\min(f,d)\), take binary logarithms of the corresponding inequality with the larger exponent on the left, using \(\log_2(s+1)\le s\), to obtain \(\max(f,d)+1\le K(s+1)\). From the cleared equation and \(|L|,|N|,E\le Mr^2(B+r),Mr^2(C+r),Mr^2\), respectively,
\[
 1\le |I| \le \frac{Mr^2[(K+1)(s+1)+2r+1]}{q^s}.
\]
The right side decreases with \(s\ge1\): its affine numerator grows by a factor less than 2 per step and its denominator by at least 3. This gives (1).

For a bound \(R_0\) on the last prime, set \(K_0=3+\ell(2M(q+R_0+1))+\ell(R_0)\) and replace \(r\) by \(R_0\) in (1) to get one common \(k\). Then if \(f<k\), the first mutual divisibility gives
\[
 q^d<Y\le 2M(R_0+k+1) q^{k-1};
\]
if \(d<k\), the second gives
\[
 q^f\le2M(q+k+1)R_0^{k-1}.
\]
Thus both exponents are bounded before enumerating the last prime. The finitely many exceptional \(r\mid2U(m)\) can be checked separately at fixed support. Once both exponents are fixed, the exact last-base ceiling supplies at most one candidate \(r\). This is useful when the known bound on \(r\) is too large for a direct prime-by-prime support search.
