# Every minimum-degree-six graph satisfies the ordinary and rooted Boyer comparisons

Let \(G\) be a finite simple graph of order \(n\), with minimum degree at least six. For any root \(a\), forbid \(a\) to perform zero-forcing moves (it may start blue or be forced blue). For every rank \(k\), the number of failed rooted seeds in \(G\) is at least \(\binom{n-k}{k}\), the failed-seed count on the endpoint-suppressed path. Moreover the ordinary comparison holds, with its usual path benchmark. Use the already verified ordinary low-band result [4063](../high-girth-degree-six-4063/theorem.md) and separate rooted low band [4075](../rooted-minimum-six-transfer-4075/theorem.md). Above \(.457n\), every witness below is ordinary-failed and already attains the stronger rooted target. In particular the unrestricted Boyer conjecture is not solved: degrees three through five remain in its smallest-counterexample reduction.

Let \(d=n-2\nu(G)\) be the number of vertices uncovered by a maximum matching \(M\). The two branches use \(d\le .14n\) and \(d>.14n\), respectively.

## 1. A large matching gives many failed seeds

Set \(p=.57\). Independently for each matched pair, choose the two colors \(BW,WB,BB\) with probabilities \(1-p,1-p,2p-1\). Color each unmatched vertex blue with probability \(p\), also independently across blocks. Call the initial blue set \(S\). For every fixed \(K\), 
\[
\Pr(K\subseteq S)\le p^{|K|},
\]
because each fully requested pair contributes \(2p-1\le p^2\), every singly requested block contributes \(p\), and blocks are independent.

Delete from \(S\) every blue vertex with fewer than two initially white neighbors, producing \(T\). Every vertex in \(T\) still has at least two white neighbors, hence every subset of \(T\) stalls. Also \(T\ne V\) because \(S=V\) would delete every vertex. This gives ordinary failed seeds and does not depend on the choice of root.

To bound the deletion probability, notice two elementary block inequalities. For any selected \(m\) vertices not in the block being conditioned on, their probability of all blue is at most \(p^m\). Also for \(m=5,6\), the probability of at most one white is at most the independent-color probability \(p^{m-1}(m-(m-1)p)\). To see the second fact, restricted to the \(m\) selected vertices, each block is either singleton, or a whole correlated pair. Replace each whole pair stepwise with two independent \(p\)-blue bits. For that pair its probabilities of 0, 1, 2 whites change by \(+\Delta,-2\Delta,+\Delta\), where \(\Delta=(1-p)^2>0\). With \(R\) the number of whites in the rest, the resulting increase in the probability of at most one white is \(\Delta(\Pr(R=1)-\Pr(R=0))\). As all blocks have positive probability of zero whites, the ratio \(\Pr(R=1)/\Pr(R=0)\) equals the sum over rest blocks of their one-white to zero-white odds. A singleton contributes \((1-p)/p\); a still-correlated full pair contributes \(2(1-p)/(2p-1)\ge 2(1-p)/p\); a replaced pair contributes \(2(1-p)/p\). The resulting ratio is at least \((m-2)(1-p)/p>1\). Replacing pairs therefore proves the claim.

A matched vertex \(v\) has five distinct neighbors besides its mate. If \(v\) is blue and its mate white (joint probability \(1-p\)), the event that \(v\) must be deleted implies all five chosen neighbors are blue. If both are blue (joint probability \(2p-1\)), deletion implies that at most one chosen neighbor is white. The probability of survival at any matched vertex is thus at least
\[
 m_0=p-(1-p)p^5-(2p-1)p^4(5-4p)=.503929989741 .
\]
For an unmatched vertex, condition on it blue (probability \(p\)) and choose six of its neighbors. The second block inequality shows that its survival is at least
\[
 u_0=p-p^6(6-5p)=.46196619116565 .
\]
These statements allow degrees higher than six, since restricting to chosen neighbors only enlarges the event of fewer than two whites. Hence when \(d\le .14n\),
\[
 {\mathbb E}|T|\ge (n-d)m_0+du_0\ge n(.86m_0+.14u_0)>.498n.
\]

Let \(F_k\) count ordinary failed seeds. Counting all \(k\)-subsets of \(T\) and using the containment estimate gives \(p^kF_k\ge\mathbb E\binom{|T|}{k}\ge\binom{.498n}{k}\); Jensen uses the real binomial polynomial for arguments at least \(k-1\), extended by zero below \(k-1\), which is convex and nondecreasing by differentiation of its nonnegative factors. Thus product sampling is not needed beyond the explicitly proved containment estimate.

For \(.457<r=k/n\le.498\), set \(\mu=.498\), \(b=.543\). The log ratio of \(\binom{\mu n}{k}\) to \(p^k\binom{n-k}{k}\) is at least \(\sum_{i=0}^{k-1}g(i/n)\), where \(g(x)=\log((\mu-x)/(p(b-x)))\), since \(1-r\le b\). This \(g\) is decreasing, so the sum is at least \(n\int_0^r g(x)\,dx\); the improper limit at \(r=\mu\) is integrable. The integral is concave in \(r\). At \(r=.457\) and \(.498\) it is greater than .12 by the exact rational interval check below. Thus this whole band attains the rooted target.

