# A finite one-axis gap bound for negative-tail freezing

This strengthens the gap separation in the [endpoint-spaced negative-prefix method](v2-twenty-negative.md), without searching last primes. Let \(p<q\) be fixed odd primes with negative mixed limit in the ordered equation A245212, and let \(R\ge q+2\) be a certified upper bound on the last prime. As usual write \(T_\infty=\alpha L_pL_qL_r\), choose \(\epsilon>0,\ K\) so that \(A+\epsilon\le T_\infty\le K\) on the relevant last bases, and write \(E_v=e_v+1\).

First, since
\[
 h_v(e_v)/L_v=1-\frac{1-v^{-E_v}}{(v-1)E_v},
\]
the sum of possible losses in the \(h\)-product is less than
\(K\sum_{v=p,q,r}1/[(v-1)E_v]\). At an equality with a positive sigma contribution this proves some exponent factor \(E\le U_0\), where the smaller bound is
\[
 U_0=\left\lceil
 \frac{K}{\epsilon}\left(\frac1{p-1}+\frac1{q-1}+\frac1{q+1}\right)
 \right\rceil .
\]
The gap \(\epsilon\) may be taken at a certified prime cap sharpened by the [nominal prime-support lemma](nominal-prime-upper-support.md).

Fix the base \(u\in\{p,q,r\}\) of the first bounded exponent and put \(T=\alpha h_u(e)L_vL_w\) with the other two bases \(v,w\). The earlier large-power bound still gives \(|T-A|>1/(2D_{\rm base}U_0)\) when \(X_u=u^e\ge Q_0\). For the other regime, there is no need to bound the denominator of every possible exact \(T\). For each base choice, enumerate only \(e\ge1\) with \(u_0^e<Q_0\), using \(u_0=p,q,q+2\) respectively. For each \(e\), minimize the nonzero \(|T-A|\) over **all integers** \(q+2\le r\le R\). The function of \(r\) is strictly decreasing: if \(u\ne r\), this is monotonicity of \(L_r\); otherwise
\[
 h_r(e)=\frac1{e+1}\sum_{i=0}^{e}(i+1)r^{i-e},
\]
which is strictly decreasing for \(e\ge1\). Hence only the adjacent integers around its first nonpositive gap, including a neighbor on either side of an exact zero, can minimize the nonzero gap. A binary search finds that location in a fixed number of integer sign tests and no last-prime scan. Define \(D_{\rm axis}\) as the maximum of \(\lceil1/|T-A|\rceil\) over these nonzero comparisons. The correct separator is now \(D_*=\max(2D_{\rm base}U_0,D_{\rm axis})\). The zero case \(T=A\) remains covered separately exactly as in the prior proof.

For a nonzero gap the deviation of the other two local terms is at most
\[
 \frac{K}{(v-1)E_v}+\frac{K}{(w-1)E_w}+\frac4{E_vE_w}.
\]
Thus a second exponent factor is at most
\[
 U_1=\max\left(
 \left\lceil2KD_*\left(\frac1{p-1}+\frac1{q-1}\right)\right\rceil,\ 
 \left\lceil\sqrt{8D_*}\right\rceil,\ 8R
 \right).
\]
If both factors exceed this, each of the indicated linear sum and quadratic sigma term is below \(1/(2D_*)\), a contradiction. The \(8R\) term retains the old exact-zero argument. The remaining prime-ray bound and two-tail frozen comparisons may now use the smaller \(U_0,U_1,D_*\).

For \(a=35,p=37,q=1297\), the [critical pair replay](verify_v2_thirtyfive_critical_pairs.js) checks 688 signs and 82 adjacent candidate ratios, obtaining \(D_{\rm axis}\) of 43 bits instead of the old coarse 160-bit \(D_{\rm small}\). The actual separator falls from 160 to 128 bits, and the frozen quadrant starts at \((105,52)\) instead of \((127,63)\). This leaves 155 thin prefixes rather than 188. The new \(U_0\) is 10,401,612,246 rather than 50,300,231,420,796. All comparisons are exact integers.
