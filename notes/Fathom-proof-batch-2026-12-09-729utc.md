# All positive integer moments and the typical size of Layman shifts

Let \(T(n)\) count positive integers \(k\) for which
\(n(n+k)=a(a+k)+b(b+k)\) has an odd number of ordered positive solutions.
This concerns all shifts at one index, not the parity distribution for
a fixed shift.

**Theorem.** Fix an integer \(r\ge1\). Set \(K=3^r\),
\(F_r(z)=\sum_{j\ge0}(2j+1)^r z^j\), and define the absolutely
convergent, positive product
\[
G_r=\prod_p(1-1/p)^K F_r(1/p).
\]
Then
\[
\sum_{n\le X}T(n)^r
=\frac{2^{-r} G_r}{(K-1)!}\left(\frac12+\frac1{F_r(1/2)}\right)
X(\log X)^{K-1}+O_r\!\left(X(\log(2X))^{K-2}\right).
\]
All logarithms are natural. For uniformly chosen \(n\le X\),
\[
\frac{\log(1+T(n))-(\log3)\log\log X}{(\log3)\sqrt{\log\log X}}
\ \Longrightarrow\ N(0,1).
\]
In particular the typical exponent of \(\log X\) in \(1+T(n)\) is
\(\log3\), not the mean's exponent \(2\).

For \(r=1\) the leading constant is \(1/\pi^2\);
[batch 722](Fathom-proof-batch-2026-12-09-722utc.md) gives the sharper
two-term expansion. For \(r=2\),
\(F_2(z)=(1+6z+z^2)/(1-z)^3\) and \(F_2(1/2)=34\).
The variance and second moment are both asymptotic to
\[
\frac{9}{68\cdot 8!}\left(\prod_p(1-1/p)^6(1+6/p+1/p^2)\right)
(\log X)^8;
\]
the square of the mean is only of order \((\log X)^4\).

## Oddness and the central window

Swapping \(a,b\) pairs off nondiagonal solutions. A diagonal solution is
unique if it exists and has \(2a+k=\sqrt{n^2+(n+k)^2}\); an integral
hypotenuse has the required parity and exceeds \(k\). Put \(m=n\) if
\(n\) is odd, \(m=n/2\) otherwise, \(D(m)=\tau(m^2)\) and \(C=1+\sqrt2\).
As in batch 722, factoring \(n^2=(h-(n+k))(h+(n+k))\) and scaling both
factors by 2 in the even case identifies the permissible shifts with
divisors \(d\mid m^2\) satisfying \(d<m/C\). Thus
\[
T(n)=(D(m)+1)/2-W(m),\qquad
W(m)=\#\{d\mid m^2:m/C\le d\le m\}.
\]
Write \(d/m=u/v\) in lowest terms. The conditions that \(mu/v\) and
\(mv/u\) be integral are exactly \(uv\mid m\). So \(W(m)\) counts
coprime \(u\le v\le Cu\) with \(uv\mid m\), including \(u=v=1\).
In particular \(0\le D(m)/2-T(n)\le W(m)\).

## Divisor powers

The Dirichlet series for \(D(m)^r\) factors as \(\zeta(s)^K\)
times the series of a multiplicative function \(g\), with local series
\((1-z)^K F_r(z)\), evaluated at \(z=p^{-s}\). This is a fixed
polynomial: \(F_r(z)\) has denominator \((1-z)^{r+1}\), by applying
\((2z\,d/dz+1)^r\) to \(1/(1-z)\), and \(K\ge r+1\).
The constant coefficient is 1 and the linear coefficient vanishes.
It follows that \(\sum |g(d)|d^{-\sigma}<\infty\) for each
\(\sigma>1/2\). For the odd-only series, replace the local polynomial
at 2 by \((1-z)^K\), with the same absolute-convergence conclusion.

