# Deterministic prescribed-size partitions with unequal sums and holes

**Theorem.** Let \(A=[1,n]\setminus H\), with \(n\ge2\) and \(h=|H|\), and let \(d\ge2\) be the number of parts. Let prescribed nonnegative integer counts \(q_i\) sum to \(|A|\), and let prescribed integer targets \(s_i\) sum to \(\sum A\). Put
\[
 J=\lfloor\log_2(n/2)\rfloor,\qquad K=2^J,\qquad B=8(d-1),\qquad R=4(d-1)(B+J).
\]
Suppose \(4(h+R)<n\). For \(S\subseteq[d]\), let \(q_S=\sum_{i\in S}q_i\), \(s_S=\sum_{i\in S}s_i\), and let \(L_A(q)\) denote the sum of the \(q\) smallest members of \(A\), including \(L_A(0)=0\). If
\[
 s_S\ge L_A(q_S)+Rn\qquad(\varnothing\ne S\subsetneq[d]),
\]
then there is a partition with the prescribed counts and sums. Once the condition is met, the partition can be constructed deterministically in time polynomial in \(n\), \(d\), and the binary input length, without enumerating subsets of colors. This is a polynomial-time construction for an explicit interval, not a bit-polynomial algorithm for a succinct interval of size \(n\).

The required margin is \(O(n(d^2+d\log n))\); for fixed \(d\), it is \(O(n\log n)\).

## 1. Reserve disjoint signed corrections

For each color \(i<d\), against reference color \(d\) reserve one disjoint pair of every difference in the powers-of-two list \(\{2^j:0\le j<J\}\), and \(B\) pairs of difference \(K\), separately for each sign. The small list is empty when \(J=0\); the total number of reserved elements is \(R\). For any \(1\le\Delta\le K\le n/2\), there are \(n-\Delta\ge n/2\) pairs at difference \(\Delta\) in \([1,n]\). A forbidden vertex spoils at most two; \(2(h+R)<n/2\) makes greedy reservation possible.

Initially put the smaller endpoint of every positive pair in \(i\) and the larger in \(d\). Reverse this assignment for negative pairs. Swapping a pair transfers exactly its signed difference into \(i\) with no change in counts, and the opposite into \(d\). Since \(K>n/4\), \(BK>2(d-1)n\); using difference-\(K\) pairs for the quotient and binary powers for the remainder realizes any prescribed signed correction of magnitude at most \(2(d-1)n\). Pairs for distinct nonreference colors are disjoint.

## 2. The reduced fractional instance is feasible

For each \(i\), its lower inequality and its complement imply that the sum of the \(q_i\) largest elements of \(A\) exceeds \(L_A(q_i)\) by at least \(2Rn\). The difference is at most \(nq_i\), so \(q_i\ge2R\). Therefore all reduced counts are nonnegative after subtracting the fixed reserve allocation. Their sum is exactly the number of unreserved elements.

Fix any proper nonempty \(S\). Start with the \(q_S\) smallest elements of \(A\); let \(r\) of them be reserved, and let \(r_S\) be the total number of reserved elements initially assigned to \(S\). From the original smallest set remove the \(r\) reserved elements. If necessary add \(r-r_S>0\) unreserved elements, at cost at most \((r-r_S)n\); if \(r-r_S<0\), discard \(r_S-r\) further elements instead. This is possible because reduced counts and their complements are nonnegative. The resulting set has the reduced count. Its sum plus the actual sum of the reserve assigned to \(S\) is at most
\[
 L_A(q_S)+\max(r,r_S)n\le L_A(q_S)+Rn.
\]
Consequently every reduced lower inequality holds.

