# A fixed-support cutoff for the last two exponents in A245212

Write $H(n)=\sum_{d\mid n} d\tau(d)$ and $U(n)=n\tau(n)$. We consider $H(n)+\sigma(n)=2U(n)$. Let \(m\) be fixed, and let \(q<r\) be fixed odd primes coprime to \(m\). For any solution \(m q^f r^d\) with positive \(f,d\), write \(H=H(m),\ S=\sigma(m),\ U=U(m),\ M=H+S,\ R=q-1,\ T=r-1\). Write \(\ell(x)=\lfloor\log_2 x\rfloor+1\) for the bit length of a positive integer and
\[
 K=3+\ell(2M(q+r+1))+\ell(r).
\]
Let \(k_0\) be the first positive integer such that
\[
 q^{k_0}> M r^2\big[(K+1)(k_0+1)+2r+1\big].
 \tag{1}
\]
Then
\[
 \min(f,d) <
 \begin{cases}
 k_0,& H\ \text{odd},\\
 \max\!\big(k_0,\,1+\lfloor S(r-1)/H\rfloor\big),& H\ \text{even}.
 \end{cases}
 \tag{2}
\]
This bound does not involve the distance of a rational limit from the target equality. It can be useful when the rational box calculation of the accompanying [three-prime proof](three-odd-prime.md) is very close to a resonance.

To prove it, write \(X=q^f,\ Y=r^d,\ B=f+1,\ C=d+1\). Prime-ray divisibility gives
\[
 Y\le2M(r+f+1)X,\qquad X\le2M(q+d+1)Y .
\]
Indeed the divisibility for the \(r\) ray is \(Y\mid (r-1)\sigma(m q^f)-H(m q^f)\), and analogous for \(q\). The brackets cannot vanish in a solution: the slope and constant of the prime-ray equation would force \(r=1+H(mq^f)/\sigma(mq^f)>j+1\) for every prime exponent \(j\) of \(mq^f\), and simultaneously \(r\mid\tau(mq^f)\). In more detail, $H(p^j)/\sigma(p^j)>j$ follows from the geometric sum (the weighted mean exponent deficit is less than $1/(p-1)$). Multiplicativity gives the displayed strict inequality for each exponent. With the bracket zero and $k=mq^f$, the original identity collapses to $r\sigma(k)=2k\tau(k)$, forcing the indicated divisibility since $r$ is odd and coprime to $k$; yet every factor of $\tau(k)$ has size less than $r$. The geometric local formulas then give the stated upper bounds. Put \(s=\min(f,d)\). Taking logarithms in the respective inequality according as \(f\le d\) or \(d\le f\), using \(q<r\), \(\log_2(s+1)\le s\) and \(\log_2 q,\log_2 r\ge1\), gives \(\max(f,d)+1\le K(s+1)\).

After clearing \(R^2T^2\) using the exact prime-power formulas, the identity is \(I XY+L X+N Y+E=0\), with
\[
\begin{aligned}
 I&=H q r(RB-1)(TC-1)+S q r R T-2U BC R^2 T^2,\\
 L&=q[H(RB-1)-SRT],\quad
 N=r[H(TC-1)-SRT],\quad E=H+SRT .
\end{aligned}
\]
The absolute values of \(L,N,E\) are bounded respectively by \(Mr^2(B+r),Mr^2(C+r),Mr^2\). Since \(X,Y\ge q^s\), the identity gives
\[
 |I|\le Mr^2\big[(K+1)(s+1)+2r+1\big]/q^s .
\]
The right side is below 1 for \(s\ge k_0\), because the numerator's affine term increases by a factor less than 2 per step, while \(q\ge3\). This would force \(I=0\). If \(H\) is odd then \(I\) is odd, impossible. If \(s>S(r-1)/H\), then \(H(RB-1)\ge H Rf>SRT\) and \(H(TC-1)\ge HTd>SRT\), so \(L,N,E\) are strictly positive; thus \(I=0\) is again impossible. This proves (2). With one remaining exponent bounded, enumerate it in either orientation and test the other by exact prime-ray divisibility.
