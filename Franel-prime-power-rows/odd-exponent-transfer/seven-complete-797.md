# Complete rational-root classification for Franel multiplier seven

Let \(p>7\) be prime, \(P=p^q\), \(U=P/p\), \(q\ge1\), and use the full-row transfer \(\Delta_e\) of [batch 795](seven-partial-795.md) with exponent branch \(e\bmod p-1\). Its rational roots in \(\mathbb Z_p\) are exactly:
- \(0\) if and only if \(e\) is odd;
- \(1\) if and only if \(6^{e-1}\equiv(-1)^{e-1}\), \(15^{e-1}\equiv1\), and \(20^{e-1}\equiv(-1)^{e-1}\pmod p\).

There is no irrational-root claim. Batch 795 proved the tests for 0 and 1, excluded negative and noninteger rationals and every other root at depth one, and reduced the higher-depth residual to real twists at odd local parity with integer \(m\ge2\). This proof closes that residual.

## Signed cases and tip estimates

Use the notation \(A,B,C,D\) for the first four local block differences, parent minus child, from batch 795. At an outstanding root let \(L\) be the ordinary globally alternating full-row difference. The sign restrictions in that batch imply \(|L|/4=E\), with the only possibilities
\[
\begin{array}{c|c|c|c}
U\bmod4 &(u,v,w)& E & j\\\hline
1 &(+,+,-)& B&2\\
1 &(-,-,+)& B-A&2\\
3 &(-,-,-)& C&3\\
3 &(+,-,-)& C-B&3\\
3 &(+,-,+)& A&1\\
3 &(+,+,+)& A+C&3\\
3 &(-,+,+)& A-B+C&3
\end{array}
\]
The index \(j\) records the dominant block. Write \(N_T=7T-1\), \(a_j=b_U(jU-1)\), and
\[
 \rho_j^7=\frac{7^7}{128j^j(7-j)^{7-j}}.
\]
For the residual \(U\ge11\), the signed moment bounds in batch 795 give
\[
 \frac{a_j^m}{7}<E\le 2a_j^m .
\]
In detail, the first three signed block differences have lower factors \(5/6,3/5,1/4\), respectively, after subtracting a child bound \(r_3^{110}a_j^m<a_j^m/1000\), with \(r_3=\rho_3^7\). Each difference is at most its corresponding parent tip to power \(m\). Also \(a_1/a_2\le(2/5)^U,\ a_2/a_3\le(3/4)^U\). Thus subtracting the preceding block in any of the displayed combinations still leaves the lower factor \(1/7\), and adding an earlier block never exceeds \(2a_j^m\).

Compare the fair probability \(a_j\) with the tilted binomial law at success probability \(j/7\). Its index \(jU-1\) is a mode since \((N_U+1)j/7=jU\), so its tilted probability is between \(1/(7U)\) and 1. The ratio of fair to tilted probabilities at this index is
\[
 \rho_j^{N_U}\left(\frac{j}{7-j}\right)^{1-j/7}.
\]
The extra factor lies strictly between \(1/6\) and 1. In particular \(\rho_j^{N_U}/(42U)<a_j\le\rho_j^{N_U}\).

## Fourier bound versus binomial tail

The centered polynomial of the fair binomial distribution at width \(T\) is \(f_T(\theta)=\cos(\theta/2)^{N_T}\) on the \(2\pi\)-circle. Since \(N_T\) is even, \(J_T=f_T^{*m}(\pi)>0\) is the absolute value of the ordinary alternating full-row moment, with normalized Haar measure. As in [batch 792](five-complete-792.md), if \(m\) angles sum to \(\pi\) modulo \(2\pi\), the product of their half-angle cosines is at most \(\cos(\pi/(2m))^m\), by concavity of \(\log\cos(\theta/2)\). This gives
\[
 J_U\le \cos(\pi/(2m))^{N_Um},\qquad
 J_P\le e^{-\pi^2(N_P-N_U)/(8m)}J_U .
\]
Since \(\pi^2(N_P-N_U)/8>1\), it follows that \(J_U/(m+1)<|L|<2J_U\).

For small \(m\), the following rational bounds \(q_j\) on \(\cos(\pi/(2m))/\rho_j\) suffice:
\[
\begin{array}{c|r|c|r}
 j & m & q_j & \text{first }U\\\hline
1 & 2 &71/75&30\\
2 & 2,3 &870/909&40\\
3 & 2,\ldots,10 &9877/9898&800
\end{array}
\]
At and above the listed widths \(42Uq_j^{7U-1}<1/2\), checked at the boundary and decreasing by the consecutive ratio. Hence \(J_U<a_j^m/2^m\), so \(|L|/4<a_j^m/8<E\).

