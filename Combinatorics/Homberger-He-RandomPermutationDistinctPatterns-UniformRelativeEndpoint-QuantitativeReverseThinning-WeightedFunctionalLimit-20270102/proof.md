# A uniform relative endpoint law for distinct permutation patterns: quantitative reverse thinning and a continuous weighted profile

2 January 2027. Complete mathematical proof; independent root, combinatorics and discovery cold reconstructions passed.

## 1. Exact prior, notation and new result

Let \(\pi\) be a uniform permutation of \([n]\). Let \(X_{n,k}\) be the number of distinct relative-rank patterns on its \(k\)-subsets of positions, \(1\le k\le n\), and \(F_{n,k}=X_{n,k}/\binom nk\). Let \(F_n\) be their continuous linear interpolant, with \(F_n(0)=0\) solely as the empty-pattern convention. Let
\[
 B_n=\#\{i<n:|\pi(i+1)-\pi(i)|=1\}
\]
be the number of bonds. Homberger's 2012 identity \(X_{n,n-1}=n-B_n\) gives \(n(1-F_{n,n-1})=B_n\) exactly.

Zixuan He [H2], published December 28, 2026, already proves the complete **unscaled** functional limit \(F_n\Rightarrow F\) in \(C[0,1]\), where \(F(0)=0\) and
\[
 F(p)=\prod_{a,b\ge1}(1-p(1-p)^{a+b-1})^{P_{ab}},\qquad
 P_{ab}\ \text{independent Poisson}(2).
 \tag{1}
\]
He also proves (his equation (4), pp. 4–5) that for every single sequence \(m\to\infty,\ m=o(n)\),
\[
 \frac{n}{m}(1-F_{n,n-m})-B_n\longrightarrow0\quad\text{in }L^1.
 \tag{2}
\]
His proof in fact bounds the single-size \(L^1\) error by \(O(m/n+1/n)\), and his equation (2) supplies an unweighted maximal error \(O_\delta(1/n)\) over \(k\ge\delta n\). The original 2026 question of Borrás-Serrano, Byrne, Godbole and Veimau is already answered in [H1,H2]. No part of (1), (2), those questions, or the fixed-size pointwise rate is claimed here as new.

The distinct result is that the same pointwise relative rate holds for the maximum over **all** near-full sizes on the **same** permutation, and hence the weighted functional limit is continuous at the singular normalization point. Define \(H_{n,k}=(1-F_{n,k})/(1-k/n)\) for \(1\le k<n\), put \(H_{n,n}=B_n\) (the adjacent knot agrees by Homberger), and interpolate linearly; for any fixed \(a_0>0\) we only use \(H_n\) on \([a_0,1]\).

**Theorem.** There is a universal \(C<\infty\) such that for every \(n\ge4\) and integer \(1\le M\le n/4\),
\[
 \boxed{\quad E\max_{1\le m\le M}\left|\frac n m(1-F_{n,n-m})-B_n\right|
 \le C\left(\frac M n+\frac1n\right).\quad}
 \tag{3}
\]
In particular all positive omission sequences \(m=o(n)\), including fixed omissions, have scaled deficiency asymptotically equal to one common bond variable, uniformly in any such range. For every \(a_0\in(0,1)\), jointly,
\[
 (F_n,H_n,B_n)\Rightarrow(F,H,P_{11})
 \quad \text{in } C([a_0,1])^2\times\mathbb R,
 \qquad H(p)=\frac{1-F(p)}{1-p}\ (p<1),\quad H(1)=P_{11}.
 \tag{4}
\]
Here the unscaled process \(F\) and its Poisson array come from [H2]; only the weighted endpoint and the uniform relative estimate are new scope. The proof uses [H2, Eq. (3)] as an imported count, with its actual constants not needed. We do not assert a rate in (4) away from the endpoint.

## 2. Imported two-order count and an elementary weighted defect estimate

