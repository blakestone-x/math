# Unramified nonsplit dyadic residue-\(\mathbb F_4\) metrics at 17 points

**Theorem.** Let \(P\) be a 17-point planar set with at most eight distinct distances. Suppose its squared-distance ratios lie in a real field \(F\) with \(\sqrt2,\sqrt3,\sqrt5\notin F\), that its positive Gram determinant class \([\delta]\) is neither \([1]\) nor \([3]\) over \(F\), and that \(F\) embeds in a complete discretely valued field \(K\) of characteristic zero and residue field \(\mathbb F_4\). If the metric extension \(L=K(\sqrt{-\delta})/K\) is unramified quadratic and nonsplit, then at least two distances each occur on at most 17 unordered pairs.

In particular, when \(K/\mathbb Q_2\) is unramified quadratic, the only additional global assumption is \(\sqrt5\notin F\). The local extension cannot be nonsplit unramified if \([\delta]=[3]\), since \(K\) contains \(\sqrt{-3}\) by Hensel. It also cannot be unramified if \([\delta]=[1]\): \(K(i)/K\) remains ramified because \(K\) is unramified over \(\mathbb Q_2\) and \(\mathbb Q_2(i)/\mathbb Q_2\) is ramified. Alternatively any unramified extension would have \(v(2)=1\) and \(i\equiv1\) in characteristic 2, contradicting \(v((i-1)(i+1))=v(-2)=1\). The same argument for \(\sqrt3\), and valuation for \(\sqrt2\), give the other two field exclusions in this specialization.

This uses the pinned planar few-distance classifications and the previous [17-point core exclusions](rare-distance-core-exclusions.md). After those imported classifications the proof is analytic; the optional exact [norm board checker](verify_inert_F4_norm_boards_17.js) independently checks the last bound by enumerating integer digit weights, not point configurations or any new catalog.

## 1. Core bounds

Suppose there is a counterexample. By [the core exclusion theorem](rare-distance-core-exclusions.md), it has eight distance colors, the diameter \(\Delta\) is the sole color of multiplicity at most 17, \(4\le\mu_\Delta\le10\), and each other color has multiplicity at least 18. We refer to the latter as frequent colors.

Normalize any squared length to 1 and express points in \(F(\sqrt{-\delta})\) by the usual [Gram argument](rare-distance-local-fields.md). A square or equilateral triangle forces Gram class respectively \([1]\) or \([3]\); the class is the same for any noncollinear subset because two independent differences are another \(F\)-basis and dividing squared distances by a common element of \(F\) changes the Gram determinant by an \(F\)-square. The two-distance pentagon has \(\sqrt5\) in its squared ratio field and cannot occur. Thus a one-color subset has size at most 2, and a two-color subset has size at most 4.

A seven-point three-distance planar set is either a regular heptagon or a centered regular hexagon, by the Erdős–Fishburn classification cited in [the split-grid reduction](rare-distance-eisenstein-split-F4-17.md). The centered hexagon has rational Gram class 3. For a regular heptagon the squared ratio of the second chord to the first is \(2+\zeta+\zeta^{-1}\) for a primitive seventh root \(\zeta\). It cannot belong to \(K\): \(\zeta\) still has order 7 on reduction in an algebraic extension (prime-to-characteristic roots reduce injectively). If \(u=\bar\zeta+\bar\zeta^{-1}\) were in \(\mathbb F_4\), then \(u^4=u\) would give \(\bar\zeta^4\in\{\bar\zeta,\bar\zeta^{-1}\}\) as the roots of \(T^2-uT+1\), impossible for order 7. Hence a three-color subset has size at most 6.

