# Defective stack and queue layouts: sharp all-parameter density and clique/biclique order

**Candidate, 2026-12-28.** Source: Michael A. Bekos, Carla Binucci, Emilio Di Giacomo, Walter Didimo, Luca Grilli, Maria Eleni Pavlidi, Alessandra Tappini, Alexandra Weinberger, *Stack and Queue Layouts with Defects*, GD 2026, LIPIcs 396, 13:1–13:17, publication November 12 2026, DOI https://doi.org/10.4230/LIPIcs.GD.2026.13, arXiv https://arxiv.org/abs/2607.19968, full source https://arxiv.org/html/2607.19968v1. Section 6 OP1 seeks tight edge-density bounds when both defect and page count exceed one; OP2 seeks to close the gap for complete and complete bipartite graphs when defect exceeds one, among other questions. Theorem 20 gives clique defective queue lower bound ceil((n−1)/(k+2)), Theorem 21 upper ceil((n−1)/floor((3+sqrt(8k+1))/2)); Corollary 23 gives analogous balanced bipartite bounds; Theorem 26 gives stack bounds with a similar dependence on k. This theorem determines the sharp order simultaneously in all n,h,k, not exact extremal constants or the entire OP2 (planar part remains open). Prior credit: their Theorem 21 already gives hop-length queue-band constructions and their stack bounds give stronger upper constants than our elementary stack sum-band construction. The sampling argument is the familiar Ajtai–Chvátal–Newborn–Szemerédi/Leighton crossing-lemma principle, transferred to strict nesting. Their own §4.2 uses a crossing-lemma bound for stacks; no first stack density upper claim. GD2025 precursor https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.GD.2025.49 also credits prior linear-in-k bounds. Exact-title/current source, defective queue nesting lemma, square-root density, WRS/Hexagon/LeftToSolve-related searches returned original source/precursor, no direct later result found. This is not exhaustive priority certification. Internal repo connector queries for 2607.19968, Bekos defective, defective queue nesting yielded no substantive match.

## 1. Definitions and theorem

Finite simple graph on ordered vertices 1<...<n. An edge is represented by (i,j), i<j. Two edges strictly nest if i<a<b<j or a<i<j<b, and strictly cross if i<a<j<b or a<i<b<j. Both require four distinct endpoints. In a k-defective queue page each edge nests with at most k edges of its own page; in a k-defective stack page each edge crosses with at most k edges of its own page. Pages partition the edge set, use the common vertex order, and can be empty. Let k≥0 and h≥1 be integers. Allow also a prescribed mix of stack and queue pages, with the same k on each. Write M(n,h,k) for the largest obtainable simple graph edge count in any such layout of the prescribed type. We show, uniformly over every prescribed mix and n≥2, that

  (1/24) min(n², hn sqrt(k+1)) ≤ M(n,h,k) ≤ min(C(n,2), 4hn sqrt(k+1)).

The lower constant is deliberately nonoptimal. More precisely, for k≥1 every page has at most 3 sqrt(3k/2) n edges, while for k=0 at most 2n−3. The latter is exact for one page. Thus the sharp order is min(n²,hn sqrt(k+1)) uniformly, even if h or k vary with n. For n=0,1 the maximum edge count is zero.

For the clique K_n, n≥2, the minimum number of k-defective pages of either pure type, and also of either type freely chosen, is

  Θ(max(1, n/sqrt(k+1))).

The same assertion holds for K_{n,n} (n≥1), even requiring the separated order with all vertices of its first part before its second. Explicit upper bounds are provided below. This closes the growing-k order gap posed in OP2 for both classes.

## 2. Hereditary clean-page bound

An ordinary (zero-defect) queue on N≥2 ordered vertices has at most 2N−3 edges. For each nonempty left-endpoint row i, let a_i and b_i be its smallest and largest right endpoints, respectively. If i<i' are two such rows, then b_i≤a_{i'}: otherwise i<i'<a_{i'}<b_i gives a strict nesting. Each row contains at most b_i−a_i+1 edges. The intervals are ordered and have disjoint interiors; telescoping gives sum(b_i−a_i)≤N−2, since a_i≥2 and b_i≤N. There are at most N−1 rows. Thus m≤2N−3. For N=0,1 no edges exist. In particular the relaxed bound m≤2N is valid in every case.