For clarity, the fractional principle used here is a case of [Hoory–Kotlar, Section 3 and Theorem 1.12](https://arxiv.org/html/2605.06071v1#S3). For unit rows indexed by the surviving numbers, consider all nonnegative assignments with row sums one and specified column counts; their vectors of column moments form a compact convex polytope. For any linear objective on these moments, order the colors by nonincreasing coefficient. An exchange first assigns smaller values to higher coefficients: if two colors in the wrong order share two differently ordered values with positive mass, transferring the lesser of those masses lowers the objective, or leaves it unchanged when the coefficients tie. Equivalently, sorting the values into consecutive color blocks of the prescribed counts attains the minimum. To see the supporting lower bound directly, expand the objective as its last coefficient times the fixed total, plus the successive nonnegative coefficient drops multiplied by the nested color-prefix moments. Each prefix moment of the greedy placement is precisely the sum of its requested count of smallest values. Thus any vector satisfying all subset lower inequalities and the total passes every linear supporting inequality. Convex separation puts the reduced target in the polytope.

## 3. Round at most \(2d-2\) split rows and repair

Solve the reduced LP with its exact column moment equations and take a basic feasible solution. If the number of unreserved rows is \(m\), the row, column-count and column-moment equations have rank at most \(m+2d-2\): the sums of the column-count and column-moment equations are already consequences of the row equations. A basic feasible solution has at most that many positive variables. As every row has a positive variable, at most \(2d-2\) rows split across colors.

Keep every unsplit row. Assign the split rows integrally in any way that meets the remaining counts: the remaining requested counts are nonnegative integers whose sum is the number of these rows. Compared to their fractional moments the absolute change in any color sum is at most \(2(d-1)n\). Repair each nonreference sum via its own reserved pairs; the reference moment is then correct by the fixed total.

Use polynomial-time rational linear programming for the feasibility and vertex step. If the LP routine returns a feasible point rather than a vertex, successively minimize coordinates and constrain each to its attained minimum to leave a single point on a face, which is a vertex; the usual rational vertex bit bound applies throughout. Checking every subset inequality is not an algorithmic prerequisite: under the theorem it guarantees LP feasibility, and a returned partition can always be verified directly.

## A growing-parts consequence on the full interval

Let \(h=0\), \(q_i\ge n/(2d)\) for all \(i\), and assume
\[
 |s_i-q_i(n+1)/2|\le n^2/(16d^2)\quad\text{for every }i,\qquad n\ge16dR .
\]
For any proper nonempty subset, both its count \(q=q_S\) and its complementary count are at least \(n/(2d)\). The center-minus-minimum gap is \(q(n-q)/2\ge n^2/(8d)\): at the two extremes \(q=n/(2d)\) or \(q=n-n/(2d)\), the product gives the claimed bound. The subset deviation is at most \(n^2/(16d)\), leaving slack at least \(n^2/(16d)\ge Rn\). The stated \(n\)-bound also implies \(4R<n\). Thus a sufficiently small absolute constant times \(n^{1/3}\) parts is permitted for all sufficiently large \(n\), provided the count, target and total conditions hold. This is not an arbitrary growing-parts result.

## Scope and prior work

[Hoory–Kotlar, Section 4 and Theorem 1.11](https://arxiv.org/html/2605.06071v1#S4) give a randomized construction for strongly interior equal-sum linear families with a fixed number of parts. [Their Section 5](https://arxiv.org/html/2605.06071v1#S5) asks about growing numbers of parts and prescribed unequal sums. The theorem above is an explicit deterministic interior result in those directions, not a complete characterization. It also gives a deterministic construction in their fixed-part equal-sum linear regime for sufficiently large instances, since the positive normalized slack in that regime gives order-\(n^2\) slack for fixed proportions. [Chen–Fu–Wang–Zhou](https://doi.org/10.11650/twjm/1500407887) address prescribed sums with no prescribed part sizes and do not imply this joint result. A targeted literature check found no subsuming theorem, not a claim of exhaustive priority.

For odd shifted capacities \(2t+2j-1\), fixing the count \(q_i\) and exact capacity total \(Y_i\) for each color reduces to index sum \(s_i=(Y_i-(2t-1)q_i)/2\) when integral. Include an unused color if it is needed to complete the partition. The theorem provides an interior certificate in these fixed-count coordinates. The convex search below can find the counts for this interior certificate, even when holes depend on marked sources. It does not cover arbitrary narrow-slack cases or prove fixed-parameter tractability for all shifted Graph Burning. See [the bounded-run formulation](../bounded-run-compression-4191/theorem.md) for an exact, nonconvex quadratic formulation without any interior assumption.


## Finding an interior certificate with variable counts and holes

The sufficient test itself admits an exact fixed-parameter search, even with affine marked-hole positions from the [maximum-leaf geometry compiler](../max-leaf-fpt-4182/theorem.md). Let \(n\) now be the size of the shifted radius index interval, fixed in a branch, and label the strictly ordered hole indices \(1\le z_1<\cdots<z_h\le n\), with sentinels \(z_0=0,z_{h+1}=n+1\). The \(z_j\) may be affine functions of the marked radius variables. Add integer variables \(0\le q_i\le n-h\) and \(0\le s_i\le n(n+1)/2\) satisfying
\[
 \sum_i q_i=n-h,\qquad \sum_i s_i=n(n+1)/2-\sum_{j=1}^h z_j,\qquad
 (2t-1)q_i+2s_i\ge g_i
\]
for the gap colors, with the last inequality omitted for an optional unused color. Here \(g_i\) is the affine residual demand and \(t\) the fixed shift for this branch. The totals apply to all colors, including an unused one.

For each proper nonempty \(S\), guess \(r_S\in\{0,\ldots,h\}\), define \(u_S=q_S+r_S\), and impose
\[
 z_{r_S}\le u_S<z_{r_S+1},\qquad
 \frac{u_S(u_S+1)}2-\sum_{j=1}^{r_S}z_j+Rn\le s_S .
\]
The linear order tests ensure exactly \(r_S\) holes at or below \(u_S\), so the \(q_S\) smallest surviving indices are precisely the survivors in \([1,u_S]\), even if \(u_S\) itself is a hole. Conversely every cardinality \(0\le q_S\le n-h\) has such a threshold, by taking the position of its last surviving index when \(q_S>0\), or \(u_S=0\) when \(q_S=0\). Each resulting polynomial constraint is convex jointly in the marked variables, counts and sums: the only quadratic term is one half the square of the affine form \(u_S\). Strict integer comparisons are imposed as weak comparisons with an added unit. The hypothesis \(4(h+R)<n\) is tested before this search.

The number of branches is at most \((h+1)^{2^d-2}\) per marked geometry branch. Each has parameter-bounded dimension and a parameter-bounded number of affine or degree-two convex inequalities. [Heinz’s fixed-dimensional convex integer optimization algorithm](https://doi.org/10.1016/j.jco.2005.04.004) gives a polynomial exponent in coefficient bit length independent of the dimension. The search is therefore fixed-parameter tractable in the number of gaps, holes and marked variables for the **existence of a certificate of this specific interior type**. A passing certificate gives a burning cover by the theorem and the usual gap-midpoint construction on an explicit graph. Failure rejects only this sufficient certificate, not general feasibility. The one-color case is decidable directly by total mass if no unused color is desired.

**Independent internal audit.** A reviewer separate from the proposer reconstructed the hole-pair selection, the reduced subset inequalities, the fractional principle, the rank bound and the integer correction. The referee checked the scope against Hoory–Kotlar Sections 3–5 and the prescribed-sum prior art. No external peer review is claimed.

**Reproduction.** Run `node check.cjs`. It performs three exact BigInt end-to-end partition replays with unequal prescribed targets and holes, using greedy-vertex interpolation and exact null pivots, including nine nonzero correction swaps. It also checks 20,480 prefix-threshold branches across 2,046 index pools. A second independent referee reconstructed the convex formulation, verified its uniform bit complexity, and separately checked the prefix formula on all 53,247 count cases through interval length twelve. No generic convex solver is implemented in this checker.
