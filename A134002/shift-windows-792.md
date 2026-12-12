# Tight windows for three to twelve odd representation counts

Use \(C_k(n)\) and the simultaneous-square criterion from [batch 791](shift-overlap-gaps-791.md). A window of span \(e\) means that its least and greatest qualifying shifts differ by \(e\). We minimize over all common positive indices \(n\) and all positive shifts with odd \(C_k(n)\).

**Theorem.** For each fixed span \(e\), there are only finitely many windows with at least three qualifying shifts, even as \(k,n\) vary. Every such window has \(n,k<e^3/16\), where \(k\) is its least qualifying shift. The following minima for at least \(r\) qualifying shifts are exact over all \(k,n\); each minimum is attained by a unique window.

| \(r\) | Minimum span | Common index | Qualifying shifts within the minimizing window |
|---:|---:|---:|:---|
| 3 | 28 | 60 | 3, 20, 31 |
| 4 | 65 | 120 | 40, 62, 89, 105 |
| 5 | 99 | 120 | 6, 40, 62, 89, 105 |
| 6 | 158 | 60 | 3, 20, 31, 84, 115, 161 |
| 7 | 224 | 120 | 6, 40, 62, 89, 105, 168, 230 |
| 8 | 265 | 120 | 6, 40, 62, 89, 105, 168, 230, 271 |
| 9 | 316 | 120 | 6, 40, 62, 89, 105, 168, 230, 271, 322 |
| 10 | 468 | 120 | 6, 40, 62, 89, 105, 168, 230, 271, 322, 474 |
| 11 | 589 | 120 | 6, 40, 62, 89, 105, 168, 230, 271, 322, 474, 595 |
| 12 | 693 | 240 | 12, 35, 80, 124, 178, 210, 311, 336, 460, 542, 644, 705 |

For contrast, batch 791 shows that every permitted two-shift span has infinitely many windows. The new finiteness is a consequence of having an extra shift.

## Elimination of the unbounded variables

Take qualifying shifts \(k,k+d,k+e\) with \(0<d<e\). Write \(A=n+k\), \(y=\sqrt{n^2+A^2}\), and let the other two hypotenuses be \(y+t,y+u\). The function \(v\mapsto\sqrt{n^2+(A+v)^2}\) is strictly convex for \(n>0\) and has derivative in \((1/\sqrt2,1)\) for \(v\ge0\). Its successive secants and the parity of the hypotenuses give
\[
d/\sqrt2<t<d,\quad
(e-d)/\sqrt2<u-t<e-d,\quad
t\equiv d,\ u\equiv e\pmod2,\quad
\frac td<\frac ue.
\]
The three squared-length equations, subtracted in pairs, give
\[
2dA-2ty=t^2-d^2,\qquad 2eA-2uy=u^2-e^2.
\]
Consequently, with \(\Delta=du-et>0\),
\[
 y=\frac{e(t^2-d^2)-d(u^2-e^2)}{2\Delta},\qquad
 A=\frac{2ty+t^2-d^2}{2d}.
\]
At every actual window the integer \(\Delta\) is even, by the parity relations, so \(2\Delta\ge4\). Also \(et^2<du^2\) since \(u/e>t/d>0\). This gives
\[
 y<\frac{de(e-d)}4\le\frac{e^3}{16},\qquad n,k<y .
\]
In particular there is at most one possible positive pair \((n,k)\) per integer \((d,e,t,u)\), obtained by the equations and \(n=\sqrt{y^2-A^2}\), \(k=A-n\). Conversely, if the formulas give integers \(A,y,n\) with \(y>A>n>0\), all three hypotenuse identities hold and give a valid window.

## Exact enumeration and independent replay

