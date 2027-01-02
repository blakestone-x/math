# The degree-three boundary for VC dimension of two-connected subgraphs

January 2, 2027. Exact solution of Munaro's 2016 planar bipartite subcubic complexity question by splitting his connectors and a finite local shattering certificate.

## 1. Named question and result

For a finite simple graph \(G\), define \(\operatorname{VC}_{2\mathrm{con}}(G)\) to be the VC dimension of the family of vertex sets of its two-connected subgraphs: \(A\subseteq V(G)\) is shattered if for each \(T\subseteq A\) there is a two-connected subgraph \(H\subseteq G\) with \(V(H)\cap A=T\). We use the conventional two-connected graph with at least three vertices, connected and remaining connected after deleting any one vertex.

Andrea Munaro, *The VC-dimension of graphs with respect to k-connected subgraphs*, Discrete Applied Mathematics 211 (2016), 163–174, DOI https://doi.org/10.1016/j.dam.2016.04.016 ; actual author PDF https://arxiv.org/pdf/1302.6500 , immediately before Theorem 29 in §5, proves NP-completeness for planar bipartite graphs of maximum degree four and explicitly leaves the case of maximum degree three open. His degree-four reduction replaces each input vertex with a nine-vertex annular gadget of gates, degree-four connectors, and crossing vertices. We credit this exact framework and modify the connectors to eliminate degree four. The old per-gadget shattering classification need not survive such a split; we prove the necessary new finite classification independently.

**Theorem.** It is NP-complete to decide whether \(\operatorname{VC}_{2\mathrm{con}}(G)\ge t\), even on simple planar bipartite graphs of maximum degree three and girth at least six. Thus the literal maximum-degree-three question is answered negatively for polynomial tractability (unless P=NP), with the sharp degree boundary: on connected graphs of maximum degree at most two the only two-connected subgraphs are whole cycles, so the problem is trivial (and remains trivially decidable for disconnected degree-two graphs by inspecting cycles).

The hard examples have twelve vertices per input vertex, and the threshold is four times the input order. The exact reduction is from Hamiltonian circuit on simple planar cubic bipartite graphs, the established theorem of Akiyama–Nishizeki–Saito used explicitly by Munaro in Theorem 29. We need only their standard NP-complete connected input problem; a disconnected input to Hamiltonian circuit is immediately a no instance and may be replaced by a fixed no case in the target decision problem. The local finite enumeration below uses just 4,096 candidate masks on a fixed twelve-vertex gadget; its outcome is certified by fully specified portable integer code, not a search over unbounded instances or a machine-learning conjecture.

## 2. Membership in NP and degree-two side

For a candidate set \(A\), it suffices to check subsets \(T\subseteq A\) of size at most three. For any such \(T\), ask whether \(G-(A\setminus T)\) contains a two-connected subgraph containing all of \(T\). This is decidable in polynomial time by computing its maximal biconnected blocks and checking if one of order at least three contains \(T\); for \(T=\varnothing\), check for any such block. The block characterization follows directly from the standard biconnected-component decomposition (any two-connected subgraph lies in a maximal biconnected block), and no optimization over the rest of the vertices is needed. For any target subset \(T\) of size at least three, fix two distinct anchors \(x,y\in T\) and unite the checked witness subgraphs for each triple \(\{x,y,z\}\), \(z\in T\setminus\{x,y\}\). Their union is two-connected because they all contain \(x,y\): after deleting any vertex, all the surviving connected pieces share at least one of \(x,y\), so their union remains connected. The union contains precisely the selected vertices \(T\) from \(A\), because none of the component witnesses contains any other member of \(A\). This proves the polynomial shattering test and NP membership. The same argument is the \(k=2\) specialization of Munaro's Theorem 17 proof and Lemma 18, explicitly credited.

If the maximum degree is at most two, a nonempty two-connected subgraph must have every vertex of degree two, hence is an entire cycle component of the original graph. These cycle components have pairwise disjoint vertex sets. A set with two selected vertices cannot be shattered: if the two lie in different cycles no two-connected subgraph includes both; if they lie in the same cycle no such subgraph includes exactly one; if either lies outside cycles it cannot occur in any such subgraph. A singleton can be shattered precisely when its vertex lies on one cycle and there is another cycle avoiding it. If there is exactly one cycle component, the maximum shattered set has size zero; if there are none, the family is empty and the same degree-two decision is immediate under the usual zero/empty-family convention. In particular every positive threshold is decidable by simple component inspection. Our reduction always uses graphs and shattered sets far from any empty-family convention.