For fixed \(\pi\), sample \(S\) uniformly among the \(k\)-subsets. Its class size \(L_\pi(S)\) is the number of \(k\)-subsets with the same pattern, so the exact reciprocal identity is
\[
 F_{n,k}=E[1/L_\pi(S)\mid\pi].
 \tag{5}
\]
Every equivalent \(T\ne S\) has a unique bijection \(S\to T\) preserving position and value orders. Its nonfixed arrows form \(t=|S\setminus T|=|T\setminus S|\ge1\) disjoint directed paths, with \(r\ge0\) moved common labels as their interior vertices, and \(u=t+r\) moved source labels. There are no nontrivial directed cycles, because the bijection is order preserving. A single arrow is exactly one legal replacement: one endpoint is selected, the other omitted, and no other selected point is strictly between the endpoints in either coordinate.

Call an alternative map a *defect* if it is not the single-arrow replacement of a bond. Let \(D(S)\) count these maps, \(D_w(S)\) count them with weights \(2^u\), and \(D^{>n/4}(S)\) count the defects with \(u>n/4\) unweighted. We require
\[
 E D_w(S)\le C[(m/n)^2+m/n^2],
 \qquad
 \sup_{n-M\le k<n}E D^{>n/4}(S)\le C_A n^{-A}
 \tag{6}
\]
for every fixed \(A>0\), where \(m=n-k\le n/4\).

The first bound follows directly from the published estimate [H2, Eq. (3), p. 2] for all valid maps at given \(t,r\):
\[
 E\#\{\text{equivalent maps of type }(t,r)\}
 \le \frac{(162e^2 m/k)^t}{t!}(18e^2/k)^r .
 \tag{7}
\]
This is an annealed bound for uniform \(\pi,S\); \(t\ge1\). Multiplying by \(2^{t+r}\) only changes the constants. For \(t\ge2\), sum the exponential factorial series, which is \(O((m/k)^2)\) since \(m/k\le1/3\), and sum the geometric series in \(r\), bounded for all sufficiently large \(n\). For \(t=1,r\ge1\) the analogous sum is \(O(m/k^2)\). These handle every map with at least two arrows.

For a single-arrow nonbond pair of gaps \((a,b)\ne(1,1)\), the blocker set is the union of points strictly between its two endpoints in position and in value. Its cardinality \(s\) is at least \(\max(a,b)-1\ge1\). The probability of exactly one selected endpoint is \(2mk/[n(n-1)]\le4m/n\); conditional on that event, all \(s\) blockers are omitted with probability \((m-1)_s/(n-2)_s\le(m/n)^s\) for \(m\le n/2\), with zero if insufficient omissions. Thus the expected number of legal nonbond swaps at given permutation is at most \(4(m/n)\sum_{\text{nonbond pairs}}(m/n)^s\). The expected number of pairs of type \((a,b)\) is \(2(n-a)(n-b)/[n(n-1)]\le4\). Summing over \(\ell=\max(a,b)\ge2\) gives
\[
 E\#\{\text{legal nonbond swaps}\}\le16(m/n)\sum_{\ell\ge2}(2\ell-1)(m/n)^{\ell-1}
 =O((m/n)^2).
\]
Their weight is two, so (6)'s first bound follows. To obtain the second bound from (7), note that \(u>n/4\) implies \(t>n/8\) or \(r>n/8\). The factorial tail in \(t\) with bounded base and geometric tail in \(r\) with base \(O(1/n)\) are both smaller than any fixed inverse power, uniformly over \(m\le n/4\). This proves (6). Finite small \(n\) can always be absorbed by enlarging constants.

## 3. Reverse thinning yields the missing relative factor

This is the key new step. Fix \(1\le m\le M\le n/4\), \(k=n-m,k_0=n-M\). Conditional on the permutation, sample \(S\) uniformly among \(k\)-subsets and then thin uniformly to \(S_0\subset S\) of size \(k_0\). The marginal \(S_0\) is uniform and, conditional on \(S_0\), the original omission set \([n]\setminus S\) is a uniform \(m\)-subset of \([n]\setminus S_0\) of size \(M\). This exact reverse conditional law follows because all nested pairs \((S_0,S)\) are equally likely.