For \(k\ge .498n\), use Bujtás–Jaskó, [Corollary 1(i), arXiv:1612.08301](https://arxiv.org/abs/1612.08301): at minimum degree six a 2-dominating set \(W\) exists of size at most \((456883/918298)n<.498n\). The higher-degree case also follows from their Corollary 1(ii)–(iv), or [4058](../rooted-nonroot-degree-seven-4058/theorem.md). Each seed disjoint from this nonempty \(W\) stalls and there are at least \(\binom{n-k}{k}\) such seeds since \(|W|\le k\). Ranks with \(2k>n\) have zero target for rooted failure and need no comparison.

## 2. A large matching deficiency gives a small parity fort

Tutte–Berge gives a vertex set \(A\), \(|A|=s\), such that \(G-A\) has \(q=s+d\) odd components \(D_1,\ldots,D_q\). Consider the binary linear map from their inclusion indicators to the \(s\) parities of neighbors in the selected union at vertices of \(A\). Its kernel has dimension at least \(q-s=d\). Every nonempty union \(W\) from a kernel word is a fort: any exterior vertex outside \(A\) lies in another component of \(G-A\) and has zero neighbors in \(W\), and each vertex of \(A\) sees an even number. Therefore every seed avoiding \(W\) fails ordinarily, and in particular it fails with a root suppressed. This is a fort in \(G\) itself; it is not asserted to survive arbitrary edge addition.

For an integer \(1\le u\le d\), force the \(d-u\) largest odd components not to be selected, costing at most \(d-u\) kernel dimensions. Write \(L=\sum_i|D_i|\le n-s\). The remaining support length of the lifted binary code on vertices is at most \(L-\lceil (d-u)L/q\rceil\) since the largest \(d-u\) components contain at least their fraction of total weight. This bound is increasing in \(L\), being \(\lfloor (1-(d-u)/q)L\rfloor\). Thus the remaining support length is at most
\[
 B=n-s-\lceil(d-u)(n-s)/q\rceil .
\]
The injective lifted code has at least \(2^u\) words. In a linear binary code, each active coordinate is 1 in exactly half the words; conditioning a uniform word on being nonzero shows that some nonzero word has weight at most \(\lfloor 2^u B/[2(2^u-1)]\rfloor\).

If \(n\ge100\), choose \(u=3\), valid since \(d>.14n\). If \(s\ge .203n\), the bound is at most \((4/7)(.797n)<.457n\). Otherwise the removed fraction of odd mass is at least
\[
 \frac{d-3}{s+d}\ge\frac{.14n-3}{.343n}\ge\frac{.11}{.343},
\]
since the fraction increases with \(d\) at fixed \(s\) and decreases with \(s\) at fixed \(d\). Thus the support length is at most \(n(1-.11/.343)\), which after multiplication by \(4/7\) is less than \(.457n\).

For \(7\le n<100\), enumerate \(0\le s<n,\ 1\le q\le n-s\) subject to \(d=q-s>.14n\), \(d\equiv n\pmod2\), and \(qL_{\min}\le n-s\), where \(L_{\min}\) is the least positive odd integer at least \(7-s\). The latter guard is necessary because every vertex in an odd component of order \(L'\) has degree at most \(s+L'-1\). For each tuple try all integers \(1\le u\le d\) in the weight bound. The exact finite checker verifies a fort of size at most \(\lfloor .457n\rfloor+1\) in every tuple except \((n,s,q)=(7,0,1)\). At \(n=7\) minimum degree six means \(K_7\), and every pair of vertices is a fort there. Orders one through six do not satisfy minimum degree six, and the empty graph is immediate. This is an exact count of parameter tuples, not graph enumeration.

For any \(k>.457n\) that requires a comparison, this fort has size at most \(k\). Its avoiders give at least \(\binom{n-k}{k}\) ordinary failed seeds, which suffices for both comparisons in this branch. Together with the unrestricted low-band proofs 4063 and 4075, the two matching regimes exhaust all orders and ranks.

## Scope, dependencies and prior art

[Boyer et al.](https://arxiv.org/abs/1801.08910) is the primary conjecture source. [Curtis et al.](https://arxiv.org/abs/2208.12899) establish a growing minimum-degree threshold, and [German](https://arxiv.org/abs/2605.10836v2) treats distance-hereditary graphs and split decomposition. [Bujtás–Jaskó](https://arxiv.org/abs/1612.08301) supply the 2-domination estimate, not the coefficientwise theorem. The maximum-matching deficiency identity is the classical Tutte–Berge formula. The low-band and Jensen mechanisms build on 4063 and 4075; the new steps are the matched-pair deletion, which gives enough large failed subsets, and the deficiency-to-parity-fort transfer that handles an arbitrary lack of a large matching. Targeted source lookup did not locate this unrestricted degree-six result. No formal verification, external peer review or priority claim.


## Reproduce

Run `node check.cjs` in this directory. The checker uses exact integer arithmetic for the finite separator tuples and for outward logarithm bounds. Multiple independent internal audits reconstructed the matched-pair and parity-fort arguments and checked the finite guard.
