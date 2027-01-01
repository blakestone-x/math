# Cyclic labelings of complete graphs: sharp logarithmic enumeration and polynomial-time one-vertex completion

Blake Stone — January 1, 2027

## Abstract

Nathan Williams's problem in the 2026 Oberwolfach report asks for enumeration or asymptotics of edge labelings of a circularly ordered complete graph for which every triangle increases counterclockwise in cyclic order. Zixuan He has already established exact enumeration and completion recurrences and a lower exponential-order bound. We prove the complementary sharp upper bound
\[
|X_n|\le\frac{(\binom n2)!}{\prod_{j=1}^{n-1}j!},
\qquad
\log |X_n|=\tfrac12 n^2\log n+O(n^2).
\]
Our new ingredient is a universal uniqueness theorem for circular comparisons made at arbitrary pair-dependent cuts: a set of distinct marks on a circle has at most one assignment to positions satisfying all those comparisons. This also proves unique extension from a completely labeled induced \(K_{n-1}\) and the prescribed remaining label multiset, whenever such extension exists. A constructive circular Hall/cycle-lemma argument computes the unique possible assignment in \(O(n^2\log n)\) comparisons and tests whether it is valid, permitting arbitrary scattered vacant absolute ranks. We give an independent rectangular grid lower construction but explicitly credit He's prior matching-order lower bound. The exact subset recurrence, corrected value at \(n=6\), next value at \(n=7\), and general exponential completion algorithm are all prior; the new result is the sharp asymptotic upper bound and polynomial-time one-vertex rigidity and completion. We do not assert a pure-braid interpretation or connectivity of moves.

## 1. The problem

Let the vertices \(1,\dots,n\) be in counterclockwise order on a circle and put \(M=\binom n2\). Write \(X_n\) for the set of bijective edge labelings by \(1,\dots,M\) such that, for every \(i<j<k\), the cyclic order of the three labels is that of
\[
(ij),(jk),(ik).
\tag{1}
\]
In other words, its increasing linear order is any cyclic rotation of the three-edge list (1). This is exactly the definition in Nathan Williams's problem, *The Full Twist*, in the open-problem session of Oberwolfach Report 2/2026, printed pp. 144–145 [1]. The first question there asks for enumeration or asymptotics; the second asks about completion of partial labelings. The proposed equivalence with certain reduced words in the pure braid group and the suggested moves are separate questions.

**Theorem 1 (sharp logarithmic order).** There is an absolute constant \(C\) such that for all \(n\ge2\),
\[
\exp\big(\tfrac12 n^2\log n-Cn^2\big)
\le |X_n|\le
\exp\big(\tfrac12 n^2\log n+Cn^2\big).
\tag{2}
\]
In fact the finite upper bound is
\[
|X_n|\le\frac{(\binom n2)!}{\prod_{j=1}^{n-1}j!}.
\tag{3}
\]
We prove a stronger combinatorial uniqueness statement that yields (3) and a useful completion restriction.

## 2. A uniqueness theorem for arbitrary circular comparison cuts

Equip an oriented circle with the clockwise circular order of its marks (the choice of the word clockwise rather than counterclockwise in this lemma is immaterial, provided the orientation is fixed). For a cut \(a\) not coincident with the compared marks write \(x<_{a}y\) if \(x\) precedes \(y\) when the circle is traversed starting just after \(a\) in its chosen orientation. The set of cuts making \(x<_{a}y\) true is precisely the oriented open arc from \(y\) to \(x\).

**Lemma 3.** Fix \(m\) distinct circle marks and arbitrary fixed cuts \(a_{ij}\), one for each \(1\le i<j\le m\), none coincident with any mark. Among the \(m!\) assignments \(x=(x_1,\dots,x_m)\) of the marks to the indexed positions, at most one satisfies
\[
x_i<_{a_{ij}}x_j\quad\text{for all }i<j.
\tag{5}
\]
The conclusion permits all cuts to be different, and makes no assumptions on circular distance or spacing of the marks.