A window with at least three qualifying shifts always contains a triple consisting of its two endpoints and any one interior qualifying shift. For each \(14\le e\le693\), we exhaust the admissible \((d,t,u)\), rejecting adjacent shift gaps below 7 and equal to 10 by batch 791. The first implementation enumerates the hypotenuse gaps \(t,u-t\), uses the displayed equations for \(A,y\), and directly square-tests all the shifts between the endpoints. It therefore checks tight windows even when the index or the initial shift is large, rather than assuming an arbitrary search limit on either.

For the second implementation let \(g=d-t\), \(h=e-u\), and \(B=y-A\). The same necessary conditions give
\[
 B=\frac{gh(e+u-d-t)}{2\Delta},\qquad
 A=\frac{2tB-g(d+t)}{2g},\qquad n^2=B(2A+B).
\]
This replay enumerates the endpoint hypotenuse gap \(u\) instead of the second adjacent gap. It recovers the whole shift list from the exact divisors of \(M^2\) in batch 791 instead of testing every shift. Both implementations reproduce all 6,120 valid endpoint-plus-interior triples and exactly 3,529 distinct windows through span 693, including every tie count in the table. The exact integers fit within the safe arithmetic range at this span by the bound on \(y\) above (including the shifted endpoints). The first occurrence of each cardinality is therefore a global minimum, with no unbounded search hypothesis.

## Growth beyond the computed minima

Let \(W_r\) denote the minimum span for \(r\) qualifying shifts. Then
\[
 \frac{1}{3\log3}\le
 \liminf_{r\to\infty}\frac{\log W_r}{\log r\,\log\log r}
 \le
 \limsup_{r\to\infty}\frac{\log W_r}{\log r\,\log\log r}
 \le \frac1{\log3}.
\]
For the lower bound, the fixed-index divisor formula gives \(r\le \tau(n^2)\), where \(\tau\) counts positive divisors. Put \(L=\log n\) and split the primes in \(n\) at \(L/(\log L)^3\). The smaller primes contribute \(O(L/(\log L)^2)\) to \(\log\tau(n^2)\), since there are at most \(L/(\log L)^3\) of them and each exponent contributes \(O(\log L)\). For larger primes, \(\sum a_p\le (1+o(1))L/\log L\); use \(\log(2a_p+1)\le a_p\log 3\). Thus \(\log r\le(\log 3+o(1))L/\log L\), and \(n<W_r^3/16\) gives the stated lower bound. In converting \(\log\log W_r\) to \(\log\log r\), the upper bound below and the immediate inequality \(r\le W_r+1\) give \(\log\log W_r\sim\log\log r\).

For the upper bound, let \(N\) be the product of the first \(\ell\) odd primes other than 5, and take \(n=5N\). Give the \(3^\ell\) divisors of \(N^2\) equal weight. The random variable \(\log(u/N)\) is a sum of independent symmetric terms with variance \(O(\ell\log^2\ell)\): exponent offsets are \(-1,0,1\), and the \(\ell\)-th prime is \(O(\ell\log\ell)\) by the [elementary Chebyshev prime bounds](https://isa-afp.org/browser_info/current/AFP/Prime_Distribution_Elementary/Elementary_Prime_Bounds.html). By Chebyshev's inequality and symmetry, at least \(3/8\) of the divisors lie in \([Ne^{-W},N]\) for some \(W=O(\sqrt\ell\log\ell)\). Every such \(u\) divides \(n^2\) and satisfies \(u\le N<(\sqrt2-1)n\), so it supplies a distinct qualifying shift. All these shifts are at most \(n^2/(2Ne^{-W})=(25/2)Ne^W\) by the factor formula. Choose \(\ell=\lceil\log_3(8r/3)\rceil\). Since \(\log N\le(1+o(1))\ell\log\ell\), the resulting window has \(\log W_r\le(1+o(1))\ell\log\ell\), giving the upper bound. In particular \(\log W_r\) has order \(\log r\log\log r\); the exact leading constant is not determined.

[Standalone dual checker](verify-shift-windows-792.cjs) and [recorded output](shift-windows-792.out). No originality claim is made.
