# Exact line-graph adjacency signature maximum at cycle rank 20

**Theorem.** Among all finite connected simple graphs $G$ with cycle rank 20, the maximum adjacency signature of the line graph $L(G)$ is **10**. There is no restriction on the number of original vertices, pendant trees, subdivision lengths, or girth. This proves the cycle-rank-20 case of Paone–Paone Conjecture 5.4, not its unrestricted-rank statement.

The [unrestricted rank-20 reduction](rank20-reduction/README.md) treats bridges, loop-only structures, doubled bundles, and long chains. It reduces the upper bound to a nine-edge acyclic matching in connected bridgeless simple short cubic seeds at ordinary orders
$$
 12,14,16,18,20,22,24,26
$$
with respectively $13,12,11,10,9,8,7,6$ distinct once-subdivided links. The matching witness is a sufficient condition for the adjacency-signature bound; the argument does not take a converse. All remaining scopes are now covered:

| Ordinary orders | Matching theorem |
|:--|:--|
| 12, 14 | [Exact lower-order cases in the reduction](rank20-reduction/README.md) |
| 16 | [Complete order-16 theorem](rank20-o16-exact/README.md) |
| 18 | [Complete order-18 theorem](rank20-o18-complete/README.md) |
| 20 | [Complete order-20 theorem](rank20-o20-complete/README.md) |
| 22 | [Complete order-22 theorem](rank20-o22-complete/README.md) |
| 24, 26 | [All 3-edge-connected seeds](rank20-o24-o26-three-edge-connected/README.md) and [all two-edge cuts](rank20-last-two-edge-cuts.md) |

The two final rows are exhaustive at orders 24 and 26 because the seed is bridgeless. In the [cubic-expansion forest bound](forest-bounds.tex), substituting $c=20$ and $h=9$ gives
$$
 s(L(G))\le c-1-h=10.
$$
The [exact lower witness in the reduction](rank20-reduction/README.md) is a 90-vertex, 109-edge connected simple root. Its line graph has verified adjacency inertia $(59,1,49)$, in positive, zero, and negative order, so its signature is $59-49=10$. Both bounds agree.