If \(S\) has a defect with \(u\le n/4\) moved source labels, choose one deterministically. Thinning retains all those labels with probability
\[
 (k_0)_u/(k)_u\ge 2^{-u}
 \tag{8}
\]
since every factor is \((k_0-j)/(k-j)\ge1/2\) for \(0\le j<u\), using \(k_0\ge3n/4,k\le n\). On this event restrict the bijection to \(S_0\) and take its image \(T_0\). Both orders remain preserved, all moved labels remain moved and only fixed source labels were removed. Every moved common label remains present in both \(S_0\) and \(T_0\): its predecessor is a moved source label, so that predecessor also survives. The target-only set \(T_0\setminus S_0\) is exactly \(T\setminus S\), since no target-only label belonged to \(S\) and all its predecessors survive. Thus the restricted map retains \(t,r,u\), is still a defect, and has the same weight \(2^u\). In the single-arrow nonbond case its two endpoints are unchanged, so its physical gap type cannot become a bond.

Write \(b_k(\pi)=P(D(S)>0\mid\pi)\) and \(b_k^\mathrm{long}(\pi)=P(D^{>n/4}(S)>0\mid\pi)\). For each selected witness, (8) gives a conditional expected contribution at least one to the following weighted count:
\[
 \sum_{\substack{\varphi_0:S_0\to T_0\\\text{defect}}}2^{u(\varphi_0)}
                         \mathbf1_{\{T_0\setminus S_0\subset[n]\setminus S\}}.
 \tag{9}
\]
Every restricted witness contributes to this count, including the required additional event, because its target-only labels were already omitted from the original \(S\). No converse lifting assertion is needed. On conditioning first on \(S\), the expectation of (9) dominates the presence of a small selected witness. Now condition instead on \(S_0\). For every term in (9) the map is fixed by \(\pi,S_0,T_0\), and its target-only set has \(t\ge1\) distinct labels in the \(M\)-element omission set of \(S_0\). The probability that it lies in the original omission set is exactly
\[
 (m)_t/(M)_t\le m/M,
 \tag{10}
\]
with value zero if \(t>m\). Therefore pointwise in \(\pi\),
\[
 b_{n-m}(\pi)\le \frac m M E[D_w(S_0)\mid\pi]+b_{n-m}^{\mathrm{long}}(\pi).
 \tag{11}
\]
The right conditional expectation depends on \(M\), but **not** on \(m\). The extra \(m/M\) is essential: ordinary forward thinning alone would lose the relative factor for very small \(m\).

In fact we can replace the probabilities \(b\) by counts in (11). For each fixed nested pair \(S,S_0\), among original small defects whose moved sources survive, the restriction operation is injective into terms of (9). To see this, the missing domain \(S\setminus S_0\) consists entirely of fixed points for each such map. Extend its restriction by the identity on precisely those points. This reconstructs the whole original bijection and its image uniquely. Summing (8) over all original small defects thus proves the count version
\[
 E[D(S)\mid\pi]\le \frac m M E[D_w(S_0)\mid\pi]+E[D^{>n/4}(S)\mid\pi].
 \tag{12}
\]
No independence of maps or collisions is assumed. All sums are finite.

Multiply (12) by \(n/m\), maximize over \(1\le m\le M\), and take expectation in \(\pi\). The common first term has expectation at most \((n/M) C[(M/n)^2+M/n^2]\) by (6). For the second use the union bound for a sum of nonnegative variables, \(n/m\le n\), \(M\le n\), and the tail in (6) with \(A=4\). We have proved
\[
 E\max_{1\le m\le M}\frac n m E[D(S)\mid\pi,|S|=n-m]
      \le C(M/n+1/n).
 \tag{13}
\]
The estimate is relative, maximal and uniform without logarithmic loss. Our use of the weighted two-order count and retention of moved labels is explicitly preceded by [H2, p. 2]. The reverse conditional step (10), and its common conditional count in (12), supply the additional endpoint uniformity.

## 4. From defects to bond-normalized deficiency

