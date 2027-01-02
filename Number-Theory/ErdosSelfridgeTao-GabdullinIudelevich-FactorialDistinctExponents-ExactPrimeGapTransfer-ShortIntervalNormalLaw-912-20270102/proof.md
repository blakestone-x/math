# Distinct factorial exponents: deterministic prime-gap transfer and a short-interval typical asymptotic

**Status:** January 2, 2027. Candidate unconditional approximation theorem for Erdős problem 912 and conditional exact density-one constant under a standard prime-gap distribution hypothesis. The full pointwise conjecture, and the normalized prime-gap distribution conjecture itself, remain open. We make no claim to either.

## 1. Problem, notation, exact results

Let \(h(n!)\) be the number of distinct positive exponents in the prime decomposition of \(n!\). Erdős–Selfridge established \(h(n!)\asymp\sqrt{n/\log n}\) in Erdős, *Miscellaneous problems in number theory*, Congr. Numer. 34 (1982), 25–45, Theorem 1 (p. 25), and Erdős asked for \(h(n!)\sim c\sqrt{n/\log n}\) in display (4), p. 27, expressly noting the difficulty of insufficient information about differences of consecutive primes. This is problem 912 in Bloom's database. The original 1982 primary is available at https://www.renyi.hu/~p_erdos/1982-08.pdf (Theorem 1 printed p. 25, display (4) printed p. 27). We will prove an unconditional approximation to \(h(n!)\) in terms of the actual deterministic consecutive gaps.

Write \(p<q\), \(p\leadsto q\), for consecutive primes, and put
\[
 H(n)=\sqrt{n/\log n},\qquad B(n)=\sqrt{n\log n},
 \qquad
 J(n)=1+\sum_{\substack{p\leadsto q\\q\le n}}
            \min\left(1,\frac{n(q-p)}{pq}\right)
 \quad(n\ge2).
\tag{1}
\]
In particular \(J\) is not a stochastic prime model. It is a continuous-in-scale weighted statistic of the empirical gaps.

**Theorem 1 (unconditional transfer).** For every integer interval \(I\subset[X,2X]\) of cardinality \(U\ge\sqrt X(\log X)^{12}\),
\[
 \frac1U\sum_{n\in I}\frac{|h(n!)-J(n)|}{H(n)}=o(1)
 \quad(X\to\infty),
\tag{2}
\]
uniformly in such intervals. In particular \((h(n!)-J(n))/H(n)\to0\) in natural density. Both the full-range and the short-interval Cesàro versions are unconditional.

**Theorem 2 (standard gap-distribution transfer).** Suppose the actual empirical normalized prime gap measures
\[
 \nu_x=\frac{1}{\pi(x)}
      \sum_{\substack{p\leadsto q\\p\le x}}
            \delta_{(q-p)/\log p}
\tag{3}
\]
converge weakly, as \(x\to\infty\), to a probability \(\nu\) on \([0,\infty)\). Then
\[
 \frac{J(n)}{H(n)}\longrightarrow
 c_\nu=2\sqrt2\int_0^\infty\sqrt{d}\,d\nu(d)
 \qquad(n\to\infty).
\tag{4}
\]
Consequently
\[
 \frac1U\sum_{n\in I}\left|\frac{h(n!)}{H(n)}-c_\nu\right|\to0
\tag{5}
\]
on every sequence of intervals from Theorem 1, uniformly in their locations. The same asymptotic holds on a set of natural density one. In particular if the usual exponential law for ordinary normalized consecutive-prime gaps holds, \(\nu(dd)=e^{-d}\,dd\), then \(c_\nu=\sqrt{2\pi}\), rigorously recovering Tao's proposed constant for typical factorials under that hypothesis. The assumption (3) is only a one-dimensional empirical law for normalized gaps, not a simultaneous prime-tuple law, Poisson point-process law or asymptotic for reciprocal-bin occupancy.

The modern source M. R. Gabdullin and V. V. Iudelevich, *Distinct exponents in the prime factorization*, arXiv:2609.25341v1 (21 September 2026), https://arxiv.org/html/2609.25341v1, §1 equations (1.5)–(1.9) and Theorem 1.2, gives precisely the Erdős question, the reciprocal partition reduction and Tao's Cramér-model constant. Its Theorem 1.2 gives an almost sure two-term asymptotic in the Cramér **random model**, not in actual primes, and §1 explicitly questions whether that model predicts the true constant. We do not claim its model result. The exact square-root moment formula (4) and unconditional error estimate (2) concern actual primes.

