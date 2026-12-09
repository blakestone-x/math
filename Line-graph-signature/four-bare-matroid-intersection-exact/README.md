# An exact polynomial test for the four-bare matching dichotomy

Let \(K\) be a finite simple connected bridgeless cubic graph on \(O\) originals. Subdivide each marked link once and leave exactly four links bare; call the result \(U\). An acyclic matching means that **all** matched endpoints induce a forest. Then
\[
 \alpha_{\rm ac}(U)\in\{O-3,O-2\}.
\]
There is a polynomial-time constructive test deciding which value holds, using at most \(\binom O2+4O\) graphic matroid-intersection instances. This is an exact per-graph criterion, not a structural classification of the bare-link patterns or a new scalar signature theorem. The [doubled-tree obstruction](../doubled-tree-bare-quotient-exact/README.md) supplies an infinite class taking the smaller value.

## 1. A fixed exposure and bare matching test

The following reduction works with any number of bare links. Fix a set \(X\) of originals to be exposed, set \(Y=V(K)\setminus X\), and fix a matching \(F\) of bare edges with endpoints in \(Y\). Its endpoint set is \(D\), and write \(B_Y\) for **all** bare links with both ends in \(Y\), not just \(F\). If \(B_Y\) is not a forest, reject this pattern immediately: all originals in \(Y\) must be selected.

The common ground set \(E_X\) consists of marked links with at least one endpoint in \(Y\). A marked link with both endpoints in \(X\) is discarded because its subdivision vertex would have no possible matched original. Call a ground-set edge *internal* if both endpoints lie in \(Y\), and *pendant* if exactly one does.

Define two graphic matroids on \(E_X\):
1. On \(Y\cup\{\star\}\), keep each internal marked edge, and represent each pendant marked edge by its own edge from its retained endpoint to \(\star\). Add the auxiliary star edges \(\star d\) for all \(d\in D\) and **contract them**, keeping loops and parallel edges where they arise. The graphic matroid of this contracted graph, on the remaining labeled ground-set edges, is \(M_1\).
2. On \(Y\), contract the fixed bare forest \(B_Y\), and keep the induced internal marked edges (possibly loops and parallels). Represent each pendant ground-set edge independently as a fresh disjoint two-vertex, one-edge component, so each pendant is a free coloop. The resulting graphic matroid is \(M_2\).

**Pattern criterion.** There is an acyclic matching exposing precisely \(X\) among originals and having exactly \(F\) as its matched bare links if and only if \(M_1,M_2\) have a common independent set of size
\[
 |Y|-|D|=O-|X|-2|F|.
\tag{1}
\]
The selected ground-set edges specify exactly the selected subdivision vertices.

## 2. Why the two matroids are exact

First take a matching realizing the pattern and select its corresponding marked links. Consider a component of the graph on \(Y\) using only the selected *internal* marked links. Suppressing their degree-two units shows that it is a tree (an isolated retained original is allowed). If this component has \(k\) originals, then it has exactly \(k-1\) selected internal units. Let \(d\) count its fixed bare-match endpoints from \(D\), and let \(p\) count its selected pendant units. No unit can match to an original in a different component. Exactly \(k-d\) originals must be matched to units, so
\[
 (k-1)+p=k-d,
 \qquad d+p=1.
\]
In particular each marked tree component has exactly one connection to \(\star\) in the auxiliary graph: either its unique selected pendant unit, or the auxiliary edge from its unique fixed bare-match terminal. Combining the marked tree components by that rule gives a spanning tree on \(Y\cup\{\star\}\) which contains every forced star edge. Contracting the forced star gives independence in \(M_1\) and exactly the size in (1).

In the actual induced graph, selected pendant units are leaves; selected internal units subdivide retained edges on \(Y\), and all \(B_Y\) appears. Thus acyclicity is equivalent to the selected internal marked edges forming a forest **together** with \(B_Y\). Contracting the latter (already a forest) gives independence in \(M_2\); pendant edges need no cycle restriction.

Conversely take a common independent set of size (1). The graph of \(M_1\) has \(|Y|+1-|D|\) vertices, so that many minus one forest edges form a spanning tree. Uncontract the auxiliary star; its full preimage together with the selected edges is a spanning tree on \(Y\cup\{\star\}\). Removing \(\star\) yields internal marked trees, each containing exactly one root connection. If the root connection is a fixed auxiliary edge, its endpoint is already matched by \(F\). If it is a pendant edge, match its unit to the corresponding root. For every nonroot original, match it to the subdivision unit on the edge to its parent. This matches every original of \(Y\) once and uses exactly the prescribed units and bare matches. Independence in \(M_2\) proves that their original induced graph is acyclic. This proves both directions, including all degree-two root cases and the case of parallel modeled edges.

## 3. Equivalent simpler graphic–partition criterion

