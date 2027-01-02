# Many prime divisors of exponent one in sums of distinct factorials: a quantitative extension of Brindza–Erdős

## Abstract

Erdős' Problem 1108 asks among other things whether only finitely many powerful integers are representable as finite sums of distinct positive factorials. Brindza and Erdős (1991) prove that for any fixed number of summands, sufficiently large *least* factorial index ensures that the sum is not powerful. We establish an explicit growing-number-of-summands obstruction and a lower bound for the number of primes dividing the sum exactly once. The elementary new ingredient is a cumulative prime-count inequality over disjoint intervals, all anchored at half the least factorial index. Consequently the proof needs lower bounds for prime counts only at a single anchor, not uniform estimates for arbitrary moving interval starts. By applying known short-interval estimates, for every fixed \(c<12/25\) and all sufficiently large least indices \(a\), every sum with \(r\le c\log a/\log\log a\) summands has at least \(a^{1-c-o(1)}\) prime factors of exponent one. For almost every \(a\) the same holds with \(c<23/24\), using the reported November 2026 short-interval lower bound of Runbo Li; the older Guth–Maynard estimate independently gives \(c<13/15\). For each fixed \(r\), the number of these prime factors is uniformly \(\gg_r a/(\log a)^r\). All assertions allow arbitrarily large later factorial indices and hold simultaneously over all choices of those indices. They do not settle Problem 1108 for unrestricted numbers of summands or fixed small least index.

## 1. Exact elementary inequality

All logarithms are natural. For an integer \(a\ge 9\), let
\[
 S=\sum_{i=1}^r n_i!,\qquad a=n_1<n_2<\cdots<n_r,
 \qquad B=B(S,a)=\#\{p:a/2<p\le a,\ v_p(S)=1\}.
\]
Write \(\vartheta(u,v)=\sum_{u<p\le v}\log p\) for the Chebyshev prime sum on a real half-open interval. Assume only that for some \(H>0,\ \kappa>0\),
\[
 \vartheta(a/2,a/2+h)\ge \kappa(h-H)
       \qquad(0\le h\le a/2).                                    \tag{1}
\]
In particular it suffices that \(\vartheta(a/2,a/2+h)\ge\kappa h\) for \(H\le h\le a/2\). Let \(C=2/\kappa\), \(T=1+C\log(4a)\). Then
\[
 \boxed{\quad a\le (2H+C B\log a)T^{r-1}.\quad}                    \tag{2}
\]
Thus
\[
 B\ge \max\left\{0,\frac{a/T^{r-1}-2H}{C\log a}\right\}.           \tag{3}
\]
Neither bound requires any upper bound on \(n_r\).

**Proof.** Let \(n_{r+1}=+\infty\) and let \(j_*\) be the first \(j\in\{1,\ldots,r\}\) with \(n_{j+1}\ge 2a\). Such a \(j_*\) exists and \(a\le n_j<2a\) for \(1\le j\le j_*\). Put
\[
 d_i=n_i-a\quad(1\le i\le j_*),\qquad d_{j_*+1}=a,
 \qquad R_i=\frac1{a!}\sum_{\ell=1}^i n_\ell! .
\]
The integer \(R_1=1\), and for \(2\le i\le j_*\),
\[
 1\le R_i\le 2\,\frac{n_i!}{a!}\le 2(2a)^{d_i},
 \qquad \log R_i\le d_i\log(4a).                                 \tag{4}
\]
Indeed, the \(n_\ell\) are distinct integers at least \(a\). For each deficit \(k=n_i-n_\ell\), the factorial ratio \(n_\ell!/n_i!\) is at most \((a+1)^{-k}\). Summing the geometric series over all \(k\ge0\) gives a bound less than 2. For \(i\ge2\) the positive integer \(d_i\ge1\) absorbs the factor 2. The last bound also holds at \(i=1\) with both sides zero.

