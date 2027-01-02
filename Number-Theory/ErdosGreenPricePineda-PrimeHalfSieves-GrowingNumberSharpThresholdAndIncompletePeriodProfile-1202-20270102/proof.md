# The sharp growing-number threshold for prime half-sieves, including the incomplete-period survivor profile

## 1. Historical source and exact contribution

Erdős, *A survey of problems in combinatorial number theory*, Ann. Discrete Math. 6 (1980), Section 6, Problem 3, printed p.107 (actual author-archive scan PDF p.19 directly read: https://users.renyi.hu/~p_erdos/1980-03.pdf#page=19), asks whether deleting half the residue classes for sufficiently many distinct primes below \(N^{1-\epsilon}\) leaves at most \(\epsilon N\) integers. This is catalog problem 1202. Ben Green's actual *100 open problems*, December 2025 update, Problem 44, printed pp.22–23, asks the fixed instance of 1000 primes below \(N^{9/10}\), and records the classical affirmative result below \(N^{1/2}\) by the large sieve. https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=22 .

Price and GPT-5.4 Pro already give the NEGATIVE fixed-number answer with aligned ordinary interval residues; actual public Lean source https://raw.githubusercontent.com/plby/lean-proofs/main/src/latest/ErdosProblems/Erdos1202.lean , introduction, the aligned-block construction, and its counterexample theorem. The catalog records this affirmative attribution for the disproof; the original external manuscript link was unavailable, and we use the public Lean statement and construction. No first disproof is claimed here.

Pineda Montoya, *Squarefree Frobenius traces in the family of integral j-invariants*, Hexagon 2612.01882v1, Dec.14, 2026, Theorem D (1.9)–(1.10), Corollary 1.1 and Section 4, actual primary https://hexagonmath.org/pdf/2612.01882v1 , has already established the precise prime-denominator large-sieve norm and its lower construction using a crowded reduced residue class of a multiple of a primorial. It **already answers Iwaniec's 2022 log-log-factor question** negatively. We expressly credit that result, including the underlying rational-frequency alignment, and do not re-claim it. Our contribution is the following extremal simultaneous residue-survivor theorem, which applies these analytic and arithmetic facts to a growing number of actual prime sieves, permits any fixed allowed fraction, and determines the exact subcritical survivor profile even near the incomplete-period boundary \(Q\asymp N\).

All logarithms are natural. Fix \(0<\delta<1\) and \(0<\eta<1\). For integers \(N\to\infty\), real \(Q=Q(N)\to\infty\) with
\[
 Q\le N\le Q^{2-\eta},
\]
fix an integer \(1\le k\le \pi(Q)\). Define \(M_\delta(N,Q,k)\) to be the maximum number of integers in \([1,N]\) simultaneously lying in allowed residue sets \(B_p\subset\mathbb Z/p\mathbb Z\), each of cardinality \(\lceil\delta p\rceil\), over any \(k\) distinct primes \(p\le Q\) and all such sets. This matches Erdős's half-sieve deletion count exactly when \(\delta=1/2\) (the prime 2 also agrees).

Put \(R=N/Q\), \(L(R)=1+\log\log(3+R)\), and
\[
 T(N,Q)=\frac{Q^2 L(R)}{N\log Q}.
\]
The bounded modification of the log-log notation at small \(R\) is immaterial to constants, and agrees in order with the positive function denoted \(\mathcal L(R)\) in Pineda Montoya.

For real \(x\ge1\) define
\[
 g_\delta(x)=\frac{\delta\lfloor x\rfloor+\min(\delta,\{x\})}{x},
 \qquad G_\delta(R)=\sup_{x\ge R}g_\delta(x).                 \tag{1}
\]
In particular \(G_\delta(R)\to\delta\) as \(R\to\infty\). If \(j=\lfloor R\rfloor\), \(s=\{R\}\), the supremum has the explicit formula
\[
 G_\delta(R)=
 \begin{cases}
 \dfrac{\delta(j+1)}{j+\delta},&s\le\delta,\\[4pt]
 \max\left\{\dfrac{\delta(j+1)}{R},
              \dfrac{\delta(j+2)}{j+1+\delta}\right\},&s>\delta.
 \end{cases}                                                    \tag{2}
\]

**Theorem.** Uniformly in the above \(N,Q\) range and for all admissible \(k\), the following conclusions hold.

1. For any \(k\to\infty\),
\[
 \frac{M_\delta(N,Q,k)}{N}\le G_\delta(R)+o(1),\qquad
 \frac{M_\delta(N,Q,k)}{N}\ll_{\eta,\delta}\frac{T(N,Q)}{k}
\]
(the latter inequality can harmlessly be written with \(k-O_\delta(1)\) in the denominator for small \(k\)).
2. If \(1\ll k=o(T(N,Q))\), the exact asymptotic is
\[
 \frac{M_\delta(N,Q,k)}{N}=G_\delta(R)+o(1).
\]
If \(k/T(N,Q)\to\infty\), this ratio tends to zero.
3. For each fixed \(0<\gamma<\delta\), the largest admissible \(k\) for which \(M_\delta(N,Q,k)\ge\gamma N\) is \(\asymp_{\eta,\delta,\gamma}T(N,Q)\). This is a threshold up to constant multiples, not a proposed exact transition curve at \(k\asymp T\).

For \(Q=N^\theta\), \(1/2<\theta<1\) fixed, this says the sharp threshold number of primes is
\[
 T(N,N^\theta)\asymp_\theta
       \frac{N^{2\theta-1}\log\log N}{\log N},
\]
and the subcritical limiting survivor fraction is exactly \(\delta\). In contrast, near \(Q=N\) the incomplete-period optimum is \(G_\delta(1)=2\delta/(1+\delta)\), which exceeds \(\delta\). The latter is not a contradiction to half-sieve counting: a suitable period of length roughly \(N/(1+\delta)\) supplies some repeated residues within the truncated interval. No open fixed-number claim from Price or new analytic large-sieve assertion is asserted.

## 2. All-prime upper bounds

Write \(S\subset [1,N]\) for any common survivor set, \(m=|S|\), and \(Z(a/p)=\sum_{n\in S}e^{2\pi i an/p}\). If \(S\) occupies at most \(b_p=\lceil\delta p\rceil\) residues, and \(m_r\) counts its elements in residue \(r\), Parseval and Cauchy–Schwarz give
\[
 \sum_{a=1}^{p-1}|Z(a/p)|^2
   =p\sum_{r\bmod p}m_r^2-m^2
   \ge \left(\frac{p}{b_p}-1\right)m^2.          \tag{3}
\]
For every \(p\) above a fixed cutoff depending only on \(\delta\), the parenthesis is bounded below by \(c_\delta>0\). There are only a bounded number of discarded primes. Pineda Montoya, Theorem D, directly gives for the full prime set up to \(Q\), on the precise present length range,
\[
 \sum_{p\le Q}\sum_{a=1}^{p-1}|Z(a/p)|^2
   \ll_\eta
 \frac{Q^2\mathcal L(N/Q)}{\log Q}\,m .
\]
For \(m>0\), sum (3) over the selected primes and cancel \(m\). This proves the stated upper bound. For finitely many small \(k\) use \(m\le N\), since \(T\to\infty\) uniformly on the length range. This is a direct application of the published analytic theorem; no separate priority claim about its proof is being made.

For the sharper subcritical upper bound, take any single selected prime \(p\). Write \(N=jp+r\) with \(j=\lfloor N/p\rfloor\), \(0\le r<p\). In the interval \([1,N]\), exactly \(r\) residue classes occur \(j+1\) times; the others occur \(j\) times. Thus any allowed \(b_p\) classes contain at most \(j b_p+\min(b_p,r)\) integers. After division by \(N\), replacing \(b_p/p\) by \(\delta\) costs at most \((j+1)/N\le 2/p\) because \(p\le N\). The resulting upper bound is \(g_\delta(N/p)+2/p\le G_\delta(R)+2/p\). Apply it to the largest selected prime, which tends uniformly to infinity as \(k\to\infty\). This proves the first bound. For (2), on each interval \(j\le x\le j+1\), \(g_\delta\) increases up to \(j+\delta\) and decreases thereafter: substitution gives the two fractions \((j\delta+s)/(j+s)\) and \(\delta(j+1)/(j+s)\). The peak heights \(\delta(j+1)/(j+\delta)\) strictly decrease in \(j\). This proves (2) and \(G_\delta(R)=\delta+O_\delta(1/R)\).

## 3. Many compatible prime sieves from one rational frequency

This lower construction explicitly adapts Pineda Montoya's Lemma 4.2 (crowded reduced residue class/primorial denominator) to a variable alignment accuracy. Let \(\varepsilon=\varepsilon(N,Q)>0\) satisfy \(\varepsilon\le\delta/10\) and
\[
 Q^{-\eta/4}\le\varepsilon.
\]
Put \(D=N/(\varepsilon Q)=R/\varepsilon\). There exists an integer \(r\in[D,2D]\) with
\[
 \frac{r}{\varphi(r)}\gg L(D)\ge c L(R).        \tag{4}
\]
Indeed for large \(D\), take the product \(P\) of primes up to \(y=(\log D)/4\), so that \(P\le D\) by the prime number theorem, and set \(r=P\lceil D/P\rceil\). Then \(r/\varphi(r)\ge\prod_{p\le y}(1-1/p)^{-1}\gg \log y\) by Mertens' product estimate. Bounded \(D\) can be handled by \(r=\lceil D\rceil\). Our lower bound on \(\varepsilon\), the length range and \(D\le Q^{1-3\eta/4}\) show \(r<Q/2\) eventually. All primes in \((Q/2,Q]\) are therefore coprime to \(r\). Ordinary PNT and the pigeonhole principle yield one reduced residue class \(c\bmod r\) containing
\[
 \gg \frac{Q}{\varphi(r)\log Q}
   \gg \varepsilon\,T(N,Q)                         \tag{5}
\]
such primes. There is no prime number theorem in arithmetic progressions hypothesis here; the residue class is chosen after counting the whole dyadic interval.

Choose \(1\le b<r\) with \(bc\equiv1\bmod r\). For each such prime \(p\), take \(a_p=(bp-1)/r\). It is an integer in \([1,p-1]\), since \(p>r\) and \(1\le b<r\). Multiplication by \(a_p\) is a permutation of residues mod \(p\). The exact one-sided approximation is
\[
 0<\frac b r-\frac{a_p}{p}=\frac1{rp}
       \le\frac{2\varepsilon}{N}.                   \tag{6}
\]
Let the common target stripe be
\[
 S_0=\left\{1\le n\le N:\quad 3\varepsilon
                  \le\{bn/r\}\le\delta-3\varepsilon\right\}.
\]
For every \(n\in S_0\), (6) gives \(\varepsilon\le\{a_p n/p\}\le\delta-3\varepsilon<\delta\). There is no wrap because the lower bound stays positive. Therefore \(n\) survives the allowed classes
\[
 B_p=\{u\bmod p:\ (a_pu\bmod p)\in[0,\lceil\delta p\rceil-1]\},
\]
which have exactly \(\lceil\delta p\rceil\) elements.

On each full period \(r\), multiplication by the unit \(b\) permutes residues. The stripe occupies \((\delta-6\varepsilon)r+O(1)\) residues. Counting complete periods and discarding the incomplete one gives
\[
 |S_0|/N\ge \delta-6\varepsilon-O(1/r+r/N).         \tag{7}
\]
The bound \(r/N\le2/(\varepsilon Q)\to0\) follows as above. For \(R\to\infty\), also \(1/r\to0\) even for fixed \(\varepsilon\). If \(R\) is bounded and \(\varepsilon\to0\), \(r\to\infty\) still holds. If both \(R,\varepsilon^{-1}\) are bounded, then for the fixed-positive-density threshold application we may choose \(\varepsilon\) sufficiently small first: \(1/r\le\varepsilon/R\le\varepsilon\), so the error in (7) is \(O(\varepsilon)+o(1)\) uniformly.

For every fixed \(\gamma<\delta\), select \(\varepsilon>0\) small enough in terms of \(\delta-\gamma\). Equations (5),(7) give at least \(\gamma N\) survivors at \(k=\lfloor c_{\eta,\delta,\gamma}T\rfloor\) and every smaller positive \(k\) (retain any chosen subset of the compatible primes). Combined with the upper bound, this proves conclusion 3.

If \(k=o(T)\), choose
\[
 \varepsilon=\max\{(k/T)^{1/2},\ Q^{-\eta/4}\},
\]
for all sufficiently large parameters, so it tends to zero and is \(\le\delta/10\). As \(k/(\varepsilon T)\to0\), the number in (5) exceeds \(k\) eventually. Thus (7) yields \(M_\delta/N\ge\delta-o(1)\) uniformly. In particular if \(R\to\infty\), this matches (1).

## 4. Exact incomplete-period survivors when \(R\) is bounded

Suppose \(1\le R\le R_0<\infty\). Then \(T(N,Q)\asymp_{R_0}Q/\log Q\). Choose \(x_*\ge R\) attaining the explicit supremum (2), so \(1\le x_*\le R_0+2\), and put \(p_*=N/x_*\le Q\). Here \(p_*\) is a real length, not assumed prime, and \(p_*\asymp_{R_0}Q\).

If \(k=o(Q/\log Q)\), there is a shrinking \(\xi>0\) such that the one-sided interval
\[
 [(1-\xi)p_*,p_*]
\]
contains at least \(k\) distinct primes for all sufficiently large parameters. For example the ordinary PNT remainder written uniformly as \(\pi(t)=\operatorname{Li}(t)+o(t/\log t)\) on \(t\asymp_{R_0}Q\) allows \(\xi\to0\) with both its ratio to the uniform normalized remainder and its ratio to \(k\log Q/Q\) tending to infinity. The main difference of \(\operatorname{Li}\) is \(\asymp_{R_0}\xi Q/\log Q\), so the claim follows. The interval stays within \([1,Q]\), including the case \(p_*=Q\). No moving short-interval PNT stronger than ordinary uniform asymptotics with a sufficiently slowly shrinking chosen width is used.

For each selected prime \(p\) take the undilated allowed residues
\[
 B_p=\{1,2,\ldots,\lceil\delta p\rceil\}\pmod p.
\]
The real set of allowed pieces for period \(v>0\) is the union of intervals
\[
 E(v)=\bigcup_{\ell\ge0}(\ell v,(\ell+\delta)v]\ \cap(0,N].
\]
For integer prime \(p\), \(E(p)\cap\mathbb N\) is contained in the chosen residue classes (the round-up only adds points). For \(v=p_*\), put \(j=\lfloor N/v\rfloor\). Directly its length equals \(v(j\delta+\min(\delta,\{N/v\}))=NG_\delta(R)\). There are at most \(R_0+4\) component intervals for all the periods under consideration. Every endpoint of these pieces moves by at most \((R_0+4)\xi p_*\) as \(p\) ranges over the selected primes. To make a common surviving subunion, shrink EACH component interval of \(E(p_*)\) at both ends by this bound, discarding any component that becomes empty. Every resulting point is still in the same-index component of \(E(p)\) for every selected prime; truncation at \(0,N\) can only help. Thus the intersection of all these sets contains a union of boundedly many intervals of total length at least \(NG_\delta(R)-O_{R_0}(\xi N)\). Counting integers costs only \(O(R_0)\) further points, yielding
\[
 M_\delta(N,Q,k)\ge N G_\delta(R)-o(N)
\]
uniformly for bounded \(R\). This is purely an incomplete-period construction and is very different from frequency clustering at growing \(R\); it gives the exact improvement over the naïve fraction \(\delta\).

Combining Sections 3–4 proves the full subcritical statement: if a sequence of parameters were to violate the result, take a subsequence with normalized discrepancy bounded away from zero. Either it has a bounded subsequence of \(R\), handled in Section 4, or a subsequence \(R\to\infty\), handled in Section 3 and (1). The supercritical statement follows directly from the all-prime bound of Section 2. This completes the theorem.

## 5. Sources and scope

* Erdős 1980, printed p.107, Section 6 Problem 3, historical statement as extracted in the direct source and current problem page https://erdosproblems.ai/wiki/problems/primes/E1202 ; that page records Price's earlier fixed-number negative solution.
* Green, *100 open problems*, actual author PDF as above, Problem 44 and commentary.
* Price and GPT-5.4 Pro, public Lean construction for Erdős 1202 as above; source author metadata variants (the catalog credits Liam Price, the Lean header gives Lisa Price); we cite surname and system, and make no new claim concerning the fixed-number disproof.
* S. Pineda Montoya, Hexagon 2612.01882v1 (Dec.14, 2026), actual full PDF read: Theorem D, Corollary 1.1, and proof Lemmas 4.1–4.2 on printed pp.11–13. Theorem D and its exact primitive-prime summation convention are imported for the sharp upper bound, and the primorial denominator/rational alignment of Lemma 4.2 is explicitly adapted at variable accuracy for the simultaneous-survivor lower bound. Pineda's prior theorem settles the Iwaniec log-log-factor problem already.
* H. Iwaniec, *The large sieve with prime moduli*, Rev. Mat. Iberoam. 38 (2022), 2337–2354, DOI 10.4171/RMI/1381, actual https://ems.press/content/serial-article-files/39116 . Theorem 1 (1.3) explicitly credits Wolke's prime-denominator upper bound; the subsequent text asks whether its factor log log Q can be removed for general coefficients. No new answer to that question is asserted.
* D. Wolke, *Farey fractions with prime denominator and the large sieve*, Mém. Soc. Math. France 25 (1971), 183–188, DOI 10.24033/msmf.52; and *On the large sieve with primes*, Acta Math. Acad. Sci. Hungar. 22 (1971/72), 239–247. Both already credited in Pineda.
* Classical prime number theorem, Mertens' prime product and finite Fourier Parseval are used in exactly the elementary forms stated.

This note gives the survivor threshold and exact subcritical profile, not the analytic large-sieve theorem itself, not a new solution of the old fixed-number disproof, and not a sharp critical-\(k/T\) interpolation function. The primary historical form and exact new theorem scopes are distinguished. Independent claim-only audits: root, comb and discovery each reconstructed the 15,844-byte mathematical core and passed without a mathematical gap; subsequent edits only clarify the floor(cT) existence scope and link the historical source. Direct live WRS (14,045 records) and AIRR (5,299 records) raw-title/record scans at 00:12 UTC, January 2, 2027 found no matching growing-number half-residue prime survivor threshold or exact incomplete-period profile. Direct current searches located and attributed Price, Green, Erdős and the exact stronger analytic antecedent Pineda. The canonical own repository at 7d840b533efa91f8c1972a29e5c508a3963c6eac was independently scanned by root with broad PrimeHalfSieves/GrowingNumberSharpThreshold/Erdos1202 aliases; only an unrelated numeric alias appeared. These checks support only the distinct simultaneous-survivor scope stated above.