*Proof.* Suppose two distinct assignments \(x,y\) satisfy (5). Let \(i\) be the least index with \(x_i\ne y_i\). Define a function \(\sigma\) on the circle's marks: it is \(+1\) on the open oriented arc from \(x_i\) to \(y_i\), \(-1\) on the opposite open arc, and zero at \(x_i,y_i\). We claim that
\[
\sigma(y_j)\le \sigma(x_j)\qquad(j>i).
\tag{6}
\]
Indeed for each such \(j\), the common cut \(a_{ij}\) must belong both to the open arc from \(x_j\) to \(x_i\) and to the open arc from \(y_j\) to \(y_i\). If \(\sigma(x_j)=-1\) and \(\sigma(y_j)=+1\), these two arcs are disjoint: the first lies entirely in the closed arc from \(y_i\) to \(x_i\), and the second entirely in the closed arc from \(x_i\) to \(y_i\); their endpoints \(x_i,y_i\) cannot belong to both open arcs. If \(\sigma(x_j)=0\) and \(\sigma(y_j)=+1\), then \(x_j=y_i\) since all \(x\) marks are distinct, and the first arc is exactly the open complementary arc from \(y_i\) to \(x_i\), still disjoint from the second. If \(\sigma(x_j)=-1\) and \(\sigma(y_j)=0\), then \(y_j=x_i\) since all \(y\) marks are distinct, and the second arc is exactly the open arc from \(x_i\) to \(y_i\). These are all possible strict increases from \(-1,0,+1\), proving (6).

For each \(j<i\), \(x_j=y_j\) by minimality, and for \(j=i\) both \(\sigma\)-values are zero. Since \(x\) and \(y\) permute the very same multiset of marks, \(\sum_j\sigma(x_j)=\sum_j\sigma(y_j)\). Thus (6) is equality for every \(j\). In \(x\) there is a unique index \(j\ne i\) with \(x_j=y_i\). It necessarily satisfies \(j>i\), because otherwise \(y_j=x_j=y_i\) violates distinctness of \(y\). Equality of the zero values forces \(y_j=x_i\), since \(y_j\ne y_i\). But then for this pair the two required open arcs are complementary disjoint arcs. This contradicts (5), completing the proof. □

This lemma also shows why the uniqueness is not a consequence of a single common linear order: each pair cut may vary independently, but the simultaneous comparisons determine the assignment if it exists.

### 2.1. Polynomial-time construction or rejection

The uniqueness lemma has a constructive strengthening which is useful even if the cuts have no relationship to a valid labeling of a smaller graph.

**Lemma 4.** For the data of Lemma 3, an assignment satisfying all of (5), or a certificate that none exists, can be found deterministically using \(O(m^2\log(m+1))\) comparisons of marks and cuts and elementary integer operations.

*Proof.* Consider the first of the remaining indexed positions \(i\), with \(r\) distinct marks still available and \(r-1\) other positions. Ignore all comparisons except the \(r-1\) comparisons with \(i\) for the moment. Call a candidate mark \(u\) for position \(i\) star-feasible if there is some assignment of the other marks to the other positions satisfying these \(r-1\) comparisons. A full feasible assignment must use a star-feasible first mark.

Order the available marks cyclically. For each later position \(j\), comparison \(u<_{a_{ij}}x_j\) allows exactly the marks in the oriented open arc from \(u\) to \(a_{ij}\). These sets are nested initial segments of the list of available marks starting just after \(u\). If their lengths in nondecreasing order are \(\ell_1,\ldots,\ell_{r-1}\), Hall's criterion for a bijective assignment is simply
\[
\ell_h\ge h\qquad(1\le h\le r-1).
\tag{15}
\]
Necessity follows by considering the first \(h\) smallest nested sets; sufficiency follows by giving the position with the \(h\)-th smallest set the \(h\)-th mark after \(u\). Equivalently there are at most \(t\) domains of length at most \(t\) for each \(t=0,\ldots,r-1\).

There is exactly one star-feasible mark, and we can find it without a matching algorithm. Number the current marks cyclically \(0,\ldots,r-1\) and let \(c_s\) be the number of cuts \(a_{ij}\) in the open gap following mark \(s\), with multiplicity if cuts coincide. Thus \(\sum_s c_s=r-1\). For candidate mark \(s\), the cuts in gap \(s+t\) (indices mod \(r\)) have domain length \(t\). The equivalent Hall inequalities are
\[
\sum_{t=0}^{h-1}(1-c_{s+t})>0\qquad(1\le h\le r).
\tag{16}
\]
Indeed the integrality turns \(h-\sum_{t<h}c_{s+t}>0\) into \(\sum_{t<h}c_{s+t}\le h-1\), exactly the condition at domain length \(h-1\). Put \(d_s=1-c_s\); these are integers of total 1. There is a unique cyclic shift of this integer sequence with every nonempty partial sum strictly positive. Here is the elementary cycle-lemma proof in the exact form needed. Let \(D_j=\sum_{s=0}^{j-1}d_s\) for \(0\le j\le r\), so \(D_0=0,D_r=1\). Choose the last occurrence of the minimum among \(D_0,\ldots,D_{r-1}\), at position \(s\). Every partial sum starting there before the wrap is strictly positive (and the endpoint \(D_r=1\) is above the minimum). Every wrapped partial sum is \(1+D_j-D_s\ge1\). Hence this shift works. If two distinct shifts worked, the sums over the two complementary nonempty circular segments between their start positions would both be positive integers, summing to 1, which is impossible. This proves existence and uniqueness in (16), and directly computes the unique star-feasible mark.