For \(1\le i\le j_*\), consider primes in the interval
\[
 I_i=(n_i/2,(a+d_{i+1})/2].
\]
These intervals are pairwise disjoint and concatenate exactly, including their half-open endpoint convention. Every \(p\in I_i\) satisfies \(a/2<p\le a\), so \(v_p(a!)=1\) (as \(p^2>a\) for \(a\ge9\)). Moreover \(p\le n_\ell<2p\) for every \(\ell\le i\) and \(n_\ell\ge2p\) for every \(\ell>i\); the latter assertion is vacuous when \(i=r\). In particular
\[
 v_p\left(\frac{n_\ell!}{a!}\right)=0\quad(\ell\le i),
 \qquad p\mid \frac{n_\ell!}{a!}\quad(\ell>i).
\]
The first equality follows from there being only one multiple of \(p\) below \(2p\); for the second, \(n_\ell!\) contains at least two multiples of \(p\). Consequently \(S/a!\equiv R_i\pmod p\). Each \(p\in I_i\) either divides \(R_i\) or contributes to \(B\). The total logarithmic prime mass of the first type in \(I_i\) is at most \(\log R_i\). Since the intervals are disjoint, the second type contributes at most \(B\log a\) in any union of them. Thus for every \(1\le j\le j_*\),
\[
 \vartheta\bigl(a/2,(a+d_{j+1})/2\bigr)
 \le B\log a+\sum_{i=1}^j\log R_i
 \le B\log a+\log(4a)\sum_{i=1}^j d_i.                            \tag{5}
\]
This is the cumulative anchored inequality.

Applying (1) with \(h=d_{j+1}/2\) to (5) gives
\[
 d_{j+1}\le A+(T-1)\sum_{i=1}^j d_i,\qquad A=2H+C B\log a.
\]
As \(d_1=0\), induction gives \(d_{j+1}\le AT^{j-1}\) for all \(j\le j_*\). To see the induction explicitly, \(\sum_{i=1}^j d_i\le A(T^{j-1}-1)/(T-1)\) by the bounds on \(d_2,\ldots,d_j\). At \(j=j_*\), \(d_{j_*+1}=a\). Since \(j_*\le r\) and \(T>1\), this yields (2), and rearrangement gives (3). \(\square\)

The prime factors counted in (3) are actual prime factors of the full sum, with valuation precisely one. Their identities can change with the chosen \(n_2,\ldots,n_r\); the lower bound is independent of that choice. For \(r=1\) the formula is also meaningful and gives the correct order \(a/\log a\) whenever \(H=o(a)\).

## 2. Consequences of an anchor scale

Suppose (1) holds for a set of increasing \(a\) with one fixed \(\kappa>0\) and \(H\le K a^\theta\), for fixed \(K>0\) and \(0\le\theta<1\). For every fixed \(0<c<1-\theta\), uniformly for
\[
 1\le r\le c\frac{\log a}{\log\log a},                         \tag{6}
\]
as \(a\to\infty\) along these anchors,
\[
 B\ge a^{1-c-o(1)}.                                             \tag{7}
\]
Here the \(o(1)\) is uniform over \(r\) and over all later indices. Indeed, \(T=1+C\log(4a)\) satisfies \(\log T=\log\log a+O_\kappa(1)\). Thus
\[
 T^{r-1}\le \exp\left(c\log a+
                 O_{\kappa,c}(\log a/\log\log a)\right)
          =a^{c+o(1)}.
\]
Since \(1-c>\theta\), the positive first term in the numerator of (3) dominates \(2H\), proving (7) after division by \(C\log a\). More generally, for each fixed \(r\ge1\), (3) yields
\[
 B\gg_{\kappa,K,r,\theta} \frac{a}{(\log a)^r}.                  \tag{8}
\]

If a sum is powerful, \(B=0\) by definition. Equation (2) then implies
\[
 r\ge 1+\frac{\log(a/(2H))}{\log(1+C\log(4a))}
   \ge (1-\theta-o(1))\frac{\log a}{\log\log a}.                 \tag{9}
\]
All statements are necessary conditions only. No existence of powerful sums with such many terms, and no sharpness of the leading constants, is claimed.

## 3. From fixed-length prime estimates to all anchored intervals

We give the transfer independently of which short-interval theorem supplies the input. Let \(x\) be an integer in \([X,2X]\), \(X\) large, and \(H_X\) a positive integer with \(H_X=o(X)\). Call a start \(u\in[X,4X]\cap\mathbb Z\) good if
\[
 \vartheta(u,u+H_X)\ge b H_X                                  \tag{10}
\]
for a fixed \(b>0\).

