# Dyadic exponent six: the middle low-q exponent rows

**Theorem.** There is no solution in the middle-low branch defined below.

This is the remaining middle branch of the three-odd-prime \(v_2(n)=6\) problem. Write \(n=64\cdot7^b q^c r^d\) with \(7<q<r\) prime. Here \(A=7,\alpha=769/128,\beta=127/128\), and \(\lambda=\alpha h_7(b),\nu=\beta S_7(b),\delta=A-\lambda\). The scope is \(86\le b\le125\), and the low region \(\lambda L_q^2>A-\delta/2\), complementary to the [high-q certificate](v2-six-p7-high-scope.md).

As in the [smallest-prime-5 proof at dyadic exponent four](v2-four-p5.md), require \(D=(c+1)(d+1)\ge\max(4,\lfloor\nu/\delta\rfloor+1)\) and \((\lambda+\nu/D_0)L_q^2>A\). The low-region inequality then bounds the enumerated prime \(q\) by the smaller of these two monotone cutoffs. For each \(q\), set \(\gamma=\lambda L_q\), and use the same uniform two-exponent caps as the cited low-q proof. When \(\gamma>A\), these use prime-ray divisibility, and the \(r\nmid2U_0\) nonvanishing lemma, to exclude simultaneous large \(c,d\). When \(\gamma<A\), split at \(R=1+\lfloor2\gamma/(A-\gamma)\rfloor\) (or the sharper sign bound where applicable) and use the uniform logarithmic cutoff for all \(r\le R\) together, not a loop through those primes. Here \(H_0,S_0,U_0\) are values on \(m_0=64\cdot7^b\). The 258 exceptional prime triples \(q<r,\ r\mid2U_0\) are checked separately: each satisfies \(\alpha h_7(b)h_q(1)>A\) by exact arithmetic and is therefore impossible for any positive exponents \(c,d\).

### Narrower late-branch interval

For \(\gamma<A\) and \(r>R\), put \(z=\nu/(d+1)-\gamma/q\). Necessarily \(z>0\) and \(d+1<\nu q/\gamma\), as in the dyadic-exponent-two proof. Write \(s=S_q(c)\), \(\eta=A-\gamma\), and \(L_*=1+1/R\). The equation gives
\[
 \gamma+zs<A\le L_*(\gamma+zs).
\]
Since \(s=L_q(1-q^{-c-1})/(c+1)\), this bounds the integer \(c+1\) in the interval
\[
 \frac{L_q z(1-q^{-2})}{\eta}<c+1<
 \frac{L_q z}{A/L_*-\gamma}.
\]
Both endpoints are handled using exact rational comparisons. This avoids the long initial prefix of the \(c\)-loop near a mixed resonance.

### Cheap pair screens and two versions of the frozen ceiling

For all candidate pairs put \(C=c+1,\ D=d+1\). Before computing a ceiling, use normalized local residue tables modulo \(3,5,7,11\), allowing every nonzero residue for the unknown prime \(r\). When a small modulus is not below \(q\) the filter is skipped. For a unit \(v\) modulo a prime \(m\), the recurrences for \(H(v^e)/v^e,\sigma(v^e)/v^e\) modulo \(m\) are \(F_{e+1}=e+2+v^{-1}F_e\), \(G_{e+1}=1+v^{-1}G_e\). The tables verify the return at \(m(m-1)\), so the precomputed tests are exact and prime-compatible.

The positive \(q\)-only tail and the necessary sign upper bound give further exact integer screens:
\[
 E=(2U_0-H_0)CD-S_0>0,\quad
 qE\ge H_0 c D+S_0,\quad
 (H_0 CD+S_0)q^2>2U_0 CD(q-1)^2 .
\]
They are just the uniform penultimate-prime gap bounds, now with actual exponents.

Put \(p=7,\ R_p=p-1,\ R_q=q-1,\ X=p^b,\ Y=q^c,\ P_p=p(R_p(b+1)-1),\ P_q=q(R_q C-1)\), and \(G=769,\ J=127,\ U_2=448\). After dividing by \(XY/(R_p^2R_q^2)\), the frozen lower-cofactor numerators for \(H,\sigma,2U\) are
\[
 H_*=G P_pP_q,\qquad S_*=J p q R_pR_q,\qquad M=2U_2(b+1)C R_p^2R_q^2.
\]
The frozen largest-base numerator and gap are \(N_*=dH_*+S_*\), \(g_*=(d+1)(M-H_*)-S_*\). Each error is bounded by
\[
 \big((d+1)G(P_p+P_q+1)+J R_pR_q(p+q+1)\big)(X^{-1}+Y^{-1}).
\]
When both \(X,Y\) exceed eight times the bracket times \(1+N_*\), the exact ceiling follows from the case analysis in the [dyadic-exponent-two proof](v2-two-three-primes.md): a negative frozen gap rejects, zero uses exact arithmetic, and a positive gap permits the frozen ceiling or, at an integer, that integer and its successor.

If the \(q\)-tail is not safely frozen, form the exact \(H(q^c),\sigma(q^c),U(q^c)\) and freeze the 7-tail only. Divide now by \(X/R_p^2\). Replace \(H_*,S_*,M\) by \(G P_pH(q^c),J pR_p\sigma(q^c),2U_2(b+1)R_p^2 U(q^c)\). The numerator and gap errors are at most
\[
 \big((d+1)G H(q^c)+J R_p\sigma(q^c)\big)/X.
\]
The same rounding lemma applies if \(X\) exceeds four times that bracket times \(1+N_*\); otherwise calculate exactly. Modular screens precede any expensive exact cofactor recovery. All rejections are necessary for prime \(r\); recovered composites are harmless because no candidate passes the final equality.

The [checker](verify_v2_six_p7_middle_low.js) implements these steps. This statement concerns only the specified middle exponent rows and low region.


## Literal replay counts

The full interval was verified by a sequential replay through \(b=120\) and separate one-row replays for \(b=121,\ldots,125\). The consolidated executable asserts their summed counters. All 258 exceptional supports were also tested as stated above.

| Stage | Count |
|---|---:|
| \(b\)-rows | 40 |
| Fixed \((b,q)\) rows | 119,037 |
| Uniform exponent-pair screens after the divisor-count lower bound | 167,194,391 |
| After the possible unit-residue screens | 39,631,996 |
| After exact lower-prime gap constraints | 26,703,886 |
| Frozen ceilings | 25,578,507 |
| After modulo \(q\) / after also modulo \(r\) in the frozen branch | 1,559 / 1 |
| Exact cofactor recoveries | 1,789 |
| Candidates reaching the final identity | 0 |

The greatest bounded-branch \(r\) cap was 1,112,219,489; it was not prime-sieved. The full consolidated exact run took 628.507 seconds with other jobs active. The checker also accepts two optional inclusive exponent-row bounds, for example `node verify_v2_six_p7_middle_low.js 86 95`; separate bounded runs can be replayed in parallel and their additive coverage counts combined.
