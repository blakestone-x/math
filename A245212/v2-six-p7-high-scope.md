# Dyadic exponent six, smallest prime 7: small exponents and the high-q branch

This is a scoped continuation of the [complementary \(v_2(n)=6\) certificate](v2-six-except-7.md). Write a prospective solution as \(64\cdot7^b q^c r^d\), with \(7<q<r\) distinct odd primes and \(b,c,d\ge1\). Put \(A=7,\alpha=769/128,\beta=127/128\), \(\lambda=\alpha h_7(b)\), \(\nu=\beta S_7(b)\), \(\delta=A-\lambda\). The [resonance lemma](resonant-p-a.md) gives \(b\le127\). This note establishes that no such solution has either \(b\le64\) or
\[
 \lambda L_q^2\le A-\delta/2 .
 \tag{1}
\]
The remaining region is \(65\le b\le127\) with the strict reverse of (1).

## Direct certificates for \(b\le64\) and the high region through \(b=125\)

The [small-exponent checker](verify_v2_six_p7_small_exp.js) uses the uniform mixed algorithm of the [dyadic-exponent-five proof](v2-five-three-odd-prime.md) for every \(1\le b\le64\), without conditioning on (1). This yields 10,611 fixed \((b,q)\) rows, 6,327,813 exponent pairs in the uniform mixed loops, 636,575 frozen ceilings, 5,619,199 exact recoveries, 6 final equality tests, and zero equalities. A further late tail of 15,188 exponent pairs also has no equality. The exact run took 16.564 seconds.

The [first high-region checker](verify_v2_six_p7_high_through_125.js) handles (1) for every \(b\le125\), using the same exponent-product bound as the [dyadic-exponent-four \(p=5\) proof](v2-four-p5.md). For fixed \(b\), let \(q_0\) be the first integer satisfying (1), \(D=(c+1)(d+1)\), and \(D_0=\max(4,\lfloor\nu/\delta\rfloor+1)\). Necessarily
\[
 D_0\le D<\nu/(A/L_{q_0}^2-\lambda).
\]
For each ordered factorization \(D=(c+1)(d+1)\), require \((\lambda+\nu/D)L_q^2>A\) and the leading-tail lower bound on \(q\) proved below. The largest resulting prime bound through \(b=125\) is 13,702,348. In this regime, the exact screen checked 62 nonempty \(b\)-rows, 942 ordered exponent patterns, 8,222,059 prime tuples, 21,051 frozen ceilings and 8,201,008 exact recoveries; none reached a final equality test. Runtime was 25.172 seconds.

## High region at \(b=126,127\): remove broad prime intervals analytically

For the last two exponent rows (1) and the same \(D\) inequalities allow the following exact envelopes.

| \(b\) | First \(q_0\) in (1) | Lower \(D\) | Upper \(D\) | Raw upper \(q\) |
|---:|---:|---:|---:|---:|
| 126 | 334,407 | 109 | 217 | 127,577,087 |
| 127 | 2,359,294 | 763 | 1,524 | 900,071,423 |

Consider one such \(b,c,d\). Write \(C=c+1,\ F=d+1,\ D=CF\), and \(g=A-\lambda-\nu/D>0\). With the larger base sent to infinity, the first \(1/q\) coefficient in the remaining tail is \(n=\lambda c/C+\nu/D\). The \(q\)-tail lies between \(n/q\) and \(n/(q-1)\), because all further coefficients are nonnegative and at most \(n\). Thus any solution has \(q\ge q_*:=n/g\). In these rows \(\lambda>6\) and \(c/C\ge1/2\), so \(n>3\). The gap left after inserting the exact \(q\)-factor is at least \(g(q-1-q_*)/(q-1)\). The first coefficient of the remaining \(r\)-tail, \(\lambda h_q(c)d/F+\nu S_q(c)/F\), is strictly below \(A\), by positivity of the remaining gap. Hence, if \(q-1-q_*\ge1024\), then
\[
 r-1 < \frac{A(q-1)}{g(q-1-q_*)}
 \le \frac{Aq(q-1)}{n\cdot1024}<\frac{3q(q-1)}{1024},
 \qquad r\le q^2/256 .
 \tag{2}
\]
The last inequality accommodates the additive 1 since \(q\ge2^{16}\). We now show that (2) is impossible. In what follows \(B=b+1\le128\), \(X=7^b>2^{350}\) (since \(7^5>2^{14}\)), \(Y=q^c\), \(Z=r^d\), \(q<2^{30}\), \(q\ge2^{16}\), \(G=769<2^{10}\), and \(J=127<2^7\).

