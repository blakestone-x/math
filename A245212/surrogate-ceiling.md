# Exact surrogate scaling for bounded last-prime ceilings

This lemma replaces a potentially large prime power by a bounded integer in an entire affine last-exponent calculation, without replacing or rounding the actual divisor identity. It preserves the exact ceiling and both affine interval endpoints, including integer-ratio ties. It applies regardless of the sign of the mixed limit.

Let a fixed cofactor \(m\) have exact values \(H=H(m),S=\sigma(m),U=U(m)\), and seek \(m v^f r^d\) with odd primes \(v<r\), both new to \(m\). Suppose \(q<r\le R\), where \(q\ge v\) (one may take \(q=v\)), and \(1\le d\le d_{\max}\). Write \(w=v-1,\ C=f+1,\ D=d+1,\ Y=v^f\). The scaled cofactor values, after multiplying the three exact local values by \(w^2/Y\), are
\[
 \mathcal H=P_0+H/Y,\quad \mathcal S=Q_0-Sw/Y,\quad \mathcal U=U C w^2,\quad
 P_0=Hv(wC-1),\quad Q_0=Svw.
\]
In the [last-base ceiling](v2-eleven-high.md) put \(g=D(2\mathcal U-\mathcal H)-\mathcal S\), \(N=(D-1)\mathcal H+\mathcal S\). Then
\[
 g=g_0+g_1/Y,\quad N=N_0+N_1/Y,
\quad g_1=Sw-DH,\quad N_1=(D-1)H-Sw ,
\]
where \(g_0,N_0\) are integers. At a solution \(g>0\) and \(r=\lceil N/g\rceil\).

Set \(M=(d_{\max}+1)H+Sw\) and \(P=1+(R+1)M\). If \(Y\ge P\), replace \(Y\) by \(P\) **only in the ceiling calculation**. Then:

1. For all integers \(2\le D\le d_{\max}+1\), the sign of \(g\) is unchanged. For every integer \(\rho\) with \(0\le\rho\le R\), the sign of \(\rho g-N\) is unchanged. Indeed \(|g_1|,|N_1|\le M\) and \(|\rho g_1-N_1|\le(R+1)M<P\). If the integer part is nonzero, its sign cannot change under either tail. When it is zero, both signs are the sign of the same tail numerator; this includes a zero tail. Equivalently one may multiply by the positive surrogate and use the three integer values
\[
 H_P=P P_0+H,\qquad S_P=P Q_0-Sw,\qquad U_P=P U C w^2 .
\]
2. The affine interval \(g>0,\ N-qg\ge1,\ Rg-N\ge0\), when interpreted with the unscaled integer original cofactor, is equivalently the sign condition \(g>0,\ N-qg>0,\ Rg-N\ge0\). Using the surrogate integer weights, implement the latter strict inequality again with \(N_P-qg_P\ge1\). The signs in item 1 preserve the exact admissible interval for \(D\). For a ceiling \(r\) in range, the signs at \(\rho=r-1,r\) preserve \((r-1)g<N\le rg\), so the exact candidate and every inclusive endpoint of its [constant-ceiling run](v2-sixteen-p17.md) are unchanged. A nonpositive surrogate last slope also causes no lost candidate: its sigma value is strictly positive, so all surrogate gaps would be negative.
3. One must **not** apply a congruence or test the inverse exponent using \(H_P,S_P,U_P\) as actual cofactor values. Instead test the necessary last-prime congruence modulo \(r\) without \(Y\) by modular powering:
\[
 r\ \bigm|\ H\{v(wC-1)v^f+1\}+S w(v^{f+1}-1).
\]
The right side is exactly \(w^2[H(mv^f)+\sigma(mv^f)]\). It is evaluated using \(v^f\bmod r\), and genuine primes in range never fail this test at a solution. If a composite passes a weaker test because \(r\) shares a factor with \(w\), recomputing the exact cofactor permits a second divisibility check. After a modular survivor, reconstruct the *true* cofactor and apply the ordinary inverse and exact equality tests. If several surviving ceilings refer to the same column \(f\), rebuild it only once.

The surrogate size depends on the certified last-prime and exponent ceilings and on the fixed prefix, not on the amount by which \(v^f\) exceeds \(P\). The exponent column still uses exact \(C=f+1\); this is not an approximation in the exponent. The main verifier uses ordinary unscaled arithmetic until the power first reaches \(P\), and thereafter stops accumulating it except on a congruence survivor. Its embedded controls compare the exact and surrogate signs across many small integer affine examples.
