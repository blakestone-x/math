# Complete low-exponent exclusion through nine or ten

For the two-odd-prime Krizek identity \(n=2^ap^bq^c\), \(p<q\), **there are no solutions with \(b\le9\) or \(c\le10\)**. This enlarges the [previous low-exponent theorem](low-exponents.md) in both orientations; it does not address the entire finite class.

Use the notation and inequalities of [the finite reduction](single-exponent-finiteness.md), with [absolute cutoff](cutoff-2800.md) \(2\le A=a+1\le2799\). Put \(B=b+1,\ C=c+1,\ t=2^A,\ r=p-1\), and \(\ell=\lfloor\log_2p\rfloor\). For \(c\le10\), the previously proved \(B\le32C^2A<2^{24}\), together with the two cases of the ray bound, gives
\[
 b\ell\le 11A+708 .
\]
Indeed if \(p^b<2tAC\) this is immediate; otherwise use \(q\le25tA^3BC\) and \(p^b\le3(C+3)Atq^c\), collecting the constant terms \(12(3c+1)+24c+6+9c\le708\). The displayed bound gives \(b\le3150\) for all allowed integers \(A\), using \(p\ge\max(3,\lceil A/2\rceil)\), checked by the verifier.

Set \(R=64(c+1)\). Just as in the [earlier high-power exclusion](low-exponents.md), no solution has both \(A\ge R\) and \(p^b\ge2^R\). Here are the enlarged constants: with \(F_0=p(rB-1),\ S_0=pr\) the scaled last-base gap is within \(2^{42-R}\) of the integer frozen gap \(g_0=ABC r^2-CaF_0-S_0\), and is strictly below it since \(Ca>r\) and \(C F_0>S_0\). Its first tail numerator has value at most \(caF_0+S_0+1\). The bound
\[
 2(10\cdot2798\cdot5599\cdot5598\cdot3151+5599\cdot5598+1)+1<2^{53}
\]
therefore gives \(q<2^{53}\). In the principal equation, freezing the \(p^{-b}\) correction and clearing \((p-1)^2q^c\) incurs total error at most
\(2^{44+53c-R}+2^{16+53c-R}<1\). The frozen principal equation vanishes. Reducing it modulo \(p\) gives \(p\mid ABC\), as in the previous proof. The ray bound yields \(b\log_2p\le A+53c+17<2A\), hence \(B<p\) since \(\log_2p\ge6\); also \(C<p\). As \(b\ge2\) here, \(A<2p\) and thus \(A=p\). The frozen equation then forces \(q=(p-1)B\), impossible. This proves the high-power exclusion.

With \(A\ge R\), only \(p^b<2^R\) remains. If \(A\ge R+18\) then \(t\ge(9/2)BCp^b\) and the earlier principal \(q=\infty\) gap bound gives \(q\le4p^bABC<2^{R+30}\). The actual positive principal gap has denominator dividing \(p^bq^c\), so \(2^A\le Wp^bq^c<2^{(c+1)R+30c+17}\). The same bound on \(A\) is automatic at \(A<R+18\). This completes the domain for \(c\le10\).

It remains to cover \(b\le9,\ c\ge11\). We have \(c\le35B\) and \(A<384\): otherwise the ray bound gives \(C\le A\), and \(2^A\ge144p^{3b}A^5B^3\) since the right side has logarithm at most \(72+32\log_2 A<A\). Also \(3(B+1)/(2q)<1/2\), so the [asymmetric freeze](single-exponent-finiteness.md#bounding-the-exponent-of-the-larger-prime-at-fixed-b) forces \(c\le b+1\), a contradiction.

The [exact verifier](verify_low_exponents_10.js) applies the same parity and unit-residue filters, exact last-base ceiling, modulo-\(q\) and modulo-\(p\) screening and final integer equality check as in the previous theorem. It includes the same positive controls and an asserted total coverage counter. It found:

| Stage | Exact count |
|---|---:|
| After parity |234287904|
| After unit-residue filters |75823116|
| Odd candidates \(q>p\) |21784762|
| After exact modular test at \(q\) |33213|
| Final integer equality checks |408|
| Equalities |0|

All required prime candidates survive the residue screens, though the final tests need not test primality of the few remaining odd integers. The two rows of the union are disjoint in the verifier: first \(c\le10\), then \(b\le9,\ c\ge11\). There is no condition on \(BC\) in this result.
