# Faster exact testing of increasing-chord polygonal chains: the second question of Dumitrescu and Lángi

## Abstract

Dumitrescu and Lángi (2025), in their second concluding question, ask whether the increasing-chord property of an \(n\)-vertex polygonal chain in \(\mathbb R^d\), \(d\ge4\), can be tested in \(O(n^{2-1/\lfloor d/2\rfloor}\operatorname{polylog}n)\) expected time. We give an affirmative answer by using the same static halfspace-emptiness primitives as their algorithm, but organizing the fixed-order prefix and suffix queries in a balanced index tree. The weak geometric inequalities are handled exactly; repeated vertices and zero-length segments are allowed. Moreover in even dimensions the higher-space halfspace-query tradeoff of Chan gives the stronger expected time \(O(n^{2-2/(1+\lfloor d/2\rfloor)}2^{O(\log^*n)})\). These are elementary offline consequences of existing geometric query structures, not new halfspace data structures.

## 1. Source and statement

Dumitrescu and Lángi, *Arcs with increasing chords in \(\mathbb R^d\)*, arXiv:2509.01580v1, September 1, 2025, Theorem 2 and §4 prove an expected \(O(n^{2-1/(k+1)}\operatorname{polylog}n)\) test, where \(k=\lfloor d/2\rfloor\). The concluding §5 Question 2 asks for \(O(n^{2-1/k}\operatorname{polylog}n)\) expected time by improving the fixed-order deletion part. The actual HTML source was checked in §§4–5:
https://arxiv.org/html/2509.01580v1#S5 .

We work in the same fixed-dimensional exact geometric computation model as the source, using real coordinates and exact orientation/linear comparisons. This is an arithmetic time statement, not a bit-complexity theorem for arbitrary real numbers.

**Theorem 1.** For every fixed \(d\ge4\), \(k=\lfloor d/2\rfloor\), there is an exact algorithm which decides whether an arbitrary ordered \(n\)-vertex polygonal chain has increasing chords in expected \(O_d(n^{2-1/k}\operatorname{polylog}n)\) time. In even \(d\) it takes \(O_d(n^{2-1/k})\) expected time and \(O_d(n)\) space with the linear-space Chan primitive. In odd \(d\) the standard shallow partition primitive gives \(O_d(n\log\log(n+3))\) space, and the asserted time.

**Theorem 2.** For fixed even \(d\ge4\), a higher-space exact algorithm takes expected time
\[
 O_d\!\left(n^{2-2/(k+1)} 2^{O_d(\log^*(n+3))}\right).
\]
This is strictly smaller in its power of \(n\) than the time asked in Question 2. We make no optimality or matching lower-bound claim.

## 2. Exact geometric criterion, including degeneracies

Let the ordered vertices be \(v_1,\dots,v_n\in\mathbb R^d\), and parametrize the polygonal chain linearly over successive unit parameter intervals. Write \(e_i=v_{i+1}-v_i\), \(1\le i<n\). Increasing chords means
\[
 \|v(t_3)-v(t_2)\|\le \|v(t_4)-v(t_1)\|
 \quad(t_1\le t_2\le t_3\le t_4)
\]
with \(v(t)\) now denoting the interpolating curve. Equivalently the following finite conditions hold:
\[
 \langle e_i,v_j-v_{i+1}\rangle\ge0 \quad(j\ge i+1),
 \qquad
 \langle e_i,v_j-v_i\rangle\le0 \quad(j\le i).                 \tag{1}
\]
These are the two halfspace conditions used in [DL, Corollary 4 and §4]. We give a direct proof to cover degeneracies explicitly.

For necessity, fixing a later vertex \(v_j\) while moving the earlier endpoint forward along edge \(i\) must make the squared chord length nonincreasing. Its one-sided derivative at the end of the edge is \(-2\langle e_i,v_j-v_{i+1}\rangle\), proving the first inequality. Fixing an earlier vertex \(v_j\) and moving the later endpoint forward along edge \(i\) makes the squared length nondecreasing, giving \(2\langle e_i,v_i-v_j\rangle\ge0\) at the start of that edge. This is the second inequality.