Assign this mark to \(i\), delete it from the available marks, and repeat on the remaining later indexed positions with their pair cuts. When one position remains, its sole mark is assigned. Then check *all* original comparisons (5) on the constructed candidate. They may fail; star-feasibility of each step alone is not claimed to imply the full set of pair constraints. But any full feasible assignment must use the unique first star-feasible mark, and after its deletion must remain a feasible assignment for all comparisons of the remaining positions. By induction, any full feasible assignment must therefore be precisely the constructed candidate. Thus the final direct check accepts it if valid and rejects if there is no valid assignment.

At a stage with \(r\) remaining marks, each of the \(r-1\) relevant cuts can be placed in its current gap by binary search in the ordered list of marks; there are \(O(r\log(r+1))\) comparisons, and forming the counts, partial sums and last minimum and deleting one mark costs \(O(r)\) additional operations with arrays. Summing over stages and checking the \(O(m^2)\) pairs yields the claimed bound. This algorithm is exact for discrete cyclic ranks as well as for continuously located distinct marks, and uses no numerical approximation. □

For example full infeasibility really can occur, even though the construction always supplies a candidate: take three marks at positions \(0,1,2\) in that cyclic order, cuts after mark \(0\) for pair \(1,2\), after mark \(1\) for pair \(1,3\), and after mark \(0\) for pair \(2,3\). The unique candidate begins at mark \(2\) by (16), but the remaining pair comparison at its cut forces the last two marks in order \(1,0\). The first comparison with cut after \(0\) then fails, since mark \(2\) is after mark \(1\) in that cut order. The final check is therefore essential.

## 3. Upper bound and vertex extension uniqueness

Assign independent continuous uniform marks on a circle to every edge of \(K_n\). With probability one they are all distinct, and their linear ranks starting at any fixed cut are a uniformly random bijective edge labeling. The probability of satisfying (1) is
\[
P_n=|X_n|/M!.
\tag{7}
\]
Condition on all marks of edges among vertices \(1,\dots,n-1\), and also on the unordered set of the \(n-1\) marks on edges incident to \(n\). Conditional on this information, all assignments of the latter marks to their edges are equally likely.

For each \(i<j<n\), the triangle \(i,j,n\) requires the cyclic edge order \((ij),(jn),(in)\). Starting at the cut given by the mark of edge \(ij\), the mark of \(jn\) must precede that of \(in\). Index the \(n-1\) new edges in decreasing order of their other endpoint, so these are precisely comparisons of the form (5), for one possibly different cut per pair. Lemma 3 permits at most one successful assignment. The fixed old marks must themselves satisfy all their triangle conditions. Consequently
\[
P_n\le\frac{P_{n-1}}{(n-1)!}.
\tag{8}
\]
Starting at \(P_2=1\), iteration gives (3).

The proof also establishes an exact finite extension restriction: if one specifies distinct absolute labels on all the edges of \(K_{n-1}\), and the remaining \(n-1\) prescribed label values for the edges incident to a new vertex \(n\) are given as an unordered set, at most one complete cyclic labeling extends this data. It need not exist. Lemma 4 computes the sole possible assignment and tests its validity in \(O(n^2\log(n+1))\) comparisons, assuming that the fixed old labeling has already been verified. That old check costs at most \(O(n^3)\) operations if needed. The same holds for deletion of any one vertex by cyclically rotating the vertex indexing. No analogous uniqueness or polynomial completion for several new vertices simultaneously is asserted.

By Stirling's formula,
\[
\log M!= n^2\log n+O(n^2),\qquad
\sum_{j=1}^{n-1}\log j!=\tfrac12 n^2\log n+O(n^2).
\tag{9}
\]
For example the second sum equals \(\sum_{k=1}^{n-1}(n-k)\log k\). Replacing \(\log k\) by \(\log n+\log(k/n)\) gives the main term \(M\log n\), with \(O(n^2)\) error by monotone integral comparison for \(|\log(k/n)|\). This proves the upper half of (2).