An ordinary stack can be drawn with vertices on a circle in their order and all edges straight chords, which cross only in the strict alternating-endpoint pattern. Adding the missing polygon boundary and triangulating the resulting subdivision gives at most 2N−3 edges for N≥2, including the immediate N=2 case. Thus m≤2N again holds for every N. Both properties are hereditary under induced vertex subsets and edge deletion.

## 3. General conflict-sampling lemma

For any graph with a fixed vertex order and for one page of either type, let m be its edge count and P its number of unordered conflicting edge pairs. Choose each original vertex independently with probability p∈(0,1], keeping exactly the induced edges of this page on the selected set S. Let X be the surviving edge count, Y the number of surviving conflicting pairs, and V=|S|. The expectation identities are exact:

  E X = p²m, E Y = p⁴P, E V = pn.

The second identity uses the strict, disjoint-endpoint definition, so that every conflicting pair has precisely four original endpoints. The inherited order gives exactly the same crossing/nesting relations on surviving pairs, no new ones.

For every sampled outcome one can remove at most Y edges and eliminate every conflict: process the original surviving conflict list, deleting one edge whenever its two edges still remain. At termination, the remaining X−at-most-Y edges form an ordinary page, with edge count at most 2V. Consequently X−Y≤2V, including the case X−Y is negative. Taking expectations yields

  p²m − p⁴P ≤ 2pn. (1)

If m≥3n>0, choosing p=3n/m gives P≥m³/(27n²). This is a strict-nesting analogue of the elementary crossing lemma, requiring no geometric representation. More generally with h mixed pages, let P be the total same-page conflicts; the same sampling and deletion argument gives p²m−p⁴P≤2hpn and hence P≥m³/(27h²n²) when m≥3hn. Thus even a bound on total rather than maximum conflicts suffices.

For k-defect, the page's conflict graph has maximum degree at most k, so P≤km/2 by double counting. For k≥1 take p=sqrt(2/(3k))≤1 in (1). Then

  (p² − kp⁴/2)m ≤ 2pn, hence m ≤ 3n/p = 3 sqrt(3k/2) n.

The same estimate directly holds with hn instead of n for h mixed pages; equivalently apply independently per page and add deterministic bounds. Since 3 sqrt(3/2)<4, this proves the desired upper. For k=0 use the clean bound. The graph is simple, giving the additional binomial upper. Unequal bounds k_i per page are also permitted, giving sum of their individual density bounds without any change in proof. The same theorem in average defect form P≤km/2 does not assert a maximum bound.

## 4. Queue and stack constructions on cliques

Set L=floor((3+sqrt(8k+1))/2), so L≥2 and C(L−1,2)≤k. It is the largest integer satisfying this last inequality. Also L≥sqrt(k+1), since floor((3+sqrt(8k+1))/2)>(1+sqrt(8k+1))/2≥sqrt(k+1) for every k≥0 (the strict inequality on the first expression follows from floor x>x−1; last inequality follows by squaring 1+sqrt(8k+1)≥2 sqrt(k+1), immediate as 8k+1≥4k+1 and sqrt(4k+1)≥2sqrt(k+1)−1).

Queue construction: group all edges of a clique according to their integer length j−i into successive intervals of L consecutive lengths beginning at 1. Consider an edge of length d at offset r∈{0,...,L−1} from the beginning of its length band. A strictly nested shorter edge of length d−s, s≥2, can start at any of at most s−1 positions; similarly a longer edge of length d+s strictly containing it has at most s−1 possible starts. (Endpoints outside the vertex interval merely eliminate candidates.) Therefore its total incident nesting conflicts are at most

  C(r,2) + C(L−1−r,2) ≤ C(L−1,2) ≤ k.

This proves both directions of nesting in the source's hop-band method, in contrast to counting only shorter contained edges. Exactly ceil((n−1)/L) pages suffice for K_n, reproducing their upper bound.

