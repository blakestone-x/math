# Exact extremal constants and endpoint limits for Erdős's divisor-gap energies

Blake Stone — January 1, 2027

## Abstract

For the increasing divisors \(1=d_1<\cdots<d_{\tau(N)}=N\), Erdős asked whether \(\liminf_{N\to\infty}\sum_i(d_{i+1}/d_i-1)^\alpha\) is finite for \(\alpha>1\). Vose's 1984 theorem and Tenenbaum's corrected 1987 theorem answer that question affirmatively; Tenenbaum also treats the factorial, least-common-multiple and primorial sequences suggested by Erdős. We sharpen these bounds to exact limits and an extremal value. The liminf over all integers is \(2\zeta(\alpha)\), attained as a limit both along factorials and along least common multiples. Along primorials the limit is the corresponding doubled sum over consecutive squarefree integers. Every asymptotically minimizing sequence is eventually divisible by each fixed integer, with an explicit positive energy gap for each missing divisor. The companion expression \(\sum_i d_{i+1}/d_i-\tau(N)-\log N\) has exact liminf \(2\gamma-1\), again attained by factorials and least common multiples. More generally the conclusions hold for a class of gap costs of superlinear order at zero. The new step is an endpoint localization of Tenenbaum's admissible-window theorem, combined with an elementary refinement lower bound; no new divisor-density estimate or first resolution of the historic boundedness question is claimed.

## 1. Definitions and main results

For a continuous function \(h:[0,\infty)\to[0,\infty)\) with \(h(0)=0\), define
\[
 E_h(N)=\sum_{i<\tau(N)}h(d_{i+1}/d_i-1).
\]
Assume throughout the limit theorem that \(h(u)\ll_h u^\alpha\) as \(u\downarrow0\) for some fixed \(\alpha>1\). In the extremal lower bound assume in addition that \(H(t)=h(e^t-1)\) is superadditive for \(t\ge0\). This includes all nonnegative nondecreasing superadditive \(h\), hence all nonnegative convex \(h\) with \(h(0)=0\). Let \(s_1=1<s_2<\cdots\) be the squarefree positive integers.

**Theorem 1.** With only the continuity and small-gap growth assumption on \(h\),
\[
 \lim_{k\to\infty}E_h(k!)=
 \lim_{k\to\infty}E_h(\operatorname{lcm}(1,\ldots,k))
       =2\sum_{j\ge1}h(1/j).
 \tag{1}
\]
For \(P_k=\prod_{i=1}^k p_i\),
\[
 \lim_{k\to\infty}E_h(P_k)=
        2\sum_{j\ge1}h(s_{j+1}/s_j-1),
 \tag{2}
\]
where the series converges. For each fixed \(h\) and each fixed \(1<\beta<3/2\), the errors in (1),(2) are \(O_{h,\beta}(\exp[-c_{h,\beta}(\log\log k)^\beta])\) for all sufficiently large \(k\).

**Theorem 2.** If \(H\) is also superadditive, then for every integer \(N\ge4\)
\[
 E_h(N)\ge2\sum_{j<\lfloor\sqrt N\rfloor}h(1/j).
 \tag{3}
\]
Consequently
\[
 \liminf_{N\to\infty}E_h(N)=2\sum_{j\ge1}h(1/j).
 \tag{4}
\]
If \(H\) is strictly superadditive for positive arguments, every sequence \(N_\ell\to\infty\) attaining this liminf as a limit is eventually divisible by each fixed integer \(m\). More quantitatively, if \(m\ge2\), \(m<\lfloor\sqrt N\rfloor\) and \(m\nmid N\), the right side of (3) can be increased by
\[
 2\Delta_h(m),\quad
 \Delta_h(m)=h(2/(m-1))-h(1/(m-1))-h(1/m)>0.
 \tag{5}
\]
The strict condition concerns the logarithmic cost \(H\), not differentiability.