The current problem reconstruction at https://erdosproblems.ai/wiki/research/factorial_exponent_prime_intervals reports a Plasma AI reduction and *conditional reciprocal-bin occupancy asymptotic*, and explicitly notes ordinary long-interval PNT cannot decide those logarithmic bin occupancies. The exact floor representation is also discussed in the November 10, 2026 public computational note https://www.erdosproblemaday.com/day/912-why-the-ratio-is-2-56-not-2-50 . The exact representation was already proved by Randell Heyman and Md Rahil Miraj, *On Some Floor Function Sets*, arXiv:2309.16072v4 (16 July 2024), §3 proof of Theorem 2, actual primary PDF https://arxiv.org/pdf/2309.16072 printed pp. 6–7, explicitly showing cardinality equality. The earlier Will Sawin MathOverflow answer (7 January 2022) also gives the asymptotic reciprocal-bin reduction and the Cramér heuristic constant; Tao independently proposed the same constant in 2025. These sources are expressly prior for the floor reformulation and heuristic. We include its elementary proof below, and replace the occupancy premise by the standard one-dimensional prime-gap law through our unconditional transfer.

## 2. Exact adjacent-gap decomposition

We first justify the exact relation
\[
 h(n!)=\#\{\lfloor n/p\rfloor:p\le n,\ p\text{ prime}\}.
\tag{6}
\]
For primes above \(\sqrt n\), the exponent is precisely \(\lfloor n/p\rfloor\), by Legendre's formula. For primes \(p<q\le\sqrt n\), their real reciprocal difference \(n/p-n/q\ge n/(pq)>1\) makes the floors strictly ordered; all the higher-power terms of Legendre's formula are weakly decreasing as the prime increases, so their true exponents are likewise distinct. Also the floor values from the two sides of \(\sqrt n\) are disjoint. Indeed let \(m=\lfloor\sqrt n\rfloor\). The smallest possible floor for integer p in the lower group is \(\lfloor n/m\rfloor\), while the largest in the upper group is at most \(\lfloor n/(m+1)\rfloor\). If \(n<m(m+1)\) the former is at least m and the latter at most \(m-1\); otherwise the former is at least \(m+1\) and the latter at most m, since \(n<(m+1)^2\). The higher-power corrections only increase the lower-group values, preserving disjointness. This proves (6), including empty groups. (This identity is already known as cited above.)

The ordered floor values decrease weakly as p runs through increasing primes. The number of distinct values is one plus the number of strict drops at consecutive primes p,q. Write
\[
 t_{pq}(n)=n(1/p-1/q)>0,\qquad
 s(x)=\{x\}-\tfrac12.
\]
If \(t_{pq}(n)\ge1\), then the floors differ and the strict-drop indicator equals 1. If \(0<t_{pq}(n)<1\), the floor difference is an integer of value either 0 or 1, so it equals the indicator and is exactly
\[
 \lfloor n/p\rfloor-\lfloor n/q\rfloor
 = t_{pq}(n)+s(n/q)-s(n/p).
\]
At \(t=1\) the floors differ exactly by 1 and no error term is needed. Thus (1) and (6) give the exact identity
\[
 h(n!)-J(n)=
 \sum_{\substack{p\leadsto q,\ q\le n\\n<T_{pq}}}
         \big(s(n/q)-s(n/p)\big),
 \qquad T_{pq}:=\frac{pq}{q-p}.
\tag{7}
\]
This is valid at integer reciprocal phases, using the usual fractional part \(\{x\}\in[0,1)\) and strict active cutoff \(n<T_{pq}\). It is not an assertion about uniformity of all prime gaps. We will bound (7) for typical n independently of all information about gap distributions.

## 3. Tail removal with deterministic bounds

