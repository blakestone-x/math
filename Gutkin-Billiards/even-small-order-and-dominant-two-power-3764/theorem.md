# Even Gutkin irreducibility beyond the order-two hypothesis

**Dependencies.** Use the [exact congruence in 3759](https://github.com/blakestone-x/math/blob/b8cb32d96f192cff7e40ade2d139eac52cfda776/Gutkin-Billiards/all-even-prime-order-irreducibility-3759/theorem.md), which proves \(L^n\equiv1\pmod{n^2}\) for every positive proper rational-factor lead of the even Gutkin polynomial \(Q_n\) defined there, without imposing the prime-order hypothesis. Reducibility would give reciprocal positive-leading primitive factors with leads \(L,M>1\), \(LM=n-1\). Let \(L\le M\) except where we explicitly swap them. The [historical conjecture and density result](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf) are in Borisov–Filaseta–Lam–Trifonov, Conjecture 3 and Theorem 4; density does not by itself cover arbitrary fixed-cofactor prime-power sequences. No priority claim.

## Eventual order-at-most-six criterion

Let \(n=c p^a\), \(c\) even, \(p\) odd prime not dividing \(c\), \(a\ge1\), and \(\gcd(c,p-1)\in\{2,4,6\}\). If \(p^a>c^2-c+1\), then the even Gutkin polynomial is irreducible.

Write \(q=p^a\). For a proposed split as above, \(r=\operatorname{ord}_p L\) divides \(\gcd(c,p-1)\): the order divides \(n=c p^a\) by the new congruence and must be prime to \(p\). By odd-prime lifting the exponent, \(v_p(L^r-1)=v_p(L^n-1)-a\ge a\). The factors \(\Phi_j\), \(j\mid r\), reduce to pairwise coprime mod \(p\) since \(p\nmid r\) and \(X^r-1\) is squarefree. The order is \(r\), so \(q\mid\Phi_r(L)\). For \(r=1,2\), the odd integer \(L\) satisfies \(L\ge 2q-1\), impossible under \(L\le\sqrt{cq-1}\) and \(q>c\).

For \(r=3,4,6\), put \(\Phi_r(L)=L^2+bL+1\), \(b=1,0,-1\) respectively. As \(q>c\), \(L<q\), and \(u=\Phi_r(L)/q\) is an integer \(1\le u\le c\). Applying \(L\mid n-1\) to \(u(n-1)=cL(L+b)+c-u\) gives \(L\mid c-u\). If \(u=c\), then \(\Phi_r(L)=n\); for \(b=\pm1\) the left side is odd, while for \(b=0\) the left side is \(2\pmod4\) and \(4\mid c\) since \(r=4\mid c\). Thus \(u<c\) and \(L\le c-1\), yielding \(q\le \Phi_r(L)\le c^2-c+1\), which contradicts the hypothesis.

## Exact all-exponent families at power-of-two cofactors and at cofactor six

For \(c=2^s\) (\(s\ge1\)), let \(p\) be an odd prime with \(\gcd(2^s,p-1)\le4\). The theorem holds for every exponent, with no lower threshold on \(q=p^a\). In fact LTE at 2, \(\nu_2(L^n-1)=s-1+\nu_2(L^2-1)\), gives \(\nu_2(L^2-1)\ge s+1\), so \(L\equiv\pm1\bmod 2^s\). If the order at \(p\) is 1 or 2, then \(q\mid L^2-1\), and the 2-adic bound forces \(n\mid L^2-1\), impossible by size.

For order 4 one has \(s\ge2\) and \(u=(L^2+1)/q\) is even, \(1\le u\le c\), with \(u=c\) impossible modulo 4. The same \(L\mid c-u\) holds, and the quotient is even since \(L\) is odd and \(c-u\) is positive and even. Thus \(L\le(c-u)/2\le 2^{s-1}-1\). But \(L\equiv\pm1\bmod2^s\), \(L>1\), requires \(L\ge 2^s-1\), a contradiction. This proves the whole family including all \(n=4p^a\); also rules out order-4 witnesses in the same shape when the gcd exceeds 4. Power-of-two indices already follow from the complete gcd theorem.

For cofactor six, \(p=2,3\) are covered by the complete gcd theorem. For remaining \(p\), the order-two branches close by \(2q-1>\sqrt{6q-1}\) when \(q>6\), and directly at \(q=5\) by \(9>\sqrt{29}\).

For \(c=6\), the other orders are \(3,6\), so \(p\equiv1\pmod3\) and \(q\ge7\). The odd integer \(u=(L^2\pm L+1)/q\) is \(1,3,\) or \(5\), and \(L\mid6-u\) leaves only \((u,L)=(1,5),(3,3)\). The latter requires \(3q=7\) or \(13\), impossible. The former requires \(q=21\) or \(31\); only \(q=31\) is a prime power, leaving \(n=186,L=5,M=37\).

For \(n=186\), use the two-sided even Cayley height window of [batch 3637](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md). Let \(d=\deg F\) (even proper), \(C=F(-1)\mid93\), and \(D=F(1)\mid1072445=n(n^2-1)/6\). The allowed interval is
\[
\frac{(n^2-1)n^n}{3n^2(n-1)^n}\frac{5^n C}{n^d}
 \le D \le \frac{5^n C}{n^d}.
\]
Run the included pure integer verifier. The only nonempty possible integer intervals (intersecting \([1,1072445]\)) have \(d=56\); for \(C=1,3,31,93\), respectively, they are \([749,823],[2245,2470],[23195,25530],[69585,76591]\). No divisor of \(1072445\) lies in any interval. This finishes the \(c=6\) family.

The stronger congruence alone is not enough in the \(n=186\) case; both candidate leads satisfy it there. Record precise scope: these are infinite even-index families with bad local orders genuinely possible, not unrestricted Gutkin irreducibility.


## Large two-power parts without any order restriction

Write \(n=c m\), with \(c=2^s\), \(s\ge2\), and \(m\) odd. The even Gutkin polynomial is irreducible if \(m<4c-3\) except possibly at \(m=2c-1\) or \(m=2c+1\) with \(s+1\) a power of two. In particular \(m<2c-1\) has no exceptions.

By the exact congruence and LTE at 2, \(\nu_2(L^2-1),\nu_2(M^2-1)\ge s+1\), so the leads are each \(+1\) or \(-1\) modulo \(c\). As \(LM=n-1\), the signs are opposite. After swapping, write \(L=ck+1,\ M=cj-1\) with positive integers \(k,j\). Then \(m=ckj+j-k\). Since \(m\) is odd, \(k,j\) have opposite parity. If both are at least two, monotonicity in each parameter gives minimum \(6c-1\), achieved at \(k=3,j=2\). If one equals one, the other is even. Any even parameter at least four gives \(m\ge4c-3\), leaving only \((k,j)=(2,1)\) and \((1,2)\), which give \(m=2c-1\) and \(m=2c+1\) respectively.

In these two cases one lead equals \(c-1\) or \(c+1\), respectively, so twice that lead is \(m-1\) or \(m+1\). Because \(n\) is even and \(m\mid n\), binomial expansion gives \((m\pm1)^n\equiv1\bmod m^2\), and the exact lead congruence forces \(2^n\equiv1\bmod m^2\). At \(m=2^{s+1}-1\), \(D=\operatorname{ord}_m2=s+1\), since \(2^a-1<m\) for \(a<s+1\). At \(m=2^{s+1}+1\), \(D=2(s+1)\), as the half-order power is \(-1\) and any proper divisor of \(2(s+1)\) is at most \(s+1\). In either case \(D\mid n\), and \(v_p(2^D-1)=v_p(m)\) for every odd \(p\mid m\); in the plus case factor the difference of squares, whose two odd factors are coprime. LTE gives
\[
 2v_p(m)\le v_p(2^n-1)
 =v_p(m)+v_p(n/D)=2v_p(m)-v_p(D).
\]
Thus \(D\) is coprime to \(m\), and \(D\mid n\) forces \(D\) to be a power of two. This implies \(s+1\) is a power of two in both cases. No assertion of reducibility in the remaining cases.