In particular, for the original \(h(u)=u^\alpha\),
\[
 \boxed{\liminf_{N\to\infty}E_h(N)
       =\lim_{k\to\infty}E_h(k!)
       =\lim_{k\to\infty}E_h(\operatorname{lcm}(1,\ldots,k))
       =2\zeta(\alpha).}
 \tag{6}
\]
Moreover the primorial limit is strictly larger than \(2\zeta(\alpha)\): the prime-square divisor \(4\) is always missing and (5) applies. For \(\alpha>1\), any exact minimizer cannot omit an integer forever.

Take \(h(u)=u-\log(1+u)\), a nonnegative increasing strictly convex function, with \(h(u)=O(u^2)\) at zero. The ratio product telescopes, giving
\[
 \sum_{i<\tau(N)}\frac{d_{i+1}}{d_i}-\tau(N)-\log N=E_h(N)-1.
\]
The exact endpoint sum is
\[
 \sum_{j\ge1}(1/j-\log(1+1/j))
       =\lim_{M\to\infty}\left(\sum_{j\le M}1/j-\log(M+1)\right)
       =\gamma.
\]
Thus the exact liminf and the two limits in the factorial and LCM cases are \(2\gamma-1\), resolving the optimal numerical value of the boundedness expression Erdős posed immediately after the original question.

## 2. Refinement lower bound and stability

The log divisor partition of \([0,\log N]\) has breakpoints \(\log d_i\) and is invariant under reflection about \(\tfrac12\log N\), by \(d\mapsto N/d\). Its cost is \(\sum_i H(\log d_{i+1}-\log d_i)\). Adding a breakpoint never increases the cost by superadditivity. Refine it by all \(\log j\), \(1\le j\le L=\lfloor\sqrt N\rfloor\), together with their reflected points \(\log N-\log j\).

Each interval \([\log j,\log(j+1)]\) for \(1\le j<L\) is an interval of the refined partition: there is no integer, hence no divisor, strictly between \(j,j+1\), and the reflected breakpoints lie at or above \(\tfrac12\log N\). Its reflected interval is likewise an interval of the refined partition. These \(2(L-1)\) intervals have disjoint interiors even when \(N\) is a square. Their costs sum to the right side of (3), since \(\exp(\log(j+1)-\log j)-1=1/j\). All remaining refined intervals have nonnegative cost. This proves (3) with the central gap treated by refinement, not by double counting.

If \(2\le m<L\) is missing, its bottom breakpoint \(\log m\) was not in the original divisor partition, and neither was its top reflection. Thus we may retain the same refinement except delete those two breakpoints. This is still a refinement of the original partition, and the two adjacent bottom intervals merge into \([\log(m-1),\log(m+1)]\); likewise for the two top intervals. These merged intervals are disjoint in their interiors, whether or not their containing original divisor gaps coincide. The cost increases by precisely \(2\Delta_h(m)\), with \(\Delta_h(m)\) expressed by (5). Strict superadditivity makes this positive, and proves (5). If some fixed \(m\) fails to divide infinitely many members of a sequence tending to infinity, (5) along that subsequence gives a liminf exceeding (4) by at least \(2\Delta_h(m)\). This proves the necessary arithmetic stability condition. We do not assert that profinite divisibility alone suffices; a large new prime can create a substantial interior gap.

There is also a joint stability consequence. If \(E_{u^\alpha}(N_\ell)\to2\zeta(\alpha)\) for some \(\alpha>1\), then
\[
 E_h(N_\ell)\longrightarrow2\sum_{j\ge1}h(1/j)
 \tag{5a}
\]
for every continuous nonnegative \(h\) with \(h(u)=O(u^\alpha)\) at zero (whether or not it is superadditive). Indeed, the uniform boundedness of \(E_{u^\alpha}(N_\ell)\) bounds every gap ratio by a constant \(R\). Continuity and the stated small-gap bound give \(h(u)\le C_{h,R}u^\alpha\) for \(0\le u\le R-1\). By the missing-divisor argument, for each fixed \(T\), all integers \(1,\ldots,T\) divide every sufficiently late \(N_\ell\). Their \(T-1\) consecutive pairs and their mirror pairs are distinct once \(N_\ell>T^2\), and those selected pairs have exact total \(u^\alpha\)-cost \(2\sum_{j<T}j^{-\alpha}\). The remaining \(u^\alpha\)-cost has limit \(2\sum_{j\ge T}j^{-\alpha}\), so the remaining \(h\)-cost has upper limit at most \(2C_{h,R}\sum_{j\ge T}j^{-\alpha}\). The selected pairs have exact \(h\)-cost \(2\sum_{j<T}h(1/j)\); let \(T\to\infty\) to obtain (5a). In particular an asymptotic minimizer at one exponent is simultaneously minimizing at every greater exponent, and at the companion cost when \(\alpha\le2\).