For larger \(m\), use the lower bound from restricted convolution. Restrict the first \(m-1\) integration angles to \(\pi/m+x_i\) with each partial sum of deviations in \([-\eta,\eta]\) and \(|x_i|\le\eta\). At each step the admitted interval has length at least \(\eta\); the last angle has deviation minus the final partial sum. Thus \(J_U\ge(\eta/(2\pi))^{m-1}\cos((\pi/m+\eta)/2)^{N_Um}\). The following constants satisfy \(\eta/(2\pi)>1/K\), and \(Q\) is a strict lower bound on the ratio of the cosine to \(\rho_j\):
\[
\begin{array}{c|r|r|r|c|r}
 j & m & \eta & K & Q & \text{first }U\\\hline
1 & \ge3 &1/20&126&850/754&11\\
2 & \ge4 &1/40&252&918/910&120\\
3 & \ge12 &1/200&1260&99110/98982&1000\\
3 & 11 &1/50000&315000&989819/989814&420000
\end{array}
\]
At and above each listed width \(Q^{7U-1}>3K\). Therefore \(|L|>K\,3^m\rho_j^{N_Um}/(m+1)>8\rho_j^{N_Um}\ge4E\), excluding cancellation. The [exact constants checker](verify-seven-signed-constants-797.cjs) verifies the rate powers, all rational inequalities, and the cosine estimates by alternating Taylor bounds using \(333/106<\pi<355/113\). In the last line it verifies \(Q^{100000}>33/20\) and then uses the integer number of such blocks in \(N_U\). [Constants replay](seven-signed-constants-797.out).

## Exhaustion of the finite cases

If \(r=e-m\) is odd and all twists are real, each of \(6,15,20\) has multiplicative order with 2-adic valuation at most one. For each prime \(p\), let \(o\) be the odd part of \(p-1\). The only possible real sign for a base \(b\) at such an exponent is \(b^o\bmod p\), and there is no real phase if any of these three values is outside \(\{\pm1\}\). Indeed the odd part of the order must divide both \(r\) (when its power is real) and \(o\), while both exponents are odd; a larger 2-primary order cannot give a real value. Thus the finite scan need only test one sign triple per prime.

At a fixed parent width, an exponent cutoff follows from the central probability \(x_U=b_U((7U-1)/2)\). The center is unique, and all other terms are at most \(t x_U\), \(t=(7U-1)/(7U+1)\). The squared consecutive ratio bound in batch 795 gives \(x_P/x_U\le\sqrt{U/P}<1/2\). Set \(h=(7U-1)/2\). For \(m\ge (h+1)\lceil\log_2(14U)\rceil\) and \(2^m>14P\), the sum of the absolute parent noncentral terms and the child's entire absolute moment are each less than half of \(x_U^m\), using \(t^{h+1}<1/2\). The coefficient of the one central term has modulus one. Such \(m\) cannot be roots, and the stated conditions give an explicit finite cutoff found by integer doubling.

The [standalone exact checker](verify-seven-signed-797.cjs) generates every remaining \(p,U,m\) profile below the analytic bounds and the exponent cutoff. For an auxiliary prime \(\lambda\), let \(F_i=\sum_{0\le j<iT}(-1)^j\binom{7T-1}{j}^m\bmod\lambda\). The four local signed blocks give the full unnormalized twisted moment
\[
 (2+2u)F_1-2(u+v)F_2+(2v+w)F_3-wF_4.
\]
Lucas factorization of the binomial coefficient also factors the sign digit by digit because \(\lambda\) is odd. One engine uses iterative digit prefixes and factorial tables; the other uses recursive digit blocks and Pascal tables. Both cover all 910,046 residual profiles, split as 1 for the outer block at \(m=2\), 306 for the third block at \(m\le10\), 8,875 for the near-resonant \(m=11\), and 900,864 for the third block at \(m\ge12\). There are no finite second-block profiles with a possible real twist. The exact residue-zero counts match through all auxiliary primes, from 233,348 at 101 down to zero at 173. This closes the remaining signed phases and proves the theorem. [Sieve replay](seven-signed-797.out).
