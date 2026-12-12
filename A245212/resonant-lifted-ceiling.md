# A lifted last-prime ceiling at resonant smallest primes

Let \(p=a+1\ge23\) be prime, \(t=2^p\), \(m=2^{p-1}p^b\) with \(b\ge1\), and write
\[
 P=H(m),\quad S=\sigma(m),\quad M=2U(m),\quad
 k=P/S,\quad \ell=(M-P)/S,\quad \nu=S/M .
\]
Consider a solution \(mq^c r^d\) of [A245212](https://oeis.org/A245212), where \(p<q<r\) are distinct primes and \(c,d\ge1\). Set \(\gamma=P L_q/M\), \(L_v=v/(v-1)\).

**Theorem.** Every such solution has \(q-1<3k\). If its mixed gap is negative, \(\gamma<1\), put
\[
 \widehat\gamma=\gamma+\frac{L_q}{2}\left(\frac{\nu}{2}-\frac{\gamma}{q}\right)_+ ,
 \qquad x_+=\max(x,0).
\]
Then \(\widehat\gamma<1\), and the exact bounds
\[
 \widehat\gamma L_{q+2}>1,\qquad
 r\le1+\left\lfloor\frac{\widehat\gamma}{1-\widehat\gamma}\right\rfloor
 \le1+\left\lfloor\frac{2\gamma}{1-\gamma}\right\rfloor
\]
hold. In particular there is no negative *late* branch beyond the old twice-gap ceiling. Moreover, for every resonant prime \(p\ge29\), any solution has \(q-1\le2k\), so \(\widehat\gamma=\gamma\) and the negative-branch ceiling is simply \(1+\lfloor\gamma/(1-\gamma)\rfloor\). The same slope conclusion holds at any prefix with \(\ell\ge1-1/[4(k+1)]\).

## Check uniform coefficient sizes

Put \(w=p-1,B=b+1,X=p^b,G=wt+1,J=t-1\). The [linear-log bound](resonant-linear-bound.md) gives \(B\le44p\) for \(p\ge23\). Directly from \(H(p^b)=(pBX-\sigma(p^b))/w\) and \(\sigma(p^b)=(pX-1)/w\),
\[
 k=\frac{G}{J}\left(\frac{B}{1-p^{-B}}-\frac1w\right),
 \quad
 \ell=1+\frac{1+1/w-B/(1-p^{-B})}{t-1}.
\]
Hence \(k>wB-1\ge43,\ k+1<89p^2\), and \(1-45p/(2^p-1)<\ell<1.01\). In particular \(\ell>.99\). The first bounds use \(w<G/J<p\) and \(B/(1-p^{-B})<2B\); the lower \(\ell\)-bound uses \(B/(1-p^{-B})<45p\). All comparisons hold already at \(p=23\) and the exponential denominator only improves with \(p\).

With \(C=c+1,D=d+1\), use \(h_v=L_v-S_v/(v-1)\), \(S_v<L_v/(e+1)\) for the normalized local sigma ratio. The normalized right side is strictly below \((k+1/4)L_q^2/(k+\ell)\), since \(CD\ge4\), \(h_v<L_v\), and \(r>q\). Thus \((k+1/4)L_q^2>k+\ell\). If \(x=q-1\ge3k\), then
\[
 (k+\tfrac14)L_q^2-k\le
 (k+\tfrac14)(1+1/(3k))^2-k
 =\frac{11}{12}+\frac{5}{18k}+\frac1{36k^2}<.99 ,
\]
a contradiction. This gives \(x<3k\).

## Lift the mixed limit before taking a last-prime cap

The normalized exact identity through the prefix is \(1=(P/M)h_q h_r+\nu S_qS_r\). Since \(h_r<L_r\) and \(S_r<L_r/D\), its right side is strictly smaller than
\[
 L_r\left[\gamma+S_q\left(\frac{\nu}{D}-\frac{\gamma}{q}\right)\right]
 \le L_r\left[\gamma+\frac{L_q}{2}\left(\frac{\nu}{2}-\frac{\gamma}{q}\right)_+\right].
\]
Hence \(1<\widehat\gamma L_r\), and then also \(1<\widehat\gamma L_{q+2}\), since \(r\ge q+2\).

If \(x\le2k\), the lift is zero. If \(2k<x<3k\), then \(\gamma<1\) because \(\ell x>k\). Its relative lift satisfies
\[
 \frac{\widehat\gamma-\gamma}{1-\gamma}
 = L_q\frac{x-2k}{4(\ell x-k)}
 \le\frac{29/28}{4(3\ell-1)}<\frac17.
\]
Indeed the rational function of \(x\) increases for \(x>2k\) when \(\ell>.99\), and \(q\ge29\). Now \(\gamma>1/6\) follows from \(k\ge43,\ell<1.01\). Thus
\[
 \frac{\widehat\gamma}{1-\widehat\gamma}
 \le\frac{7\gamma+(1-\gamma)}{6(1-\gamma)}
 \le\frac{2\gamma}{1-\gamma}.
\]
The last-base bound follows from \(1<\widehat\gamma L_r\) and can be implemented with the exact numerator and denominator
\[
 \widehat\gamma=\frac{q[4P(q-1)+(S(q-1)-2P)_+]}{4M(q-1)^2}.
\]

## Entire high-slope side ruled out for \(p\ge29\)

For \(x>2k\) write
\[
 (k+\ell)\widehat\gamma
  =k+\frac14+\frac{2k+1}{4x}-\frac{k}{2x^2}.
\]
Its derivative is negative for \(x\ge2k\) in our range; \(L_{q+2}=1+1/(x+2)\) is also decreasing. At \(x=2k\), the product \((k+\ell)\widehat\gamma L_{q+2}\) equals \(k+1-1/[4(k+1)]\). Thus it cannot exceed \(k+\ell\) if \(\ell\ge1-1/[4(k+1)]\), and all \(x>2k\) contradict the necessary sign.

Finally for \(p\ge29\), the uniform bounds give
\[
 4(k+1)(1-\ell)<\frac{16020p^3}{2^p-1}<1.
\]
The last comparison holds at \(p=29\) and follows for larger integers by doubling, since \((p+1)^3<2p^3\). This proves the claimed all-prime structural cutoff.
