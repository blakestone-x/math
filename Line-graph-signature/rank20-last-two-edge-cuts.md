# Closing the last rank-20 two-edge-cut cases by a temporary path

An acyclic matching is a matching whose endpoints induce a forest. We use [Fürst–Rautenbach, Theorem 2](https://arxiv.org/pdf/1710.10076): a connected simple subcubic graph with at least seven vertices has an acyclic matching of size at least the ceiling of one fourth its order. The three exceptional component types in the full theorem have at most six vertices.

## A two-cut lemma

Let $G$ be simple, connected, bridgeless and subcubic. Suppose its vertex set is divided into connected shores $A,B$ of orders at least 16 and 15, respectively, with just two crossing edges $a_1b_1,a_2b_2$. Assume the two terminal vertices on each shore are distinct. Then $G$ has an acyclic matching of size at least nine.

First note two facts on shore $B$.

1. For either crossing terminal $b_i$, the graph $B-b_i$ is connected. The vertex $b_i$ has at most two neighbors in $B$. If deleting it disconnects $B$, exactly two components each have a single edge to $b_i$. At most one also contains the other crossing terminal $b_j$. The component without $b_j$ would therefore have a bridge in $G$, which is impossible.
2. If $b_i$ has two neighbors $p,q$ in $B$, one of them is not a cutvertex of $J=B-b_i$. Indeed each has degree at most two in $J$. If $p$ were a cutvertex, each of the two components of $J-p$ would have only one edge to $p$ and would need some other exit in $G$. The only available additional attachments are through $q$ to $b_i$ and through $b_j$ to $A$. Thus $q$ and $b_j$ would lie in different components (and no coincidences among these vertices could permit such a cut). Every $q$–$b_j$ path in $J$ would pass through $p$. If $q$ were a cutvertex as well, every $p$–$b_j$ path would pass through $q$, contradicting the suffix after $p$ of a simple $q$–$b_j$ path. So we may delete $b_i$ and one of its two interior neighbors while leaving $B$ connected.

In $A$ add a new vertex $z$ and edges $a_1z,za_2$. This is connected, simple, and subcubic, of order at least 17. Obtain an acyclic matching of size at least five. If $z$ is unmatched, the same matching works in $A$; delete $b_1$ from $B$ and take a matching of size at least four there. There is at most one cross edge in the union of the induced endpoint forests, so the combined matching is acyclic.

Otherwise $z$ is matched to $a_i$. Replace $za_i$ by the true crossing $a_ib_i$. Use a matching of size at least four in $B-b_i$ if $b_i$ has just one neighbor in $B$, or in $B-\{b_i,w\}$ with the removable neighbor $w$ from fact 2 otherwise. These graphs have order at least 13. Reinserting $b_i$ as a selected endpoint contributes at most one edge to the selected forest inside $B$, so the $B$ part is still acyclic. Inside $A$, the selected set is unchanged from the auxiliary matching except for removing $z$. There cannot be a selected path from $a_i$ to the other port $a_j$ within $A$: if $a_j$ is selected, that path together with the two edges to the selected $z$ would have been a cycle in the auxiliary graph. Consequently no cycle can cross between $A$ and $B$, since such a cycle would need both crossing edges and a path between the two selected terminals in $A$. The combined gain is at least five plus four.

We also use the elementary variant for shore orders at least 17 and 14: delete one terminal from the smaller shore using fact 1. The same matching bound is five on the larger shore and four on the smaller remainder, with at most one cross edge between them.

## Apply the lemma

A two-edge cut of a bridgeless simple cubic seed has two connected shores of even order at least four. The two inside endpoints on either shore are distinct; otherwise the third edge at the shared endpoint would be a bridge. If a cut link is subdivided, its single unit may be allocated to either adjacent shore as an extra leaf. This preserves connectivity and gives two actual crossing edges with distinct terminal vertices, so the lemma applies to the subdivided graph itself.

At ordinary order 24 there are seven marks. At ordinary order 26 there are six. The previous [two-port transfers](rank-eighteen-port-refinement.md#two-edge-cuts), [eight-side certificate](../notes/Fathom-proof-batch-2026-12-08-376utc.md), [ten-side cap five](rank20-o22-cap5/README.md), and [twelve-side cap two](rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) eliminate the cuts below except for the listed allocations. Each earlier transfer uses a rank drop of two and a one-edge gain from the complete rank-18 unit witness. In particular every cut with a smaller shore of order 4, 6, or 8 is covered. Values $(s_A,s_B,c)$ count marks internal to the two named ordinary shores and on the cut links.

| Ordinary order | Shore sizes | Allocations not covered by those caps | Subdivided shore sizes after allocating crossing units |
|:--|:--|:--|:--|
| 24 | 10+14 | $(6,1,0),(6,0,1),(7,0,0)$ | $16+15,\ 16+15,\ 17+14$ |
| 24 | 12+12 | $(3,4,0),(3,3,1)$, up to symmetry | $15+16,\ 15+16$ |
| 26 | 10+16 | $(6,0,0)$ | $16+16$ |
| 26 | 12+14 | $s_A=3,4,5,6$ and $s_B+c=6-s_A$ | $15+17,\ 16+16,\ 17+15,\ 18+14$ (put all crossing units in the 14-side) |

For 12+12 at order 24, either shore with at most two internal marks falls to its cap, so the two allocations shown exhaust the remainder. At order 26, the same cap on the 12-side leaves exactly the four values shown. Every table entry is covered by the temporary-path lemma or its single-deletion variant. This completes all two-edge-cut cases at both orders. No additional exact cap-three or cap-six catalogue is required.
