# A universal positive translation for Erdős primitive sums: the shift \(\log 2\) through finite transport repair

Blake Stone — January 1, 2027

**Abstract.** The translated Erdős primitive-set question asks when the primes maximize \(\sum_{a\in A}1/(a(\log a+h))\). Lichtman's translated-sum theorem (2022, corrected version 2023) proves failure for every \(h>h_\infty=0.803\ldots\). We establish the affirmative inequality for every \(0\le h\le\log 2=0.693\ldots\), with equality only for the full set of primes. This applies to every primitive set, not merely a single layer of almost primes. The proof combines Alexeev et al.'s 2026 downward von Mangoldt chain with an exact finite network-flow repair of its small-integer transitions. The infinite tail is controlled analytically; the finite certificate uses only integer and rational operations with rigorous logarithm bounds. The remaining interval between \(\log 2\) and \(h_\infty\) is not decided here.

## 1. Context and result

A primitive set is a subset of the integers \(>1\) in which no distinct elements divide each other. Write \(\mathcal P\) for the primes and
\[
F_h(A)=\sum_{a\in A}\frac1{a(\log a+h)}.
\]
Lichtman [1] establishes the original conjecture at \(h=0\). In a distinct paper [2, Theorem 1], he proves that the semiprime layer overtakes the prime layer precisely when \(h>1.04\ldots\), and gives a high-layer obstruction at \(h>h_\infty=0.803524\ldots\). The latter is defined by \(F_{h_\infty}(\mathcal P)=1\). His proof on pp. 3–4 uses \(F_h(\mathbb N_k)\to1\) for every fixed shift; hence the eventual strict comparison holds for \(h>h_\infty\), and reverses for \(h<h_\infty\). We do not rely on an eventual strict comparison at equality. This is an upper obstruction to the translated conjecture; it does not prove the affirmative inequality for all shifts below that obstruction.

Alexeev et al. [3, Lemma 5.1 and Theorem 1.2] give a new divisibility-chain proof of the unshifted result. Their Lemma 3.3(iii) already contains the telescoping analytic estimate that is especially useful at the shift \(\log 2\). Our new step is to obtain capacity at the prime states as well, by a finite modification of their downward chain. No claim is made that the unshifted theorem, the original chain, or the shifted analytic bound of [3] is new.

**Theorem.** For every \(h\in[0,\log 2]\) and every primitive set \(A\subseteq\{2,3,\dots\}\),
\[
F_h(A)\le F_h(\mathcal P).
\]
Equality holds if and only if \(A=\mathcal P\).

Set \(b=\log 2\), \(w_m=1/[m(\log m+b)]\). We shall construct a strictly sub-invariant downward chain for this weight. Once the chain is constructed at \(h=b\), it works for all smaller nonnegative \(h\): for every proper divisor \(m\) of \(n\), the weight ratio
\[
\frac{w_h(n)}{w_h(m)}
=\frac{m}{n}\frac{\log m+h}{\log n+h}
\]
is increasing in \(h\).

## 2. Downward transport

A downward chain has absorbing prime states. Each composite \(n\) sends probability one to proper divisors \(m\ge2\). Write \(P(n,m)\) for these nonabsorbing transitions. The required sub-invariance is
\[
\sum_{n>m} w_n P(n,m)\le w_m.
\tag{1}
\]
In particular the self-transition at a prime is not included in this sum. A strict inequality at each prime suffices for uniqueness.

Here is the argument, including infinite primitive sets. Start with mass \(w_a\) at each member \(a\) of a finite primitive set. A descending chain started at \(a\) reaches a prime in finitely many steps. By descending induction over states up to \(\max A\), the total arriving mass (including the initial mass) at each state \(m\) is at most \(w_m\). Indeed, at a member of \(A\), no other member of \(A\) can reach that state because each step divides the current integer; at a nonmember its arriving mass is bounded by (1). The absorbed prime mass thus dominates \(F_b(A)\) and is bounded by \(F_b(\mathcal P)\); conservation gives equality of total initial and total absorbed mass. The prime series converges, for instance by the classical prime number theorem or the standard unshifted primitive-set bound. Exhausting an infinite primitive set by finite subsets proves the inequality by monotone convergence. If \(A\ne\mathcal P\), it misses some prime \(p\). At that prime the total absorbed mass from every finite subset of \(A\) is bounded by the left side of (1), strictly below \(w_p\). This fixed positive gap survives exhaustion and proves uniqueness.

The original Alexeev–Tao chain \(P_0\) sends each composite \(n\) to \(m=n/q\ge2\) with probability \(\Lambda(q)/\log n\) except that if \(n=p^k\), \(m=p\), \(q=p^{k-1}\), this probability is doubled to \(2/k\). Here \(\Lambda(q)=\log p\) for prime powers \(q=p^j\), and is zero otherwise. Since \(\sum_{q\mid n}\Lambda(q)=\log n\), these probabilities sum to one, including the prime-power correction.

