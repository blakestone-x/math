# The exact logarithmic expansion of the Erdős–Selfridge density surrogate

Blake Stone — January 2, 2027.

## 1. Main result and precise scope

For an integer \(k\ge2\), let \(g(k)\) denote the least integer \(n>k+1\) such that every prime factor of \(\binom nk\) exceeds \(k\), the Erdős–Selfridge function of Erdős problem #1095. The asymptotic behavior of this actual minimum is open. We study the exact inverse-density surrogate introduced in the literature, not the minimum itself.

For each rational prime \(p\le k\), let
\[
 D_p=\lfloor\log_p k\rfloor+1,\qquad
 k=\sum_{i=0}^{D_p-1}a_{p,i}p^i,\quad 0\le a_{p,i}<p.
\]
Set
\[
 M_k=\prod_{p\le k}p^{D_p},\qquad
 R_k=\prod_{p\le k}\prod_{i=0}^{D_p-1}(p-a_{p,i}),\qquad
 \widehat g(k)=\frac{M_k}{R_k}.                                  \tag{1}
\]
The positive integer \(M_k\) is a period for the good-binomial congruence condition, and \(R_k\) counts its admissible residues (whether or not the period is minimal). Thus \(\widehat g(k)^{-1}\) is the exact natural density of qualifying integers \(n\ge k\), for each fixed k.

B. Sorenson, J. Sorenson and J. Webster, *An algorithm and estimates for the Erdős–Selfridge function*, ANTS-XIV (2020), Theorem 6.1, established
\[
 0.530684+o(1)\le
   \frac{\log\widehat g(k)}{k/\log k}
 \le1+o(1).                                                     \tag{2}
\]
We replace both bounds by a single explicit leading constant and a full logarithmic asymptotic expansion, unconditionally.

Define, for each integer \(h\ge0\),
\[
 C_h=\int_1^\infty
    \frac{-\log(1-\{u\})(\log u)^h}{u^2}\,du.                    \tag{3}
\]
The integral converges absolutely and is positive. Here \(\{u\}=u-\lfloor u\rfloor\). At integer u the value of the numerator is zero; the integrable singularities are approached from the left.

**Theorem 1.** For every fixed integer \(J\ge0\), as integer \(k\to\infty\),
\[
 \log\widehat g(k)
 =\frac{k}{\log k}\left(
     \sum_{h=0}^{J}\frac{C_h}{(\log k)^h}
       +O_J\!\left((\log k)^{-J-1}\right)\right).               \tag{4}
\]
In particular the exact leading coefficient in (2) is
\[
 C_0=\sum_{j=2}^\infty\frac1j\log\frac{j}{j-1}
       =0.78853056\ldots .                                     \tag{5}
\]
Consequently the exact admissible density equals
\(\exp[-(C_0+o(1))k/\log k]\). Formula (4) also gives any fixed number of further coefficients.

Under the separate uniform-residue heuristic formulated in Sorenson–Sorenson–Webster Theorem 5.1 as \(\widehat g(k)/k\le g(k)\le k\widehat g(k)\) with high probability, the same expansion is predicted for the actual \(\log g(k)\) because an \(O(\log k)\) difference is smaller than the error in (4) for every fixed J. This is a **heuristic transfer**, not an unconditional asymptotic of \(g(k)\), nor a resolution of the worst-case lower bound in #1095. The exact theorem concerns the already established density surrogate.

## 2. Exact Kummer density and the two large-prime digits

Lucas's theorem, or equivalently the zero-carry case of Kummer's theorem, states that \(p\nmid\binom nk\) for \(n\ge k\) if and only if every base-p digit of n is at least the corresponding digit of k. The digits above the leading digit of k impose no restrictions. Hence among residues modulo \(p^{D_p}\) exactly \(\prod_i(p-a_{p,i})\) qualify. The Chinese remainder theorem over the distinct p gives (1) and its density interpretation directly. This exact product and fixed-k natural density are already given in the cited 2020 paper, §§3,5 and Theorem 5.2; no novelty is claimed for them.

Taking logarithms of (1) gives the nonnegative sum
\[
 \log\widehat g(k)=
  \sum_{p\le k}\sum_{i=0}^{D_p-1}
           \log\frac{p}{p-a_{p,i}}.                             \tag{6}
\]
For every p≤k the sum over its digits is at most \(D_p\log p\le2\log k\), since \(p^{D_p}\le pk\le k^2\), and every \(p-a_{p,i}\ge1\).

