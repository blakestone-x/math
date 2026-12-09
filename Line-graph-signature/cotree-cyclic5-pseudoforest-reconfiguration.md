# Ordinary-residual connectivity for arbitrary marked forests and bounded marked unicycles

The reconfiguration lemma below does not require cyclic connectivity or girth. The matching bound following it is unconditional for all marked forests, as well as for up to eight unicyclic marked components.

## Reconfiguring a maximum matching while keeping every unit matched

Let \(K\) be a finite connected ordinary graph with a subset of links marked and subdivided once. Suppose its decorated graph has a maximum matching saturating every subdivision unit. Let \(c\) be the number of unicyclic components of the ordinary marked-link subgraph, including all ordinary vertices in the latter subgraph.

**Lemma.** There is a maximum matching still saturating all units whose ordinary exposed set \(S\) satisfies
\[
 \operatorname{comp}(K-S)\le\max(1,c).
\]
In particular, if the marked links form a forest, the ordinary residual can be chosen connected (unless the residual is empty).

Every marked component is a tree or unicyclic: each of its units is matched to a distinct ordinary endpoint, so it has at most as many links as vertices. In a marked tree on \(q\) vertices there are \(q-1\) units, and any chosen ordinary root can be the unique vertex not assigned a unit. Assign each other vertex to its parent-edge unit. In a unicyclic marked component every ordinary is assigned a unit; orient the unique marked cycle cyclically and assign incident cycle units consistently, then each remaining vertex to its parent-edge unit toward the cycle.

Contract the marked components to a connected multigraph H and omit loops. Let U be its unicyclic vertices and T its free tree vertices. Matchings saturating all units correspond to matchings of \(H[T]\): an ordinary–ordinary matched link uses the uniquely free ordinary root of each of its two tree components, and its endpoints specify those roots. No ordinary pair can cross to a unicyclic component or lie within one tree component. Conversely any matching in \(H[T]\) lifts by choosing the prescribed roots at matched tree vertices and arbitrary roots at unmatched tree vertices. Its decorated size is the number of marks plus its quotient size. Since a full maximum matching saturating all units exists, a maximum matching of \(H[T]\) lifts to a full maximum matching.

If U is empty, choose a maximum matching of H maximizing the size of the largest connected component induced by its covered vertices. If two covered components exist, some uncovered vertex \(x\) is adjacent both to a largest one and to another covered component: follow a shortest path leaving the largest component for any other, using that uncovered vertices are independent. Match \(x\) to a neighbor \(y\) in the latter component and delete \(y\)'s old matching edge \(yz\). The covered component containing the largest one now gains \(x,y\) and loses none of its vertices. This contradiction shows the covered quotient is connected. The assertion about \(x\) follows by taking a shortest path between the largest covered component and the union of the other covered components: all internal vertices are uncovered, and two uncovered vertices cannot be adjacent. If there is no matching edge, connectedness of H implies it is a singleton; choose a leaf root in the sole marked tree directly.

If U is nonempty, view every vertex of U as permanently covered and choose a maximum matching of \(H[T]\) maximizing the number of all covered quotient vertices lying in induced covered components that contain U. If a covered component has no U, a shortest path between the union of U-containing covered components and the union of U-free covered components gives an uncovered vertex \(x\) adjacent to both, as above. Its neighbor \(y\) in the U-free component is a matched free vertex, and its mate \(z\) is also in that component. Swap \(yz\) for \(xy\). No vertex previously in a U-containing covered component loses coverage; at least \(x,y\) are newly counted. This contradicts maximality. Thus every covered component contains a vertex of U.