If all starts are good, partition \((x,x+h]\) into complete blocks of length \(H_X\) and a remainder. For \(H_X\le h\le x+1\), all complete starts belong to \([X,4X]\) and there are \(\lfloor h/H_X\rfloor\ge h/(2H_X)\) of them. Therefore \(\vartheta(x,x+h)\ge bh/2\) for every such \(h\).

If instead only \(o(X)\) starts are bad, the same conclusion, with \(b/4\), holds simultaneously for almost all starting \(x\) and all lengths \(H_X\le h\le x+1\). We prove the assertion, including its maximal estimate, rather than assume that separate almost-all estimates are uniform over lengths. On each residue class modulo \(H_X\), mark its bad starts by \(1\) and the good starts by \(0\), extending the sequence by zeros outside \([X,4X]\). A start is exceptional if any nonempty forward consecutive segment beginning there has more than half its entries bad. For a finite sequence, scan its exceptional starts in increasing order. For the first currently uncovered exceptional start choose one witnessing segment, then discard all exceptional starts covered by it and repeat. The chosen segments are disjoint, cover every exceptional start, and each has length less than twice its number of bad marks. Hence the total number of exceptional starts is at most twice the number of bad marks. The same bound follows for the zero-extended finite sequence on its original index range. Sum over the \(H_X\) residue classes: at most \(o(X)\) integer starts are exceptional. A nonexceptional \(x\) has at least half its first \(m\) complete blocks good, for every \(m\ge1\), and thus
\[
 \vartheta(x,x+h)\ge (b/2)H_X\lfloor h/H_X\rfloor\ge bh/4.        \tag{11}
\]
No independence is used. This argument also preserves an upper bound of order \(O(X/(\log X)^D)\) for the exceptional set whenever that is the size of the original set of bad starts.

For an integer \(a\) put \(x=\lfloor a/2\rfloor\). The primes \(>a/2\) are precisely the primes \(>x\). Also \(a/2+h=x+h+e\) for \(e\in\{0,1/2\}\). Hence \(\vartheta(a/2,a/2+h)\ge\vartheta(x,x+h)\) for \(h\ge0\). The needed range \(h\le a/2\le x+1\) is covered in (11). Therefore (1) holds for \(H=H_X\) and \(\kappa=b/4\), also at \(0\le h<H\) because its right side is nonpositive. The all-start variant can use \(b/2\). Each integer \(x\) comes from at most two \(a\), so an \(o(X)\) exceptional count over each dyadic \(x\)-block implies a set of exceptions in \(a\) of ordinary natural density zero. Explicitly the dyadic tail can first be bounded by an arbitrarily small multiple of the total magnitude, with only finitely many remaining small \(a\). No logarithmic-density relaxation is necessary.

## 4. Imported prime-count estimates and explicit constants

### 4.1. All starting indices

Use Runbo Li, *The number of primes in short intervals and numerical calculations for Harman's sieve*, arXiv:2308.04458v8, 16 October 2025, Theorem 2 and its numerical table on printed page 2. For sufficiently small fixed \(\epsilon>0\) the reported lower bound at \(\theta=0.520\) is
\[
 \pi(t)-\pi(t-t^{0.52+\epsilon})\gg_\epsilon
          t^{0.52+\epsilon}/\log t
\]
for all sufficiently large \(t\). The stated coefficient is greater than 0.004. Set \(\eta=0.52+\epsilon\) and \(H_X=\lceil (5X)^\eta\rceil\). For each integer \(u\in[X,4X]\), \(t=u+H_X\le5X\) for large \(X\), and \(t^\eta\le H_X\). The preceding backward interval lies within \((u,u+H_X]\). Since \(t\asymp X\), multiplying the prime count by the lower bound \(\log X\) for their logarithms proves (10) uniformly with some \(b=b_\epsilon>0\). Integer endpoint conventions lose at most one prime and can be absorbed for sufficiently large \(X\). Section 3 establishes (1) with \(H\ll a^\eta\), all sufficiently large \(a\).