For sufficiency, take ordered parameters \(s<t\), with the earlier point on edge \(i\). If the later point is on a subsequent edge, the first inequality in (1), by affine interpolation at the later point, gives
\[
 \langle e_i,v(t)-v_{i+1}\rangle\ge0.
\]
Adding \(\langle e_i,v_{i+1}-v(s)\rangle\ge0\) gives \(\langle e_i,v(t)-v(s)\rangle\ge0\). If both points are on edge \(i\), the same conclusion is immediate. Similarly, if the later point is on edge \(i\), the second inequality and affine interpolation at the earlier point give \(\langle e_i,v(t)-v(s)\rangle\ge0\). Therefore with the other endpoint fixed, the squared chord length has the correct derivative sign on each linear interval. It is continuous and piecewise differentiable, so integrating these inequalities gives monotonicity under either endpoint extension, hence the full increasing-chord property. No injectivity, general position of the polygon, or strict angle assumption was used.

If \(e_i=0\) the two inequalities are automatic and the associated queries may be omitted. Repeated vertices at any indices are legitimate input. Testing the first family in (1) is exactly an open-halfspace emptiness query on the suffix of indices starting at \(i+1\), with query halfspace
\[
 \{x:\langle e_i,x-v_{i+1}\rangle<0\}.
\]
Testing the second is the corresponding query on the prefix ending at \(i\), with halfspace \(\{x:\langle e_i,x-v_i\rangle>0\}\). Equality is allowed in (1): a point on the bounding hyperplane is not a violation.

We use the same exact open-halfspace query interpretation as in DL's §4. For clarity, an open query \(\{x:a\cdot x<b\}\), \(a\ne0\), is empty exactly when a point in the dual parameter space belongs to the closed intersection of the inequalities \(a\cdot p\ge b\), one for each data point \(p\). In each of the \(2d\) charts obtained by normalizing a selected nonzero coefficient \(a_j\) to \(+1\) or \(-1\) by positive scaling, this is membership in an intersection of ordinary closed halfspaces in dimension \(d\). This is the standard halfspace-membership dualization stated in Chan [C, §7]. Thus the strict query convention does not need a numerical margin or a perturbation of the geometric input. Equivalently one may use the open halfspace query algorithm itself. As usual, a finite data point set can be deduplicated for an emptiness query without changing the result; we perform this within each index-tree node, not globally across distinct index ranges. Sorting points lexicographically in fixed dimension costs \(O(m\log(m+1))\) for a node of \(m\) input indices.

## 3. The offline balanced index-tree algorithm

For each forward query put its anchor at index \(i+1\); for each backward query put its anchor at index \(i\). There is at most one query of each type per index. Its comparison with the anchor itself is automatically equality. Every pair of distinct indices is first separated at a unique internal node of the binary tree obtained by recursively splitting consecutive index intervals into two halves as evenly as possible.

Process this tree level by level. At any node with interval \(I\) of \(m\ge2\) indices and left/right child intervals \(I_L,I_R\), construct a static halfspace-emptiness structure for the distinct data points in each child. Test each forward query whose anchor belongs to \(I_L\) against the data set belonging to \(I_R\), and each backward query whose anchor belongs to \(I_R\) against the data set belonging to \(I_L\). A nonempty answer is a violation of (1), so reject immediately. All point-query comparisons whose two indices instead belong to the same child will be tested lower in the tree.

To check exactness, consider a forward anchor \(i+1\) and any later index \(j>i+1\). At their unique first separating node the anchor lies in the left child and \(j\) in the right child. The specified query checks this comparison, and no test against a point in an earlier index range occurs. The backward case is identical with the sides exchanged. Hence every comparison of (1) with distinct indices is tested once in this sense. Deduplicating a child set does not suppress a violation from any occurrence of a repeated point in that child. Conversely every tested comparison belongs to (1). Acceptance exactly means (1) holds.