Fix J once and for all. Write \(L=\log k\), and choose a fixed auxiliary exponent \(B\ge J+4\). Put \(Y=k/L^B\). For large k this is greater than \(\sqrt k\). By the prime number upper bound \(\pi(Y)\ll Y/\log Y\) and \(\log Y\sim L\), the aggregate of all p≤Y in (6) is
\[
 O(L\pi(Y))=O(k/L^B).                                         \tag{7}
\]
This estimate includes all small-prime digit depths and possible extreme digits.

For \(Y<p\le k\), the number k has exactly two base-p digits: \(a=\lfloor k/p\rfloor\) and \(b=k-ap\), with \(0\le b<p\). The contribution of the upper digit a is small. Indeed \(0\le a/p\le k/p^2=o(1)\) on this range, so \(-\log(1-a/p)\ll k/p^2\). Summing even over all integers \(p>Y\) yields
\[
 \sum_{Y<p\le k}-\log(1-\lfloor k/p\rfloor/p)\ll k/Y=O(L^B).    \tag{8}
\]
The lower digit contributes exactly
\[
 W(p)=\log\frac{p}{(\lfloor k/p\rfloor+1)p-k}
       =-\log(1-\{k/p\}).                                     \tag{9}
\]
The denominator in the first expression is a positive integer. Namely the integer j=\(\lfloor k/p\rfloor+1\) satisfies \(jp>k\), even if k/p happens to be an integer.

Equations (7)–(9) reduce the proof to the asymptotic of the sum of W over primes \(Y<p\le k\), with an error \(O(k/L^B+L^B)\).

## 3. Uniform replacement of the prime sum by an integral across the singular seams

The weight (9) is piecewise smooth, but has a logarithmic singularity from the right at real p=k/j. Merely invoking weak prime equidistribution without controlling these regions would not suffice. We give a clipped bounded-variation estimate using the classical strong prime number theorem.

For an integer j≥2 define the real interval
\[
 I_j=(k/j,k/(j-1)]\cap(Y,k].
\]
These intervals are disjoint and partition \((Y,k]\); only \(2\le j\le\lfloor L^B\rfloor+1\) can occur. The floor in (9) agrees identically with j−1 on \(I_j\), including its right endpoint. At a left endpoint p=k/j the point, if a prime integer, belongs to the next interval as its right endpoint; no convention at a pole is imposed on a prime.

On the closed closure of any nonempty \(I_j\), use the clipped weight
\[
 W_j^c(t)=\log t-\log\max(1,jt-k).
\]
It agrees exactly with W(p) on primes in that half-open interval because the denominator is a positive integer. Its supremum and total variation are \(O(L)\), uniformly in j: when \(jt-k\le1\) it is \(\log t\), increasing; thereafter its derivative is \(1/t-j/(jt-k)=-k/[t(jt-k)]<0\). It is nonnegative throughout the interval, since \(jt-k\le t\) at \(t\le k/(j-1)\), and its peak is at most \(\log k\). These properties also hold for a truncated first/last interval.

