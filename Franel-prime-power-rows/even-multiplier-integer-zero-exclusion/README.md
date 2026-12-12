# No nonzero integer zeros in even-multiplier Franel rows

Fix a prime \(p\ge5\), an even integer \(2\le a<p\), a positive level \(q\), and any Teichmüller exponent class \(e\bmod p-1\). Write \(P=p^q,\ N=aP,\ n=N-1,\ C_k=\binom nk\), and
\[
 H_q(z)=\sum_{k=0}^{n}\omega(C_k)^e\langle C_k\rangle^z.
\]
All \(C_k\) are \(p\)-units by Lucas. **Then \(H_q(m)\ne0\) for every nonzero integer \(m\)**; the integer need not belong to the exponent class \(e\bmod p-1\). In the ordinary even-character branches, zero is consequently the only possible rational zero at every positive level. In odd branches, the same rational-zero conclusion holds beyond the explicit prime-gap threshold in the [all-level irrationality proof](../odd-quadratic-rational-zeros/README.md); that proof settles the two named odd towers at every level.

## Integer nonvanishing

For integer \(m\) each term equals the algebraic number \(\omega(C_k)^{e-m}C_k^m\). Work in a complex embedding. If \(m<0\), the endpoints contribute 2 and the combined modulus of the other terms is at most \((n-1)/n<1\).

Suppose \(m\ge1\). Let \(t=N/2-1,\ M=C_t=C_{t+1}\), and \(f_h=(C_{t-h}/M)^m\) for \(0\le h\le t\). Reflection makes the two halves of the full sum identical, since all reflected binomial coefficients coincide. Each length-\(P\) block in a half has a constant phase times either all plus signs or alternating signs: this follows from \(C_{jP+b}\equiv\binom{a-1}{j}(-1)^b\bmod p\). The parity of \(e-m\) decides which of the two cases holds uniformly.

The ratios \(f_{h+1}/f_h=u_h^m\), where \(u_h=(t-h)/(t+h+2)\), decrease with \(h\). If \(a=2\) there is just the central block in each half; it has nonzero magnitude by either of the central estimates below. For \(a\ge4\) put \(r=f_P\). The ratios and \(1-x\le e^{-x}\) give
\[
 r\le\exp\!\left(-\frac{mP(P+1)}{t+P+1}\right)
 =\exp\!\left(-\frac{m(P+1)}{a/2+1}\right)\le e^{-2m},
 \qquad f_{h+jP}\le r^j f_h
\]
whenever the indices exist. The last bound on \(r\) uses \(P\ge p\ge a+1\).

* **Constant phase within a block.** The central half-block has magnitude, in units \(M^m\), \(B=\sum_{h=0}^{P-1}f_h>0\). Every outward block at distance \(j\) has modulus at most \(r^j B\), so all the outward blocks together have modulus at most \(Br/(1-r)<B\).
* **Alternating phase within a block.** The central half-block has magnitude \(\sum_{h=0}^{P-1}(-1)^h f_h\), after removing its unit phase. Put \(\Delta_h=f_h-f_{h+1}\). Then
\[
 \frac{\Delta_{h+1}}{\Delta_h}
 =u_h^m\,\frac{1-u_{h+1}^m}{1-u_h^m}
 \le\frac{1-u_{h+1}}{1-u_h}<2.
\]
The first inequality follows by expanding the two geometric sums in the ratio, using \(0\le u_{h+1}\le u_h<1\); the second follows by substitution. Since \(P\) is odd, pair the drops \((\Delta_0,\Delta_1),(\Delta_2,\Delta_3),\ldots,(\Delta_{P-3},\Delta_{P-2})\). The alternating central sum is at least \((1-f_{P-1})/3+f_{P-1}\ge1/3\). The modulus of any outward alternating block is at most its largest term \(f_{jP}\le r^j\), so the total is at most \(r/(1-r)<1/3\).

In both cases the central block dominates its half, so the reflected two-half sum is nonzero. This does not require any lower bound on the depth other than \(q\ge1\).

## Rational consequences

For even \(e\), the [prior noninteger Kummer theorem](../ordinary-rational-exponents.md) already excludes every nonintegral rational argument for \(p\ge5,\ q\ge1\). The preceding proof supplies all nonzero integer arguments. Hence the rational zero set is \(\{0\}\) or empty, according as \(H_0(0)=0\) or not: at zero the \(P\) terms of each Lucas block have identical weights, so \(H_q(0)=P H_0(0)\). In particular the two nonzero roots in the previously classified \((37,36,32)\) family are irrational at every positive level. This does not reassert a new classification of that branch, nor prove transcendence.

For odd \(e\), the [companion central-prime argument](../odd-quadratic-rational-zeros/README.md) excludes nonintegral rationals once its explicit prime condition holds. The archimedean integer proof now holds at all positive levels, removing any depth constraint from that part. In the two named odd towers, the earlier verified prime witnesses and interval theorem cover all positive levels, and the earlier exact \(q=0\) certificates cover both bottom rows.

The [standalone audit](verify.py) replays exactly 490 inequalities for the two phase types on small binomial rows. The upper and lower geometric estimates, not those finite checks, give the uniform result.
