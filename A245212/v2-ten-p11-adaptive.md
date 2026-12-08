# Adaptive exponent cutoff at dyadic exponent ten, smallest prime 11

**Theorem.** A solution \(1024\cdot11^bq^cr^d\) with \(11<q<r\) distinct odd primes must have \(b\le161\), and cannot have \(b=155,157\). The exact [adaptive checker](verify_v2_ten_p11_adaptive.js) excludes 225 of the 384 rows not already excluded by the [uniform heavy-tail proof](v2-ten-p11-heavy.md). The procedure enumerates one row per \(b\), not values of either remaining exponent or a last prime.

## Exponent and prime envelopes

Use the [general notation and nonvanishing lemmas](resonant-linear-bound.md), and the exact \(p=11\) cofactor \(H_0,\sigma_0,U_0\). Put \(P=H_0,\ M=2U_0,\ \Delta=M-P>0\), \(M_1=H_0+\sigma_0\). All \(B=b+1\le385<2048/2\) in this calculation, so the [resonance lemma](resonant-p-a.md) gives \(D_0=4\), \(q\le180B\). The exact upper sign test \((4P+\sigma_0)q^2>4M(q-1)^2\) reduces that bound by binary search. Let \(Q\) be the bit length of the resulting integer bound and \(L\) the bit length of \(B\), so \(q<2^Q,\ B<2^L\).

For a fixed \(q\), \(\gamma\) lies above the target exactly when \(\Delta q<M\), with the critical location at \(q_*=M/\Delta\). The bound on \(C=c+1\) in that branch is \(P q/[(q-1)(M-\Delta q)]\). This function decreases for \(q<\sqrt{q_*}\) and increases above \(\sqrt{q_*}\) (differentiate it as a real rational function), so it suffices to compare at the smallest possible prime 13 and the largest allowed prime below \(q_*\). Call the resulting integral bound \(F\). Prime-ray divisibility then bounds \(D\le F+1+\lceil\log_{13}(2M_1(F+2))\rceil\).

In the branch \(\gamma\) below the target, \(R=1+\lfloor2Pq/(\Delta q-M)\rfloor\) decreases with \(q\); bound it by taking the first allowed prime above \(q_*\). For the late case \(r>R\), \(CD<4\sigma_0 q/(\Delta q-M)\) from the same last-factor estimate as in the general proof; this decreases with \(q\) too. For the bounded case, take the maximum \(R\) and invoke the uniform last-two-prime lemma with base 13 to get \(k\). In its parameter use \(2R+1\) to bound \(q+r+1\), since here \(q<r\le R\). An exceptional \(r\mid 2U_0\) is harmless by the general \(H_0/\sigma_0>r\) argument. If the smaller exponent is below \(k\), the mutual divisibilities give
\[
 c\le\left\lceil\log_{13}\big(2 M_1(R+k+1)R^{k-1}\big)\right\rceil,\quad\text{or}\quad
 d\le k-1+\left\lceil\log_{13}\big(2 M_1(R+k+1)\big)\right\rceil
\]
respectively for \(d<k\) or \(c<k\). Thus in this branch \(CD\) is at most \(k\) times one plus the larger displayed upper bound. Take the maximum over the three branches, and denote its bit length by \(T\), so \(CD<2^T\).

## Bit-exact freeze thresholds

The following quantities are integers (all are logarithmic bounds). They are direct substitutions of \(G<2^{15}, J<2^{11}, p^2<2^7, w,p<2^4\) into the gap and telescoping estimates of the [uniform proof](v2-ten-p11-heavy.md). Set
\[
\begin{aligned}
y_0&=4+\max(T+22+L,19+Q),\\
\rho_1&=\max(T+23+L+y_0,20+y_0),\\
\rho_2&=\max(T+22+L+2Q,19+2Q),\\
z_1&=\max(25+L+2Q+T,\,2(22+2Q),\,\rho_2+1),\\
y_1&=4+\max(22+L+2\rho_2+T,\ 19+Q+2\rho_2,\ 23+L+T+z_1,\ 20+Q+z_1).
\end{aligned}
\]
For \(Y\le2^{y_0}\), freeze just \(p\) in the gap; otherwise freeze \(p,q\). The \(X^{-1}\) and \(Y^{-1}\) coefficient bounds in the double gap are \(2^{15+2Q+T}+2^{15+2Q}\), \(2^{22+L+T}+2^{19+Q}\); the mixed coefficient is smaller. For the single gap the coefficients are at most \(2^{16+T+y_0}+2^{16+y_0}\). The checker first requires \(\lfloor\log_2 X\rfloor\ge\max(19+2Q+T,19+T+y_0)\), so each gap discrepancy is less than \(1/2\). The nonzero frozen gap is a multiple of 11, since \(p=A=11\). Thus \(g>8\), and \((r-1)g<N\) gives \(r<2^{\rho_1}\) in the single-gap branch, \(r<2^{\rho_2}\) in the double-gap branch. Indeed the corresponding \(N\) is below \(2^{\rho_1+2}\) or \(2^{\rho_2+2}\), respectively.

Now cover \(Y\le2^{y_1}\) by two regions using \((y,\rho)=(y_0,\rho_1)\) or \((y_1,\rho_2)\). Within such a region \(Y\le2^y,\ r<2^\rho\). Set
\[
 z=3+\max(T+23+L+y,\ 20+\rho+y).
\]
If \(Z\le2^z\), freeze just \(p\). Its \(H\) and sigma error numerator exponents are at most \(17+T+y+z,\ 17+y+z\). Otherwise freeze \(p,r\). The \(p\)-numerator exponents are at most \(16+2\rho+T+y,\ 16+2\rho+y\), and the \(r\)-numerator exponents are at most \(T+23+L+y,\ 20+\rho+y\). Require three spare bits on the \(p\)-exponent; then the discarded sum is below 1, contradicting nonvanishing.

For \(Y>2^{y_1}\) and \(Z\le2^{z_1}\), freeze \(p,q\). The \(p\)-numerator exponents are \(16+2Q+T+z_1,\ 16+2Q+z_1\); the \(q\)-numerator exponents are \(23+L+T+z_1,\ 20+Q+z_1\), which the choice of \(y_1\) controls. For \(Y>2^{y_1}, Z>2^{z_1}\) freeze all three. The \(p\)-numerator exponents are \(15+2Q+2\rho_2+T,\ 15+2Q+2\rho_2\), while the \(q\)-exponents are \(22+L+2\rho_2+T,\ 19+Q+2\rho_2\). For the \(r\)-tail the first exponent is \(22+L+2Q+T\), and the other term is \(2^{19+2Q}r/Z\le 2^{19+2Q}/\sqrt Z\) because \(Z>2^{z_1}>r\) implies \(d\ge2\). The choices of \(y_1,z_1\) control these too. Again require three bits of room at \(p\) to obtain the contradiction. This exactly yields the thresholds in the checker.

The checker asserts that the remaining rows are exactly \(1\) through \(154\), \(156\), and \(158\) through \(161\). It makes no exclusion on those remaining rows.
