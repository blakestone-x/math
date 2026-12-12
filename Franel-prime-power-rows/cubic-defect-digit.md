# The stable leading digit of the cubic Franel defect

Use \(D_N,T_N\) as defined in [the cubic-tower theorem](cubic-tower.md). Let \(p\ge5\) be prime, \(p\nmid a\), \(N=ap^q\), \(q\ge1\). For a nonnegative integer \(r\) put
\[
 A_j=\left((-1)^j\binom{a-1}j\right)^r,\quad
 c=-r(r-1)(r+1)/12,\quad
 \eta=p^{-1}\sum_{k=1}^{p-1}k^{-2}\pmod p .
\]
All quantities on the right sides below are read in \(\mathbb F_p\). Put \(x_j=j-(a-1)/2\) and
\[
 \Phi(a,r)=\sum_{j=0}^{a-1}A_j\left[
 \frac r2(3-ra)x_j^2
 +\frac r8(1-a^2)(1-ra)+ca^2(1-3ra/2)\right].
\]

**Theorem.** For every level \(q\),
\[
 \frac{D_{ap^q}(r)-D_{ap^{q-1}}(r)}{p^{3q}}\equiv\eta\,\Phi(a,r)\pmod p .
\]
In particular the gain of an extra digit is determined at the first step and holds either at every level or at none. This does not assert stability of subsequent digits when this one is zero. For the normalization \(L_q=aD_N\), multiply the displayed residue by \(a\).

**Clean single-digit-row corollary.** For \(a=1\) the digit is \(-\eta\, r(r-1)(r+1)(2-3r)/24\). Thus whenever \(\eta\ne0\), an extra power of \(p\) occurs at every level exactly for \(r\equiv0,1,-1,2/3\bmod p\) (counting coincident residues only once); otherwise the step has exact valuation \(3q\). If \(\eta=0\), every integer exponent gains at least one digit.

**Coefficientwise form.** When \(a<p\), interpolate the whole signed row on \(r=e+(p-1)t\) as in the companion note. In \(\mathbb F_p[t]\) use the polynomial \(r=e+(p-1)t\) in the formula, and the constants \(A_j=((-1)^j\binom{a-1}j)^e\bmod p\). The same formula holds coefficientwise except that, **only for \(p=5,q=1\)**, one must add
\[
             a^4(r^5-r)\sum_j A_j .
\]
This exceptional polynomial always vanishes upon evaluation in \(\mathbb F_5\), but need not have zero coefficients.

## Harmonic residues

Use \(H_d(K)=\sum_{0<i<K,\,p\nmid i}i^{-d}\) when \(p\mid K\). If \(K=p^s u\), \(s\ge1\), \(p\nmid u\), then
\[
 H_2(K)\equiv p^s u\,\eta\pmod {p^{s+1}},\qquad
 H_1(K)\equiv-\tfrac12 K H_2(K)\pmod {p^{2s+1}}. \tag{1}
\]
For the first assertion lift a unit block modulo \(p^s\) to \(p\) translated blocks by expanding \((i+hp^s)^{-2}\) for \(0\le h<p\). Relative to \(pH_2(p^s)\) the linear term is divisible by \(p^{s+2}\), since \(p\mid\sum h\) and \(H_3(p^s)=0\bmod p\). The quadratic term also vanishes to this precision since \(p\mid\sum h^2\); all higher terms have valuation at least \(3s\). Induction gives the first formula at \(u=1\); translating \(u\) blocks at precision \(p^{s+1}\) gives it in general. In the second formula reflect \(i\mapsto K-i\); the next term \(-K^2 H_3(K)\) vanishes modulo \(p^{2s+1}\). The inverse-cube residues sum to zero since \(p-1\nmid3\).

One further identity is needed only at level one. Write \(B_v=\sum_{i=1}^v i^{-2}\) for \(1\le v<p\). Then
\[
                  \sum_{v=1}^{p-1} B_v/v\equiv-3\eta/2\pmod p . \tag{2}
\]
For \(n=p-1\), partial fractions of \(\prod_{j=1}^n(1-X/j)^{-1}\) have terms \((-1)^{k-1}\binom nk/(1-X/k)\); compare the \(X^2\) coefficients. The right coefficient of the product is \((H_1(p)^2+H_2(p))/2\). On the partial-fractions side expand \((-1)^{k-1}\binom{p-1}k\equiv-1+p\sum_{i=1}^k1/i\bmod p^2\). This yields \(\sum_k k^{-2}\sum_{i\le k}1/i\equiv3\eta/2\bmod p\). Adding the sum in (2) counts \(H_1H_2+H_3\equiv0\bmod p\).

## Retained indices

Use \(w_k,E_N(k),R_k,g_r(y)\) of the companion proof. Unless \(a\) is even and \(r\) odd, reflection applies. In that omitted case both sides of the theorem vanish: \(A_{a-1-j}=-A_j\) while the coefficient multiplying it is symmetric. This also handles the corresponding analytic branch.