Let \(L=\log m\), and let \(R_m=\sum_{n>m}w_nP_0(n,m)/w_m\). Directly,
\[
R_m=(L+b)\sum_{q\ge2}\frac{\Lambda(q)}{q(L+\log q)(L+\log q+b)}
 + \mathbf 1_{\{m\text{ prime}\}} E_m,
\quad
E_p=\sum_{j=2}^\infty\frac{\log p+b}{j\,p^{j-1}(j\log p+b)}.
\tag{2}
\]
All sums converge. Our chain will agree with \(P_0\) for composite sources \(n>500\).

## 3. Exact analytic slack

Write \(\eta(s)=(1-2^{1-s})\zeta(s)\). By the identity underlying [3, Lemma 3.2],
\[
\sum_{q\ge2}\frac{\Lambda(q)}{q^{1+u}}
=\frac b{2^u-1}-\frac{\eta'(1+u)}{\eta(1+u)}
\quad(u>0).
\]
The Mellin-integral proof in [3] gives positivity of \(\eta'\); monotonicity and concavity of \(\eta\) on \(s>0\) are also stated there with references. An elementary alternating-series lower bound is used below for the finite certificate and for the tail.

The identity
\[
\frac1{x(x+b)}=\int_0^\infty e^{-xu}\frac{1-e^{-bu}}b\,du
\]
and the geometric expansion of \(1/(2^u-1)\) give
\[
R_m=1-C_m+\mathbf1_{\{m\text{ prime}\}}E_m,
\quad
C_m=(L+b)\int_0^\infty e^{-Lu}\frac{1-e^{-bu}}b
  \frac{\eta'(1+u)}{\eta(1+u)}du.
\tag{3}
\]
Indeed the geometric part is exactly
\(b(L+b)\sum_{j\ge1}[(L+jb)(L+(j+1)b)]^{-1}=1\).
This calculation is the shifted kernel estimate of [3, Lemma 3.3(iii)] with its exact positive deficit retained. In particular every composite already satisfies (1) strictly.

For prime \(p>500\) we have a uniform strict estimate. For \(u\in[0,1]\), concavity gives
\[
\eta'(1+u)\ge\eta'(2)
\ge\frac{\log2}{4}-\frac{\log3}{9}
 +\frac{\log4}{16}-\frac{\log5}{25}>\frac1{20}.
\]
The lower truncation is valid because the remaining even-odd pairs are positive, since \((\log x)x^{-2}\) is decreasing for \(x\ge3\). The displayed final elementary log inequality can also be checked by the logarithm enclosure from Section 5. As \(0<\eta(s)\le1\), and \((1-e^{-bu})/b\ge u e^{-bu}\),
\[
 C_p\ge\frac{1-(1+L+b)e^{-(L+b)}}{20(L+b)}
   >\frac1{25(L+b)}
   \ge\frac1{50L}.
\tag{4}
\]
Here \(L+b>6\), and \((1+x)e^{-x}\le7e^{-6}<1/5\) for \(x\ge6\). On the other hand,
\[
E_p\le\frac{1+b/L}{4(p-1)}\le\frac1{2(p-1)}<\frac1{50L}.
\tag{5}
\]
For the first inequality use \(j(j+b/L)\ge j^2\ge4\). For the last use \(p-1>25\log p\) for \(p>500\), by monotonicity of \(x-1-25\log x\) there and \(\log 500<7\). Thus all states above 500 already have strict capacity. No modified source below or equal to 500 can send mass to them.

## 4. Finite transport repair

For \(2\le m\le N=500\), define the remaining true capacity after all original sources above \(N\) have been accounted for:
\[
B_m=w_m-\sum_{n>N}w_n P_0(n,m)
=w_m(C_m-\mathbf1_{\{m\text{ prime}\}}E_m)
 +\sum_{m<n\le N}w_n P_0(n,m).
\tag{6}
\]
The available finite sources are all composite \(2\le n\le N\); each has supply \(w_n\). A source may distribute its supply among any proper divisors \(m\ge2\). This restriction exactly respects the divisibility partial order. The only finite problem is to find nonnegative transport \(f_{nm}\) supported on these proper divisor edges with row sums \(w_n\) and column sums strictly less than \(B_m\).

We compute lower enclosures of (6) by a short exact alternating-series estimate. Let \(s=1+u\), \(d(s)=2^{-s}-3^{-s}>0\), and
\[
T_K(s)=\sum_{n=2}^{K+1}(-1)^n(\log n)n^{-s}
\qquad (K=200\text{ even}).
\]
The tail begins at even \(n=K+2\) and has positive consecutive pairs; hence \(\eta'(s)\ge T_K(s)\) for \(s\ge1\). Also \(\eta(s)\le1-d(s)\) by the alternating series for \(\eta\), and \(\eta'(s)>0\). Consequently
\[
\frac{\eta'(s)}{\eta(s)}
\ge(1+d(s)+d(s)^2)\eta'(s)
\ge(1+d(s)+d(s)^2)T_K(s).
\]
Notice the second inequality holds even where the finite truncation is negative. Expanding the polynomial gives coefficients \(c_1=1,c_2=1,c_3=-1,c_4=1,c_6=-2,c_9=1\) for \(q^{-s}\). Substitution into (3) and integration gives the explicit finite lower bound
\[
 C_m\ge (L+b)\sum_{n=2}^{201}\sum_{q\in\{1,2,3,4,6,9\}}
 \frac{(-1)^n c_q\log n}{nq(L+\log(nq))(L+\log(nq)+b)}.
\tag{7}
\]
For a prime \(p\), use the upper bound for \(E_p\) consisting of its terms \(2\le j\le30\) plus \(1/[p^{29}(p-1)]\). This remainder bounds the geometric series \(\sum_{j\ge31}p^{-(j-1)}\), since the other multiplicative factor is at most one.

## 5. Exact finite certificate

The accompanying standalone certificate evaluates (6), using (7) and the upper remainder in Section 4. It is entirely rational/integer arithmetic. The interval scale is \(S=10^{16}\). For each logarithm use \(k=\lfloor\log_2 n\rfloor\), computed by integer bit length,
\[
 \log n=k\log2+2\sum_{j=0}^{21}\frac{z^{2j+1}}{2j+1}+R,
 \quad z=(n-2^k)/(n+2^k),\quad
 0\le R\le \frac{2z^{45}}{45(1-z^2)}.
\]
The same formula with \(z=1/3\) encloses \(\log 2\). The finite sums use rational fractions and are rounded outward. All subsequent interval operations use integer floors and ceilings on the scale \(S\), including division by an interval certified positive.

Write \(\ell_m\) for the computed lower integer endpoint of \(S B_m\) and \(u_n\) for the computed upper integer endpoint of \(S w_n\). The finite graph has source-to-composite arc capacity \(u_n\); proper divisor arcs capacity \(u_n\); and divisor-to-sink capacity \(\ell_m-10^8\). Thus it reserves a strict margin of \(10^{-8}\) in the original units at every finite state. An integer max-flow augmentation is performed, and the program asserts that the flow equals the sum of all source supplies. Its exact result is

    N,K,S 500 200 10000000000000000
    min cap 74598668658
    total supply 9124337865502993
    flow 9124337865502993
    slack 67548503883507

The existence of such a flow certifies feasibility independently of any floating-point solver. In particular, every supply arc is saturated, since the total equals the sum of its capacities. If \(F_{nm}\) is the resulting integer flow on each proper divisor arc, set
\[
 P(n,m)=F_{nm}/u_n\quad(n\le N\text{ composite}),\qquad
 P(n,m)=P_0(n,m)\quad(n>N).
\]
This indeed sums to one at each composite source. Since \(w_n\le u_n/S\),
\[
 \sum_{n\le N}w_nP(n,m)
 \le\sum_{n\le N}F_{nm}/S
 \le(\ell_m-10^8)/S
 \le B_m-10^{-8}.
\]
Combining this with (6) proves strict (1) at all finite states. Above \(N\), Sections 2–3 already proved the strict bound. The theorem now follows from Section 2, including uniqueness and the monotonicity of weight ratios for smaller \(h\).

The key distinction is between merely checking finite primitive sets and certifying an infinite chain. No cut-off is imposed on the integers of the primitive set. The finite graph repairs only those transition rows with source at most 500; the complete incoming contribution from arbitrarily large sources is bounded by (3), (7), and the prime-power remainder. The infinite tail is handled by the analytic inequalities (3)–(5).

## 6. The exact interval property and a characterization of the remaining threshold

Alexeev et al. [3, §10.1 and Remark 10.1] also discuss flow-network and cut-capacity reformulations; the converse below is the finite Hall criterion specialized to the divisibility poset. We use it to characterize the translated optimum interval.

**Proposition.** For every \(h\ge0\), the following are equivalent:
1. \(F_h(A)\le F_h(\mathcal P)\) for every primitive \(A\).
2. There is a downward chain with \(w_h\) satisfying (1).

Consequently, the set of affirmative shifts is a closed interval \([0,h_*]\), where
\[
\log2\le h_*\le h_\infty.
\]
At every \(0\le h<h_*\), equality in the primitive-set inequality is possible only for \(\mathcal P\).

**Proof.** The implication from 2 to 1 is Section 2, and does not require strict capacity. For the converse, first note that 1 implies the localized inequality
\[
F_h(A)\le\sum_{p\in\mathcal P(A)}w_h(p)
\tag{8}
\]
for every finite primitive \(A\), where \(\mathcal P(A)\) is the set of prime divisors of its elements. Indeed \(A\cup(\mathcal P\setminus\mathcal P(A))\) is primitive (if an element of \(A\) is prime it already belongs to \(\mathcal P(A)\)), so the common prime sum can be subtracted from inequality 1.

Consider any finite set \(U\) of composite sources, with their supplies \(w_h(n)\). Let \(D(U)\) be their union of proper divisors greater than one. The weighted Hall condition for transporting the supplies to capacities \(w_h(m)\) is
\[
 \sum_{n\in V}w_h(n)\le\sum_{m\in D(V)}w_h(m)
 \quad\text{for every } V\subseteq U.
\]
Fix such \(V\); its set \(A=V\setminus D(V)\) of maximal elements is primitive. Every prime dividing an element of \(A\) is a proper divisor of that composite element and is not in \(V\). Thus \(\mathcal P(A)\subseteq D(V)\setminus V\). Cancelling \(V\cap D(V)\), the required Hall condition follows directly from (8). The finite weighted max-flow/min-cut theorem gives a real transport, hence normalized probability rows for every \(n\in U\), satisfying the incoming capacity bounds.

For all composite sources at once, take the product of the finite-dimensional compact simplices on their proper divisor choices. Each requirement that a finite sum of incoming masses at some state be at most \(w_h(m)\) is a closed condition. Any finite collection of requirements involves only finitely many source rows, and has a simultaneous solution by the finite Hall argument (it actually bounds all incoming contributions from those sources at every possible target). The finite intersection property gives a point satisfying every requirement. Monotone convergence of nonnegative finite partial sums then gives (1) at each state. This is a downward chain; no choice of transitions on an infinite-dimensional row is needed.

By the weight-ratio monotonicity of Section 1, any such chain at \(h'\) remains sub-invariant at \(0\le h\le h'\), and every incoming capacity is then strict when \(h<h'\). For the latter, if any incoming transition is positive, its weighted ratio decreases strictly, and the total normalized incoming weight was at most one; if there is no positive transition, the total is zero. So the set of affirmative shifts is downward closed. For each primitive \(A\), \(F_h(A)\) is continuous on \(h\ge0\) by dominated convergence with \(F_0(A)<\infty\), which is the unshifted primitive-set theorem. Similarly \(F_h(\mathcal P)\) is continuous. Intersecting the closed conditions over all \(A\) gives closedness. The theorem of this note and Lichtman's high-layer obstruction bound the interval as claimed. Finally, for \(h<h_*\) apply the chain at \(h_*\) using the strict smaller-shift comparison, and use Section 2 for uniqueness. \(\square\)

The qualitative characterization does not locate \(h_*\) beyond the explicit interval above. In particular, we do not assert that \(h_*=h_\infty\), nor decide strictness at \(h_*\). The finite transport method is an explicit constructive use of the divisibility-chain toolbox, not a claim that the original shifted von Mangoldt identity or the unshifted conjecture is new.

## References

[1] J. D. Lichtman, *A proof of the Erdős primitive set conjecture*, Forum of Mathematics, Pi (2023), DOI 10.1017/fmp.2023.16; arXiv:2202.02384v4, https://arxiv.org/abs/2202.02384.

[2] J. D. Lichtman, *Translated sums of primitive sets*, Comptes Rendus Mathématique (2022), DOI 10.5802/crmath.285; corrected arXiv:2110.10146v2 (May 7, 2023), https://arxiv.org/pdf/2110.10146v2, Theorem 1 (the corrected high-layer threshold is \(h_\infty=0.803\ldots\)).

[3] B. Alexeev, K. Barreto, Y. Li, J. D. Lichtman, L. Price, J. I. Shah, Q. Tang, and T. Tao, *Primitive sets and von Mangoldt chains: Erdős Problem #1196 and beyond*, arXiv:2605.00301v1, May 2026, https://arxiv.org/pdf/2605.00301v1, Lemmas 3.2, 3.3, 5.1, and downward-chain proof of the original Erdős primitive-set inequality.

**Audit scope.** The source texts [1]–[3] were checked directly. Broad own-repository terms, WRS 14,045 entries and AIRR 5,189 entries, and current primary searches on translated primitive-set inequalities and the latest downward chain produced no exact affirmative positive-shift theorem. This is a scoped search, not an assertion of exhaustive absence. The finite arithmetic certificate was executed with the exact output above. The analytic proof and the finite certificate were independently cold-audited, and independent exact certificate replays reproduced the displayed output.