This algorithm is the offline equivalent of a static dyadic range decomposition of each suffix and prefix. It avoids any dynamic geometric structure, while doing only \(O(m)\) queries at a node of \(m\) indices. Since the entire list of geometric queries is fixed before geometric preprocessing, it satisfies the query independence condition in [C, §7, footnote 5]. Early rejection only saves work; the expected upper bound follows by totaling all the prescribed queries without early rejection.

## 4. Time and space with the standard static primitive

Let \(m\) denote the number of indices at a node. Its two point structures have at most \(m\) distinct points each. The static primitive used in [DL, §4] has preprocessing \(O(m\log(m+1))\), and expected query \(O(m^{1-1/k}(\log(m+1))^{O_d(1)})\) time. Specifically [C, actual Corollary 7.6] gives linear space and \(O(m^{1-1/k})\) expected query time for even \(d\ge4\). For all \(d\ge4\) [C, p. 4] records the classical Matoušek shallow-partition construction [M] with \(O(m\log m)\) preprocessing, \(O(m\log\log m)\) space and halfspace emptiness/reporting query time \(O(m^{1-1/k}\log^{O_d(1)}m)\) for emptiness (reporting has an additional output-size term). The underlying open-halfspace emptiness convention is explicit also in Matoušek–Schwarzkopf [MS]. Thus we use the stated emptiness bound, not an algorithm which reports arbitrarily many points. The source DL itself uses this same class of primitives for its strict violations.

Let \(a=2-1/k>1\). The expected work at a node including construction, deduplication, and all queries is
\[
 O_d(m\log(m+1)+m^a(\log(m+1))^{O_d(1)}).
\]
For even \(d\), the logarithmic multiplier of the query term may be omitted by [C, Corollary 7.6]; construction and deduplication are absorbed into \(m^a\) for \(m\ge2\). At level \(l\) there are at most \(2^l\) nodes of size at most \(\lceil n/2^l\rceil\). For the nontrivial levels,
\[
 \sum_l 2^l(2n/2^l)^a=O_a(n^a)
\]
by the convergent geometric series with ratio \(2^{1-a}<1\). Bounding the logarithmic multiplier by its value at \(n\) proves the stated time. Expected times can be summed regardless of independence between node structures; only each query's independence of the random preprocessing choices is required.

At a fixed level the children partition the index set, so the sum of their sizes is at most \(n\). Process one level, freeing its structures after its queries, and reuse the original ordered vertex array at the next level. The space for index intervals and query metadata is \(O(n)\) (or one can enumerate them directly). Linear static space in even \(d\) gives \(O(n)\) total; the shallow-partition space in odd \(d\) gives \(O(n\log\log(n+3))\). This proves Theorem 1 without imposing a superlinear simultaneous index-tree storage requirement.

## 5. Higher-space improvement in even dimensions

There is also a stronger time bound from a different existing static primitive. For even \(d\ge4\) [C, actual Corollary 7.10] gives an exact halfspace-emptiness tradeoff: for \(s\) data points and parameter \(M\in[s\log s,s^k/(\log s)^k]\), preprocessing takes \(O_d(M\,2^{O_d(\log^*s)})\) time and an independent query takes \(O_d((s/M^{1/k})2^{O_d(\log^*s)})\) expected time. The text immediately preceding it addresses Las Vegas, rather than merely Monte Carlo, emptiness. The use of this tradeoff is optional for answering the original question, but it further improves the exponent.