No nine-point subset has at most five colors. By the [pinned exact catalog extraction](rare-distance-eisenstein-split-F4-closure-17.md), rational rigid nine-point patterns with at most five colors have Gram class 1 or 3. Among rigid nonrational patterns the only quadratic squared ratio fields are \(\mathbb Q(\sqrt2),\mathbb Q(\sqrt3),\mathbb Q(\sqrt5)\). All other possible generators are roots of polynomials with dyadically unit leading coefficient and irreducible degree-3 or degree-5 reductions modulo 2. These cannot have a \(K\)-root: a root would be integral by the leading term valuation, and its residue would be a root in \(\mathbb F_4\), whose degree over \(\mathbb F_2\) divides 2. The sole flexible option, pattern 124, has its parameter rationally recoverable from the normalized squared palette and has explicit coordinates in \(F(\sqrt{-3})\), as checked in the same proof. It is not collinear (nine collinear points determine at least eight distances), so its Gram class would be 3. These are the only \(\le5\)-color catalog records; no new completeness is assumed beyond the pinned classification. For six and seven colors, the previous [counterexample core theorem](rare-distance-core-exclusions.md) excludes subsets of size 13 and 14 respectively.

The resulting cluster caps are:
\[
\begin{array}{c|rrrrrrr}
\text{available colors }c&1&2&3&4&5&6&7\\ \hline
\text{maximum cluster population }b_c&2&4&6&8&8&12&13\\
\text{maximum summed within-cluster pairs on 17 points }M_c&8&24&40&56&56&76&84
\end{array}
\]
To see the last row, maximizing \(\sum_i\binom{|C_i|}{2}\) for disjoint groups of total size 17 and cap \(b_c\) packs groups greedily to that cap: moving one vertex from an equal-sized or smaller nonempty group to an unfilled larger one increases the convex objective. The maximum for \(b_c=6\) is attained only by \(6+6+5\).

## 2. No proper metric threshold except the diameter

Use local representatives of the same normalized points in \(L\), and scale them all to be integral. A uniformizer \(\pi\) of \(K\) is also a uniformizer of its unramified extension \(L\); normalized valuations satisfy \(v_K(Nz)=2v_L(z)\). Consequently every color has a single difference valuation, and the pairs of valuation at least \(j\) are exactly the within-group pairs of the congruence partition modulo \(\pi^j\). Whenever between one and seven colors have difference valuation \(\ge j\), apply the table with their total number \(c\) between 1 and 7. Since all occurrences of those colors are inside the partition, if \(k\) of them are frequent and \(e\in\{0,1\}\) records whether the diameter is there, the sum of its within-group pairs is at least \(18k+4e\), with \(k+e=c\).

Here is the complete comparison. If \(e=0\), all seven rows have \(18c>M_c\). If \(e=1\) and \(c=1\), the threshold is exactly the diameter, as desired. For \(e=1,c=2\), every group has at most four vertices and the graph of the other color is triangle-free (no equilateral triangle). Its edge count is at most the group's size for groups of size at most four, so it cannot be frequent globally. For \(e=1,c=3\), the lower bound equals 40, hence the partition must have sizes \(6,6,5\), exactly 40 within-pairs, and exactly four diameter edges. But each size-six group must have at least two diameter pairs (if it had zero or one, deleting a suitable point yields a five-point two-distance set); the size-five group must have at least one. This is a contradiction. Finally, for \(e=1,\ c=4,5,6,7\), the lower bounds \(58,76,94,112\) strictly exceed \(M_c\). Thus every nonempty proper threshold consists solely of the diameter.

There are at least two occupied valuations. If all pairs had valuation \(j\), all points would be in one parent modulo \(\pi^j\) (compare them to any one point), and all 17 would occupy distinct digits modulo the next level. The residue field of \(L\) has only 16 elements. Therefore the deepest valuation alone gives a nonempty proper threshold and has exactly the diameter. There cannot be three or more occupied valuations, since the union of the two deepest would then give another proper threshold with at least two colors. This proves exactly two occupied valuations, regardless of whether their integer values are consecutive.

## 3. A character bound for the last two-level board

Let \(j\) be the shallower occupied valuation and list the child populations \(w_a\) of its single parent, indexed by the 16 residues \(a\in\mathbb F_{16}\). A within-child pair, if any, has the deepest occupied valuation and is a diameter pair. There are no equilateral triangles, so \(w_a\in\{0,1,2\}\). Their sum is 17, and the number \(d\) of weights equal to 2 is exactly \(\mu_\Delta\). Thus \(4\le d\le8\).

