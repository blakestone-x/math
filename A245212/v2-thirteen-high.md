# Dyadic exponent thirteen: high-\(q\) fringe at \(p=b=13\)

**Theorem.** If \(q<r\) are distinct odd primes, \(q\ge130{,}139\), and \(c,d\ge1\), then \(8192\cdot13^{13} q^c r^d\) is not in [OEIS A245212](https://oeis.org/A245212). This is the high-\(q\) portion of the largest first-exponent row, not an exclusion of lower \(q\) by itself.

Use the [high-\(q\) proof at dyadic exponent eleven](v2-eleven-high.md) with the exact cofactor \(m=8192\cdot13^{13}\). With \(H_0=H(m),S_0=\sigma(m),U_0=U(m)\), \(\lambda=H_0/(2U_0)\), \(\nu=S_0/(2U_0)\), write \(C=c+1,D=d+1,F=CD\). The upper sign and two-large-base inequalities give \(q\le64{,}225{,}279\), \(F\ge180\), and the first integer \(q_0\) such that \(\lambda L_q^2\le1-(1-\lambda)/2\) is \(130{,}139\). For \(q\ge q_0\), \((\lambda+\nu/F)L_{q_0}^2>1\) gives \(F\le359\). The checker asserts these exact rational bounds.

For each ordered factorization \(F=CD\), let \(g=1-\lambda-\nu/F>0,\ n=\lambda c/C+\nu/F,\ q_*=n/g\). By comparing the \(q\)-tail with \(n/q\) and \(n/(q-1)\), and then bounding the remaining \(r\)-tail above by \(1/(r-1)\), the previous high proof gives
\[
  q\ge q_*,\qquad
  q-1-q_*\ge128\ \Longrightarrow\ r\le q^2/32.
\]
Here \(\lambda>0.98\) as in the earlier proof, so \(n>0.49\); all its inequalities have the same margins. We now exclude \(r\le q^2/32\). Write \(P_s=s((s-1)(e_s+1)-1)\) for each odd prime-power factor of \(q,r\), and use the exact normalized lower formulas from that proof.

The exact \(H_0<2^{70}\) is odd, \(S_0<2^{63}\) is even, and \(2U_0\) has no prime factors other than \(2,7,13\). If \(c,d\ge9\), \(C,D\le359/10<2^6\). Freeze \(q,r\), leaving \(13^{13}\) retained. The frozen integer is odd. The \(q\)-tail telescoping error is at most
\[
 (2^{76}r^2+2^{63}qr^2)/q^c < 2^{-14}+2^{-11},
\]
using \(r\le q^2/32,\ q>2^{16},\ c\ge9\); the \(r\)-error is at most \((2^{76}q^2+2^{63}q^2r)/r^d<2^{-36}+2^{-33}\). Sum below 1 is impossible for the nonzero frozen integer.

If \(c\le8\), then \(d\ge19\) from \(CD\ge180\); freeze only \(r\). The error is at most \((2^{75}q^c+2^{64}r q^c)/r^d<1\), using \(H(q^c)\le2Cq^c,\ \sigma(q^c)<2q^c\). A zero frozen integer would imply \(r\mid2U_0 CD\) modulo \(r\), impossible since \(r>359\) and \(r\) is coprime to \(2U_0\). If \(d\le8\), then \(c\ge19\), and freezing only \(q\) gives error at most \((2^{75}+2^{64}q)r^d/q^c\). Use the full gain \(r^d\le r^8\le q^{16}/2^{40}\), giving a bound \(<2^{-13}+2^{-8}<1\). Reduction modulo \(q\) similarly forbids zero.

Only the \(\le129\)-integer fringe \(\lceil q_*\rceil\le q\le\lceil q_*+129\rceil-1\) survives, intersected with the allowable high region and the earlier upper sign test. The [exact checker](verify_v2_thirteen_high.js) sieves each fringe with primes through 9000 and recovers the last base with the [exact unique ceiling](v2-eleven-high.md). Its asserted replay counts 849 ordered factorizations, 228 nonempty fringes, 29,412 fringe integers, 2,339 prime tuples after the upper sign, 2,327 positive last gaps, and 1,158 ordered odd last-base candidates. None satisfies the necessary \(r\mid H(m q^c)+\sigma(m q^c)\); there is no equality.
