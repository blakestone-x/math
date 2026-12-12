# Full-depth precision for the odd-exponent transfer

With the notation of the [main proof](README.md), for every \(p\ge5,\ 1\le a<p\), odd branch \(e\), and \(q\ge1\),
\[
 H_q(z)-R_q^zH_{q-1}(z)\in p^{2q+1}\mathbb Z_p\langle z\rangle .
\]
The lower precision \(q+2\) in the main proof gives a short route to the explicit branches. This supplementary proof improves it, not the scope of the branch classifications. No sharpness claim is made except for the explicit level-one witness in the main proof.

## A periodic harmonic prefix

Put
\[
 B_{i,j}^{(h)}=\sum_{\substack{1\le m\le pi+j\\p\nmid m}}m^{-h},\qquad
 S_i=\sum_{j=0}^{p-1}(-1)^j B_{i,j}^{(1)},\qquad
 C=\sum_{1\le j<p,\ j\ {\rm even}}j^{-1}.
\]
The alternating sum consists of all unit reciprocals up to \(pi\), plus the even-index reciprocals of the final partial block. For every \(s\ge1\), it satisfies
\[
 S_{i+p^{s-1}}\equiv S_i\pmod{p^{s+1}}.
\tag{A}
\]
Indeed the complete prefix grows by the unit reciprocals on \((pi,pi+L]\), where \(L=p^s\). On \((0,L]\) the sum vanishes modulo \(p^{s+1}\) by pairing \(u,L-u\): the sum is congruent to \(-L/2\) times the sum of inverse squares, which is zero modulo \(p\). An aligned shift by \(bL\) changes the sum, modulo \(p^{s+1}\), by \(-bL\) times that same inverse-square sum. After that, a shift by \(d\) with \(0\le d<L,\ d\equiv0\bmod p\) changes it by \(-L\) times the sum of inverse squares in the first \(d\) places of the aligned interval. This is again zero modulo \(p^{s+1}\), because each full block of \(p\) places has vanishing unit inverse-square sum modulo \(p\). These two shifts handle any interval starting at \(pi\). The even-index partial-block change is congruent to \(-L\sum_{j\ {\rm even}}j^{-2}\); the half-sum is zero modulo \(p\), since negation pairs even indices with odd ones. This proves (A). Also \(S_i\equiv C\bmod p\).

## Weighted first moment through depth \(q+1\)

Let \(A_i(z)\) be the parent summand at level \(q-1\). By (A), modulo \(p^{q+1}\), the sequence \(S_i\) is a constant plus the sum, for \(1\le s\le q-1\), of
\[
 D_s(i)=S_{i\bmod p^s}-S_{i\bmod p^{s-1}}.
\]
The differences are divisible by \(p^{s+1}\). At \(i=u p^s+v\), the exact binomial splitting at the last \(s\) digits gives \(A_i(z)\equiv(-1)^v A_{q-1-s,u}(z)\pmod{p^{q-s}R}\); the lowest removed level is \(q-s\). Thus the weighted contribution of \(D_s\), modulo \(p^{q+1}R\), is
\[
 \sum_i A_i(z)D_s(i)
 \equiv \Big(\sum_{v=0}^{p^s-1}(-1)^v D_s(v)\Big) H_{q-1-s}(z).
\]
The same digit splitting shows \(H_{q-1-s}\equiv H_{q-1}\bmod p^{q-s}R\); the sign sum on a block is one. Since the scalar here is divisible by \(p^{s+1}\), this proves \(\sum_i A_iS_i\equiv C_{\rm eff}H_{q-1}\bmod p^{q+1}R\) for a scalar \(C_{\rm eff}\equiv C\bmod p\) independent of \(e,z\).

## Second order and calibration

Writing \(N=ap^q\), the exact factor \(G_{i,j}\) from the main proof satisfies
\[
 G_{i,j}^z\equiv
 1-Nz B_{i,j}^{(1)}
 +\tfrac{N^2}{2}\big(z^2(B_{i,j}^{(1)})^2-zB_{i,j}^{(2)}\big)
 \pmod{p^{2q+1}R}.
\]
All log and exponential terms of degree at least three meet this precision for \(p\ge5\). Modulo \(p\), the whole preceding blocks contribute zero to \(B_{i,j}^{(1)}\) and \(B_{i,j}^{(2)}\), so the quadratic coefficients only see the partial sums through \(j\). The signed reciprocal-square sum is zero, while the signed square of the reciprocal sum is \(C^2\) by the triple identity in the main proof. Hence after summing the signed child weights,
\[
 H_q(z)\equiv \big(1-Nz C_{\rm eff}+(N^2 z^2/2)C_{\rm eff}^2\big)H_{q-1}(z)
 \equiv \exp(-N C_{\rm eff} z) H_{q-1}(z) \pmod{p^{2q+1}R}.
\]
Evaluate at \(e=1,z=1\); the ordinary binomial sum is \(2^{ap^q-1}\), so the scalar at \(z=1\) is \(R_q\) modulo this precision. Principal-unit exponentiation preserves the congruence coefficientwise for arbitrary \(z\in\mathbb Z_p\). This concludes the proof.

In the simple affine branches the successive roots therefore agree modulo \(p^{2q}\). In the two quadratic branches the nonzero roots agree modulo \(p^{2q-1}\); both conclusions follow from the exact valuation laws and do not assert sharpness. The independent [audit](verify-independent.py) checks the base precision, the quadratic examples, and 28 further literal evaluations at precision \(2q+1\) for \(q=5,7\).