Fix \(X\to\infty\), set \(L=\log X\), \(H_X=\sqrt{X/L}\), \(B_X=\sqrt{XL}\), and take
\[
 a=B_X/L,\qquad b=B_X L.
\]
For all sufficiently large X, \(2<a<b<X\). Call a pair central if both primes lie in \([a,b]\). The pairs not central split into lower and upper tails plus at most two pairs crossing a or b. The lower pairs with \(q<a\) number at most \(\pi(a)\ll a/\log a\ll H_X/L\). For upper pairs \(p>b,\ q\le n\), the sum of the strict-drop indicators is at most the sum of their nonnegative integer floor differences, which telescopes and is bounded by \(n/b\le2H_X/L\). The sum of their \(J\)-contributions is at most the sum of \(n(1/p-1/q)\), also telescoping and bounded by \(n/b\). Each crossing pair has both its drop indicator and min statistic in \([0,1]\), hence error at most one. In total, omitting all non-central pairs from (7) costs uniformly \(O(H_X/L+1)\) for every \(n\in[X,2X]\).

Number the central pairs in nonincreasing order of \(T_{pq}\), breaking ties arbitrarily by their smaller primes. There are \(N\ll b/\log b\ll H_X L\), by PNT. For each n, the central pairs with \(n<T_{pq}\) form a prefix of this fixed ordered list (ties are included or excluded entirely). Let their sawtooth sum be \(R(n)\). We now prove uniformly on any interval \(I\) as in Theorem 1 that
\[
 \frac1U\sum_{n\in I}|R(n)|=o(H_X).
\tag{8}
\]
No regularity of their ordering by \(T_{pq}\) is assumed or used.

## 4. Prime reciprocal frequency estimates and a maximal bound

Use \(e(x)=e^{2\pi i x}\). For any subset \(\mathcal B\) of central pairs and any positive integer \(k\le M=\lfloor L^4\rfloor\), write
\[
 S_{\mathcal B,k}(n)=
 \sum_{(p,q)\in\mathcal B} \big(e(kn/q)-e(kn/p)\big)
 =\sum_r c_r e(kn/r).
\tag{9}
\]
Here r ranges over the distinct prime endpoints in \([a,b]\). Because they are consecutive-prime pairs globally, each prime is the lower endpoint of at most one pair and the upper endpoint of at most one pair. Therefore \(c_r\in\{-1,0,1\}\) and \(\sum_r|c_r|^2\le2|\mathcal B|\); the latter is true even if both incidences cancel.

For fixed k the frequencies \(k/r\) are all in \((0,1/4)\) for large X. For r and r' ordered as distinct primes in the band, their difference in integer labels satisfies \(|r-r'|\ge |j-j'|\), with j,j' their indices in any ordered list of distinct endpoints. Thus
\[
 |k/r-k/r'|\ge k|j-j'|/b^2 .
\tag{10}
\]
The usual finite geometric progression bound, on any U consecutive integers independently of the starting value, is
\[
 \left|\sum_{n\in I}e(n\alpha)\right|
 \le \min\{U,(2\|\alpha\|)^{-1}\}
\tag{11}
\]
for non-integral real \(\alpha\), where \(\|\alpha\|\) is distance to the nearest integer. In (10) the difference has absolute value less than \(1/4\), so its distance is exactly its absolute value. Expanding the square of (9), use (10), (11), and \(2|c_rc_{r'}|\le |c_r|^2+|c_{r'}|^2\). Each off-diagonal row's absolute sum is bounded by
\[
 C b^2 k^{-1}\sum_{j=1}^{N+1}j^{-1}
 \ll b^2\log X
 \ll X L^4.
\]
This proves the elementary mean-square estimate
\[
 \frac1U\sum_{n\in I}|S_{\mathcal B,k}(n)|^2
 \ll |\mathcal B|\,(1+XL^4/U),
\tag{12}
\]
with an absolute constant uniformly in k, the block and the interval. This is simply an elementary separated-frequency large-sieve estimate, not a prime exponential sum theorem; all coefficients may be fixed arbitrarily by the gap ordering.

We need (12) simultaneously for all prefixes \(\mathcal B_j\) consisting of the first j pairs. Pad the ordered list with zero terms to length \(2^d\) where \(d=\lceil\log_2\max(N,1)\rceil\). Every prefix decomposes into at most \(d+1\) disjoint dyadic blocks taken from the usual binary hierarchy. At fixed n and k, the squared prefix sum is at most \(d+1\) times the sum of squared block sums over those blocks, by Cauchy–Schwarz, hence at most \(d+1\) times the sum over *all* hierarchy blocks. At each level of the hierarchy the nonzero terms partition the N pairs, so the sum of \(|\mathcal B|\) over each level is N. Applying (12) and summing the \(d+1\) levels yields
\[
 \frac1U\sum_{n\in I}
       \max_{0\le j\le N}|S_{\mathcal B_j,k}(n)|^2
 \ll N(1+\log X)^2(1+XL^4/U).
\tag{13}
\]
This controls the moving cutoff in (7) without ever replacing it by a fixed threshold or assuming regularity of the distribution of \(T_{pq}\).