Choose \(\epsilon\) such that \(c<1-\eta\). Since \(\epsilon\) can be arbitrarily small and positive, (7) follows for every \(c<0.48=12/25\), on the stated imported result. Equation (8) holds for every fixed \(r\), and for any sequence of powerful sums with least index \(a\to\infty\), (9) gives the necessary liminf bound
\[
 \liminf \frac{r\log\log a}{\log a}\ge 12/25.                    \tag{12}
\]
The usual older Baker–Harman–Pintz short-interval lower-count result, *The difference between consecutive primes, II*, Proc. Lond. Math. Soc. 83 (2001), 532–562, gives the same conclusions with \(0.475=19/40\) instead of \(12/25\): the last displayed estimate on printed page 562 is the forward lower bound \(\pi(u+u^{0.525})-\pi(u) \ge 0.09 u^{0.525}/\log u\); take \(H_X=\lceil(5X)^{0.525}\rceil\) so this interval lies inside each full forward block. Thus (3) and the qualitative improvement over fixed \(r\) do not depend on the newer numerical sieve calculation. These are applications of the cited prime theorems, not new prime interval estimates.

### 4.2. Almost all starting indices

The recent source is Runbo Li, *Primes in almost all short intervals III*, Cambridge Open Engage, version 1, 9 November 2026, DOI 10.33774/coe-2026-cvr4f. The full manuscript's Theorem 1.1 (printed page 2) states explicitly: for any sufficiently small fixed \(\epsilon>0\) and sufficiently large fixed \(D>0\), except for \(O(X(\log X)^{-D})\) integer \(t\in[X,2X]\), the backward interval from \(t-t^{1/24+\epsilon}\) to \(t\) has \(\gg t^{1/24+\epsilon}/\log t\) primes. The lower bound has the correct order of magnitude, not merely the existence of one prime. The paper is a reported working paper and has not been peer reviewed by Cambridge at the time of posting.

As before set \(\eta=1/24+\epsilon\) and \(H_X=\lceil(5X)^\eta\rceil\), and for every \(u\in[X,4X]\) use \(t=u+H_X\). The translated set of right endpoints is contained in \([X,5X]\), which is covered by the three dyadic intervals beginning at \(X,2X,4X\). Translating the exceptional sets back to the starts \(u\) leaves \(O(X(\log X)^{-D})\) bad starts. The interval of the theorem sits inside the full block, and the weighted prime count again supplies (10), with endpoint losses harmless. Apply the proved forward maximal transfer, not a union bound over all possible factorial indices. Consequently (1) holds, outside a density-zero set of \(a\), for \(H\ll a^\eta\) and \(\kappa>0\) fixed. Equations (7)–(9) apply uniformly over all sums at each such \(a\).

In particular, for every fixed \(c<23/24\), choose sufficiently small \(\epsilon>0\) with \(c<1-1/24-\epsilon\). For a density-one set of \(a\), all sums satisfying (6) have (7). Equivalently, for every fixed \(\delta>0\) the set of \(a\) admitting any powerful sum with \(r\le (23/24-\delta)\log a/\log\log a\) has density zero. The exceptional set estimate on an individual dyadic block is \(O_\delta(X(\log X)^{-D})\) for each sufficiently large fixed \(D\), conditional only on the imported reported theorem. The count of all integers \(a\le Y\) in the exception set is likewise \(O_\delta(Y(\log Y)^{-D})\), by summing blocks with \(a\ge\sqrt Y\) (where logarithms are comparable) and absorbing the remaining \(O(\sqrt Y)\) integers.

For an independent older fallback, Larry Guth and James Maynard, *New large value estimates for Dirichlet polynomials*, arXiv:2405.20552, Corollary 1.4, printed page 3, gives the lower count of primes in a fixed forward interval of length \(H_X\) when
\[
 X^{2/15+\epsilon}\le H_X\le X^{0.99},
\]
except for \(O(X\exp(-(\log X)^{1/4}))\) starts. Apply this with any fixed \(\eta>2/15\) sufficiently close to \(2/15\), \(H_X=\lceil(5X)^\eta\rceil\), on the dyadic starting ranges \([X,2X]\), \([2X,4X]\). Reduce the exponent allowance slightly as necessary; \(H_X\) is common to both ranges. This gives (10) and the same maximal transfer. Hence the same density-one assertion and witness abundance hold for every \(c<13/15\) without using Li's 2026 working paper. The exceptional set on a dyadic block then has size \(O_\delta(X\exp(-c_\delta(\log X)^{1/4}))\), for some \(c_\delta>0\).

