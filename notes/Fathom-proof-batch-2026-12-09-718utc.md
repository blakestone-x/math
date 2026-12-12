# Exactly which gaps separate two odd Layman counts?

For \(n,k\ge1\), let \(C_k(n)\) count ordered positive solutions of
\(n(n+k)=a(a+k)+b(b+k)\). A positive integer \(d\) occurs as the difference of
two shifts with odd counts at the same index if and only if
\[
 d\ge7\quad\hbox{and}\quad d\ne10.
\]
Each allowed gap occurs at infinitely many indices. At the minimum gap, 7,
there is a single Pell family, given below. This concerns simultaneous parity,
not the [mean](Fathom-proof-batch-2026-12-09-710utc.md) or
[joint normal order](Fathom-proof-batch-2026-12-09-711utc.md) of the counts.

## The simultaneous parity equation

Swapping \(a,b\) pairs all but the possible unique diagonal solution.
Completing the square on the diagonal gives
\(n^2+(n+k)^2=(2a+k)^2\). Conversely any positive square root \(h\)
on the left is congruent to \(k\bmod 2\), exceeds \(k\), and gives
\(a=(h-k)/2>0\). Thus odd counts are precisely the corresponding right triangles.

Suppose \(k<l=k+d\), and both hypotenuses \(h_k,h_l\) are integers.
The derivative in \(t>0\) of \(\sqrt{n^2+(n+t)^2}\) lies strictly between
\(1/\sqrt2\) and 1. Hence \(d/\sqrt2<j=h_l-h_k<d\).
Since \(j\equiv d\bmod2\), write \(j=d-2s\) with \(s\ge1\). In particular
\[
 d-2s>d/\sqrt2. \tag{1}
\]
Put \(x=h_k-(n+k)\); the corresponding difference at the other shift is
\(x-2s>0\). From \(n^2=x(2(n+k)+x)=(x-2s)(2(n+k+d)+x-2s)\)
one obtains, with \(u=x-s>s\),
\[
 s n^2=(d-s)(u^2-s^2),\qquad
 2(n+k)=\frac{(d-2s)u}{s}-d. \tag{2}
\]
Conversely, integers \(s,n,u\) satisfying (1), (2) with \(n>0,\ u>s\)
and a positive integer \(k\) yield the two square roots \(n+k+u+s\) and
\(n+k+d+u-s\), by direct substitution. So (2) is also an exact criterion
without presupposing that \(s\) divides \(u\).

## Exact gap classification

Inequality (1) requires \(d\ge7\). For \(d=10\) it requires \(s=1\).
Then \(n^2=9(u^2-1)\) implies \(3\mid n\) and \(u^2-(n/3)^2=1\),
impossible for positive \(n\) by factoring.

For any \(d,s\) satisfying (1) such that \(D=s(d-s)\) is not a square,
take infinitely many positive Pell solutions \(X^2-DZ^2=1\) with
\(X\) odd. For example take the even powers of the fundamental solution;
their \(X\) is odd, by reducing the Pell equation and the doubling formula
modulo 2. Put \(u=sX\), \(n=DZ\), and
\[
 k=((d-2s)X-d)/2-DZ .
\]
This is integral; it eventually becomes positive because \(DZ/X<\sqrt D\)
and (1) is equivalent to \((d-2s)/2>\sqrt D\). Thus it suffices to find
one such \(s\) for each remaining gap.

If \(d-1\) is nonsquare, take \(s=1\). Otherwise \(d=m^2+1\) with
\(m\ge3\). We excluded \(m=3\), since it gives 10. For \(m=4\) take
\(s=2\), with \(D=30\). For \(m\ge5\), take \(s=3\); (1) already holds
at \(d=26\). Now \(D=3(m^2-2)\) is nonsquare: if it were square,
it would be divisible by 9, requiring \(m^2\equiv2\bmod3\).
This proves the classification.

## Every example at the minimum gap

For \(d=7\), only \(s=1\) is allowed, giving \(n^2=6(u^2-1)\) and thus
\(n=6Z\) with \(u^2-6Z^2=1\). Equivalently, working directly with
\(x=u+1\), one has \(n^2=6x(x-2)\). The left side is even and
\(x=h_k-(n+k)\equiv n\bmod2\), so \(x\) is even and \(u\) is odd.
Then \(Z\) is even, since an odd \(u\) has \(u^2-1\equiv0\bmod8\).
Writing \(Z=2Y\) gives \(u^2-24Y^2=1\) and \(n=12Y\).
Define \(X_m+Y_m\sqrt{24}=(5+\sqrt{24})^m\), the powers of the
fundamental positive norm-one unit. The complete list is
\[
 (n,k,l)=\left(12Y_m,\frac{X_{m-1}-7}{2},\frac{X_{m-1}+7}{2}\right),
 \quad m\ge3 .
\]
Indeed (2) gives \(k=(5X_m-24Y_m-7)/2\), and multiplication by the inverse
unit gives \(X_{m-1}\). Exactly \(m\ge3\) makes \(k>0\).
The first example is \(n=1188\), \(k=21\), \(l=28\), with hypotenuses
1695 and 1700.

## Testing any fixed pair without scanning indices

For fixed \(k,l\), loop over positive \(j<d\) with \(2j^2>d^2\)
and \(j\equiv d\bmod2\). Subtracting the two Pythagorean equations gives
\(2j h_k=2dn+d(k+l)-j^2\). Solve the integer quadratic
\[
 (2dn+d(k+l)-j^2)^2=4j^2(2n^2+2kn+k^2)
\]
and verify the two squares and their gap. There is at most one positive
index per \(j\): for each \(t>0\), the derivative in \(t\) of the
hypotenuse strictly decreases as \(n\) increases, so its integral over
\([k,l]\) also strictly decreases.

Fixed-shift negative Pell orbit parametrizations and common-leg
Pythagorean constructions are prior methods. The reviewable contribution
here is the simultaneous gap classification, not a priority claim.
The companion audit uses a fixed-pair integer quadratic, independent
negative-Pell generation, and direct checks of the positive constructions.