Let \(J(S)\) denote the number of split bonds, i.e. those with exactly one endpoint selected. Each supplies exactly one distinct equivalent subset by its individual legal replacement. Conversely every alternative subset is represented once by its unique order-preserving map, so
\[
 L_\pi(S)=1+J(S)+D(S).
 \tag{14}
\]
In particular \(J\le L-1\). Since
\[
 \left|\left(1-\frac1{1+J+D}\right)-\frac{J}{1+J}\right|\le D,
 \qquad
 \left|\frac J{1+J}-\frac J2\right|=
 \frac{J(J-1)}{2(1+J)}\le J(J-1),
\]
we get \(|1-1/L-J/2|\le D+J(J-1)\). The conditional mean of \(J/2\) is exactly
\[
 E[J/2\mid\pi,|S|=k]=B_n\frac{mk}{n(n-1)}.
 \tag{15}
\]
After scaling by \(n/m\), its difference from \(B_n\) is \(B_n(m-1)/(n-1)\). The expectation of \(B_n\) is \(2(n-1)/n\le2\), so the expected maximum of this difference is \(O(M/n)\).

We bound the bond pair term uniformly. Two disjoint bonds, both split, require at least two specified omitted endpoints in some choice of the four possible pairs. Their joint probability is at most \(4m(m-1)/(n(n-1))\le4(m/n)^2\). Two distinct bonds sharing a label require at least one omission among their three labels, hence have joint probability at most \(3m/n\). The expected number of ordered distinct disjoint bond pairs is bounded by an absolute constant: choose their two position anchors and two adjacent-value anchors, at most \(n^4\), then at most four orientations; for disjoint endpoints with consistent values the exact assignment has probability \(1/(n)_4\). The expected number of ordered bond pairs sharing an endpoint is \(O(1/n)\): the positions form three consecutive labels, and the values must be consecutive in one of two monotone directions. There are \(O(n^2)\) choices and probability \(1/(n)_3\). Finite small \(n\) is harmless. These estimates hold before conditioning on sample membership. Consequently
\[
 E\max_{m\le M}\frac n m E[J(J-1)\mid\pi,|S|=n-m]=O(M/n+1/n).
 \tag{16}
\]
The maximum is bounded pointwise by a common expression using counts of disjoint and overlapping bonds; it is not a sum over sizes.

Combining (5), (13)–(16) proves (3). This improves the pointed near-full estimate of [H2, Eq. (4)] to a uniform quantitative bound. In particular \(E\max_{m\le M_n}|(n/m)(1-F_{n,n-m})-B_n|\to0\) whenever \(M_n=o(n), M_n\ge1\).

## 5. Joint weighted functional limit

We use the unscaled \(C[0,1]\) theorem of [H2] and its joint gap-count proof. To specify the joint law with bonds, [H2, pp. 2–3] approximates the interpolant uniformly on any \([a_0,1]\) by the finite type products
\[
 G_{n,D}(p)=\prod_{a,b\le D}(1-p(1-p)^{a+b-1})^{N_{ab}^{(n)}},
 \quad N_{ab}^{(n)}=\#\text{pairs of gaps }(a,b).
\]
The approximation errors tend to zero in probability in the order \(n\to\infty,D\to\infty\), and the finite array jointly converges to independent Poisson(2) variables. Since \(B_n=N_{11}^{(n)}\) is included in every truncation, the identical convergence-together argument gives \((F_n,B_n)\Rightarrow(F,P_{11})\) on \([a_0,1]\). No separate independence is asserted.

The limit \(H\) is continuous up to one. Put \(x=1-p\le1/2\). The sum of the subtracted factors of all types \(a+b\ge3\) is bounded by
\[
 x^2\sum_{a+b\ge3}P_{ab}2^{-(a+b-3)}.
\]
The random series is finite almost surely by its finite expectation, and the corresponding product has deficiency at most this sum, by \(1-\prod_i(1-u_i)\le\sum_i u_i\), repeated with multiplicity. The bond factor is \((1-px)^{P_{11}}\), whose deficiency divided by \(x\) tends to \(P_{11}\). Other factors change the quotient by \(O(x)\) with finite random coefficient. This proves the continuous extension \(H(1)=P_{11}\).

