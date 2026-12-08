# Odd shifts in Layman's quadratic equation

This extends the [shift-5 result](README.md) to every positive odd shift. For positive integers \(n,k\) with \(k\) odd, put
\[
 M=n^2+(n+k)^2,\quad S=2n+k,\quad
 D=\prod_{p\equiv1\pmod4}\bigl(1+v_p(M)\bigr).
\]
Let \(E\) count positive odd \(c<k\) for which \(S^2+k^2-c^2\) is a square. Then the number of **ordered** positive solutions to
\[
 n(n+k)=a(a+k)+b(b+k)
\]
is \(D-2-2E\). If \(k\le5\), \(E=0\) for every \(n\). If \(k\ge7\), the largest \(n\) with \(E>0\) is exactly \((k-5)(k+1)/8\).

## Proof

Completing both squares gives a bijection to \(x^2+y^2=2M=S^2+k^2\) with \(x,y>k\) odd, by \(x=2a+k\), \(y=2b+k\). Since \(M\) is odd and a sum of two squares, primes \(3\bmod4\) have even valuation. Jacobi's two-square formula gives \(4D\) signed ordered pairs. Both coordinates are nonzero odd, so there are \(D\) positive ordered pairs before imposing the lower bounds. No pair has both coordinates at most \(k\), since \(S>k\). A coordinate equal to \(k\) gives exactly the two boundary pairs, and each smaller odd \(c\) counted by \(E\) gives two further pairs. This proves the count.

If an exceptional smaller coordinate \(c\) exists, the other is \(S+2j\) for some \(j\ge1\), so
\[
 k^2-c^2=4j(S+j)\ge4(S+1),\qquad
 n\le(k^2-4k-5)/8.
\]
Equality is attained by \(c=j=1\) at the claimed cutoff for odd \(k\ge7\); that cutoff is a positive integer. For \(k\le5\) the upper bound is nonpositive.

For \(k=5\), all prime divisors of \(M\) are \(1\bmod4\), so \(D=\tau(M)\) and the count reduces to the original repository result. The odd-shift formula matched direct enumeration for 2,000 pairs \((n,k)\), namely \(1\le n\le100\) and odd \(1\le k\le39\). Priority has not been established.
