# Eventual rational-root classification for every fixed Franel multiplier

Use the full-row Teichmüller transfer \(\Delta_e\) of [batch 775](all-full-row-prime-isolation-775.md), with fixed multiplier \(a\ge2\), prime \(p>a\), branch \(e\bmod p-1\), and widths \(P=p^q,U=P/p\).

**Theorem.** There is a threshold depending only on \(a\) such that, whenever \(q\ge2\) and \(U\) exceeds it, no positive integer \(m\ge2\) is a root in **any** branch. Consequently, for every fixed \(p>a\), at all sufficiently large depths the only possible rational roots in \(\mathbb Z_p\) are \(0\) and \(1\), with these exact tests:
- \(0\) is always a root for odd \(e\). For even \(e\), it is a root exactly when \(\sum_{i=0}^{a-1}\omega(\binom{a-1}{i})^e=0\) in the cyclotomic field; in particular this never occurs for odd \(a\).
- \(1\) is a root exactly when \(\binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\pmod p\) for every \(i\).

The negative integer and nonintegral rational exclusions used in the consequence are [batch 783](three-integer-roots-783.md) and batch 775; the test at 1 and the odd-multiplier test at 0 were proved in [batch 795](general-root-one-795.md). In an even branch at zero the normalized local sums are the block lengths, so the transfer reduces to the stated cyclotomic sum times the nonzero width difference. The cyclotomic test at zero is effective: express the Teichmüller values as powers of a primitive \((p-1)\)-th root and test divisibility of their sum polynomial by \(\Phi_{p-1}\). No irrational-root statement or sharp threshold is asserted.

## Binomial estimates away from the center

Set \(N_T=aT-1\) and \(b_T(k)=2^{-N_T}\binom{N_T}{k}\) for \(T=U,P\). The local signed phases for exponent \(m\) are block weights \(w_i=\omega(\binom{a-1}{i-1})^{e-m}\) for \(1\le i\le a\), times local signs \((-1)^{ks}\), \(s=e-m\bmod2\). This follows from Lucas. We use indices \(i\) starting at 1 for the length-\(T\) blocks; inside a block \(k\) starts at 0. Reflection preserves local parity and \(w_i=w_{a+1-i}\). All equalities can be tested in a complex embedding.