At any fixed \(\delta>0\), on \([a_0,1-\delta]\), the linear interpolation of \(H_{n,k}\) differs from \((1-F_n(p))/(1-p)\) by \(O(1/(n\delta^2))\), since \(0\le F_{n,k}\le1\) and the reciprocal denominator is Lipschitz there. Joint unscaled convergence thus gives the restricted weighted convergence and bond variable. On \([1-\delta,1]\), the interpolation of \(H_n\) differs from \(B_n\) by no more than the maximum in (3) over \(m\le\lceil\delta n\rceil\), for \(\delta<1/4\) and large \(n\). Its expected maximum is \(O(\delta+1/n)\). The limiting \(H\) differs from \(P_{11}\) uniformly on that interval by a quantity tending to zero almost surely as \(\delta\downarrow0\). Patch each restricted function linearly from its value at \(1-\delta\) to its bond count at \(1\). For fixed \(\delta\) this is a continuous map of the restricted function and bond count; its uniform distance from the full original function is bounded by twice the tail maximum, and the analogous estimate holds for the limit. Applying bounded-Lipschitz test functions and first \(n\to\infty\), then \(\delta\downarrow0\), proves (4).

## 6. Sources and exact novelty scope

[H1] Zixuan He, *The fraction and limiting law of distinct patterns in a random permutation*, WRS-P008977-v1, December 13, 2026, https://worldresearchstate.com/research/papers/WRS-P008977/v/1/. Original all-length moments and law, fixed-density expectation, local path-count and short-pair antecedents all credited.

[H2] Zixuan He, *A random profile for distinct permutation patterns of all lengths*, WRS-P013734-v1, December 28, 2026, https://worldresearchstate.com/research/papers/WRS-P013734/v/1/. Actual 5-page manuscript; PDF SHA-256 fd41423ee049394edb9684ed65aeafd9537647bc98bd4093620ec3d996affcef. Theorem p. 1 gives the full unscaled continuous process on [0,1] and negative independent-Poisson approximation conclusions. Eq. (2) p. 2 supplies the unweighted maximal transfer rate and the adjacent Eq. (3) gives the two-order count imported here; pp. 2–3 supplies the joint finite Poisson gaps and approximation. Eq. (4) pp. 4–5 gives the pointwise relative endpoint \(L^1\) result and its single-size rate. This paper is exact prior to all these claims, including forward weighted thinning; no rediscovery is offered as new. The present distinct proof concerns only the \emph{maximal relative} bound (3) and weighted continuous endpoint (4), using the reverse thinning factor (10).

Cheyne Homberger, *Counting fixed-length permutation patterns*, Online J. Anal. Comb. 7 (2012), exact bond count for one omission (also standard in [H1,H2]).

V. Borrás-Serrano, I. Byrne, A. Godbole and N. Veimau, arXiv:2601.13194v1, Jan 19, 2026, §4. Revision v2, Mar 27, 2026, withdrawn with explicit main-result error, https://arxiv.org/abs/2601.13194. No original question or withdrawal priority claim.

Independent current native screening discovered this exact [H2] antecedent after an initial broader draft. That broader draft is superseded and is not a publication candidate. The narrow result does not solve any remaining sparse-length Poisson approximation question, or claim novelty for the full unscaled process or the pointwise near-full law. Final narrow gate: independent root, combinatorics and discovery cold reviews all reconstructed the complete proof. At 16:17 UTC, fresh AIRR catalogue title/abstract (5,406) and complete cached WRS title catalogue (14,045; live query returned HTTP 403) under two distinct statement-only searches (distinct permutation patterns/omission/profile/relative and near-full/bonds/thinning/weighted functional) found [H2] and [H1] as exact prior to their stated portions, and no exact additional maximal relative theorem. Direct current searches for uniform relative omissions and weighted endpoint likewise found no further exact result. This is a scoped priority screen, not a claim of exhaustive bibliographic coverage or peer review.
