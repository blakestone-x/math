# No solutions at dyadic exponent one with exactly three odd primes

**Theorem.** No integer in [OEIS A245212](https://oeis.org/A245212) has dyadic exponent one and exactly three distinct odd prime divisors.

This computer-assisted proof concerns \(n=2p^bq^cr^d\), with \(p<q<r\) distinct odd primes and all three odd exponents positive. Use \(A=2,\alpha=5/4,\beta=3/4\) and \(h_v,S_v,L_v\) from the [three-prime proof](three-odd-prime.md). The identity is \(2=\alpha h_p h_q h_r+\beta S_p S_q S_r\).

A necessary sign condition is \(\alpha L_p L_q L_r>2\). Indeed, in the coordinates \(u_v=1-S_v\), the left side is separately affine on the unit cube, equals 2 at the origin, and at every other vertex equals \(\alpha\) times the product of \(L_v\) over its nonempty support. If the maximum nonzero-support vertex is at most 2, the value at actual \(u_v\in(0,1)\) is strictly less than 2, since some vertices are strictly less. As \(L_v\) decreases in \(v\), the necessary condition bounds \(p\) using \(\alpha L_p^3>2\), which leaves only 3 or 5. It then bounds \(q\) by \(\alpha L_p L_q^2>2\), because \(\alpha L_p<2\) in both cases. Only pairs \((3,5),(3,7),(3,11),(3,13)\) have \(\alpha L_p L_q>2\) and may leave the largest prime unbounded. Equality of that limiting expression with 2 is impossible by parity, as in the three-prime proof. Every other pair has a finite largest-prime loop using the necessary sign condition; its greatest admissible prime is 251.

For one of the four unbounded pairs, double \(E\) until \(\alpha h_p(E)h_q(E)>2\). The thresholds found in increasing order of \(q\) were 4, 8, 32, 64. Any solution has one exponent \(e<E\), attached to one prime \(u\) of the pair. Fix it and call the other prime \(v\), with exponent \(f\). Set
\[
 \gamma=\alpha h_u(e)L_v,\qquad B=\beta S_u(e).
\]
The mixed nonresonance lemma rules out \(\gamma=2\). For \(\gamma>2\), double a cap on \(f\) until \(\alpha h_u(e) h_v(f)>2\); all larger \(f\) fail. For \(\gamma<2\), put \(\delta=2-\gamma\). Since the identity's left side before subtracting 2 is at most
\[
 \gamma\left(1+\frac1{r-1}\right)+\frac{2B}{f+1},
\]
one has \(r-1\le 2\gamma/\delta\) or \(f+1\le4B/\delta\). Thus either the last prime is on a finite list, with two exponents still free, or the two smaller prime powers are fixed.

When \(r\) is fixed, apply the [last-two-exponent cutoff](last-two-exponents.md), optionally tightening it using rational boxes, and choose either orientation of the bounded exponent. A final prime \(v\) requires \(v \mid H(m)+\sigma(m)\) for the cofactor \(m\), from the full prime-ray divisibility. The checker first screens using the integer local recurrences modulo \(v\), then tests exponents exactly by \(v^e\mid(v-1)\sigma(m)-H(m)\). For supports on which none of the odd exponents is initially fixed, choose the first integer \(K>0\) for which \(E_w=\lceil K/w\rceil\) satisfies \(\alpha\prod_{w=p,q,r}h_w(E_w)>2\). This comparison is exact and eventually succeeds by the necessary sign condition. Any solution has an exponent below its corresponding \(E_w\), so enumerate each of the three orientations and apply the same two-free-exponent theorem.

For those fully fixed prime supports we also propagate exact lower exponent bounds before enumeration. Put \(C_\infty=\alpha\prod_w L_w\), \(\Delta=C_\infty-2>0\). If upper bounds \(T_j\) are known for the other two \(S_j\), the identity implies
\[
 \Delta=C_\infty\left(1-\prod_j(1-S_j/j)\right)-\beta\prod_j S_j
 \ \ge\ S_w\left(C_\infty/w-\beta\prod_{j\ne w}T_j\right).
\]
If the coefficient \(\kappa\) on the right is positive, then \(e_w+1>\kappa/\Delta\), because \(S_w>1/(e_w+1)\). Thus \(e_w\ge\lfloor\kappa/\Delta\rfloor\). Starting from \(e_w\ge1\), use \(T_j=S_j(1)\) at lower bound 1 and \(T_j=L_j/(e_j+1)\) at any higher lower bound. Each pass can only improve already valid bounds; the checker uses eight passes. If a known lower bound for the final exponent is \(j_0\), the modular ray screen can use \(v^k\) instead of \(v\), for any \(1\le k\le j_0\).

During a two-free-exponent check, hold an exponent \(e\) at base \(p_0\) fixed, with \(v\) the last base. The normalized left side is affine in \(S_v\in(0,S_v(1)]\); hence its endpoint values must bracket the target or hit it. As functions of \(S_{p_0}(e)\), both endpoint comparisons are affine, so their signs pass through at most one transition as \(e\) increases. Split the finite range at these transitions by integer binary searches and scan only intervals in which the signs permit equality. The checker takes those endpoint signs from
\[
 H(m)H(p_0^e)v-2U(m)U(p_0^e)(v-1),\qquad
 H(m)H(p_0^e)(2v+1)+\sigma(m)\sigma(p_0^e)(v+1)-4vU(m)U(p_0^e).
\]
These expressions simply clear the positive denominators at \(S_v=0\) and \(S_v(1)\).

Once the next power is fixed, write \(H,S,U\) for the new cofactor, \(Z=(v-1)S-H\), \(T=2U(v-1)-vH\). A last exponent \(j\ge1\) requires \(S_v(j)=T/Z>0\), with degenerate \(Z=0\) precluded by the prime-ray argument. There is at most one exponent to test, because
\[
 \frac{v/(v-1)}{S_v(j)}=\frac{j+1}{1-v^{-j-1}}\in(j+1,j+2).
\]
Thus \(j+1=\lfloor vZ/[(v-1)T]\rfloor\). Use the prime-ray divisibility before the final exact equality.

When both smaller prime powers are fixed, let \(H,S,U\) be the exact values on \(m=2u^e v^f\). If \(\delta'=2U-H\le0\), the positive last-prime tail makes a solution impossible. Otherwise either \(r-1\le2H/\delta'\), or \(d+1\le4S/\delta'\), by the prime-ray inequality in the three-prime proof. In the bounded-prime branch, enumerate odd primes using a sieve and the same ray test. In the bounded-exponent branch the only candidate is
\[
 r=\left\lceil \frac{dH+S}{(d+1)\delta'-S}\right\rceil,
\]
when the denominator is positive. This follows from the first \(1/r\) coefficient of the expansion; all subsequent coefficients are nonnegative and no larger. Reject candidates not larger than the known lower primes or those failing the same modular ray condition. Composite candidates need not be discarded if they also fail the exact equality test.

## Complete exact replay

The [consolidated checker](verify_v2_one_three_primes.js) uses the weighted thresholds, exact sign screens, prime-power modular screens, and exponent inversion just described. Run `node verify_v2_one_three_primes.js` with Node.js 18+; `--progress` prints each completely fixed support. The code asserts the following full-domain replay totals.

| Stage | Count |
|---|---:|
| Fully fixed prime supports | 71 |
| Partially fixed supports from the four unbounded pairs | 3,920 |
| Recursive nodes | 60,311 |
| Modular pair-ray screens | 48,131,709 |
| Final rays after modular screening, with exponent inversion | 9,609 |
| Exact equality tests after exponent inversion | 7 |
| Distinct fixed smaller-prime-power pairs | 7,729 |
| Bounded last-prime candidates screened | 4,864,759 |
| Larger last-prime candidates recovered by ceiling | 1,647 |
| Last-prime rays surviving modular screening in these two branches | 3,499 |
| Exact equality tests on those rays | 3,563 |
| Equalities in all branches | 0 |

The complete run took 86.132 seconds. The largest exponent cutoff processed by the box/last-two check was 15,178. The terminal branch had arithmetic caps \(r\le35,684,351\) in the bounded-prime part and \(d+1\le3,744\) in the bounded-exponent part. There is no input upper bound on \(r\) or any odd exponent. The counts are algorithm operations, not necessarily distinct integers; orientations or overlapping bounds can revisit candidates.

All branch bounds and equality decisions use exact integer or rational arithmetic. The modular recurrence uses exact integer operations in the safe range of JavaScript's binary64 type: the modulus is at most \(10^6\), a scanned exponent at most 20,000, and modular residues at most the modulus. The sieve's upper bound is checked against 40,000,000 and its largest operation in trial products is at most the square of this bound, below \(2^{53}\). Larger quantities use BigInt.

## Appendix: the two-free-exponent cutoff

Let \(m\) be fixed, and let \(q<r\) be fixed odd primes coprime to \(m\). For any solution \(m q^f r^d\) with positive \(f,d\), write \(H=H(m),\ S=\sigma(m),\ U=U(m),\ M=H+S,\ R=q-1,\ T=r-1\). Write \(\ell(x)=\lfloor\log_2 x\rfloor+1\) for the bit length of a positive integer and
\[
 K=3+\ell(2M(q+r+1))+\ell(r).
\]
Let \(k_0\) be the first positive integer such that
\[
 q^{k_0}> M r^2\big[(K+1)(k_0+1)+2r+1\big].
 \tag{1}
\]
Then
\[
 \min(f,d) <
 \begin{cases}
 k_0,& H\ \text{odd},\\
 \max\!\big(k_0,\,1+\lfloor S(r-1)/H\rfloor\big),& H\ \text{even}.
 \end{cases}
 \tag{2}
\]
This bound does not involve the distance of a rational limit from the target equality. It can be useful when the rational box calculation of the preceding argument is very close to a resonance.

To prove it, write \(X=q^f,\ Y=r^d,\ B=f+1,\ C=d+1\). Prime-ray divisibility gives
\[
 Y\le2M(r+f+1)X,\qquad X\le2M(q+d+1)Y .
\]
Indeed the divisibility for the \(r\) ray is \(Y\mid (r-1)\sigma(m q^f)-H(m q^f)\), and analogous for \(q\). The brackets cannot vanish in a solution: the slope and constant of the prime-ray equation would force \(r=1+H(mq^f)/\sigma(mq^f)>j+1\) for every prime exponent \(j\) of \(mq^f\), and simultaneously \(r\mid\tau(mq^f)\). The geometric local formulas then give the stated upper bounds. Put \(s=\min(f,d)\). Taking logarithms in the respective inequality according as \(f\le d\) or \(d\le f\), using \(q<r\), \(\log_2(s+1)\le s\) and \(\log_2 q,\log_2 r\ge1\), gives \(\max(f,d)+1\le K(s+1)\).

After clearing \(R^2T^2\) using the exact prime-power formulas, the identity is \(I XY+L X+N Y+E=0\), with
\[
\begin{aligned}
 I&=H q r(RB-1)(TC-1)+S q r R T-2U BC R^2 T^2,\\
 L&=q[H(RB-1)-SRT],\quad
 N=r[H(TC-1)-SRT],\quad E=H+SRT .
\end{aligned}
\]
The absolute values of \(L,N,E\) are bounded respectively by \(Mr^2(B+r),Mr^2(C+r),Mr^2\). Since \(X,Y\ge q^s\), the identity gives
\[
 |I|\le Mr^2\big[(K+1)(s+1)+2r+1\big]/q^s .
\]
The right side is below 1 for \(s\ge k_0\), because the numerator's affine term increases by a factor less than 2 per step, while \(q\ge3\). This would force \(I=0\). If \(H\) is odd then \(I\) is odd, impossible. If \(s>S(r-1)/H\), then \(H(RB-1)\ge H Rf>SRT\) and \(H(TC-1)\ge HTd>SRT\), so \(L,N,E\) are strictly positive; thus \(I=0\) is again impossible. This proves (2). With one remaining exponent bounded, enumerate it in either orientation and test the other by exact prime-ray divisibility.
