# How many shifts give an odd Layman count at one index?

Write \(T(n)=\#\{k\ge1:C_k(n)\text{ is odd}\}\), where \(C_k(n)\)
counts ordered positive solutions to \(n(n+k)=a(a+k)+b(b+k)\).
In contrast to fixing one or several shifts, here all positive shifts
are admitted at each index. Put \(J=1/\zeta(2)\) and
\[
 \Lambda=3\gamma-1-2\frac{\zeta'(2)}{\zeta(2)}.
\]
Then
\[
 \sum_{n\le X}T(n)=
 \frac{X}{\pi^2}(\log X)^2+
 J\left(\frac{\Lambda-\log(1+\sqrt2)}3-\frac{\log2}{18}\right)
 X\log X+O(X).
\]
All logarithms are natural. This is an average across indices, not a
claim about every index or a fixed shift.

## Exact factorization at a fixed index

By the [parity criterion](Fathom-proof-batch-2026-12-09-718utc.md),
\(C_k(n)\) is odd exactly when the legs \(n,n+k\) have an integral
hypotenuse \(h\). Let \(x=n+k\), and factor
\((h-x)(h+x)=n^2\). The two factors are positive and have the same parity.
For odd \(n\) they are both odd; for even \(n\) both are even. Put
\(m=n\) in the first case and \(m=n/2\) in the second, scaling each
factor by 1 or 2 accordingly. The scaled factors \(d,e\) satisfy
\(de=m^2\); conversely any such pair restores the required factor parity.
The condition \(x>n\) is precisely \(e-d>2m\). Thus
\[
 T(n)=\#\{d\mid m^2:\ d<(\sqrt2-1)m\}.
\]
There is a bijection, not merely an upper bound, because \(h,x\) and
then \(k=x-n\) are recovered from the two factors.

## The near-diagonal window on average

Write \(c=\sqrt2-1\), \(C=1/c=1+\sqrt2\), and let \(W(Y)\) count
\(d\mid m^2,\ cm\le d\le m,\ m\le Y\). Let \(W_{\rm odd}(Y)\) impose
also that \(m\) is odd. Since \(de\) is square, \(d\) and \(e\)
have the same squarefree part. Write \(d=s u^2,\ e=s v^2\), where
\(s\) is squarefree and \(m=suv\). The window becomes
\(1\le v/u\le C\). For fixed \(s\), the region
\(u>0,\ u\le v\le Cu,\ uv\le Y/s\) has area
\((Y/2s)\log C\): with \(v=ru\) its area element is \(u\,du\,dr\).
The integral lattice count differs from this area by
\(O(\sqrt{Y/s})\), as the region is a scaled bounded shape with a
piecewise smooth boundary. Counting only odd \(u,v\) instead gives
one-quarter of the area with the same error, by using the shifted
lattice of step two. Summing the errors over \(s\) is \(O(Y)\).

The reciprocal sum over squarefree \(s\le Y\) is
\(J\log Y+O(1)\); over odd squarefree \(s\le Y\) it is
\(2J\log Y/3+O(1)\). For example this follows by partial summation of
the usual squarefree density, or directly from
\(\mu^2(s)=\sum_{r^2\mid s}\mu(r)\). In the odd case the density is
\(\frac12\sum_{r\text{ odd}}\mu(r)/r^2=2J/3\).
Thus
\[
 W(Y)=\tfrac J2\log C\,Y\log Y+O(Y),\qquad
 W_{\rm odd}(Y)=\tfrac J{12}\log C\,Y\log Y+O(Y).
\]

## All divisor pairs and the parity adjustment

Let \(A(Y)=\sum_{m\le Y}\tau(m^2)\). The identity
\(\tau(m^2)=\sum_{r^2\mid m}\mu(r)\tau_3(m/r^2)\) follows locally from
\(\sum_{\nu\ge0}(2\nu+1)t^\nu=(1-t^2)/(1-t)^3\).
The ordinary triple-divisor summatory formula to the precision needed
here is \(Y(\tfrac12\log^2 Y+(3\gamma-1)\log Y)+O(Y)\).
For completeness, set \(z=\lfloor Y^{1/3}\rfloor\): inclusion-exclusion on
which triple entries are at most \(z\) gives
\(3\sum_{a\le z}D_2(Y/a)-3\sum_{a,b\le z}\lfloor Y/(ab)\rfloor+z^3\),
where \(D_2(t)=t(\log t+2\gamma-1)+O(\sqrt t)\) by the elementary
hyperbola count. Substitution, using
\(\sum_{a\le z}1/a=\log z+\gamma+O(1/z)\) and
\(\sum_{a\le z}\log a/a=\tfrac12\log^2 z+O(1)\), gives the stated
two coefficients. Convolving over \(r\), with bounded summable
remainders and tails, yields
\[
 A(Y)=Y\left(\tfrac J2\log^2Y+J\Lambda\log Y\right)+O(Y).
\]
The derivative identity used for the cross term is
\(\sum_r\mu(r)\log r/r^2=\zeta'(2)/\zeta(2)^2\).

For \(A_{\rm odd}\), remove the local factor at 2. Its inverse is
\(G(t)=(1-t)^2/(1+t)\). If \(G(t)=\sum_j c_j t^j\), then
\(A_{\rm odd}(Y)=\sum_{2^j\le Y}c_j A(Y/2^j)\).
The coefficients are bounded; moreover
\(G(1/2)=1/6\) and \(\sum_j j c_j/2^j=\tfrac12G'(1/2)=-7/18\).
Thus
\[
 A_{\rm odd}(Y)=Y\left(\tfrac J{12}\log^2Y+
 [\tfrac{J\Lambda}{6}+\tfrac{7J}{18}\log2]\log Y\right)+O(Y).
\]
Finally the divisors below \(m\) are one from each noncentral
reciprocal pair; including or excluding the central divisor changes
the summatory formulas only by \(O(X)\). Odd \(n\) use odd \(m=n\);
even \(n\) use unrestricted \(m=n/2\). It follows that
\[
 \sum_{n\le X}T(n)=
 \tfrac12[A_{\rm odd}(X)+A(X/2)]-W_{\rm odd}(X)-W(X/2)+O(X).
\]
Inserting the preceding coefficients and \(J/6=1/\pi^2\)
gives the result. The exact companion checker tests finite counts
independently of the estimates. No claim of priority for the
Pythagorean parametrization or divisor estimates is made.