For a left block ending strictly before the center, write
\[
 c_{T,j}=b_T(jT-1),\qquad
 R_j=\frac{1}{2(j/a)^{j/a}(1-j/a)^{1-j/a}},\qquad j<a/2.
\]
Then \(0<R_1<\cdots<1\), and
\[
 \frac{c_a}{T}R_j^{N_T}\le c_{T,j}\le C_a R_j^{N_T}
\]
for positive constants depending only on \(a\) and sufficiently large \(T\). This is the tilted binomial estimate in batch 795 (tilt to \(k/N_T\) or \(j/a\); their difference is \(O_a(1/T)\)). In particular \(c_{P,j}/c_{U,j}\le C'_a U R_j^{a(P-U)}\). Since \(P\ge(a+1)U\), both that ratio and \(P\) times the ratio tend to zero uniformly as \(U\to\infty\).

Let \(D_j\) denote the parent-minus-child block moment at the chosen local parity. In unsigned parity, the parent block mass weighted by the \(m\)-th powers lies between \(c_{U,j}^m\) and \(U c_{U,j}^m\); the child is at most \(P c_{P,j}^m\). Thus for all large \(U\), \(0<D_j\le U c_{U,j}^m\), uniformly in \(m\ge1\). In alternating parity, since \(T\) is odd, an increasing local sequence has alternating sum between its last term less its penultimate and its last term. The penultimate-to-last probability ratio is at most \(j/(a-j)<1\). Consequently
\[
 C''_a c_{U,j}^m\le D_j\le c_{U,j}^m
\]
uniformly for all large \(U\) and \(m\ge1\), with \(C''_a>0\). We will only apply these estimates to blocks leaving a fixed fraction of the row before the center. For the central probability \(x_U=\max_k b_U(k)\), the elementary bound \(x_U\ge1/(aU)\) suffices to make every \(c_{U,j}/x_U\) exponentially small.

## Unsigned phases and even-multiplier alternating phases

For unsigned parity compare the twisted full difference with the ordinary unsigned full difference multiplied by its central phase (the two center-adjacent blocks have identical phase for even \(a\)). Their difference is a sum over the earlier block differences, paired by reflection, and bounded by \(4\sum_{j<a/2}U c_{U,j}^m\). The ordinary difference is positive and at least \(x_U^m/[4(aU+1)^2]\): one step of fair averaging has that Jensen defect at a central probability and its smaller adjacent value. Indeed if their ratio is \(t\), then \(1-t\ge1/(aU+1)\) and the power mean inequality gives \((1+t^m)/2-((1+t)/2)^m\ge(1-t^{m/2})^2/4\ge(1-t)^2/4\). Later fair averaging cannot increase the unsigned moment. The difference bound therefore cannot cancel the central multiple when \(U\) is large, uniformly in \(m\ge2\).

For even \(a=2b\), the row index \(N_T\) is odd. In alternating parity use the signed half-row moment \(H_T\), with positive sign at the center-left index and signs alternating away from it. The [odd-row Fourier half-moment bound of batch 787](four-rational-complete-787.md) gives
\((H_U-H_P)\ge(x_U^m-x_P^m)/2\).
Here \(x_P/x_U\le\sqrt{(aU+1)/(aP+1)}\) by consecutive ratios of the normalized central binomial probabilities, uniformly bounded away from 1 for large \(U\). After reflection the full twisted difference is twice its left-half difference. In that half, subtract the central phase \(w_b\) times \(H_U-H_P\). The error involves only \(j<b\) and is at most \(2\sum_{j<b}c_{U,j}^m\). These exponentially small corrections cannot cancel the half-row difference.

## Odd-multiplier alternating phases: no exponential resonance

For odd \(a=2b+1\), let \(L\) be the ordinary globally alternating parent-minus-child moment. With \(\mu=w_{b+1}(-1)^b\), the twisted difference is
\[
 \mu L+2\sum_{j=1}^{b}\bigl(w_j-\mu(-1)^{j-1}\bigr)D_j .
\]
The center block cancels in forming the correction. Its other coefficients are either zero or have modulus at least \(2\sin(\pi/(p-1))\ge4/U\), because they are differences of \((p-1)\)-th roots of unity and \(p\le U\) at depth \(q\ge2\).

Write \(G_m=\cos(\pi/(2m))\) for \(m\ge2\). The [Fourier convolution bounds of batch 797](seven-complete-797.md) use the polynomial \(\cos(\theta/2)^{N_T}\), now of even degree, and its \(m\)-fold convolution \(J_T\) at \(\pi\). They apply unchanged to this row size:
\[
 |L|<2G_m^{mN_U},\qquad
 |L|>\frac{1}{m+1}\left(\frac{\eta}{2\pi}\right)^{m-1}
                  \cos((\pi/m+\eta)/2)^{mN_U}.
\]
The second holds for \(0<\eta<\pi-\pi/m\) and large \(U\): the gap is at least \(J_U-J_P>J_U/(m+1)\), since \(\pi^2(N_P-N_U)/8>1\). The Fourier lower bound follows by restricting the angles to deviations \(\le\eta\) from \(\pi/m\), with each running sum of deviations still in \([-\eta,\eta]\); each new interval has admitted length at least \(\eta\). This argument is uniform in \(m\).

There is no equality \(G_m=R_j\): \(R_j^a\) is rational. If \(G_m^a\) were rational then all conjugates of \(G_m\), which are real cosines, would have the same \(a\)-th power. Since \(a\) is odd they would be equal and \(G_m\) rational. But \(2G_m\) is an algebraic integer, being the sum of a root of unity and its inverse, and lies strictly between 1 and 2. It cannot be rational.

For a fixed \(m\ge2\), consider the last nonzero correction coefficient, at \(j\), if any. When \(G_m>R_j\), choose \(\eta>0\) so that the cosine in the lower bound still exceeds \(R_j\); the Fourier gap then dominates every correction for large \(U\). When \(G_m<R_j\), the \(j\)-th correction has a lower bound of the form \(C_{a,m} U^{-m-1}R_j^{mN_U}\) and dominates both the Fourier upper bound and all earlier corrections, whose rates are strictly smaller. If there is no nonzero coefficient the Fourier gap is already nonzero. For a fixed finite set of exponents these comparisons are uniform in \(p,q\) and the phases.

Finally choose \(m_0\) and fixed small \(\eta>0\) so that \(\lambda=\cos((\pi/m_0+\eta)/2)>R_b\). For every \(m\ge m_0\) the lower bound uses a cosine at least \(\lambda\), while \(\sum_{j\le b}|2(w_j-\mu(-1)^{j-1})D_j|\le4bC_a^mR_b^{mN_U}\). The base \((\lambda/R_b)^{N_U}\) can be made larger than \(K C_a\cdot 8(b+1)\), for a constant \(K>2\pi/\eta\), just by taking large \(U\). The Fourier lower bound then exceeds the entire correction uniformly in \(m\ge m_0\). This covers every exponent left after the finite set and completes the proof.

The [modular spot checker](verify-general-eventual-798.cjs) independently excludes positive integer exponents 2 through 6 in 10,810 sampled branch instances, multipliers 2 through 12, using exact Lucas reductions in auxiliary fields. [Replay](general-eventual-798.out). This is a consistency check, not an exhaustion of small parent widths.
