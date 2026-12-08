# Rank 30: lower witness and reduced frontier

**Scope.** The unrestricted line-graph signature maximum at cyclomatic number 30 is at least **15**. The remaining upper-bound proof needs the higher-girth triangle-free short seeds at ordinary orders 20, 22, 24, 26 and 28. This packet does not claim the full rank-30 upper bound.

Use the [rank-28 even-rank reduction](../rank28-reduction/README.md) with the [constructive rank-28 matching theorem](../rank-twenty-eight-exact-max.md). An expansion bridge with even sides gives the established smaller maxima summing to 15. If every bridge has odd sides but some bridge is not loop-leaf, complete each rank-$p$ block with $t$ ports by adding loop leaves. Its rank $p+t$ is even at most 28 (at least one attached branch contains rank at least three); the lower-rank bounds give fourteen acyclic matching edges in total, ignoring the artificial leaves. Any union across bridges stays acyclic. The loop-only compression has $O+2R=58$ ordinary and degree-two counts. At $O=0$, match 28 consecutive vertices of the 29-cycle. At $O\ge48$ there are at least 53 vertices and the [Fürst–Rautenbach bound](https://arxiv.org/pdf/1710.10076) gives fourteen edges. Longer chains and doubled bundles use the portable rank-drop-two transfers from rank 28.

The remaining simple bridgeless short-seed orders are even $O=16,\ldots,46$ with $R=29-O/2$ marks; order 14 and below is impossible by mark capacity. Need fourteen acyclic edges, which gives $s(L(G))\le30-1-14=15$.

Orders [16](../rank30-o16/README.md) and [18](../rank30-o18/README.md) are complete. Ordinary girths four and five in triangle-free inputs use the [ambient square and pentagon switches](../rank22-final-transfers/README.md). Ordinary girth at least six and decorated girth six uses the [unmarked ring hexagon transfer](../rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed), also allowing marked spokes. Both gain one edge from the rank-28 thirteen-edge witness. For triangles use the four-side cap when outside neighbors repeat, otherwise the portable marked-triangle switch when marked, and for sterile triangles contract the triangle and mark a spoke of the contracted center. The smaller order has the right quota and [spoke absorption](../rank18-sterile-triangle-absorbs-spoke-subdivision.md) lifts the matching. Thus solving the smaller-order triangle-free frontier will resolve all triangles by induction from complete order 18.

## Triangle-free orders at least 30

[Ordinary order 30](o30-marked-shores.md) is covered by a separate marked-shore and matching-quotient proof. For $O=32,\ldots,46$, assume ordinary girth at least six and decorated girth at least seven. Start with a maximum incidence matching by the [spanning pseudoforest argument](../rank24-reduction/README.md#ordinary-orders-2034-with-decorated-girth-at-least-seven), and augment to a maximum of the decorated graph preserving its coverage. With $h$ matched pairs, $t$ exposed ordinary vertices, and $c_Q$ quotient components, Alon–Mubayi–Thomas gives an induced forest of size at least $(29+h+t)/4$, which suffices at $h+t\ge24$. [Shi–Xu](https://archive.ymsc.tsinghua.edu.cn/pacm_download/138/9019-Shi_et_al-2017-Journal_of_Graph_Theory.pdf) applied componentwise gives $(5(h+t)+145-5c_Q)/19$, which is greater than 13 at $h+t\ge22$ in the connected case or $h+t\ge23$ with at most two components. The quotient is simple and triangle-free by decorated girth at least seven.

The cases below use the same Hall incidence bounds as rank24 and rank26: at most two units remain exposed for nine, twelve or thirteen marks, and at most one for ten marks. The quotient has at most as many components as the ordinary seed after deleting the $t$ exposed ordinary vertices, by pseudoforest detours at erased units. Deleting at most one ordinary vertex leaves a bridgeless cubic graph connected. At orders 32 and 34, deleting two ordinary vertices cannot leave three components; each would have cut boundary at least two and all six crossing incidences would be used, so all three shores would have order at least 14 by the [ordinary edge-root Moore proof](../rank22-final-transfers/README.md#ordinary-girth-at-least-six-a-short-shore-is-impossible). Their total order cannot fit.

| Ordinary order | Minimum $h$ by Tutte–Berge and parity | Argument for the low matching-size cases |
|---:|---:|:---|
| 32 | 21 | If $h=21$, $d=3$ and Hall gives $t\ge1$. At $t=1$ the quotient is connected; at $t=2$ it has at most two components and $h+t=23$; $t=3$ gives the AMT threshold. |
| 34 | 21 | If $h=21$, $d=4$ and Hall gives $t\ge2$. At $t=2$ the two-component bound suffices; at $t\ge3$ use AMT. |
| 36 | 22 | Only $t\le1$ can fail the immediate AMT threshold, and then the quotient is connected. |
| 38 | 23 | $h=23$ and $d=2$ force at least one ordinary exposure by Hall. |
| 40 | 23 | $h=23$ and $d=3$ force at least one ordinary exposure by Hall. |
| 42,44,46 | 24 | Immediate by AMT. |

For the higher values of $h$ at orders 32 or 34, all cases below the AMT threshold have $t\le1$ and a connected quotient. This leaves only orders 20, 22, 24, 26 and 28 in the higher-girth triangle-free frontier.

## Lower witness

Attach one square to the fourteen-module rank-29 amplifier by a bridge. This gives 135 vertices and 164 edges and cyclomatic number 30. Both exact rational congruence and an independent characteristic-polynomial calculation give inertia $(89,1,74)$; the signature is 15.

```sh
python3 verify_rank30_witness.py
python3 verify_rank30_witness_charpoly.py
```

SHA-256 of the coefficient stream after removing the zero factor: `883a0cef9ae125efe7757070dfd15ce5df85d322dddb01f348bb91a47d7df419`.