## 5. Sawtooth replacement in mean and completion of Theorem 1

Let \(s_M=s*K_M\) on \(\mathbb R/\mathbb Z\), where \(K_M\) is the nonnegative Fejér kernel
\[
 K_M(t)=\frac{1}{M+1}
          \left|\sum_{j=0}^{M}e(jt)\right|^2.
\]
It has integral 1 and Fourier support \(|k|\le M\); \(s\) has zero mean and Fourier coefficients \(-1/(2\pi i k)\) for \(k\ne0\), by integration by parts. Thus \(s_M\) is a real trigonometric polynomial with zero constant and coefficient bound
\[
 |\widehat{s_M}(k)|\le 1/(2\pi|k|),\quad k\ne0 .
\tag{14}
\]
No pointwise convergence at integer arguments is asserted.

We need a discrete average error estimate. On the circle, writing \(\|t\|\) for circular distance to zero,
\[
 \|s(\cdot-t)-s\|_{L^1}\le2\|t\|,
 \qquad
 K_M(t)\ll \min(M+1,\,[(M+1)\|t\|^2]^{-1}).
\]
The first bound follows directly by splitting the shifted sawtooth into the wrap interval of length \(\|t\|\) and its complement, and the second from the geometric progression. Hence
\[
 \|s-s_M\|_{L^1}
 \le \int K_M(t)\,\|s(\cdot-t)-s\|_{L^1}\,dt
 \ll \frac{\log(M+1)}{M+1}.
\tag{15}
\]
The total variation on the circle of the right-continuous sawtooth \(s\) is two. Convolution with \(K_M\ge0\) of integral one does not increase total variation: apply the triangle inequality to any finite cyclic partition and integrate. Consequently the function \(f=|s-s_M|\) has total variation at most four, including its values at the seam. For every integer r≥1 the error between its Riemann sum \(r^{-1}\sum_{v=0}^{r-1}f(v/r)\) and its integral is at most \(\operatorname{TV}(f)/r\), as follows by bounding the oscillation on each mesh cell and summing. This yields
\[
 \frac1r\sum_{v=0}^{r-1}|s(v/r)-s_M(v/r)|
 \ll \log(M+1)/(M+1)+1/r .
\tag{16}
\]
Thus integer arguments, where ordinary Fourier convergence to the jump midpoint would be inappropriate, are covered with the exact right-continuous convention.

If \(n\) ranges over any U consecutive integers and r is a prime endpoint, each residue modulo r occurs at most \(U/r+1\) times. Since the function in (16) is nonnegative,
\[
 \frac1U\sum_{n\in I}|s(n/r)-s_M(n/r)|
 \ll (1+r/U)\big(\log(M+1)/(M+1)+1/r\big).
\tag{17}
\]
For \(U\ge \sqrt X L^{12}\) and \(a\le r\le b=\sqrt X\,L^{3/2}\), the factor \(1+r/U\le2\) for large X. Summing over all central pair endpoints (with multiplicities at most two) bounds the average error in replacing \(R(n)\) by the corresponding \(s_M\)-sum by
\[
 \ll N(\log(M+1)/(M+1)+1/a)=o(H_X),
\tag{18}
\]
since \(N\ll H_X L\), \(M=\lfloor L^4\rfloor\), and \(a=\sqrt{X/L}\).

For the smoothed sum with its moving prefix, (14) and (13) imply by Minkowski's inequality in the \(L^2\) average over \(I\)
\[
 \left(\frac1U\sum_{n\in I}
   \max_j\left|\sum_{(p,q)\in\mathcal B_j}
                    (s_M(n/q)-s_M(n/p))\right|^2\right)^{1/2}
 \ll \log(M+1)
          \sqrt{N(1+L)^2(1+XL^4/U)}.
\tag{19}
\]
Indeed, take the triangle inequality for the Fourier terms with weights \(|\widehat{s_M}(k)|\), use the supremum of the exponential sum over j for each frequency, and apply (13) for positive k and conjugation for negative k. The harmonic sum is \(O(\log(M+1))\).