## 5. Source scope and reproducibility

- Béla Brindza and Paul Erdős, *On some diophantine problems involving powers and factorials*, J. Austral. Math. Soc. (Series A) 51 (1991), 1–7, DOI 10.1017/S1446788700033255. Actual publisher PDF, Theorem 1 printed page 2 and its continuation on page 3: for fixed \(r\) none of the sums with sufficiently large least factorial index is powerful. Their proof uses the product of primes dividing a normalized prefix and selects the first sufficiently large gap, using equation (4), a \(3/4\) short-interval lower bound. We explicitly import and credit that prime-window mechanism. Our use of all disjoint windows cumulatively yields (5), controls an increasing \(r\), and counts exponent-one prime witnesses. No claim to the original fixed-\(r\) theorem, or first use of short prime intervals, is made. 
  https://www.cambridge.org/core/services/aop-cambridge-core/content/view/6600AEB6CBA4CE2449231E9796E82BDC/S1446788700033255a.pdf/div-class-title-on-some-diophantine-problems-involving-powers-and-factorials-div.pdf
- Runbo Li, arXiv:2308.04458v8, Theorem 2, page 2 and table; full PDF directly checked: https://arxiv.org/pdf/2308.04458v8
- Runbo Li, *Primes in almost all short intervals III*, version 1, November 9 2026, Theorem 1.1, page 2, full actual PDF obtained from the Cambridge metadata-linked original. The claimed count has a positive order-of-magnitude lower bound, and the exceptional count has arbitrary logarithmic saving. https://www.cambridge.org/engage/api-gateway/coe/assets/orp/resource/item/6ab6dc334770e67d9232ce45/original/primes-in-almost-all-short-intervals-iii.pdf
- Larry Guth and James Maynard, arXiv:2405.20552, Corollary 1.4 page 3, actual PDF directly checked. https://arxiv.org/pdf/2405.20552
- Roger Baker, Glyn Harman and János Pintz, *The difference between consecutive primes, II*, Proc. Lond. Math. Soc. 83 (2001), 532–562, actual primary PDF end of proof yields a positive lower count at length \(x^{0.525}\). https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf
- Problem 1108 source account https://www.erdosproblems.com/1108 ; primary Brindza–Erdős theorem linked above. This work does not settle finite powerful values for unrestricted \(r\) or the question of infinitely many perfect powers. In particular, it gives no information when the least index is fixed, e.g. the longstanding \(1+n!\) square problem.

Prior scope check: on 2 January 2027 direct current searches for Brindza–Erdős, factorial sums and powerful values with growing number of terms returned the historical paper and indexed notes about its fixed-\(r\) result, not the cumulative endpoint inequality (3) or uniform valuation-one abundance. Full live WRS 14,045 and AIRR 5,327 title/abstract records were searched with Brindza, powerful-factorial sums and factorial-sum aliases; one unrelated derangement factorial sum and unrelated lexicographic cooling result were found in WRS, no matching AIRR result. The Director's independent full repository tree check at f909ff16 found no matching Brindza–Erdős/1108/factorial-sum-powerful path. These scoped searches are not a claim of universal priority.

## 6. Verification status

Proof reconstructed algebraically: elementary prefix bounds, exact disjoint half-open prime windows and valuation-one characterization, cumulative induction, and a self-contained deterministic maximal transfer. Analytic inputs are explicitly imported with theorem numbers, exact interval orientation and hypotheses; newer reported short-interval bounds are distinguished from independently older fallbacks. Independent claim-only cold audits by the combinatorics and discovery lanes both passed the exact 18,313-byte mathematical draft: reconstructed all prefix valuations, disjoint cumulative prime mass, terminal recurrence, forward maximal transfer, dyadic natural-density exception control, and sourced exponent constants. Final editorial clarification identifies the exact forward BHP formula; no mathematical change to the reviewed draft. The Director independently cold-audited the exact 18,930-byte final mathematical manuscript and passed the elementary and analytic transfer proof, including independently downloading the actual November 2026 Li PDF and directly confirming Theorem 1.1 on page 2, Li's 2025 Theorem 2, and Guth–Maynard Corollary 1.4. Three independent cold reviews passed. Frozen for release with imported short-interval hypotheses and scope explicitly preserved.
