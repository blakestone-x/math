# Complete certificate through 512 odd divisors

**Theorem.** If \(p<q\) are distinct odd primes, \(b,c\ge1\), and \((b+1)(c+1)\le512\), then \(2^ap^bq^c\) never satisfies Krizek's second divisor identity \(H(n)+\sigma(n)=2U(n)\). Both prime bases and \(a\) remain unrestricted in the statement.

The [previous exact verification](prime-rays.md) exhausts \(D=(b+1)(c+1)\le256\). The [low-exponent theorem](low-exponents-10.md) exhausts all patterns with \(b\le9\) or \(c\le10\), with \(c\) the exponent at the larger base \(q\). Thus the new [independent replay](verify_d512.js) needs exactly the ordered patterns
\[
 257\le D\le512,\qquad b\ge10,\quad c\ge11.
\]
There are 291 such patterns, 193 after the exact parity requirement recalled in the low-exponent theorem. The [absolute cutoff](cutoff-2800.md) gives \(2\le A=a+1\le2799\), and the [two-prime bounds](single-exponent-finiteness.md) give \(A/2\le p\le2A+1\). The associated smaller-base power is at most \(5599^{41}\), so no enormous exponent from the bare global finite reduction is used.

## Exact pruning and candidate recovery

Set \(r=p-1,\ t=2^A,\ B=b+1,\ C=c+1,\ X=p^b,\ F_0=p(rB-1),\ S_0=pr\). Normalize the exact \(q\)-gap by multiplying the normalized divisor moments by \(r^2\). The result is the frozen integer gap
\[
 g_0=ABC r^2-CaF_0-S_0
\]
plus
\[
 -\frac{CF_0-S_0}{t}-\frac{Ca-r}{X}-\frac{C+r}{tX}.
\]
Each correction is negative here, because \(C\ge12,\ a\ge1,\ r\le2(a+1)\), and \(CF_0>S_0\). The true gap must be positive, so \(g_0\le0\) excludes a tuple using only machine-size integers. In the implemented ranges the intermediate positive terms are at most \(2799\cdot512\cdot5598^2<2^{53}\), so these integer operations are exact in Node.js.

The unit-residue filters at \(3,5,7,11\) are applied only to primes smaller than \(p\). They are precisely the periodic modular filters proved in the [low-exponent audit](low-exponents.md), checking existence of at least one unit \(q\)-residue at each local prime. The remaining gap is computed by BigInt using \(U=(at+1)H(p^b),\ V=(t-1)\sigma(p^b),\ M=tABCp^b\), so \(g=M-CU-V\). If \(g>0\), the only possible larger prime is
\[
 q=\left\lceil\frac{cU+V}{g}\right\rceil
\]
by the proved geometric-tail interval. An odd candidate must be strictly greater than \(p\). The verifier checks \(q\mid U+V\), then the necessary equality modulo \(p\), before building \(q^c\) and testing the original integer equality. No final equality survives, so no primality test on the candidate larger bases is needed.

## Replay

| Stage | Exact count |
|---|---:|
| Additional ordered patterns before parity |291|
| After parity |193|
| \((a,p)\)-tuples in these patterns |148381874|
| After integer gap and unit filters |25690286|
| Odd larger-base candidates |11604451|
| After modulus \(q\) |4704|
| Final integer equality checks |15|
| Equalities |0|

Run with Node.js 18 or newer. The recorded exact search took 105.717 seconds. The verifier asserts these coverage counters and includes positive controls for the dyadic equality and exact last-base recovery. The new range and the two previously covered ranges together prove the stated theorem; no assertion about all \(D>512\) is made.