## 3. The precise analytic input

Write \(A_k\) for any of the three nested divisor sequences \(k!\), \(\operatorname{lcm}(1,\ldots,k)\), \(P_k\), and take \(A_0=1\). Tenenbaum [2], printed p. 4, equation (5), proves that for each fixed \(0<\beta<3/2\) the positive sequence
\[
 \varepsilon_j=\exp[-(\log j)^\beta]
\]
is admissible for each of these sequences (all sufficiently large \(j\) suffice below). The meaning is explicit in the definition preceding his Théorème 2: for every \(z\) in the window \(\sqrt{A_{j-1}}<z\le\sqrt{A_j}\), the interval \((z,(1+\varepsilon_j)z]\) contains a divisor of \(A_j\). The original proof of Lemma 3 had an error, corrected in the author's published 2000 corrigendum [3], which replaces it by Lemme 3′ and explicitly supplies the repair of Théorème 3, so we use the theorem with that correction. His Théorème 1 already yields bounded divisor-gap energy for all three sequences and \(h(u)=u^\nu\), every \(\nu>1\). This includes the bound for the factorials from [4].

We also use the uniform ratio bound
\[
 b/a\le R
 \tag{7}
\]
for consecutive divisors \(a<b\) of every \(A_k\), with one fixed \(R\). For example Théorème 1 with \(h(u)=u^2\) gives (7) immediately, since each individual cost is at most the total uniformly bounded energy. There is no new assumption in (7).

The successive logarithmic increments satisfy
\[
 \log(A_j/A_{j-1})=O(\log(j+1))
 \tag{8}
\]
uniformly for all three sequences: factorials have ratio \(j\); the LCM quotient is 1 unless \(j\) is a prime power, when it is that prime; the primorial ratio is \(p_j\ll j\log(j+1)\) by the prime number theorem. The same elementary bounds give \(\log A_j=O(j\log(j+1))\). Duplicate initial terms or LCM windows of zero length do not affect the estimates.

## 4. The tail localization

Fix any \(1<\beta<3/2\) and use the admissible sequence from §3. In the divisors of \(A_k\), let \(a<b\) be consecutive and \(g=\sqrt{ab}\) their geometric mean. If \(g>\sqrt{A_k}\), reflect the pair to \((A_k/b,A_k/a)\), with geometric mean \(A_k/g\) and unchanged ratio. Write \(g_*=\min(g,A_k/g)\). It lies in \([1,\sqrt{A_k}]\). For all sufficiently large window indices \(j\le k\), if
\[
       \sqrt{A_{j-1}}<g_*\le\sqrt{A_j},
\]
apply admissibility at \(g_*\) to the pair on that side. A divisor of \(A_j\) is a divisor of \(A_k\), so the guaranteed divisor strictly above \(g_*\) must be at least the larger endpoint of that consecutive pair. Therefore
\[
          \sqrt{b/a}\le1+\varepsilon_j,\quad
          b/a-1\le3\varepsilon_j.
 \tag{9}
\]
At \(g_*=\sqrt{A_j}\) the window including its right endpoint is used, which matters only at boundaries. Equal repeated \(A_j\)'s give no additional choices. For \(g_*>1\), some window always applies.