For an odd base \(v\) with exponent \(e\), set \(R_v=v-1\), \(P_v=v(R_v(e+1)-1)\), \(X_v=v^e\). The geometric formulas give
\[
 R_v^2 H(v^e)/X_v=P_v+X_v^{-1},\qquad
 R_v\sigma(v^e)/X_v=v-X_v^{-1}.
 \tag{3}
\]
Freezing an exponential tail means omitting its \(X_v^{-1}\) after the denominators in (3) are cleared. Telescoping the products bounds the discrepancy by the sum of the three individual contributions; use \(P_v+X_v^{-1}\le v^2(e+1)\) and \(v-X_v^{-1}\le v\).

**Case 1: \(c,d\ge6\).** Freeze all three tails. The resulting integer is odd: its \(H\)-product \(G\prod P_v\) is odd and the sigma product and target are even. The lower-prime discrepancy is below \(2^{22}q^2r^2/X<2^{-148}\), using \(CF\le1524\). The \(q\)-discrepancy is at most
\[
 \frac{2^{31}r^2+2^{13}q r^2}{q^c}\le 2^{-1}+2^{-3}
\]
since \(F\le1524/7<2^8\) and \(r\le q^2\). The \(r\)-discrepancy is at most \((2^{31}q^2+2^{13}q^2r)/r^d\le 2^{-33}+2^{-35}\). Their sum is less than 1, impossible for an odd integer.

**Case 2: \(c\le5\), hence \(d\ge18\).** Freeze the 7 and \(r\) tails only, retaining \(H(q^c),\sigma(q^c),q^c\) exactly. Clear only the denominators for 7 and \(r\). The absolute error in the resulting integer is at most
\[
 \frac{2^{23}q^c r^2}{X}+
 \frac{(2^{27}+2^{14}r)q^c}{r^d}.
\]
For example \(H(q^c)\le2Cq^c\), \(\sigma(q^c)\le2q^c\), and \(P_r+Z^{-1}\le r^2F\), giving the \(2^{23}\) bound from \(CF\le1524\); the remaining terms follow by \(C\le6\), \(B\le128\). The first term is below \(2^{23+270-350}\) since \(r\le q^2\); the second is below \(2^{27}q^{-13}+2^{14}q^{-12}\). Thus the frozen integer must be zero. Reducing it modulo \(r\), its \(H\) and sigma terms vanish (both contain \(r\)), while its remaining term requires \(r\mid A B C F\): all other factors, including \(q^c\), are units. Each factor \(A,B,C,F\) is smaller than \(r\), contradiction.

**Case 3: \(d\le5\), hence \(c\ge18\).** Freeze the 7 and \(q\) tails, retaining the \(r\)-factor exactly. The analogous error is at most
\[
 \frac{2^{23}r^d q^2}{X}+
 \frac{(2^{27}+2^{14}q)r^d}{q^c}.
\]
By (2), \(q^2 r^d\le q^{2+2d}/2^{8d}<2^{60+52d}\le2^{320}\); the first term is below \(2^{-7}\). The second is at most \(2^{27}q^{-8}+2^{14}q^{-7}\). The frozen integer is zero, but reducing modulo \(q\) now gives \(q\mid A B C F\), again impossible. Cases 2 and 3 exhaust \(\min(c,d)\le5\), since both small would give \(D\le36<109\).

Consequently it suffices to scan the **integer fringe**
\[
 \lceil q_*\rceil\le q\le \lceil q_*+1025\rceil-1
\]
intersected with the high region and the earlier upper prime bound for that \((c,d)\). This is at most 1,025 integers per pattern, even when the upper raw prime bound exceeds 900 million.

## Exact segmented replay and what remains

The [top-row checker](verify_v2_six_p7_high_top.js) sieves each short fringe separately with base primes through 30,010, more than the square root of the global \(q\) cap. This uses exact integer products to correct the starting multiple and no monolithic large sieve. It recovers \(r\) by the last-base ceiling, using the same frozen/error tests, modular screens at \(q,r\), and composite-candidate policy as the [dyadic-exponent-two proof](v2-two-three-primes.md). The additional modulus 7 uses the direct local geometric tables and the fact that both \(H(7^b)\) and \(\sigma(7^b)\) are 1 modulo 7.

The asserted top-row totals are 5,168 ordered exponent patterns, 1,456,525 fringe integers, 95,332 prime tuples, 46,788 frozen ceilings and 48,508 exact recoveries. No candidate reached a final equality test. The exact run took 3.322 seconds.

Together these certificates exclude the full high region (1) and every \(b\le64\). They make no claim about the remaining low region \(65\le b\le127\) with \(\lambda L_q^2>A-\delta/2\).