For \(j\ge2\), the elementary estimate
\[
\sum_{\ell\le Y}\tau_j(\ell)
=Y(\log Y)^{j-1}/(j-1)!+O_j(Y(\log(2Y))^{j-2})
\]
follows from \(\tau_j=1*\tau_{j-1}\). The base case uses
\(\sum_{\ell\le Y}1/\ell=\log Y+O(1)\). In the induction, compare
the decreasing summand \(t^{-1}(\log(Y/t))^{j-2}\) on \([1,Y]\)
with its integral; the cumulative prior error is
\(O_j(Y(\log(2Y))^{j-2})\). Convolving at \(j=K\) shows that
\(D(m)^r\) has main constant \(G_r/(K-1)!\), or
\(G_r/[F_r(1/2)(K-1)!]\) in the odd-only sum.
Indeed the difference between \((\log(Y/d))^{K-1}\) and
\((\log Y)^{K-1}\) for \(d\le Y\) is bounded by
\((K-1)(\log Y)^{K-2}\log d\); both this correction and the tail
\(d>Y\) are absorbed by the absolute-convergence bound.

## The window loses one logarithm even after weighting

The power difference between \(T(n)\) and \(D(m)/2\) is at most
\(r W(m)D(m)^{r-1}\). Put \(A=3^{r-1}-1\).
Submultiplicativity \(D(ab)\le D(a)D(b)\) follows locally from
\(2(i+j)+1\le(2i+1)(2j+1)\). Summing first over multiples \(uvt\),
then using the preceding divisor bound at \(r-1\) (or a count of
integers at \(r=1\)), gives
\[
\sum_{m\le Y}W(m)D(m)^{r-1}
\ll_r Y(\log(2Y))^A
\sum_{\substack{u\le v\le Cu\\uv\le Y}}
\frac{D(u)^{r-1}D(v)^{r-1}}{uv}.
\]
The upper bound can drop coprimality. In a dyadic block
\(U\le u<2U\), one has \(U\le v<2CU\); the same divisor bound
gives \(O_r((\log(2U))^{2A})\) for this block of the inner sum.
Combine \(O(\log(2Y))\) blocks to get
\(O_r(Y(\log(2Y))^{3A+1})\), where \(3A+1=3^r-2\).
This bounds the odd-only error as well by nonnegativity.
Finally the odd indices contribute the odd-only sum up to \(X\);
the even indices contribute the unrestricted sum up to \(X/2\).
The change from \(\log X\) to \(\log(X/2)\) fits the claimed error.

## Gaussian limit

If \(m\) has an odd prime factor \(p\), fix the prime-to-\(p\) part of
a divisor of \(m^2\); successive terms of that chain have ratio \(p>C\).
At most one lies in the window, so \(W(m)\le D(m)/(2v_p(m)+1)\le
D(m)/3\). Hence \(D(m)/6\le 1+T(n)\le D(m)\).
For \(m=2^a,\ a\ge1\), the window contains exactly \(m,m/2\), so
\(T(n)=a-1\) and the same comparison holds. It also holds for \(m=1\).
Changing \(m\) to \(n\) changes \(D\) by at most a factor 3.
Now
\[
\log D(n)=(\log3)\omega(n)+
\sum_{\substack{p^j\parallel n\\j\ge2}}\log((2j+1)/3).
\]
The last sum is nonnegative and has bounded average: its average is
at most \(\sum_p\sum_{j\ge2}\log((2j+1)/3)/p^j<\infty\).
Markov's inequality makes it negligible on the square-root log-log
scale. Apply the [classical Erdős–Kac theorem](https://combinatorica.hu/~p_erdos/1940-12.pdf)
to \(\omega(n)\) and use convergence in probability of the error after
scaling.

## Exact replay

The [standalone checker](../verify/layman-distribution-729.js) compares
100,000 exact divisor counts with reduced-ratio window counts. It also
checks 900 indices by independently enumerating primitive Euclidean
triangles and 16,200 \((n,k)\) pairs against the original equation.
The first four exact moment totals at \(X=100,000\) are 1,521,674;
77,414,580; 8,470,713,500; and 1,440,914,253,576. These validate
finite identities, not the asymptotic. No priority claim is made.