For large \(j\), by the small-gap assumption and (9),
\[
 h(b/a-1)\ll_h \varepsilon_j^{\alpha-1}\log(b/a).
 \tag{10}
\]
Indeed \(h(u)\ll u^\alpha\), \(u\le3\varepsilon_j\), and \(u\le 2\log(1+u)\) at sufficiently small positive \(u\). Reflecting pairs as needed, separate the original pairs into at most two families: those with own geometric mean in the lower window, and those whose reflected geometric mean is there. Within either family their log intervals have disjoint interiors. Each such interval lies in
\[
 [\tfrac12\log A_{j-1}-\tfrac12\log R,
   \tfrac12\log A_j+\tfrac12\log R]
\]
by (7) and its geometric mean. Thus the sum of \(\log(b/a)\) within either family is no more than the length of this interval. By (8),(10), the total cost of all pairs with \(g_*>\sqrt{A_J}\), uniformly for \(k>J\), is at most
\[
 \mathcal R_J\ll_h\sum_{j>J}\log(j+1)
                         \exp[-(\alpha-1)(\log j)^\beta].
 \tag{11}
\]
This converges and tends to zero, because \(\beta>1\). Moreover for all sufficiently large \(J\),
\[
  \mathcal R_J=O_{h,\beta}
                   (\exp[-c_{h,\beta}(\log J)^\beta]).
 \tag{12}
\]
For example, bound \(\log(j+1)\exp[-(\alpha-1)(\log j)^\beta/2]\) by \(j^{-2}\) for large \(j\), and use the other half of the exponential at \(J\). This is a genuine vanishing remainder, unlike merely bounding the entire energy using a fixed initial window cutoff. The cost need not be convex for (11).

## 5. Exact limiting endpoint energies and rate

Let \(\mathcal D_\infty\) be the union of all divisor sets of the nested sequence \(A_k\). For the factorial and LCM sequences this is all positive integers; for primorials it is exactly the squarefree positive integers. Every finite initial part of \(\mathcal D_\infty\) stabilizes as a divisor set of \(A_k\). Enumerate \(\mathcal D_\infty\) by \(t_1<t_2<\cdots\). Consecutive pairs \(t_i,t_{i+1}\) are consecutive divisors of \(A_k\) for all large \(k\), since both divide by then and no intervening element can occur. By (7) their ratio is at most \(R\).

Fix large \(J\). The bottom pairs with geometric mean \(\sqrt{ab}\le\sqrt{A_J}\) have larger endpoint at most \(\sqrt{R A_J}\). Consequently they eventually coincide exactly with the corresponding consecutive pairs of \(\mathcal D_\infty\). Their mirrors in \(A_k\) are disjoint from them once \(A_k>A_J\), since their geometric means are at least \(A_k/\sqrt{A_J}>\sqrt{A_J}\). All remaining pairs satisfy \(g_*>\sqrt{A_J}\) and have total cost bounded by \(\mathcal R_J\). Hence
\[
 \left|E_h(A_k)-
     2\sum_{\sqrt{t_i t_{i+1}}\le\sqrt{A_J}}
              h(t_{i+1}/t_i-1)\right|\le\mathcal R_J
 \tag{13}
\]
for all sufficiently large \(k\) with \(J\) fixed. The infinite endpoint sum converges: its finite truncated sums are uniformly bounded by (13) and uniform energy boundedness, which follows from (11) and a fixed bounded endpoint range (or from (7) and the bound \(h(u)\ll_{h,R}u^\alpha\) on \([0,R-1]\), plus Théorème 1 at exponent \(\alpha\)). Alternatively the tail of the limiting bottom endpoint sum, and of its mirrored contribution, is bounded by \(\mathcal R_J\) by considering each finite tail truncation in sufficiently large \(A_k\) and then increasing the truncation. Nonnegativity justifies this passage. Now let \(k\to\infty\) and then \(J\to\infty\). Equation (13) proves the asserted limit \(2\sum_i h(t_{i+1}/t_i-1)\), yielding (1),(2).

For the quantitative assertion choose
\[
             J=\left\lfloor(\log k)^{1/2}\right\rfloor .
\]
Then \(\log A_J=O(J\log J)=o(\log k)\); hence \(\sqrt{R A_J}\le k\) for all sufficiently large \(k\). Every positive integer \(\le k\) divides \(k!\) and \(\operatorname{lcm}(1,\ldots,k)\); every squarefree such integer divides \(P_k\), since \(p_k\ge k\). Thus the endpoint stabilization used in (13) holds already at this choice of \(J\), in all three cases. The bottom and top sets are disjoint as before, since \(k>J\) large and \(A_k>A_J\) (the LCM grows by the prime number theorem, so cannot stay equal between these widely separated indices). Adding the infinite endpoint tail estimate to (13) and applying (12) gives the stated error, since \(\log J\sim\tfrac12\log\log k\). No explicit rate in the prime number theorem beyond elementary asymptotic growth is required.