Set
\[
 b=\frac{2k}{k+1}=2-\frac{2}{k+1},\qquad
 M=\lceil s^b\rceil .
\]
For large \(s\) this lies in the allowable range since \(1<b<k\) for \(k\ge2\); handle the finitely many smaller \(s\) directly. The preprocessing bound is \(s^b\,2^{O_d(\log^*(s+3))}\); the query bound is \(s^{1-b/k}\,2^{O_d(\log^*(s+3))}\). Since \(2-b/k=b\) and \(s\le m\), at a node of size \(m\) the total cost of two structures on \(s\le m\) distinct points and \(O(m)\) queries is at most \(O_d(m^b\,2^{O_d(\log^*(m+3))})\). Sorting and deduplicating points costs \(O_d(m\log(m+1))\), absorbed by \(b>1\). Summing the same geometric series over index-tree levels yields Theorem 2. We do not claim the linear space of Theorem 1 for this faster version.

## 6. Scope and sources

The geometric halfspace criterion is already in Dumitrescu and Lángi's Corollary 4 and their §4 algorithm. The static query bounds are classical antecedents cited by them. The observation here is the fixed-index divide-and-conquer assembly and its exact time analysis: it avoids any genuine data deletions and answers explicitly their second concluding question, including a stronger even-dimensional offline variant. It does not claim priority for a general range searching technique or a novel static halfspace structure.

[DL] A. Dumitrescu and Zs. Lángi, *Arcs with increasing chords in \(\mathbb R^d\)*, arXiv:2509.01580v1, actual Theorem 2 and §§4–5, https://arxiv.org/html/2509.01580v1#S5 .

[C] T. M. Chan, *Optimal partition trees*, Discrete & Computational Geometry 47 (2012), 661–690, DOI 10.1007/s00454-012-9410-z, actual author PDF https://tmc.web.engr.illinois.edu/optpt.pdf . The direct text on p. 4 gives the Matoušek all-dimension antecedent; §7 footnote 5 states the expected-query independence condition; Corollaries 7.6 and 7.10 give respectively the linear-space and tradeoff even-dimensional emptiness bounds. The preceding Corollary 7.9 proof treats exact Las Vegas emptiness rather than unsafe timeout guessing.

[M] J. Matoušek, *Reporting points in halfspaces*, Computational Geometry 2 (1992), 169–186, DOI 10.1016/0925-7721(92)90006-E; query/preprocessing scope as explicitly reproduced in [C, p. 4].

[MS] J. Matoušek and O. Schwarzkopf, *On ray shooting in convex polytopes*, Discrete & Computational Geometry 10 (1993), 215–232; author scan https://courses.cs.duke.edu/cps296.2/spring07/papers/p16-matouscaronek.pdf , explicitly describes open-halfspace emptiness query. 

Exact current searches of increasing-chord polygon testing, prefix/suffix halfspace decomposition, and the literal second question found the original source, its open-question index, and unrelated geometric algorithms. The live WRS full title/metadata index (14,045 records), checked at 21:07 UTC January 1, 2027, had no exact increasing-chord polygon or halfspace-polygonal testing match. AIRR's correct live endpoint https://airr.science/assets/search-index.json was refreshed at 21:10 UTC (5,280 records), with the same scoped aliases returning no match. Two independent cold reviews of the 14,201-byte proof each reconstructed the two monotonicity derivative conditions, open dual membership, unique first-separating node and fixed-query independence, exact deduplication, geometric level sum, peak storage, and even-dimensional Chan tradeoff without finding a gap. The same Chan author PDF p. 4 explicitly distinguishes its output term for the reporting case; its Corollaries 7.6 and 7.10 have been separately reread to confirm the exact query and preprocessing bounds. Fresh own-repository recursive tree e350fa34044847aced6f6954c9d1edb132c14117 at 21:14 UTC returned only the separate Q1 paper and its Lean files under the Dumitrescu–Lángi, increasing-chord, and polygonal-halfspace aliases, with no Q2 packet. The parent independently reconstructed the same exact algorithm and source bounds without a gap. No first-priority claim is made outside the expressly scoped answer to Question 2.