For pairs from distinct children the residue of the squared norm after division by \(N(\pi)^j\) is \(N_{\mathbb F_{16}/\mathbb F_4}(a-b)=(a-b)^5\). Any one actual color stays in a single residue, and these shallower-level colors are precisely the seven frequent colors. For each \(\lambda\in\mathbb F_4^\times\) write
\[
 E_\lambda=\sum_{\{a,b\}\,:\,(a-b)^5=\lambda} w_aw_b .
\]
All three of these residues are active: the support contains at least nine digits, and for any fixed nonzero increment \(u\) of norm \(\lambda\), the pairs \(\{a,a+u\}\) partition the 16 digits into eight pairs. Some pair lies wholly in the support, yielding positive \(E_\lambda\). Thus \(E_\lambda\ge18\) for every \(\lambda\) in a counterexample. Moreover the number of frequent colors that fit all three residues is at most \(\sum_\lambda\lfloor E_\lambda/18\rfloor\), which would need to be at least seven.

There is a short exact analytic bound on each \(E_\lambda\). Let \(A_\lambda\) be the adjacency matrix on the 16 digits, with \((a,b)\) an edge for \((a-b)^5=\lambda\). Its set of five increments is a nonzero scalar multiple of the subgroup of fifth roots of unity in \(\mathbb F_{16}^\times\). These five increments sum to zero and span the four-dimensional additive \(\mathbb F_2\)-vector space: for a primitive fifth root \(\xi\), \(1,\xi,\xi^2,\xi^3\) form a basis because the order of 2 modulo 5 is 4. Equivalently, the polynomial \(1+T+T^2+T^3+T^4\) has no linear factor over \(\mathbb F_2\) and is not divisible by its sole irreducible quadratic \(T^2+T+1\).

Each additive character \(\chi\) of the digits is an eigenvector for \(A_\lambda\) with eigenvalue \(\sum_{u:\,u^5=\lambda}\chi(u)\); these characters form an orthogonal basis. The trivial character gives eigenvalue 5. Every nontrivial character takes the value \(-1\) on a nonempty, even number of the five increments, because they span and sum to zero. Its eigenvalue is consequently either 1 or \(-3\). Let \(\mathbf1\) be the vector of ones, write \(w=\frac{17}{16}\mathbf1+u\) with \(u\) orthogonal to \(\mathbf1\), and use \(\|w\|^2=17+2d\le33\). Then
\[
\begin{aligned}
 2E_\lambda=w^\mathsf T A_\lambda w
 &\le 5\frac{17^2}{16}+\|u\|^2\\
 &=4\frac{17^2}{16}+\|w\|^2\\
 &\le \frac{421}{4}.
\end{aligned}
\]
Thus \(E_\lambda\le52\) since \(E_\lambda\) is integral. A residue cannot host three frequent colors which would require at least 54 edges. There are three residues, so at most six frequent colors, contradicting the required seven. This proves the theorem.

## 4. Optional independent exact replay

The exact checker uses the binary polynomial model \(\mathbb F_2[T]/(T^4+T+1)\) for \(\mathbb F_{16}\), verifies all nonzero elements are invertible, verifies the norm labels and their fibers, and enumerates every labeled weight assignment. At depth \(i\), for its new weight \(a=0,1,2\), it adds \(a\) times the prior occupancy in each of the three norm interactions, then reverts exactly on return. It prunes only when the target total or number \(4\le d\le8\) is unreachable. It visits 4,923,776 complete boards; the per-double counts independently equal \(16!/(d!(17-2d)!(d-1)!)\). Among boards with every \(E_\lambda\ge18\), the largest value of the capacity sum is **6**. No actual color choices or real positions are searched. This replay is not needed for the analytic last step.

Reproduce with Node.js 18 or later and no packages:

    node verify_inert_F4_norm_boards_17.js

The prior classifications and the two earlier field/catalog extracts are the only imported geometry. This result does not address hypothetical counterexamples for arbitrary real ratio fields with no suitable dyadic place.
