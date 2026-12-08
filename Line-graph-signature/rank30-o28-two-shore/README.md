# Rank 30: ordinary order 28, two exposed ordinary vertices among three

**Scope.** Let $K$ be connected simple bridgeless cubic of ordinary order 28 and girth at least six. Subdivide fifteen distinct links once to obtain $U$ of girth at least seven. Start with the [marked-incidence pseudoforest matching](../rank30-reduction/README.md#triangle-free-orders-at-least-30) and augment to a maximum matching that preserves its covered vertices. If this maximum leaves exactly three vertices exposed, of which exactly two are ordinary, then $U$ has a fourteen-edge acyclic matching. Other exposure cases are not concluded by this packet.

Delete the two exposed ordinary vertices $x,y$ and one exposed unit, contract the twenty matched pairs, and call the resulting graph $Q$. Every remaining matched pair contains an ordinary vertex; $Q$ is simple triangle-free and subquartic. The erased unit deletes a marked seed link within a cyclic marked component whose ordinary vertices are all retained and which has a surviving alternate pseudoforest path. Hence the components agree with those of $K-\{x,y\}$. There are at most two: three ordinary components would each need at least two crossing edges and consume the entire budget of six; each would be a [two-port shore of order at least fourteen](../rank22-final-transfers/README.md#ordinary-girth-at-least-six-a-short-shore-is-impossible), impossible on 26 remaining ordinary vertices.

For connected $Q$, the [Shi–Xu bound](https://archive.ymsc.tsinghua.edu.cn/pacm_download/138/9019-Shi_et_al-2017-Journal_of_Graph_Theory.pdf) directly gives an induced forest of order at least fourteen. For two components it gives total $245/19$. If one component is a tree, retain every vertex of that component instead, improving the sum by at least $4/19$ and again giving at least fourteen by integrality. Each selected quotient vertex expands to its matched pair.

## Two cyclic shores

Both ordinary shores are cyclic. Their cut sizes $\delta_i$ are between two and four, and their sum is at most six. A cyclic ordinary shore of girth at least six and cut size $\delta\in\{2,3,4\}$ has order at least $16-\delta$, by the [edge-rooted and low-density shore bounds](../rank28-reduction/o24-dense-hall.md). As the two orders sum to 26, the only type pairs $(O_i,\delta_i)$ are $(13,3)+(13,3)$ and $(12,4)+(14,2)$.

On each shore let $m_i$ count the surviving matched units (including surviving units on cut links to $x$ or $y$), and let $q_i$ indicate whether the exposed unit lies on that shore. An exposed unit has both ordinary endpoints retained since exposed vertices are independent. Thus $m_1+m_2=14$, $q_1+q_2=1$, and each $O_i+m_i$ is even. The quotient component counts are
\[
h_i=(O_i+m_i)/2,\qquad e_i=(3O_i-\delta_i)/2-q_i+(m_i-O_i)/2.
\]
Shi–Xu gives $5a_i/19$ with $a_i=O_i+(3m_i+\delta_i)/2+q_i-1$, and $a_1+a_2=49$. Requiring the sum of the two separately rounded lower bounds to be at most 13 yields the following table by the parity and integer ranges $0\le m_i\le14,\ q_i\in\{0,1\}$ (exchange the two identical order-13 shores if necessary).

| First $(O,\delta,m,q)$ | Second $(O,\delta,m,q)$ | Rounded bounds |
|---|---|---|
| $(13,3,1,0)$ | $(13,3,13,1)$ | $4+9$ |
| $(13,3,3,1)$ | $(13,3,11,0)$ | $5+8$ |
| $(12,4,4,0)$ | $(14,2,10,1)$ | $5+8$ |
| $(12,4,14,0)$ | $(14,2,0,1)$ | $9+4$ |

The last row is impossible. The erased unit on the side with no surviving units cannot have any other marked edge at either ordinary endpoint: that edge's retained unit would be matched on this same side, even if its other end were $x$ or $y$. Therefore its marked component is a single edge and its unit was covered by the initial incidence matching, contradicting preservation.

In the first row the low quotient has seven vertices and twelve edges, so some degree is at least four. The vertex and four neighbors induce a star, hence a forest of five. The other quotient contributes nine matched pairs.

In the next two rows the low quotient is connected with eight vertices and twelve edges. If it has a bridge, the two sides have positive Shi–Xu potentials summing to 5. An integral potential on either side is a multiple of 5, so the two cannot both be integers; rounding separately gives at least six. If there is no bridge and a degree-four vertex, it cannot be a cut vertex: deleting it would leave two components, each with two nonadjacent neighbors of the deleted vertex and hence order at least three. They would have orders three and four and could supply at most $2+4$ edges, fewer than the required eight. Deleting a noncut degree-four vertex instead yields a triangle-free connected bicyclic graph with seven vertices. Its cycles have a common vertex: the bicyclic core is a theta, two cycles meeting in one vertex, or two disjoint cycles joined by a path, and the last case needs at least eight vertices. The remaining six form a forest.

The low quotient may therefore be assumed cubic. A connected triangle-free cubic graph on eight vertices is a cube or Wagner graph. To see this, fix one vertex and its three independent neighbors. The remaining four vertices have three internal edges, forming a tree. A star gives the cube by the alternating six-cycle of links between its leaves and the three neighbors. A four-vertex path forces its two middle vertices to use different neighbors of the fixed vertex (otherwise a triangle); this forces all the remaining incidences and gives the Wagner graph.

In the cube, each quotient vertex's three incident edges divide $1+2$ among its matched endpoints since the expansion is subcubic. Its two same-endpoint edges lie together on exactly one of the six face squares. This gives eight same-endpoint incidences across the six squares. A quotient square with at least two such incidences expands to a decorated cycle of length at most six, forbidden. Thus the cube cannot occur.

For the Wagner graph, label vertices by $0,\ldots,7$ on an eight-cycle with the four antipodal chords. Enumerate all $3^8$ ways to choose the singleton incidence in each matched pair. This builds the literal sixteen-vertex expansion, independently of which endpoints are original units. For every edge, breadth-first search after deleting that edge excludes an alternate path of length at most five; exactly 105 split patterns pass, so all have decorated girth at least seven. On each such expansion, the included checker finds twelve vertices inducing a forest with a perfect matching: it tests the forest in the literal expanded graph and reconstructs its matching by leaf pairing. Thus every admissible low component supplies six edges. The other quotient contributes at least eight matched pairs. These matchings are acyclic together since they stay in different components of the surviving induced graph.

```sh
node verify-wagner.js > fresh.ndjson
cmp witnesses.ndjson fresh.ndjson
```

The canonical ledger encodes the split index, twelve-endpoint bit mask and six matched edges for each of the 105 admissible patterns. This checker uses the decorated girth alone, so it does not impose an extra choice of ordinary-versus-unit labels on its positive results.