Stack construction: instead use intervals of L consecutive integer endpoint sums i+j, covering 3,...,2n−1. For e=(i,j) and f=(a,b) with i<a<j<b, their endpoint sum difference is s=(a−i)+(b−j)≥2. Positive integer pairs with this sum number s−1; each specifies a and b. Thus for given s there are at most s−1 such crossing edges. For crossing edge a<i<b<j the same bound holds with negative sum difference. An edge at offset r in a sum band consequently has at most C(r,2)+C(L−1−r,2)≤k conflicting edges. This proves the elementary explicit upper ceil((2n−3)/L) for stacks, independently of the stronger source construction. It also works for n=2 and k=0. No circular-order wrapping is needed.

## 5. Sharp extremal density including all h and mixed pages

For all h queue pages, keeping the first d=min(n−1,hL) lengths in §4 gives exactly dn−d(d+1)/2≥dn/2 edges. Defect conditions are inherited when edges are removed or a last band is incomplete. This already yields the correct order.

For every prescribed mix, a common block argument gives a lower bound with a universal constant. If q of the h pages are queues and s=h−q are stacks, at least H=ceil(h/2) are of one pure type (choose any of the larger types if tied). Set

  u = min(n, floor(HL/2)+1) ≥ 2.

On u vertices the pure chosen type permits the complete graph using at most H pages: if stack use 2u−3≤HL; if queue use u−1≤HL. Order floor(n/u) disjoint consecutive u-vertex blocks, put a complete graph on each block, and leave remaining vertices isolated. Reuse the same page labels across blocks. Their endpoint intervals are disjoint, so no cross-block nesting or crossing is possible. Other prescribed pages are unused. This gives at least floor(n/u)*u(u−1)/2≥n(u−1)/4 edges, since floor x≥x/2 for x≥1. Because u−1=min(n−1,floor(HL/2)), floor(HL/2)≥HL/3 (HL integer ≥2), H≥h/2, L≥sqrt(k+1), and n−1≥n/2, it follows that

  u−1 ≥ min(n/2, h sqrt(k+1)/6) ≥ (1/6) min(n,h sqrt(k+1)).

Hence the fully general lower bound is 1/24, as claimed. For pure types H=h the same proof gives 1/12. A sharper shared-mix bound is not needed. (The queue-only length construction gives still better constants.)

## 6. Clique and balanced biclique sharp page-number order

For K_n, n≥2, m=n(n−1)/2, and §3 gives h≥(n−1)/(8 sqrt(k+1)); also h≥1 for a nonempty graph. For K_{n,n}, on 2n ordered vertices, m=n² and §3 gives h≥n/(8 sqrt(k+1)) for every vertex ordering (h≥1 also). Taking a subgraph on an arbitrarily prescribed order of a clique K_{2n} and deleting within-shore edges inherits defect constraints, even for separated bipartite ordering. Thus queue upper ceil((2n−1)/L) and stack upper ceil((4n−3)/L), by §4. In all regimes these inequalities give the stated sharp orders. Freely mixed pages cannot improve the universal lower and have the pure upper. At k≫n² the exact trivial one-page saturation is already captured by Θ(1); if k≥C(n−2,2), every edge has at most that many independent edges, so all ordered simple graphs fit one page of either type. For k=0 and n≥3, the classical clique queue and stack numbers equal floor(n/2) and ceil(n/2), respectively; K_2 uses one page of either type. We only use the order and no novelty claim there.

The source's same-page conflict graph maximum degree interpretation is central. Replacing it by conflict component diameter, maximum clique size, or defects between pages would be different problems (source OP7 remains open). The bounds cannot determine exact sharp finite constants or prove equality with the source hop-based upper. Planar OP2, recognition OP4/5, and other precise extremal questions are untouched.

## 7. Audit suggestions

1. Independently reconstruct the strict nesting conflict survival probability p^4 and clean queue density via increasing row endpoints.
2. Test finite n≤8, all possible edge pairs, band offset formulas for both types; count both incoming and outgoing conflict relations.
3. Confirm floor inequalities, n=2, k=0, prescribed mix and separated bipartite cases, saturation.
4. Verify current primary/registry priority. The contribution is a tight-order result for the queue density and clique/biclique order gap, plus a unified elementary mixed-page argument; stack upper density and published hop bands are credited.