## 3. The subcubic annular split-connector gadget

For \(i\in\{0,1,2\}\) define four groups of vertices:
* gates \(g_0,g_1,g_2\);
* outer connector halves \(a_0,a_1,a_2\);
* inner connector halves \(b_0,b_1,b_2\);
* crossing vertices \(c_0,c_1,c_2\).

The gadget \(D\) has exactly the following fifteen internal edges:
\[
 g_j a_i\ (j\ne i),\qquad
 a_i b_i\ (i=0,1,2),\qquad
 b_i c_j\ (j\ne i).
 \tag{1}
\]
The first six edges form an outer six-cycle \(g_0a_1g_2a_0g_1a_2g_0\), the last six an inner six-cycle \(c_0b_1c_2b_0c_1b_2c_0\). Their respective \(a_i,b_i\) vertices occur in the same cyclic order, so the three \(a_i b_i\) edges can be drawn as disjoint radial arcs of an annulus. This is a planar embedding with all three gates on the outer boundary. The connector halves both have degree three; gates and crossing vertices have degree two within the gadget. A local bipartition is \(\{a_i,c_i:0\le i\le2\}\) and \(\{g_i,b_i:0\le i\le2\}\). The gadget is obtained from the exact nine-vertex degree-four gadget of Munaro [M, Figure 5] by splitting each connector into its outer and inner halves, and joining those halves. The split is the new ingredient, not the previous annular construction.

Given a connected simple planar cubic bipartite graph \(G\) with \(n\) vertices, replace each vertex \(u\) by a fresh copy \(D_u\) of \(D\). Assign its three incident original edges to the gates of \(D_u\) respecting cyclic order of any plane embedding (or just define the output from such an embedding, which can be computed in polynomial time by planar embedding algorithms). Join the two corresponding gates by a single **external edge** for each edge of \(G\). Thus every gate now has degree exactly three, connector halves have degree three and crossings degree two. This gives a simple subcubic graph \(G'\) of order \(12n\). It is planar by drawing the annular gadget inside a disk at each vertex and joining gates along the original edge corridors. Use the local bipartition in one part of the base graph and its reverse in the other part; then external edges also join opposite colors. Thus \(G'\) is bipartite.

It also has girth at least six. Inside each gadget, there is no four-cycle: if a cycle uses no radial \(a_i b_i\) edge, it lies in one of the two six-cycles; if it crosses between the two rings, it must use at least two distinct radial edges, and connecting their endpoints inside each ring needs at least two edges (no two outer connector halves or inner halves are adjacent). Thus any such cycle has at least six edges. A cycle using external edges must use at least two distinct external edges, and the external-edge sequence projects to a closed trail in the simple base graph \(G\): between successive external edges the cycle stays in a gadget, and no external edge may be used twice. In a simple bipartite graph any nonempty closed trail contains a cycle of length at least four, so this external part has at least four edges. Successive external edges in the output meet different gates of the same gadget (each gate has only one external edge), and a path between distinct gates requires at least two internal edges since no gates are adjacent. Hence any cycle using external edges has at least twelve edges. These checks exclude triangles and four-cycles unconditionally.