For the same pattern \((X,F)\), write \(A=Y\setminus D\). After rejecting cyclic \(B_Y\), contract that fixed forest. For every marked link \(uv\) and every eligible assignment of its unit to an original \(u\in A\), introduce a candidate edge of color \(u\). If \(v\in Y\), represent the candidate by the suppressed edge between their contracted vertices. If \(v\in X\), join the contracted vertex of \(u\) to a fresh leaf dedicated to the subdivision unit on \(uv\). No marked unit with both ends exposed gives any candidate. The graphic matroid is the forest matroid on these edges; intersect it with the partition matroid allowing at most one edge of each color.

A common independent set of size \(|A|\) uses every color exactly once. If both endpoints could match a given internal unit, the two candidates are parallel copies of the same suppressed edge, so a graphic forest cannot choose both; if the copies are loops it cannot choose either. Pendant candidates belong to just one color and are never duplicated. Thus the chosen edges really do encode distinct units matched once, every eligible original once, and the fixed bare matches in \(F\). Expanding selected internal units and undoing the forest contraction gives exactly the selected induced forest. Conversely any realizing acyclic matching gives this rainbow independent set. This criterion is interchangeable with the two-graphic test above.

There is a direct Rado–Hall form. For \(S\subseteq A\), let \(I(S)\) be the internal marked links with at least one endpoint in \(S\), and \(P(S)\) the marked links from \(S\) to \(X\). Write \(r_{\rm gr}\) for graphic rank on \(Y\) (number of vertices minus number of spanning components). The rank of the union of all candidates in colors \(S\) is
\[
 r_{\rm gr}\bigl(B_Y\cup I(S)\bigr)-|B_Y|+|P(S)|.
\tag{2}
\]
Indeed parallel copies do not raise the rank, contraction of the fixed forest subtracts \(|B_Y|\), and each pendant adds one. The rainbow forest exists exactly when (2) is at least \(|S|\) for every \(S\subseteq A\). To see sufficiency from matroid intersection, for any set of candidate edges \(Q\) consider the colors all of whose edges belong to \(Q\). The partition rank outside \(Q\) is \(|A|\) minus the number of such colors, and the graphic rank of \(Q\) is at least that number by (2). Necessity follows by restricting a rainbow forest to any chosen subset of colors.

## 4. Applying it to four bare edges

For a matching of size \(M>0\) with \(b\) matched bare links, the selected originals number \(M+b\) and selected units number \(M-b\). If \(s\) is the total number of bare links, the subdivided graph has \(3O-s\) edges. The degree sum over unselected vertices is \(3(O-M-b)+2(R-M+b)\), where \(R=3O/2-s\). The induced selected forest therefore has at least \(5M+b-3O+s\) edges and at most \(2M-1\) edges. Consequently
\[
 3M+b\le3O-s-1 .
\tag{3}
\]
For \(s=4\), (3) gives \(M\le O-2\), and if equality holds, \(b\le1\). A witness to the larger value therefore has precisely one of these patterns:
* two exposed originals and no matched bare edge;
* one exposed original and one matched bare edge not incident to it.

There are at most \(\binom O2+4O\) choices. Each is decided exactly by (1). In particular one may apply [Edmonds's polynomial matroid intersection algorithm](https://www.sciencedirect.com/science/article/pii/S0167506008708173) to the two explicitly constructed graphic matroids. Their independence and rank oracles are just graph connectivity and forest tests. Equivalently, Edmonds's rank criterion says that (1) holds exactly when
\[
 r_1(S)+r_2(E_X\setminus S)\ge |Y|-|D|
 \quad\text{for every }S\subseteq E_X,
\]
where \(r_1,r_2\) are the two graphic ranks. The algorithm also recovers the matching by the tree lifting rule above.

For the unconditional lower value, temporarily subdivide one of the four bare links, leaving three bare ones. The [exact three-bare theorem](../three-bare-edges-exact/README.md) gives \(O-2\) acyclic pairs. Suppressing the new unit can lose at most one: if selected, discard its matching edge, leaving its matched original unselected; if not selected, the only potential new induced adjacency is the restored original link. If that adjacency creates a cycle, discard the matching edge incident to one of its ends. Thus \(U\) has at least \(O-3\) pairs. Failure of every tested pattern forces precisely that value. No sharper odd constructive assumption enters the decision criterion.

## Bounded exact audit

The separate [verifier](verify.py) implements both matroid tests by augmenting paths and independently checks the maximum by brute force over retained endpoint sets, testing induced forests and forced leaf matching. On all bridgeless simple cubic cores of orders 4, 6 and 8, it checks all 2,742 four-bare markings and finds agreement of both matroid criteria with the exhaustive maximum. All these smaller cases attain \(O-2\). It also independently checks the order-12 doubled-tree example (exact maximum 9, target 10 rejected) and the order-10 doubled-tree example (exact maximum 7, target 8 rejected). The latter is minimum ordinary order for a four-bare failure, since the exhaustive smaller-order cases all attain the larger value. The order-bounded audit is not used in the all-order criterion.