Lift the matching from either case. If every quotient vertex is covered, there is no exposed ordinary, and the residual is all of K. Otherwise, all covered quotient vertices lift to connected, entirely retained ordinary marked components, and their adjacencies lift. An uncovered tree vertex with only one ordinary simply disappears. In every larger uncovered tree choose the exposed root as a leaf different from an ordinary owner of an external edge. Such a leaf exists because the tree has two leaves and its quotient vertex, unless it is all of H, has an external edge. Since uncovered free quotient vertices are independent, that external edge leads to a covered marked component. The remaining vertices of the uncovered tree are connected and attach to a covered block. A sole tree filling all H leaves a connected tree after deleting a leaf (or the empty residual in the single-ordinary case). This proves the inequality.

**Corollary.** For simple connected bridgeless cubic \(K\) of girth at least six that is cyclically five-edge-connected, at arbitrary even represented rank \(r=1+|K|/2+R\), zero excess and at most eight marked unicyclic components guarantee at least \(r/2-1\) acyclic matching edges. In particular this covers all marked forests without a bound on the number or order of marked trees, on the number of exposed ordinaries, or on the original residual. 

## Proof of the cyclic-five matching bound

Use the matching from the lemma, exposing \(t\) ordinaries \(S\) and no units. Then \(S\) is independent in K: an ordinary edge between its vertices would augment, and if that link were subdivided neither endpoint could saturate its unit. Put \(J=K-S\), \(c_J=\operatorname{comp}(J)\), and \(O=|K|\); hence \(m_J-n_J=O/2-2t\).

For an ordinary cotree maximizing deletion \(X\), with \(k\) components and \(p\) odd-rank components of \(J-X\), write \(F=k+p-|X|\). [Nebeský's formula](https://dml.cz/handle/10338.dmlcz/101776) and [adjacent cotree pairing](https://arxiv.org/pdf/2309.11606#page=11) give an ordinary feedback vertex set of size at most \((m_J-n_J+F)/2\). Delete the matched pairs touching these vertices; their number is no greater. Together with deleting S, the remaining decorated graph is a subgraph of a subdivided ordinary forest, with possible pendant unit vertices. The surviving matching is acyclic and has size at least
\[
 \frac{O+R-t}{2}-\frac{O/2-2t+F}{2}
 =\frac{r-1+t-F}{2}.
\]
Thus \(F\le t+1\) suffices. In fact \(F\equiv O/2\equiv t+1\pmod2\) at even \(r\): for the first congruence use \(p\equiv m_J-|X|-n_J+k\), and for the second use \(O+R\equiv t\) and \(1+O/2+R\equiv0\).

For each cotree part i, let \(b_i\) be its ambient K-cut, \(p_i\) its rank parity, and \(\ell_i\) the number of erased links internal to it. Counting cut incidences gives
\[
 2F=3t+\sum_i(2+2p_i-b_i-2\ell_i).
\]
If \(t\ge3\), any odd part is cyclic and its complement contains at least three vertices. Cyclic five-edge-connectivity forces its cut to be at least five: otherwise the complement would be a forest of cut at most four, and a nonempty forest with \(v\) vertices and \(c\) components has cut \(v+2c\), so at most two vertices. Thus the odd summands are at most \(-1\); even summands are at most zero. Therefore \(2F\le3t-p\). Deleting \(|X|\) edges adds at most \(|X|\) components, so also \(F\le c_J+p\). Together \(3F\le3t+c_J\le3t+8\), and parity gives \(F\le t+1\).

If \(t\le2\), argue only in a putative \(F>t+1\). A whole-K part can occur only at \(t=0\), when K has even ordinary rank and its score is at most one, so all the parts are proper. A positive summand must be odd with cut at most three; its complement is a nonempty forest and hence is a singleton, with cut three. At most one part can have a singleton complement, since K has more than two vertices. So \(2F\le3t+1\), contradicting \(F>t+1\) at \(t=0,1,2\). This finishes the corollary.

**Inductive use.** In an arbitrary-rank induction with the constructive lower-rank theorem already available, the known marked-adjacency transfer handles any adjacent marks here: cyclic five-edge-connectivity excludes ordinary two-cuts, since a two-cut in a cubic bridgeless graph has both shores cyclic. The theorem above itself does not rely on that transfer or on any lower-rank result.