By the strong prime number theorem there exist positive constants c,C such that for large \(t\),
\[
 \pi(t)=\operatorname{Li}(t)+O(t e^{-c\sqrt{\log t}}).          \tag{10}
\]
For all \(t\in[Y,k]\) its error is bounded by \(O(k e^{-c'\sqrt L})\) with c′>0, since \(\log Y=L-B\log L\sim L\). Stieltjes partial summation on each half-open interval \(I_j\) applied to the clipped weight gives
\[
 \sum_{p\in I_j} W(p)
    =\int_{I_j} W_j^c(t)\frac{dt}{\log t}
         +O(kL e^{-c'\sqrt L}).                               \tag{11}
\]
The endpoint terms and integrated error are bounded by the supremum plus total variation times the maximal error in (10); thus no prime-interval hypothesis is needed even near a seam. Summing at most \(O(L^B)\) bands gives a combined error \(O(kL^{B+1}e^{-c'\sqrt L})\), smaller than \(k/L^A\) for every fixed A.

Removing the clipping from the integral costs very little. On its possible support \(0<jt-k<1\), the difference between the true and clipped weights is \(-\log(jt-k)\). Since \(\log t\gg L\) throughout the integration range, its integral against \(dt/\log t\) on any affected interval is bounded by
\[
 \frac{C}{L}\int_0^{1/j}-\log(jv)\,dv=\frac{C}{jL}.
\]
The sum over \(j\le L^B+1\) is \(O(\log L/L)\). This controls the logarithmic poles even when the intervals are very short or end at integer-valued k/p. Therefore
\[
 \sum_{Y<p\le k}W(p)
  =\int_Y^k\frac{-\log(1-\{k/t\})}{\log t}\,dt
       +O_A(k/L^A)                                            \tag{12}
\]
for every fixed A (with B fixed). No unproved distribution assertion about the least admissible residue has occurred.

For precision, the measure-zero seams in the integral can be assigned arbitrary finite values. On substitution \(u=k/t\), (12) becomes
\[
 I(k)=k\int_1^{L^B}
       \frac{-\log(1-\{u\})}{u^2(L-\log u)}\,du.               \tag{13}
\]

## 4. Completion of the all-orders expansion

Write \(w(u)=-\log(1-\{u\})\). For each integer \(j\ge1\),
\(\int_j^{j+1} w(u)\,du=1\), because \(\int_0^1-\log(1-s)\,ds=1\). Thus
\[
 \int_j^{j+1}\frac{w(u)(\log u)^h}{u^2}\,du
  \le \frac{(\log(j+1))^h}{j^2},
\]
and the moments (3) are finite. For each fixed h and \(V\ge2\), the same summation gives
\[
 \int_V^\infty\frac{w(u)(\log u)^h}{u^2}\,du
      =O_h\!\left(\frac{(1+\log V)^h}{V}\right).                \tag{14}
\]
One may obtain (14) by grouping dyadic blocks or by comparing the summation with an elementary integral; the first possibly incomplete unit interval is bounded by the full one. The integrals (3) are strictly positive since the weight is positive away from integer points, and \(\log u>0\) for u>1 when h>0.

For \(1\le u\le L^B\) one has \(0\le\log u\le B\log L=o(L)\). Expand the denominator in (13) by the exact finite geometric identity:
\[
 \frac1{L-\log u}
 =\frac1L\sum_{h=0}^{J}\frac{(\log u)^h}{L^h}
 +O_J\!\left(\frac{(\log u)^{J+1}}{L^{J+2}}\right).             \tag{15}
\]
For large k, the last estimate follows from \(1-\log u/L\ge1/2\); its constant can be taken absolute for fixed J. Integrating the remainder against \(k w(u)/u^2\) bounds it by \(O_J(k/L^{J+2})\) through \(C_{J+1}<\infty\). Extending each main-term integration from \(L^B\) to infinity changes its value by
\[
 O_h\!\left(\frac{k(1+B\log L)^h}{L^{h+1+B}}\right)
     =O_J(k/L^{J+2}),                                         \tag{16}
\]
since \(B\ge J+4\) and \(0\le h\le J\). Finally (7), (8), (12), (13), and (15)–(16) give (4).

For (5), split \(C_0\) on intervals \([j-1,j]\), j≥2. After setting \(v=j-u\),
\[
 \int_{j-1}^{j}\frac{-\log(1-\{u\})}{u^2}\,du
     =\int_0^1\frac{-\log v}{(j-v)^2}\,dv.
\]
Integrate by parts with antiderivative \((j-v)^{-1}-j^{-1}\), which vanishes linearly at zero so the boundary term there is zero. The boundary term at one is also zero. Hence this equals
\[
 \int_0^1\frac{(j-v)^{-1}-j^{-1}}{v}\,dv
     =\frac1j\log\frac j{j-1}.
\]
This proves (5). The terms lie between \(1/j^2\) and \(1/[j(j-1)]\), since \(1/j\le\log(j/(j-1))\le1/(j-1)\). The tail after j=N therefore lies between \(\sum_{j>N}j^{-2}\) and \(1/N\); the former is at least \(1/(N+1)\). This supplies a simple certified truncation interval of width at most \(1/[N(N+1)]\) in addition to the numerical evaluation displayed in (5).

The resulting formula is deterministic: for example it gives the strict limit 0.78853056... inside the 2020 interval (2), not a fitted constant from numerical values of g(k).

## 5. Consequences and prior boundary

The primary source is Brianna Sorenson, Jonathan Sorenson and Jonathan Webster, *An algorithm and estimates for the Erdős–Selfridge function*, Proceedings of the Fourteenth Algorithmic Number Theory Symposium (ANTS-XIV), Open Book Series 4 (2020), 371–385, actual PDF https://msp.org/obs/2020/4-1/obs-v4-n1-p23-s.pdf . The exact product (1), fixed-k density theorem (Theorem 5.2), uniform-distribution heuristic (Theorem 5.1), and the bounds (2) (Theorem 6.1, printed p.379) are directly credited. The printed 2020 bounds are exactly \(0.530684+o(1)\) and \(1+o(1)\), not an asserted leading constant. Their analysis already uses Kummer digits and PNT; our precise contribution is controlling the singular prime seams by clipping and bounded variation under the strong PNT, then obtaining the full expansion with all fixed coefficients.

Problem statement: https://www.erdosproblems.com/1095 and https://erdosproblems.ai/problems/1095 . Classical references include E. F. Ecklund Jr., P. Erdős and J. L. Selfridge, *Some problems on the prime factors of binomial coefficients*, Mathematics of Computation 28 (1974), 647–649 (original PDF https://www.renyi.hu/~p_erdos/1974-01.pdf ); Erdős, Lacampagne and Selfridge's later investigations; and S. V. Konyagin's 1999 lower bound \(\exp(c(\log k)^2)\) for the actual minimum. No improvement to that unconditional actual-minimum lower bound is claimed. The cited 2020 surrogate's uniform-residue heuristic is not adopted as an established distribution theorem.

The strong prime number theorem (10) is classical (for instance Davenport's *Multiplicative Number Theory*, prime number theorem chapter); no new zero-free result or short-interval theorem is used. All prime errors are handled uniformly in the clipped weights at ordinary PNT scale.

Current prior and independent proof audit receipts pending.

## Prior and independent verification receipts

The earlier R. F. Lukes, R. Scheidler and H. C. Williams, *Further tabulation of the Erdős–Selfridge function*, Math. Comp. 66 (1997), 1709–1717, DOI 10.1090/S0025-5718-97-00864-8, actual PDF https://cspages.ucalgary.ca/~rscheidl/Papers/es.pdf §3 pp.1711–1713, already gives the Kummer residue counts and compares the density surrogate with its tabulated least values. It is expressly credited, as the 2020 paper itself credits it. Current Jan Jarosz, iis:2611.00181v2 (Nov.29, 2026), actual https://isitsolved.com/journal/2611.00181/erdos-1095-g-k-times-the-admissible-density-follows-the §2, gives the exact same density product and an explicitly statistical exponential-law fit of the actual minima; it supplies no new deterministic bound or exact logarithmic surrogate expansion, and is credited as an adjacent modern study. The directly read 2020 MSP paper DOI 10.2140/obs.2020.4.371 retains the explicit lower/upper constants (2).

The current full-record WRS 14,045 and AIRR 5,340 datasets refreshed 05:43/05:42 UTC January 2, 2027 were screened for Sorenson/Webster/Erdős–Selfridge/1095/admissible binomial density, with no exact matching result. Targeted current public literature found the cited 1997 and 2020 papers, recent tabulation/heuristic work, and the open #1095 entry, no exact expansion. The Director's canonical full-tree gate at aa6c40ce found zero relevant own paths. Independent combinatorics and discovery cold audits both HARD on exact 12,878-byte mathematical baseline; each reconstructed the CRT product, all prime cutoff estimates, clipped bounded variation and ordinary strong PNT error, unclip singular integral, all-order expansion and constant calculation, without gap. The actual least integer g(k) remains open; no unconditional assertion of its conjectural growth is intended.

**Director cold audit:** HARD, full 14,752-byte candidate independently reconstructed: exact CRT density from prior work, small-prime digit-depth bound, upper digit factor, half-open bands and integer-compatible seams, clipped positive denominators with controlled BV/PNT errors, integral unclipping, all fixed logarithmic orders, and certified leading constant by integration by parts. The actual deterministic minimum remains open; its transfer is explicitly heuristic. January 2, 2027, 05:52 UTC. Final mathematical version frozen.