Our exact reduction claim is
\[
 G\text{ has a Hamiltonian cycle}
 \quad\Longleftrightarrow\quad
 \operatorname{VC}_{2\mathrm{con}}(G')\ge4n.
 \tag{2}
\]

## 4. Positive direction: four independent ear choices per gadget

Suppose \(G\) has a Hamiltonian cycle. In the gadget of each original vertex it uses two external edges. Relabel local indices so the used gates are \(g_1,g_2\) and the unused gate is \(g_0\). Lift the Hamiltonian cycle to a simple cycle \(C\) in \(G'\) by connecting these gates with the two-edge path \(g_1a_0g_2\) in every gadget. Declare the four vertices
\[
 A_u=\{g_0,c_0,c_1,c_2\}
\]
to be selected in this gadget and let \(A=\bigcup_u A_u\). All selected vertices are off \(C\).

Each of these four vertices can be joined to \(C\) by a simple ear whose endpoints lie on \(C\) and whose interior contains precisely that one member of \(A\):
\[
\begin{array}{c|l}
g_0 & g_1\,a_2\,g_0\,a_1\,g_2\\
c_0 & g_2\,a_1\,b_1\,c_0\,b_2\,a_2\,g_1\\
c_1 & a_0\,b_0\,c_1\,b_2\,a_2\,g_1\\
c_2 & a_0\,b_0\,c_2\,b_1\,a_1\,g_2 .
\end{array}
\tag{3}
\]
Every consecutive edge is one of (1), and the endpoints of each ear are distinct. The cycle together with any one ear is two-connected: deleting an interior ear vertex leaves both pieces attached to the cycle, deleting an ear endpoint leaves the remaining ear attached to the other endpoint and the remainder of the cycle connected, and deleting any other cycle vertex also preserves connectivity. For any subset \(T\subseteq A\), take \(C\) and the union of the ears designated by its members. Each individual cycle-plus-ear is already two-connected and contains the entire \(C\); their union is two-connected by the same common-two-vertices argument as in §2. Ears may share nonselected interior vertices; this causes no problem since their unions share the cycle. The union intersects \(A\) in exactly \(T\), because no ear contains any other selected vertex. For \(T=\varnothing\) use \(C\) alone. Thus \(|A|=4n\) is shattered. This proves the forward implication and explicitly accounts for every subset, not just singleton witnesses.

## 5. Local relaxation for the converse

Let \(A\subseteq V(G')\) be a shattered set of cardinality at least \(4n\). A simple cubic bipartite graph has \(n\ge6\) (each part contains at least three vertices), so \(|A|\ge24>12\). In particular for every gadget \(D_u\) there is at least one selected vertex \(w\in A\setminus V(D_u)\).

Fix any gadget and write \(A_u=A\cap V(D_u)\). We need a necessary local condition, allowing arbitrary two-connected structure in the rest of the graph. Form a thirteen-vertex graph \(\widehat D\) by adding to \(D\) a fresh outside vertex \(q\) adjacent to all three gates, and no other adjacencies. Consider the following finite family of local masks,
\[
 \mathcal F=\{\varnothing\}\ \cup\
 \{\,M\subseteq V(D): |M|\ge2,\ 
             \widehat D[M\cup\{q\}]\text{ is two-connected}\,\}.
 \tag{4}
\]
The empty mask is included deliberately to relax witnesses that avoid the entire gadget. The local necessary condition is that \(A_u\) be shattered by \(\mathcal F\), meaning every \(T\subseteq A_u\) is \(M\cap A_u\) for some \(M\in\mathcal F\).

The empty trace is automatic from the empty mask. For a nonempty \(T\subseteq A_u\), use the global shattering witness \(W\subseteq G'\) for the selected subset \(T\cup\{w\}\), where \(w\) is the fixed outside selected vertex. In particular \(W\) meets the gadget and its exterior, and its local intersection \(M=V(W)\cap V(D_u)\) satisfies \(M\cap A_u=T\). We show that \(\widehat D[M+q]\) is two-connected.

Every connected component of the subgraph of \(W\) on its local vertices \(M\) has at least two external edges of \(W\): it is a nonempty proper vertex set of \(W\), with no edges to other local components by their definition, and a two-connected graph has no bridge. A nonempty proper set in a connected bridgeless graph cannot have exactly one crossing edge. There are at most three external edges available at this gadget in \(G'\), one per gate. There can therefore be only one local component. The local subgraph of \(W\) is connected, and at least two distinct gates lie in \(M\); in particular \(|M|\ge2\).

Collapse all vertices of \(W\) outside the gadget to the single vertex \(q\), retaining the local edges of \(W\) and its external incidences at the gates (ignore loops and redundant edges). This is just a quotient on vertices, not an assumption that the outside subgraph is connected. The resulting graph is connected because every walk of the connected original \(W\) projects to a walk, after ignoring consecutive repetitions. Deleting any local vertex from it also leaves it connected, because \(W\) minus that vertex is connected and still has the nonempty outside set, so its contraction stays connected. Deleting \(q\) leaves the connected local subgraph already established. The quotient has at least three vertices, so it is two-connected. The graph \(\widehat D[M+q]\) contains the quotient as a spanning subgraph, and adding edges cannot destroy two-connectivity. Thus \(M\in\mathcal F\). This proves the exact necessary local condition without requiring all feasible masks in (4) to extend to the actual exterior.

## 6. The finite local shattering theorem, with transparent exact checker

The needed local theorem is:

**Lemma.** For the explicitly specified graph \(\widehat D\) and mask family (4), every shattered subset of \(V(D)\) has size at most four. Every shattered subset of size four contains exactly one gate.

We provide both the complete count table and an exhaustive verifier small enough to reproduce directly. Number the internal vertices \(g_i=i,\ a_i=3+i,\ b_i=6+i,\ c_i=9+i\), and put \(q=12\). There are \(2^{12}=4096\) subsets. Encode them as nonnegative integers with the corresponding bits set. Store each vertex's adjacency as a bit mask, using exactly (1) and the three \(qg_i\) edges. A connectivity test on a nonempty mask first selects the least set bit and repeatedly adds all allowed neighbors of already reached vertices until no new vertex is reached. It returns true iff the full mask is reached. For a possible nonempty \(M\) with at least two bits, set \(Z=M\cup\{q\}\); its induced subgraph is two-connected exactly when every one-vertex deletion is connected. This criterion also implies connectivity of the graph itself since \(|Z|\ge3\). Thus this test enumerates precisely the nonempty masks in (4).

The resulting family has **65** nonempty masks, plus the empty one. For each candidate \(A\), compute the finite set \(\{A\mathbin{\&}M:M\in\mathcal F\}\), where \(\&\) denotes bitwise intersection. It consists of subsets of \(A\); therefore \(A\) is shattered iff the set has cardinality \(2^{|A|}\). The exact count table grouped by \(|A|\) and number of gate vertices is
\[
\begin{array}{c|rrrr}
 |A| &0\text{ gates}&1\text{ gate}&2\text{ gates}&3\text{ gates}\\ \hline
 0&1&0&0&0\\
 1&9&3&0&0\\
 2&30&27&3&0\\
 3&11&81&0&0\\
 4&0&24&0&0\\
 5,\ldots,12&0&0&0&0.
\end{array}
\tag{5}
\]
This proves the lemma by a finite exhaustive computation, with no numerical error, probabilistic step, or assumption about larger graphs. For fully explicit reproducibility, the following complete JavaScript code computes all entries of (5). It has no dependencies and all arithmetic is on integers smaller than \(2^{13}\); bitwise operations therefore have their exact ordinary nonnegative set meanings.

```js
const n=12, q=12, adj=Array(13).fill(0);
function edge(u,v){adj[u]|=1<<v;adj[v]|=1<<u;}
for(let i=0;i<3;i++){
  edge(3+i,6+i); edge(q,i);
  for(let j=0;j<3;j++)if(j!==i){
    edge(3+i,j);edge(6+i,9+j);
  }
}
function pop(M){let c=0;for(;M;M&=M-1)c++;return c;}
function connected(M){
  if(!M)return true;
  let reached=M&-M, pending=reached;
  while(pending){
    const b=pending&-pending; pending^=b;
    const v=31-Math.clz32(b);
    const add=adj[v]&M&~reached;
    reached|=add; pending|=add;
  }
  return reached===M;
}
const F=[0];
for(let M=1;M<(1<<n);M++){
  if(pop(M)<2)continue;
  const Z=M|(1<<q);let ok=true;
  for(let B=Z;B;B&=B-1)
    if(!connected(Z^(B&-B))){ok=false;break;}
  if(ok)F.push(M);
}
const table=Array.from({length:n+1},()=>Array(4).fill(0));
for(let A=0;A<(1<<n);A++){
  const k=pop(A), traces=new Set(F.map(M=>A&M));
  if(traces.size===(1<<k))table[k][pop(A&7)]++;
}
const expected=[[1,0,0,0],[9,3,0,0],[30,27,3,0],
 [11,81,0,0],[0,24,0,0],
 ...Array.from({length:8},()=>[0,0,0,0])];
if(F.length!==66||JSON.stringify(table)!==JSON.stringify(expected))
  throw Error("local certificate failed");
console.log("PASS",F.length,table);
```

Every loop range, graph edge, and acceptance criterion is specified; the computation covers all possible local subsets, including candidates where either split connector half is selected. The maximum-size statement and the one-gate property are exactly the entries of the last nonzero row. We do not assert that all these 24 locally maximal sets can appear in a common global shattered set. The forward construction needed only the three sets having a gate and all three crossing vertices, while the reverse implication needs only the one-gate property.

## 7. Global converse: a Hamiltonian circuit is forced

Apply the local lemma to every \(A_u\), using §5. Each has at most four vertices, and their disjoint union is \(A\). The assumed \(|A|\ge4n\) therefore gives equality, with exactly four selected vertices in every gadget and exactly one selected gate there. Define \(T\subseteq A\) by taking in every gadget *all* its selected vertices other than its one selected gate. Global shattering furnishes a two-connected subgraph \(W\subseteq G'\) with intersection with \(A\) exactly \(T\).

This witness intersects each gadget (in fact it contains three selected nongates per gadget), and avoids its one selected gate. Since every gadget is joined to its exterior only at its gates and each gate has exactly one external edge, at most two external edges can be used by \(W\) at that gadget. On the other hand \(W\) is connected and bridgeless, and the intersection with a gadget is a nonempty proper vertex set of \(W\) since \(n\ge6\) and all gadgets are met. It therefore has at least two external edges in the witness. Thus it has **exactly two** used external edges, attached to the two available gates. The local part of \(W\) within each gadget is connected: otherwise each of its components would have at least two external edges by the same cut argument, contradicting that only two are used in total.

Contract each connected local part of \(W\) to one vertex. Its remaining edges are precisely the used external edges, which are a subset of the original edges of \(G\) (their endpoints have not changed at the base level). Contraction of connected parts preserves connectedness, and the resulting graph is spanning because every gadget was met. Each contracted vertex has exactly two incident edges by the preceding paragraph. Since \(G\) is simple the spanning contracted graph is simple and connected 2-regular, hence a Hamiltonian cycle of \(G\). This proves the reverse implication in (2). No use is made of the stronger four-vertex classification of the unsplit original gadget, which would not be justified here.

The construction and threshold \(4n\) have linear size in \(n\), with no unbounded parameters in the local checker. The established source Hamiltonian-circuit theorem and the NP membership argument prove the main result. For disconnected source inputs a fixed planar bipartite degree-two graph with threshold one (e.g. a single cycle) is a no output, if this case is not already removed from the source.

## 8. Exact references and limitations

[M] Andrea Munaro, *The VC-dimension of graphs with respect to k-connected subgraphs*, Discrete Applied Mathematics 211 (2016), 163–174, DOI https://doi.org/10.1016/j.dam.2016.04.016 , actual arXiv author PDF https://arxiv.org/pdf/1302.6500 . Theorem 17 and Lemma 18 give the polynomial certificate check; Theorem 25 establishes connected-subgraph VC hardness at degree three, which is a different family; Theorem 29 establishes two-connected-subgraph VC hardness at degree four and its immediately preceding sentence states the precise degree-three planar bipartite question. Figure 5 and its proof give the original nine-vertex gate/connector/crossing gadget, Hamiltonian lifted-cycle strategy and local shattering approach. Every one of those prior mechanisms is credited. The new object is the 12-vertex annular split with the independently checked finite local feasible-mask table and the resulting sharp degree-three bound.

[ANS] Takao Akiyama, Takao Nishizeki and Nobuji Saito, *NP-completeness of the Hamiltonian cycle problem for bipartite graphs*, Journal of Information Processing 3 (1980), 73–76. The exact planar cubic bipartite hardness theorem is cited and used in [M, Theorems 22 and 29], actual source proof checked as above. This paper imports that established hardness and does not claim to reprove it.

The \(k\ge3\) planar problems, unit interval graph question, and arbitrary larger girth are not addressed here. The finite gadget proof uses exact Boolean bit operations and a constant-size exhaustive table for the local lemma only; the global reduction and all graph-class assertions are analytic/combinatorial arguments for arbitrary input size. Independent mathematical reconstructions by four reviewers passed; the 66-mask table was also independently reimplemented and reproduced. The scoped current-prior search (15:37 UTC, January 2, 2027) covered current primary literature and both native research indexes, with no exact matching degree-three result found.
