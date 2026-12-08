# Rank 18: conditional reduction and the five lowest simple seed orders

This is a reduction of the unrestricted cyclomatic-number-18 line-graph signature problem, **not** a determination of its maximum. It uses the preceding sharp values through rank 17 and the stronger witness inputs: every connected simple bridgeless subcubic unit graph of fictitious rank 16 or 17 has an acyclic matching of size at least seven. Those prerequisites are proved in the [rank-16](rank-sixteen-exact-max.md) and [rank-17](rank-seventeen-exact-max.md) manuscripts in the preceding review line. The finite ordinary-order-10 and order-12 statements below are themselves independent of the earlier signature values.

**Result.** To prove the conjectured upper bound 9 at cyclomatic number 18, it suffices to find an eight-edge acyclic matching after subdividing any \(17-O/2\) distinct edges exactly once in a connected simple bridgeless cubic seed on \(O\in\{20,22\}\) vertices. The companion port refinement narrows the remaining scope further by cut and local-profile exclusions. The value 9 is already attained.

## Lower bound 9

Use Paone's \(F_8\): start with a pentagon and append eight \(C_4,C_5\) modules by a bridge to \(x_0\) of the new quadrilateral and one from its adjacent vertex \(x_1\) to \(y_0\) of the new pentagon. Use \(y_1\) as the next outgoing port. This gives 77 vertices, 93 edges and line-graph inertia \((51,0,42)\), by [Paone's amplifier, Theorem 6.2](https://aletheia-technologies.it/en/research/unbounded-signature-line-graphs/reader/). Hang a further \(C_4\) by a bridge at that port. The [even-rank construction, Theorem 5.3](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/) shows that this adds line-graph inertia \((2,1,2)\). Thus the final graph has 81 vertices and 98 edges, cyclomatic number 18, and inertia \((53,1,44)\) in positive/zero/negative order. Its signature is 9. The optional `verify_rank18_witness.py` confirms this inertia directly by exact rational congruence.

## Cubic expansions with a non-loop bridge

Let \(C\) be a cubic expansion of the branch kernel of any finite connected simple graph of cycle rank 18. The [acyclic-matching forest lemma](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/forest-bounds.md) gives \(s(L(G))\le17-h\) from a qualifying acyclic matching of size \(h\) in \(C\). In particular synthetic split edges, arbitrary original subdivisions, and arbitrary attached trees are allowed by the lemma.

If there is an even/even bridge split then the two positive ranks sum to 18. They are positive because a cubic bridge side on \(v_i\) vertices has internal degree sum \(3v_i-1\) and hence cyclomatic number \((v_i+1)/2\). By the [separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md), the known smaller sharp ranks give \(s(L(G))\le9\). This applies even when the bridge is synthetic, in which case contraction of the splitting trees yields a one-vertex split with the same side ranks.

Otherwise every bridge split is odd/odd. Assume at least one non-loop bridge, and remove all bridges, obtaining a tree of \(b\) bridge-free blocks. In a block of internal rank \(p\) with \(t\) incident bridge ports, the ranks of the \(t\) outgoing branches are odd and sum to \(18-p\); hence \(p+t\) is even. For each block, the branch toward the far side of a fixed non-loop bridge contains a side of that bridge of odd rank at least three. It cannot have rank one, because rank one on one side of a cubic bridge would make that side the singleton loop leaf. Each other branch has rank at least one. Thus \(p+t\le16\). Each block has at least one bridge port, so \(p+t\ge2\); a rank-zero singleton without a loop would instead have \(t=3\), violating parity.

Complete each block to a cubic graph by attaching a loop leaf at every port. Its rank is \(r=p+t\) and all its bridges are loop-leaf edges. For \(r\le14\) use the previous even-rank loop-only block matching theorems, and for \(r=16\) use the new rank-16 witness theorem: there is a qualifying matching of size at least \((r-2)/2\). A singleton with one old loop has \(r=2\) and needs no matching edge. A nontrivial bridgeless block cannot have a double pair touching a degree-two bridge port unless the other endpoint is also such a port: otherwise the third internal edge at that endpoint would be a bridge in the block. A block consisting of these two degree-two ports with their double pair would have \(p+t=3\) and is excluded. Thus the unit compression of the completed blocks is the same as in the previous proof. None of the matches uses any new artificial loop leaf; the matched edges lift inside their blocks. Combining them preserves an induced forest because an original bridge cannot be on any cycle. Their summed size is at least
\[
\sum_B (p_B+t_B-2)/2=(18+2(b-1)-2b)/2=8.
\]
This covers all expansions with a non-loop bridge. When \(C\) has no bridges there is no such block argument; it is included below.

## Loop-only compression and short chains

Delete loop leaves and retain their degree-two ports; contract every double pair into one degree-two unit. The connected simple bridgeless unit graph \(U\) is subcubic. Its acyclic matchings lift to qualifying acyclic matchings in \(C\), using at most one endpoint of each double pair and no loop vertices. There are \(O\) ordinary degree-three vertices and \(R=17-O/2\) degree-two units in \(U\), and its order is \(17+O/2\). Here the fictitious rank \(r(U)=|V(U)|-c(U)+2\) equals 18.

If \(O=0\), \(U\) is the cycle on 17 vertices; pair sixteen consecutive vertices to find eight matching edges. If \(O\ge24\), the order is at least 29, so [Fürst–Rautenbach, Theorem 2](https://arxiv.org/pdf/1710.10076) gives at least eight acyclic matching edges (none of the three small exceptional components can be present).

Otherwise suppress all degree-two unit chains to a loopless cubic multigraph seed. Record the number of units on each chain. If two consecutive units in a chain can be removed while leaving a simple unit graph, the reduced graph stays connected and bridgeless and its fictitious rank falls to 16. Its guaranteed seven-edge acyclic matching gains one upon restoration: if the reduced edge \(uv\) was matched, replace it by the two outer edges of \(u,x,y,v\); otherwise keep the old matching and add \(xy\). This only replaces an old forest edge by a path or attaches a path at at most one old vertex; when both old endpoints were selected, the old induced adjacency is exactly the one replaced by the path.

If no such pair is removable, single-link bundles have lengths 0 or 1. A doubled bundle can only have lengths \((0,1),(0,2),(1,1)\): lengths at least three permit shortening, and a length-two chain can only be protected from shortening by a zero companion. A triple bundle requires \(O=2\); its total length is at most four (at most one zero, and a length two requires that zero). This contradicts \(R=16\). At \(O>2\) a connected cubic seed has no triple bundle and the sum of lengths is at most \(3O/2\). At \(O=4,6,8\) this is strictly smaller than \(17-O/2\), so those orders have been covered.

## Nonsimple seeds

Any remaining doubled bundle is reducible using the same local two-port arguments as [the rank-16 nonsimple-seed theorem](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-simple-three-edge-reduction.md). The outside of a module with two exterior links is connected by bridgelessness, and its exterior endpoints \(a,b\) are distinct: a shared endpoint makes either a small entire component, or a bridge through the shared endpoint's remaining link. The total unit graph has too many vertices for the small-component exception.

- Lengths \((0,1)\) form a triangle \(u,v,w\) with exterior links \(ua,vb\). For nonadjacent \(a,b\) replace it by \(ab\); in a matching using \(ab\), restore the triangle and use \(au,bv\), otherwise add \(uw\) to the old matching. If \(a,b\) are adjacent, both are ordinary, because otherwise the entire five-vertex side would have a cut of size at most one. Replace the five-vertex side by a one-unit path \(c,z,d\) joining its two distinct further ports. If \(cz\) is matched, use \(ca,uw\), leaving \(v,b\) unselected; if \(dz\) is matched, reflect. If \(z\) is unmatched add \(uw\) with \(a,b,v\) unselected.
- Lengths \((0,2)\) give \(uv,u-x-y-v\). Replace the four-vertex side by \(a-z-b\). If \(az\) was matched, use \(au,xy\), leaving \(v\) unselected; reflect if \(bz\) was matched. If \(z\) was unmatched add \(xy\).
- Lengths \((1,1)\) give \(u-x-v,u-y-v\). Make the same one-unit path replacement. If \(az\) was matched, use \(au,xv\), which replaces the selected path through \(z\) if \(b\) was selected, or just attaches a path at \(a\); otherwise reflect if \(bz\) was matched, or add \(ux\) if \(z\) was unmatched.

These substitutions preserve simplicity and bridgelessness: the replacement route joins distinct outside endpoints, which also have an outside route, and any bypass via the old module can be rerouted along the replacement. In each case the fictitious rank of the smaller graph is 16. The stated operations gain one matched edge and only attach trees or replace an old selected path. They lift its rank-16 seven-edge witness to eight.

Thus the remaining seeds are simple and all marked edges are subdivided only once. Their possible ordinary orders are 10, 12, 14, 16, 18, 20 and 22.

## Exact check at ordinary orders 10 and 12

The companion `verify_rank18_low_orders.cpp` generates every connected simple cubic seed at these two orders. It uses the same self-contained exact breadth-first generation and deduplication as the rank-16 certificates: fix the three root links, process upper-triangular rows in label order, and when an endpoint is not yet discovered assign the next fresh label. Every connected cubic seed admits this labeling. At each retained seed insert the exact adjacency encodings for all breadth-first relabelings (all roots and all possible orders of newly discovered neighbors). Since isomorphisms preserve such labelings, this quotients precisely by isomorphism. Every fixed-size marking is then tested by the increasing bit-mask successor, without any further quotient.

For each unit graph, the checker grows an eight-edge matching while maintaining the exact connected components of the forest of matched endpoints. Two new adjacent endpoints may attach to a given old component by at most one link; otherwise the two links and the old tree path produce a cycle. This criterion is both necessary and sufficient. The checker tests successful endpoint sets again by explicit flood-fill and the forest edge count. An exhaustive increasing-edge fallback would find any witness missed by the repeated deterministic greedy searches, since every prefix of an acyclic matching is acyclic. No fallback was needed.

| Ordinary order | Seed isotypes | Marks | All raw markings | Eight-edge witnesses |
|---:|---:|---:|---:|---:|
| 10 | 19 | 12 | 8,645 | 8,645 |
| 12 | 85 | 11 | 2,705,040 | 2,705,040 |

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_low_orders.cpp -o verify_rank18_low_orders
./verify_rank18_low_orders 10
./verify_rank18_low_orders 12
```

The separate [ordinary-order-14 check](rank-eighteen-ordinary-fourteen.md) removes the entire next order using the [sharpened port transfers](rank-eighteen-port-refinement.md) and 3,296,780 exact eight-edge witnesses. The [ordinary-order-16 check](rank-eighteen-ordinary-sixteen.md) removes the next order using 80,505,986 exact eight-edge witnesses. The [ordinary-order-18 proof](rank-eighteen-ordinary-eighteen.md) removes that order by covering 1,825,784,072 exact marking cases with 11,077,049 independently audited witness cubes. Consequently the unresolved ordinary orders in this reduction form the candidate set \(20,22\), with respectively \(7,6\) marked single links. This does not assert that every graph in those families lacks a witness or is still outside other sufficient conditions.