The square of (19), divided by \(H_X^2\), is
\[
 \ll \frac{\log^2(M+1)\,L^3}{H_X}
             (1+XL^4/U).
\]
Its first term tends to zero. Its second, using \(U\ge\sqrt X L^{12}\) and \(H_X=\sqrt{X/L}\), is
\[
 \ll \log^2(M+1)\,L^{3+4+1/2-12}
       =O\big((\log L)^2 L^{-9/2}\big)=o(1).
\]
Thus (19) is \(o(H_X)\) uniformly. Cauchy–Schwarz and (18) prove (8), and the tails of §3 together with \(H(n)\asymp H_X\) uniformly on \([X,2X]\) prove (2).

For the natural-density assertion, apply (2) on successive dyadic intervals with \(U\asymp X\). For each fixed \(\epsilon>0\), Markov's inequality shows the relative proportion of \(|h(n!)-J(n)|>\epsilon H(n)\) tends to zero in those intervals. The same holds up to arbitrary endpoints by bounding an incomplete dyad with its entire dyad and summing the smaller complete dyads. Convergence in density can equivalently be expressed as convergence along a set of natural density one: choose increasing endpoints after which the fractions of the \(1/j\)-exceptional sets are at most \(1/j^2\), and remove that threshold's exceptional set in the j-th range. At an endpoint in range j, all previously removed sets are contained in the \(1/j\)-exceptional set, since the thresholds decrease. Thus the removed union has density zero, and the desired convergence holds off it. This completes the unconditional proof.

## 6. Proof of Theorem 2

We need no smoothness for \(\nu\), and atoms, including at zero, are allowed. Fix \(0<\alpha<\beta<\infty\) and put \(H=H(n)\), \(B=B(n)\). On the scale \(p/B=t\in[\alpha,\beta]\),
\[
 \frac{n(q-p)}{pq}
 =\frac{d\log p}{t^2\log n}
      \frac{1}{1+d\log p/p},
 \qquad d=(q-p)/\log p .
\tag{20}
\]
This tends uniformly to \(d/(2t^2)\) with \(t\in[\alpha,\beta]\) and \(d\) in any fixed bounded interval. Indeed \(B^2=n\log n\), \(\log p/\log n\to1/2\) uniformly there and \(\log p/p\to0\). The bounded functions obtained by applying \(\min(1,\cdot)\) therefore converge uniformly on these rectangles. No prime-gap estimate is needed to suppress the unbounded d-tail, as their summands are bounded by one and the measures (3) are tight under the hypothesis.

More precisely the locally finite measures
\[
 \mu_n=\frac1H
    \sum_{\substack{p\leadsto q\\\alpha B\le p\le\beta B}}
             \delta_{(p/B,\,(q-p)/\log p)}
\]
converge weakly on \([\alpha,\beta]\times[0,\infty)\) to \(2\,dt\otimes\nu\). For any fixed \(\alpha\le u<v\le\beta\) and any bounded continuous \(\varphi(d)\), subtract the sums up to \(vB\) and \(uB\) in (3); the PNT gives \(\pi(vB)/H\to2v\) and similarly for u. Thus the normalized sum restricted to \(uB<p\le vB\) tends to \(2(v-u)\int\varphi\,d\nu\). Individual prime boundary endpoints change these sums by at most \(O(1/H)\). Partition \([\alpha,\beta]\) into small fixed intervals and use uniform continuity of continuous test functions on compact rectangles, then tightness of the d-marginal (it follows from (3) applied up to \(\beta B\)) to pass to all bounded continuous tests. This proves the weak convergence with the stated product measure. For large n, all pairs whose lower endpoint lies in this band have \(q\le n\), because PNT gives a prime in \((\beta B,2\beta B]\subset(0,n]\); the successor of every \(p\le\beta B\) is at most that prime. Thus (20) applies exactly to the indicated summands of \(J(n)\). We obtain
\[
 \lim_{n\to\infty}\frac1H
   \sum_{\substack{p\leadsto q,\ q\le n\\
                    \alpha B\le p\le\beta B}}
        \min\left(1,\frac{n(q-p)}{pq}\right)
 =2\int_\alpha^\beta\int_0^\infty
                 \min\left(1,\frac{d}{2t^2}\right)\,d\nu(d)\,dt.
\tag{21}
\]

