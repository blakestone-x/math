# A closed parity floor for an odd first exponent

Let \(a\ge1\), let \(p,q,r\) be distinct odd primes, and let \(b\) be odd. Write \(B=b+1,\ C=c+1,\ D=d+1,\ A=a+1,\ t=\nu_2(p+1)\). Assume \(t<A+\nu_2(A)+1\). For a solution \(2^ap^bq^cr^d\) of [A245212](https://oeis.org/A245212), the following necessary conditions hold.

* Both \(C,D\) even is impossible.
* If exactly one is even, the odd one \(E\) has \(\nu_2(E+1)\ge t+2\), hence \(CD\ge2(2^{t+2}-1)\).
* If both are odd, then \(\nu_2(C+1)+\nu_2(D+1)=t+2\).

Consequently the explicit parity floor for \(CD\) is \(14\) if \(t=1\), and \(3(2^t-1)\) if \(t\ge2\).

**Proof.** Put \(\beta=\nu_2(B)\). The [local valuation formulas](prime-power-valuation.md) give at the fixed prefix \(h_0=\nu_2(H)=\beta-1,\ s_0=\nu_2(\sigma)=h_0+t,\ w_0=\nu_2(2U)=\beta+A+\nu_2(A)>s_0\). For an even remaining factor \(C\), its contributions to the three valuations are \(\nu_2(C)-1,\ \nu_2(C)-1+\nu_2(q+1),\ \nu_2(C)\); for an odd one \(D\), they are \(\nu_2(D+1)-1,\ 0,\ 0\). If both are even, \(H\) is strictly below both other terms in valuation, impossible for \(H+\sigma=2U\). If only \(C\) is even, the valuation of \(H\) must be at least the lower bound \(s_0+\nu_2(C)\) for the sigma term, because the target valuation is also above that bound. This gives \(\nu_2(D+1)\ge t+2\). If both are odd, the sigma valuation is exactly \(s_0\) and the target still has larger valuation, so \(H\) must also have valuation \(s_0\); this gives the equality.

For odd \(E\ge3\), the least admissible \(E\) with \(\nu_2(E+1)=1\) is 5, and for \(u\ge2\) the least \(E\) with \(\nu_2(E+1)=u\) is \(2^u-1\). For \(t=1\), the odd-pair minimum is \(5\cdot3=15\), and the mixed lower bound is 14. For \(t\ge2\), valuations \(2,t\) give the least product among both valuations at least 2: for a fixed sum \(t+2\), \(2^u+2^{t+2-u}\) is largest at the endpoints on \(2\le u\le t\). The alternative valuation \(1,t+1\) and the mixed lower bound are both larger.

For \(p=31\) one has \(t=5\), so every odd first exponent already forces \(CD\ge93\). In the [top-row replay](verify_v2_thirtyone_top.js), the non-parity floor is 931; the same exact valuation constraints then force \(CD\ge955\). Retesting with the actual \(q\bmod 2^k\) removes 22,473 of 22,836 prime tuples in the two-integer fringe.