On the macroblock \(jp^q<k\le(j+1)p^q\), Lucas' theorem gives \(w_k\equiv A_j\bmod p\), without a size restriction on \(a\): for \(k-1=jp^q+b\) the lower-digit binomial factor is \((-1)^b\). At a retained index \(s=v_p(k)\) with \(1\le s<q\), \(k=p^s u\), (1) and the product of the companion proof give
\[
 \frac{R_k-1}{p^{q+2s}}\equiv a u^2\eta/2 .
\]
Only the linear term \(-N H_1(k)\) survives. The corresponding coarse \(E\) divided by \(p^{2(q-s)}\) reduces to \(c (a/u)^2 A_j\). Thus each such \(k\) contributes \(c r a^3\eta A_j/2\) to the defect digit. There are \(m_q=p^{q-1}-1\) such positions per macroblock.

At the boundary \(k=jp^q,\ 1\le j<a\), expand the same product to obtain
\[
 (R_k-1)/p^{3q}\equiv a j(j-a)\eta/2 .
\]
Indeed the product is \(1+N(k-N)H_2(k)/2\bmod p^{3q+1}\) by (1); the third elementary symmetric term vanishes modulo \(p\) by \(H_1,H_2,H_3\equiv0\), and later terms have valuation at least \(4q\). This also covers \(p\mid j\), in which case the residue is zero. The coarse \(E\) at that boundary reduces to
\[
 E_j^0=\tfrac12[(2j/a-1)(A_{j-1}-A_j)-r(A_{j-1}+A_j)] .
\]
Boundary terms therefore contribute \((ra\eta/2)\sum_{j=1}^{a-1}j(j-a)E_j^0\).

## Omitted indices

For fixed integer \(r\) the coefficients of \(g_r(y)\) are in \(\mathbb Z_p\) and its leading terms are \(cy^2+c' y^3\). On omitted indices the cubic term contributes zero modulo \(p^{3q+1}\), since \(w_k\bmod p\) is constant on macroblocks, and the unit inverse cubes sum to zero on each. The higher terms are negligible. Write
\[
 W=\sum_{1\le k<N,\ p\nmid k} w_k/k^2 .
\]
The remaining contribution to the digit is \(ca^2 W/p^q\). Let \(B_i=\sum_{1\le k\le i,\,p\nmid k} k^{-2}\). Abel gives \(W=B_N w_N+\sum_{i=1}^{N-1} B_i(w_i-w_{i+1})\). After division by \(p^q\), endpoint and macroblock boundaries contribute
\[
 \eta\left[aA_{a-1}+\sum_{j=1}^{a-1}j(A_{j-1}-A_j)\right]=\eta\sum_j A_j .
\]
For \(i=p^s u,\ 1\le s<q\), \(B_i/p^s\equiv u\eta\) and \((w_i-w_{i+1})/p^{q-s}\equiv ra A_j/u\). There are \(m_q\) such indices per block. For \(p\nmid i\), write \(i\equiv v\) with \(1\le v<p\). Now \(B_i\equiv B_v\bmod p\), and the divided jump is \(ra A_j/v\). There are \(p^{q-1}\) copies of each \(v\) per macroblock. By (2),
\[
 W/p^q\equiv\eta\left(1+m_q ra-\tfrac32p^{q-1}ra\right)\sum_j A_j .
\]
Adding the earlier contribution of the retained nonboundary indices cancels the \(q\)-dependence: indeed \(m_q=p^{q-1}-1\), so the sum of these contributions is \(ca^2\eta(1-3ra/2)\sum_j A_j\). Finally, shifting indices in \(\sum j(j-a) E_j^0\) gives the other two terms of \(\eta\Phi\): the coefficient of \(A_j\) after multiplying by \(ra/2\) is \(r(3-ra)x_j^2/2+r(1-a^2)(1-ra)/8\).

## The one exceptional analytic coefficient

For a unit row the whole argument is coefficientwise, with constant macroblock weights modulo \(p\). The expansions of the divided weight jumps and of \(R_k^r\) amount just to the usual linear term, valid coefficientwise at any principal unit. The only potential discrepancy is discarding terms of \(g_r(y)\) beyond the cubic at omitted indices. Its \(y^\ell\) coefficient for \(\ell\ge1\) is
\[
 (-1)^\ell\left[\binom r{\ell+1}+\frac{1-r}{2}\binom r\ell\right].
\]
For \(\ell\ge4\) we need \(\ell q-v_p((\ell+1)!)\ge3q+1\). This holds for \(p\ge5\) except \(\ell=4,p=5,q=1\) (bound \(v_p((\ell+1)!)\le\lfloor\ell/4\rfloor\)). In that case the sole correction comes from \(y^4\binom r5\): divided by \(5^3\), its sum modulo 5 is \(a^4 (r)_5/(4!)\) times \(\sum w_k/k^4\). Each macroblock has inverse-fourth-power sum \(4\equiv-1\), \(4!\equiv-1\), and \((r)_5\equiv r^5-r\). This proves precisely the extra polynomial above.

The [literal integer checker](verify_cubic_defect_digit.js) tests 6,724 cases. An [independent coefficient replay](verify_cubic_defect_coefficients.js) checks 1,362 digits on 132 branches; omitting the \(p=5\) term makes 14 of the checked coefficients fail. These are reproducibility checks, not a substitute for the proof.
