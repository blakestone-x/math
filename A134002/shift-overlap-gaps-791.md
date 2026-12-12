# When two shifts can share an odd representation count

For positive integers \(k,n\), let \(C_k(n)\) count ordered positive representations \(n(n+k)=a(a+k)+b(b+k)\), as in [the single-shift Pell theorem](odd-representation-families-788.md).

**Theorem.** A positive integer \(d\) occurs as the difference between two positive shifts \(k,k+d\) with \(C_k(n)\) and \(C_{k+d}(n)\) both odd at some positive \(n\) if and only if **\(d\ge7\) and \(d\ne10\)**. Every permitted difference has infinitely many such pairs \((k,n)\), with both coordinates unbounded. For the smallest permitted difference \(d=7\), the earliest shared index is \(n=1188\), for shifts \(21\) and \(28\). In contrast, each fixed pair of distinct shifts has only finitely many common odd indices. If the difference is unrestricted, the first index shared by two shifts is \(n=9\), for shifts 3 and 31.

## The simultaneous-square reduction

By swapping coordinates, \(C_k(n)\) is odd precisely when its unique possible diagonal representation exists. As in the single-shift proof this is equivalent to \(Y_k=\sqrt{n^2+(n+k)^2}\) being an integer. In that case \(Y_k\equiv k\bmod2\) and \(Y_k>k\), so \(a=(Y_k-k)/2\) is positive. Write \(A=n+k\), \(y=Y_k\), and \(t=Y_{k+d}-Y_k\). Since \(n>0\) and \(k>0\), the derivative of \(\sqrt{n^2+(n+v)^2}\) with respect to \(v>0\) lies strictly between \(1/\sqrt2\) and \(1\). Thus
\[
d/\sqrt2<t<d,\qquad t\equiv d\bmod2.
\]
Comparing the two square identities gives \(d(2A+d)=t(2y+t)\). Write \(g=\gcd(d,t)\), \(D=d/g\), \(T=t/g\), and \(N=D^2-T^2\). There is an integer \(j>0\) with
\[
2A+d=Tj,\qquad 2y+t=Dj,\qquad 4n^2=N(j^2-g^2).
\]
Conversely, if these formulas produce positive integers \(n,A,y\) with \(A>n\), then expanding gives \(n^2+A^2=y^2\) and \(n^2+(A+d)^2=(y+t)^2\); the shifts are \(A-n\) and \(A+d-n\).

## The two exclusions

For \(d\le6\), the largest integer \(<d\) of the correct parity is at most \(d-2\), and \((d-2)\le d/\sqrt2\). For \(d=10\), the only possible difference of hypotenuses is \(t=8\). Then \(g=2\), \(D=5\), \(T=4\), \(N=9\), so \(4n^2=9(j^2-4)\). This forces \(n=3m\) and \((j-2m)(j+2m)=4\). Both factors are positive and have the same parity, forcing both to be 2, so \(m=0\), which is excluded.

## Infinite constructions for every other difference

For each allowed \(d\), choose \(t\) in the strict interval above and of the same parity so that \(d^2-t^2\), and hence \(N\), is not a square:
- Use \(t=d-2\) whenever \(d-1\) is not a square, since \(d^2-t^2=4(d-1)\).
- When \(d=17\), use \(t=13\), which gives \(d^2-t^2=120\).
- The remaining cases are \(d=r^2+1\) with integer \(r\ge5\). Use \(t=d-6\). Here \(d\ge26\) gives the strict interval, and \(d^2-t^2=12(r^2-2)\) is not a square: a square divisible by 3 is divisible by 9, whereas \(r^2-2\not\equiv0\bmod3\).

Take positive solutions \(x,z\) of \(x^2-Nz^2=1\) with \(x\) odd and \(z\) even, and let \(j=gx,\ n=gNz/2\). There are arbitrarily large such solutions by even powers of any positive nontrivial Pell unit. Then \(4n^2=N(j^2-g^2)\); the other two formulas give integers because \(j\equiv g\bmod2\) and \(t\equiv d\bmod2\). As \(x,z\) tend to infinity, \(A/n\to T/\sqrt N>1\) by \(t>d/\sqrt2\). Thus \(A>n\), both reconstructed hypotenuses are positive, and \(k=A-n\to\infty\).

For completeness, a nontrivial positive Pell unit exists for every positive nonsquare \(N\). Pigeonholing the fractional parts of \(j\sqrt N\) gives infinitely many integer pairs \(p,q>0\) with \(|q\sqrt N-p|\le1/q\). Their nonzero norms \(p^2-Nq^2\) are uniformly bounded. Pick two of the same norm \(c\), congruent as pairs modulo \(|c|\), and with distinct real values \(p+q\sqrt N\). The ratio of the larger to the smaller, after rationalizing the denominator, has integer coefficients (both numerators are divisible by \(c\)), norm 1 and real value \(>1\). Its square has first coefficient odd and second coefficient even.

## The shifts attached to a fixed index

Let \(M=n\) for odd \(n\) and \(M=n/2\) for even \(n\). The number of positive shifts for which \(C_k(n)\) is odd is exactly the number of divisors \(u\mid M^2\) with
\[
u<(\sqrt2-1)M .
\]
Indeed \((y-A)(y+A)=n^2\). For odd \(n\) the two factors must be odd, and for even \(n\) they must both be even (their parity must agree). Let the smaller factor be \(u\) for odd \(n\) or \(2u\) for even \(n\). The complementary factor is \(M^2/u\) or \(2M^2/u\), respectively. The inequality \(A>n\) becomes \(M^2/u-u>2M\) in either case, giving precisely the bound. This determines each shift via \(k=A-n\). For \(1\le n\le8\), the only possible qualifying divisor is \(1\), when it qualifies. At \(n=9\), the two divisors \(1,3\) give shifts \(31,3\).

## The first gap and the fixed-pair contrast

If \(d=7\) then \(t=5\) is unique. The equation becomes \(n^2=6(j^2-1)\), so \(6\mid n\) and \(j^2-6(n/6)^2=1\). The smallest positive norm-one unit greater than 1 in \(\mathbb Z[\sqrt6]\) is \(5+2\sqrt6\): the second coefficient cannot be 1, and if it is 2 the first coefficient is 5. Every positive norm-one unit is a power, by dividing into the interval \([1,5+2\sqrt6)\). The first three nontrivial values of \((j,n)\) are \((5,12),(49,120),(485,1188)\). The first two give \(k=-3,-1\); the third gives \(k=21\), with hypotenuses \(1695,1700\).

For fixed \(k,d\), let \(f(n)=Y_{k+d}-Y_k\). It is strictly decreasing in \(n>0\), from \(d\) at zero to \(d/\sqrt2\) at infinity: it is the integral from \(k\) to \(k+d\) of \((n+v)/\sqrt{n^2+(n+v)^2}\), which decreases in \(n\) for \(v>0\). Each possible integer \(t\) therefore occurs at most once for that fixed pair of shifts, giving an explicit bound by the number of integers of the correct parity in \((d/\sqrt2,d)\).

[Exact replay](verify-shift-overlap-791.cjs) cross-checks the fixed-index square and divisor criteria, the first gap-seven witness, and constructs 9,993 allowed cases through difference 10,000. The proof is uniform and does not rely on exhaustion. No novelty claim is made.