For \(p<\alpha B\) their contribution divided by H is bounded by \(\pi(\alpha B)/H=2\alpha+o(1)\); for \(p>\beta B\), the positive differences telescope and their contribution divided by H is at most \(n/(\beta B H)=1/\beta\). The initial 1 of (1) is negligible. Sending \(\alpha\downarrow0,\beta\uparrow\infty\) in (21), these uniform bounds force convergence to the integral over all positive t and show its finiteness. By Tonelli, for fixed \(d>0\) integrate first in t:
\[
 \int_0^\infty\min\left(1,\frac{d}{2t^2}\right)dt
 =\sqrt{d/2}+\frac d2\int_{\sqrt{d/2}}^\infty t^{-2}dt
 =\sqrt{2d},
\]
also valid for \(d=0\). This gives (4). Theorem 1 and the pointwise convergence of \(J(n)/H(n)\) now give (5) by the triangle inequality, uniformly in the allowed intervals. In the exponential case \(\int\sqrt d e^{-d}\,dd=\Gamma(3/2)=\sqrt\pi/2\), proving the asserted constant.

Note that this hypothesis does not assume convergence of the first moments of (3), which need not follow just from weak convergence. The square-root moment here is finite by the tail bounds in the proof; equivalently a first-moment upper bound for \(\nu\) follows from the PNT and truncation of normalized empirical gap sums. The theorem is phrased with ordinary weak convergence to a probability, without uniform integrability conditions. All statements (2), (4), (5) use actual primes.

## 7. Exact scope and antecedents

- Erdős–Selfridge: original order of magnitude, and Erdős: original pointwise asymptotic conjecture. 
- Sawin (2022 MathOverflow) and Tao (2025): proposed constant \(\sqrt{2\pi}\) by the Cramér heuristic, discussed in the primary Gabdullin–Iudelevich arXiv:2609.25341v1 §1. Their Theorem 1.2 is a refined random-model result. We make no new Cramér asymptotic claim.
- Heyman–Miraj arXiv:2309.16072v4 (actual §3 proof of Theorem 2, pp. 6–7) already prove the exact floor representation; Plasma's current reported conditional reciprocal-occupancy formula and the November 10, 2026 public computational note already use the exact distinct-floor representation, which we credit. Our new transfer uses a deterministic actual prime-gap min statistic and a one-dimensional gap-distribution hypothesis sufficient for **typical** n, not their stronger reciprocal-bin premise or a claim of pointwise solution.
- The short intervals here concern the factorial endpoint n, not uniform prime-gap laws on very short prime intervals.
- The proof's separated-frequency mean square, Fejér approximation and elementary dyadic maximal decomposition are standard tools. The exact identity (7) makes them applicable without prime correlation input.

Primary references and scoped prior inspection: actual Gabdullin–Iudelevich paper above (equations 1.5–1.9 and Theorem 1.2), actual historical source as listed on the current problem reconstruction (original p. 27 quoted there and in [GI]); current targeted searches for #912, distinct factorial exponents, normalized gap distribution, square-root moment, fractional parts and Davis returned the above reciprocal-occupancy, Cramér-model and computational results, not the deterministic typical transfer. WRS 14,045 and AIRR 5,340 full-record caches from 04:49/04:47 UTC, exact broader alias scan at 04:57 UTC, zero matches. Current own canonical gate and independent cold audits pending.

**Independent cold and current receipt (05:00 UTC).** Director and Discovery independently HARD 21,392-byte mathematical manuscript, including exact adjacent floor seam, deterministic tail, separated frequency row and dyadic maximum, Fejér nonnegative discrete BV bound, local exponent slack, PNT weak localization and density-one diagonal. Director refreshed full own canonical tree #912/factorial distinct exponents/gap transfer: zero relevant prior, only unrelated numerical slugs and Lucas powers. Current original primary URL above, Heyman–Miraj exact §3 prior, Sawin–Tao model prior, actual GI §1 and November computational prior confirmed. WRS 14,045 and AIRR 5,340 full latest available cached broad zero as above. These are scoped checks, not exhaustive priority certification.