## 4. Matching lower bound, credited to He

He [3, §2] already proved the matching-order lower bound as follows. Order all edges by decreasing sum \(i+j\), freely permuting edges with any fixed equal sum. The three sums in a triangle \(i<j<k\) are strictly ordered \(j+k>i+k>i+j\), yielding a cyclic rotation of (1). With \(d_s\) the number of edges of sum \(s\), this gives \(|X_n|\ge\prod_s d_s!\). There are at most \(2n-3\) possible sums and \(\sum_s d_s=M\). By \(\log d!\ge d\log d-d\) (using \(0\log0=0\)) and convexity,
\[
\log |X_n|\ge M\log(M/(2n-3))-M
=\tfrac12 n^2\log n-O(n^2).
\]
Together with (3), this proves (2). This lower bound and its construction are explicitly prior, not part of our novelty claim.

For an independent structural comparison, the following balanced-grid construction also yields the matching order. Split the circle consecutively into two blocks \(A=\{1,\dots,a\}\), \(B=\{a+1,\dots,n\}\), of sizes \(a=\lfloor n/2\rfloor\), \(b=\lceil n/2\rceil\). First list all edges inside \(A\) in the order of a cyclic labeling of that block; then those inside \(B\) likewise. Finally list the \(ab\) cross edges in any linear extension of the rectangular grid order in which both endpoint indices decrease along rows and columns. Concretely for \(i<i'\) in \(A\) and \(j<j'\) in \(B\), require
\[
(i'j)\text{ before }(ij),\qquad
(ij')\text{ before }(ij).
\]
All triangles internal to one block are valid by construction. If two triangle vertices \(i<i'\) are in \(A\) and the third \(j\) lies in \(B\), the prescribed triangle order is \((ii'),(i'j),(ij)\), exactly the listed order because the internal edge comes first and the cross indices decrease. If a triangle has one vertex \(i\in A\) and two vertices \(j<j'\) in \(B\), the order \((jj'),(ij'),(ij)\) is a cyclic rotation of (1), again exactly the listed order. This proves validity for every triangle. The construction is injective in all three input orderings, since their edges are disjoint sets and their lists can be read separately.

Write \(G(a,b)\) for the number of linear extensions of the \(a\)-by-\(b\) rectangular grid poset. This is the standard rectangular standard Young tableau count, with the same ordering up to reversing both coordinate axes. By the classical hook-length formula [2],
\[
G(a,b)=\frac{(ab)!}{\prod_{i=1}^a\prod_{j=1}^b (a+b+1-i-j)}.
\tag{10}
\]
Thus
\[
|X_n|\ge |X_a||X_b|\,G(a,b).
\tag{11}
\]
Every hook is at most \(a+b=n\); and \((ab)!\ge(ab/e)^{ab}\). For the balanced split with \(n\ge2\), \(ab\ge n^2/8\). Hence
\[
\log G(a,b)\ge ab\log n-c_0ab
\tag{12}
\]
for a fixed absolute constant \(c_0\).

Apply (11) recursively to both blocks until singletons. At a split of a block of size \(s\), write \(a_s,b_s\) for its child sizes. The sums of the products \(a_sb_s\) over all split nodes equal \(\binom n2=M\), since every unordered pair of original vertices is separated at exactly one node. Summing (12) gives
\[
\log |X_n|
\ge M\log n-
  \sum_{\text{split nodes }v} a_{s(v)}b_{s(v)}\log(n/s(v))
  -c_0 M .
\tag{13}
\]
At depth \(d\) the nonempty block sizes are between \(\lfloor n/2^d\rfloor\) and \(\lceil n/2^d\rceil\), by the balanced recursive split. For \(2^d\le n\), each nonempty block size is at least \(n/2^{d+1}\); maximum size is at most \(2n/2^d\). Hence \(\log(n/s(v))\le(d+1)\log2\), and
\[
\sum_{v\text{ at depth }d}a_{s(v)}b_{s(v)}
\le \tfrac14\sum_{v\text{ at depth }d}s(v)^2
\le n^2/(2^{d+1}).
\]
There are no split nodes after \(2^d>n\). The weighted error in (13) is therefore \(O(n^2\sum_{d\ge0}(d+1)2^{-d})=O(n^2)\). Since \(M\log n=\tfrac12 n^2\log n+O(n\log n)\), this proves the lower half of (2).

## 5. Earlier exact enumeration and completion

He [3, Theorems 2.1 and 3.1] solves the prior exact counting and absolute partial-rank completion question by a subset recurrence. The state is the set of used edges. If exactly one edge of a triangle has been used, its second edge must be its cyclic successor in (1); otherwise an append creates no new first-two test. Once the first two edges occur in a valid order, the third imposes no new constraint. This determines legal transitions from a used-edge set independently of the past order. The source computes \(4,218,480\) at \(n=6\), correcting the original tentative count by 120, and \(29,491,019,922\) at \(n=7\). It also treats relative comparisons and proves a counterexample to connectivity under the stated linear moves. We make no novelty claim for these results. Our independent exact implementation of the recurrence reproduces both published counts, but is not needed for the upper asymptotic or its proof. The same checker, WilliamsCyclicCutAssignmentExactChecks.py, compares the new greedy assignment to brute permutation enumeration on all \(4,126\) arbitrary pair-cut systems with at most four marks, representing each cut by its preceding mark. It passes every case, finding respectively 1, 2, 18 and 1056 feasible cut systems for \(m=1,2,3,4\) out of 1, 2, 27 and 4096. This is a finite exact diagnostic, not part of the proof.

The new finite extension uniqueness in Section 3 and polynomial-time algorithm in Lemma 4 are stronger than general exponential count computability for the one-vertex extension case. He [3, §3] gives polynomial completion when the unassigned edges form a matching, or when their graph is triangle-free and all vacant labels form a single interval. An unassigned star is triangle-free, but here its vacant labels may occur at arbitrary scattered ranks, so that cited interval special case does not subsume our new algorithm.

## 6. References and scope

[1] Nathan Williams, *The Full Twist*, in open problem session collected by Guillaume Chapuy, *Enumerative Combinatorics*, Oberwolfach Report 2/2026, printed pp. 144–145, actual source https://ems.press/content/serial-article-files/53596#page=64 . Questions (1) and (2) are enumeration/asymptotics and completion of partial cyclic labelings. The exact mathematical model matches (1) (and the reproduced small values), not an independently imposed braid-equivalence model.

[2] J. S. Frame, G. de B. Robinson and R. M. Thrall, *The hook graphs of the symmetric group*, Canadian J. Math. 6 (1954), 316–324. The classical hook-length formula is used only for the lower bound; no claim of a new tableau enumeration.

[3] Zixuan He, *Cyclic edge labels: enumeration, completion and local moves*, WRS-P003339 v1, actual manuscript https://worldresearchstate.com/research/papers/WRS-P003339/v/1/paper.pdf . Actual §2 Theorem 2.1 gives the exact subset enumeration, values and correction stated above, and the end of §2 gives the product lower bound and the Hölder upper bound \(P_n\le P_k^{\binom n2/\binom k2}\) for \(n\ge k\ge3\). These estimates do not state an asymptotic equivalent; the matching-order lower estimate is immediate and explicitly prior. The actual §3 Theorem 3.1 gives the exact completion algorithm and special cases, and §4 Theorem 4.1 gives disconnectedness of the linear-move graph at \(n=6\). This exact source was inspected in full, and all those overlapping results are credited. Our new result is the sharp asymptotic upper estimate and the general arbitrary-cut rigidity lemma, neither of which is contained in those results.

The actual related Williams and collaborators' recent work on pure-braid and noncrossing combinatorics, including arXiv:2608.06225, concerns the neighboring braid/reflection formulation and is distinct from the particular counting argument above. The new scope is the sharp logarithmic asymptotic upper bound and polynomial-time pair-cut rigidity and one-vertex completion for scattered vacant ranks, not the prior exact finite recurrence or lower bound. No claim of the multiplicative asymptotic prefactor, a limit for the second-order \(O(n^2)\) term, polynomial-time counting, connectivity of local moves, or equivalence with a pure-braid language is made. Independent mathematical reviews by the director and two separate reviewers passed the entire proof and the polynomial-time extension delta. The exact finite diagnostic passed. The primary He manuscript was located and credited after raw WRS semantic screening (14,045 entries); AIRR screening (5,212 records), broad own-repository searches, current exact queries, and EulerSolve checks identified no matching sharp upper estimate or arbitrary-cut polynomial assignment theorem beyond that explicitly credited prior. This is a scoped comparison, not an exhaustive historical priority assertion.
