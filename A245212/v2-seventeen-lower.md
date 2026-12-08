# Dyadic exponent seventeen: below-fringe \(p=b=17\) and a short late-ray proof

**Scope.** This proof concerns \(131072\cdot17^{17}q^cr^d\), with \(17<q<r\) distinct odd primes and \(q<338{,}066\). The [high-\(q\) theorem](v2-seventeen-high.md) is separate. For the low range the [exact checker](verify_v2_seventeen_three_odd_primes.js) uses the [usual mixed routine](v2-five-three-odd-prime.md) for the sign-positive branch and the \(r\le R\) part of the negative branch. The point of this note is to exclude all large \(c\) in the remaining late branch, without iterating those possible exponents.

Let \(m_0=131072\cdot17^{17}\), \(H_0=H(m_0), S_0=\sigma(m_0), U_0=U(m_0)\), and \(\lambda=\alpha h_{17}(17), \nu=\beta S_{17}(17)\) in the normalization with \(A=18\). Put \(\gamma=\lambda L_q,\ \delta=A-\gamma\). In the late branch \(\gamma<A,\ r>R=1+\lfloor2\gamma/\delta\rfloor\). The [late-ray inequalities](v2-thirteen-lower.md) imply
\[
 D=d+1<\nu q/\gamma,\qquad
 CD<\frac{2\nu L_q(1+1/R)}{\delta},\quad C=c+1.
\]
The first prime with \(\gamma<A\) is 84,521: the real crossing is strictly between 84,517 and 84,518, and 84,518 through 84,520 are composite. On \(84{,}521\le q\le338{,}065\), \(\gamma\) and \(R\) decrease and \(\delta\) increases. Endpoint comparisons give \(R>2^{17}\), \(D<2^{11}\), \(CD<2^{24}\); for the last bound evaluate \(2\nu L_q(1+2^{-17})/\delta\) at the first prime. Also \(S_0(q-1)>10H_0,\ H_0<2^{96}\) is odd, \(S_0<2^{88}\), and \(2U_0\) has only prime factors \(2,3,17\).

## Large \(c\) late exclusion

Suppose \(c\ge100\), so \(Y=q^c>2^{1600}\). Write \(w=q-1\). In the cofactor \(m_0q^c\), multiply \(H,\sigma,2U\) by \(w^2/Y\). The scaled values are
\[
 \mathcal H=P_0+H_0/Y,\qquad
 \mathcal S=Q_0-S_0w/Y,\qquad W=2U_0 Cw^2,
 \quad P_0=H_0q(wC-1),\quad Q_0=S_0qw.
\]
The [last gap and ceiling](v2-eleven-high.md) are \(g=D(W-\mathcal H)-\mathcal S>0,\ N=(D-1)\mathcal H+\mathcal S\), \(r=\lceil N/g\rceil\). Its frozen gap is the integer \(g_0=D(W-P_0)-Q_0\). The discrepancy in \(g\) is less than \(1/2\) at these \(Y\), since its numerator is bounded by \(D H_0+S_0 w<2^{108}\), so \(g_0\ge0\).

If \(g_0=0\) and \(D=2,3\), the candidate \(C\) must solve
\[
 D\big(2U_0w^2-H_0qw\big) C=Q_0-DH_0q .
\]
The checker tests these two linear candidates at every late \(q\); neither is an integer \(C\ge101\). If \(g_0=0\) and \(D\ge4\), positivity requires \(\eta=S_0w-D H_0>0\) and \(g=\eta/Y\). Since \(N>P_0>\eta\), the exact ceiling gives \(r>Y\). The prime-ray divisor has nonzero bracket:
\[
 r^d\mid (r-1)\sigma(m_0q^c)-H(m_0q^c).
\]
If it vanished then \(2U(m_0q^c)=r\sigma(m_0q^c)\), requiring \(r\mid C\); \(r>Y>C\) forbids that. The magnitude of the bracket is at most \(rY\,2^{122}\), from the cofactor bounds. Therefore \(r^{d-1}\le Y\,2^{122}\), impossible for \(r>Y>2^{1600},\, d\ge3\). This excludes \(g_0=0\) in the whole large-\(c\) branch.

Thus \(g_0\ge1\), \(g>1/2\). The \(CD\) bound gives \(N<2^{159}\), using \(d P_0\le H_0 q^2 CD<2^{158}\), \(Q_0<2^{126}\) and the tiny correction. Hence \(r<2^{161}\).

If \(d\ge10\), freeze \(q,r\), retaining \(m_0\). The completely frozen integer is odd, since \(H_0\) is odd and the other terms even. Its \(q\)-error numerator is at most \(2^{429}+2^{429}\), divided by \(Y>2^{1600}\). Its \(r\)-tail error is at most \((2^{158}+2^{126}r)/r^d<2^{-12}+2^{-27}\), since \(r>R>2^{17}\). These telescoping estimates use \(q<2^{19},\,D<2^{11},\,CD<2^{24},\,r<2^{161}\). The total discrepancy below 1 contradicts oddness.

If \(d\le9\), retain \(r\) and freeze only \(q\). The single correction coefficient is \(H_0H(r^d)-S_0w\,\sigma(r^d)<0\) because \(H(r^d)\le D\sigma(r^d)\le10\sigma(r^d)\) and \(S_0w>10H_0\). Hence the frozen integer is nonzero. But \(r^d<2^{1449}\) and \(H(r^d)\le2D r^d\), so the coefficient has absolute magnitude below \(2^{1558}\), making the discrepancy below 1 after division by \(Y\). This contradiction proves that only \(1\le c\le99\) need be checked in the late branch.

## Exact small-\(c\) interval

For each of those \(c\) at a fixed late \(q\), now let \(H,S,U\) be the *unscaled* exact cofactor values at \(m_0q^c\), \(E=2U-H>0\), and \(R_0=\max(R,q)\). As \(H/(2U)\le\gamma/A\) and \(E/(2U)\ge\delta/A\), we have \(R_0 E>2H\). The exact ceiling has \(g=DE-S>0,\ N=(D-1)H+S\); the additional condition \(r>R_0\) is \(N-R_0g>0\). Thus directly take
\[
 \max\bigl(2,1+\lfloor S/E\rfloor\bigr)\le D\le
 \left\lfloor\frac{(R_0+1)S-H-1}{R_0E-H}\right\rfloor .
\]
Intersect with the earlier \(D,CD\) bounds. For each surviving \(D\), recover the exact ceiling \(r=\lceil N/g\rceil\); reject even \(r\), reject \(r\nmid H+S\), apply the necessary congruence modulo \(q\), and test exact equality on anything left. This interval is derived from strict integer inequalities, so the lower and upper endpoints are both covered. The checker treats a retained composite ceiling as a candidate only: it further tests exact equality and finds none.
