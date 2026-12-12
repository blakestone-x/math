# Even shifts in Layman's quadratic equation

This complements the [odd-shift formula](https://github.com/blakestone-x/math/blob/f99fb3aea33a66ce3a6cb3aab9d21c31e72cc236/A134002/odd-shifts.md). Let \(n,h\ge1\) be integers and put \(S=n+h\), \(N=S^2+h^2\),
\[
D=\prod_{p\equiv1\pmod4}(1+v_p(N)),\qquad
E=\#\{c\in\mathbb Z:1\le c<h,\;N-c^2\text{ is a square}\}.
\]
Then the number of ordered positive solutions to
\(n(n+2h)=a(a+2h)+b(b+2h)\) is
\[
D-\mathbf 1_{N\text{ is a square}}-2-2E.
\]
For a given \(h\), the last positive \(n\) with \(E>0\) is
\[
\max\!\left(0,\ \begin{cases}
(h^2-2h-2)/2,&h\ \mathrm{even},\\
(h^2-2h-5)/2,&h\ \mathrm{odd},
\end{cases}\right)
\]
where zero denotes no such \(n\). The square indicator is separate and is not part of this cutoff.

## Proof

Completing the squares gives \(x^2+y^2=N\) with \(x=a+h>h\) and \(y=b+h>h\). Since \(N\) is a sum of squares, primes \(3\bmod4\) occur to even valuation; Jacobi's two-square formula gives \(4D\) signed ordered representations. There are four axis representations when \(N\) is square and none otherwise. After removing them and dividing by four for signs, we have \(D-\mathbf 1_{N\text{ square}}\) ordered positive pairs. Both coordinates cannot be at most \(h\) since \(N>2h^2\). A coordinate exactly \(h\) removes two pairs, and each smaller coordinate counted by \(E\) removes two more.

For \(E>0\), write the larger coordinate as \(S+j\), \(j\ge1\); then \(h^2-c^2=j(2S+j)\). If \(h\) is even, \(c\ge1\) and \(j\ge1\) give \(n\le(h^2-2h-2)/2\), attained by \(c=j=1\) whenever positive. For odd \(h\ge3\), \(j=1\) forces \(c\) even; its smallest value 2 gives the stated upper bound and attains it when positive. If \(j\ge2\), then
\(n\le(h^2-4h-5)/4<(h^2-2h-5)/2\).
Finally, \(h=1\) admits no smaller positive coordinate.

The [standalone checker](verify_even_shifts.js) matches the formula against 2,000 direct counts, and checks the last exceptional row for all \(1\le h\le20\). Together with the odd-shift formula this covers every positive integer shift. No priority claim is made.