Combining (1) with (3) proves (4), including the latter for general superadditive log-costs. The stability and companion specializations were shown in §§1–2.

## 6. Exact source and novelty scope

[1] P. Erdős, *Some problems and results on additive and multiplicative number theory*, Analytic Number Theory (Philadelphia, 1980), Lecture Notes in Mathematics 899 (1981), 171–182, [author primary PDF](https://static.renyi.hu/~p_erdos/1981-33.pdf), printed p.171, displays (1.1),(1.2) in the opening section. The original question asks the bounded liminf, and the companion asks boundedness of the ratio-sum minus \(\tau(N)+\log N\). We answer the sharper optimal constants, not claim the earlier boundedness was open. [Erdős Problems #1099](https://erdosproblems.ai/wiki/problems/divisors/E1099) directly credits both Vose and Tenenbaum.

[2] G. Tenenbaum, *Sur un problème extrémal en arithmétique*, Ann. Inst. Fourier 37(2) (1987), 1–18, DOI [10.5802/aif.1083](https://doi.org/10.5802/aif.1083), [actual primary PDF](https://www.numdam.org/item/AIF_1987__37_2_1_0.pdf). Printed pp.2–4: definitions, Théorèmes 1–2, admissibility definition, and equation (5) supply exactly the input used here. The theorem uses a broad class of gap costs and many nested sequences; we do not claim new admissibility or the first general cost theorem.

[3] G. Tenenbaum, *Corrigendum: Sur un problème extrémal en arithmétique*, Ann. Inst. Fourier 50(1) (2000), 317–319, [actual corrigendum](https://www.numdam.org/item/AIF_2000__50_1_317_0.pdf). The opening p.317 explicitly identifies the failure in original formula (18) and repairs Théorème 3 with Lemme 3′.

[4] M. D. Vose, *Integers with consecutive divisors in small ratio*, J. Number Theory 19 (1984), 233–238. Original affirmative solution of the bounded liminf, credited by Tenenbaum. D. Berend and J. E. Harmse, *Gaps between consecutive divisors of factorials*, Ann. Inst. Fourier 43(3) (1993), 569–583, DOI [10.5802/aif.1348](https://doi.org/10.5802/aif.1348), further improve the factorial admissibility input.

[5] Plasma AI, *Connections of the Problem 18 reconstructions*, [current actual text, section Problem 1099](https://erdosproblems.ai/wiki/research/erdos_18/connections), lines 182–212 as read Jan 1. This work already obtains a factorial endpoint decomposition giving \(2\zeta(\alpha)\le\liminf\le\limsup\le2\zeta(\alpha)+C(\alpha)\) with a fixed initial cutoff and explicit tail series; its proof uses the Berend–Harmse gap theorem and a mirror window argument. We credit this substantial near-antecedent, not a first window decomposition. The sharpening here lets the initial cutoff move to infinity with exact endpoint stabilization, yields exact limits for the three sequences from the corrected Tenenbaum theorem, and combines them with the universal sharp lower and missing-divisor stability.

Direct current broad exact-extremal-constant searches located [1]–[5] but no matching exact limit/liminf package or missing-divisor stability. Fresh WRS 14,045-record and AIRR 5,212-record full-record semantic searches found zero exact hits; native Luminary Oddities queries divisor gap energy, Vose Tenenbaum divisor, and Erdos 1099 all returned no entries. The broad own-tree check at 5165e926 covered the untruncated Algebra (3,445 paths), Combinatorics (3,286), Number-Theory (2,755) and Probability (14,061) trees and found zero matching paths. Independent cold mathematical reviews by two collaborators passed the 16,507-byte core; the joint-stability delta was independently checked by one of them, and the supervising full cold review passed the final 17,960-byte mathematical version. These are internal proof checks, not a claim of external review or machine formalization.
