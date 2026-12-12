# Rank 28: a sharp lower witness and a reduced high-girth frontier

**Scope.** The maximum line-graph adjacency signature at cycle rank 28 is at least 14. The remaining triangle-free short-seed frontier for the matching upper-bound proof consists of ordinary orders 20 and 22 with ordinary girth at least six and decorated girth at least seven. No unrestricted upper bound at this rank is claimed here.

## Reduction

The [rank-26 reduction](../rank26-reduction/README.md) transfers using the [full constructive rank-26 witness theorem](../rank-twenty-six-exact-max.md). When an expansion bridge gives even ranks on both sides, their smaller exact maxima sum to 14. If all bridge sides are odd and some bridge is not loop-leaf, complete each block of rank $p$ with $t$ ports by adding loop leaves. Its completed rank $p+t$ is even and at most 26 (one attached branch carries rank at least three and the others at least one). Using the established even-rank constructive bounds while avoiding the artificial leaves gives a total $(28+2(b-1)-2b)/2=13$ across $b$ blocks, with no new cycle across a bridge.

In the loop-only case, compress to a connected simple bridgeless unit graph with $O+2R=54$. When $O=0$, pair 26 consecutive vertices of the 27-cycle; when $O\ge44$, there are $27+O/2\ge49$ vertices and the [Fürst–Rautenbach bound](https://arxiv.org/pdf/1710.10076) supplies at least thirteen matches. Transport the established longer-chain and double-bundle replacements through the rank-26 twelve-edge witness. The remaining short seeds have ordinary orders $14,16,\ldots,42$ and $R=27-O/2$ marks; order 12 and below are impossible by capacity. The target is thirteen acyclic edges, which gives $s(L(G))\le28-1-13=14$.

At order 14 there is exactly one unmarked link. Delete it and choose a spanning tree of the remaining connected graph, rooted at one of its ends. Match each of the thirteen nonroot ordinary vertices to the unit on its parent link. As the only direct edge hits the unselected root, the selected induced graph is a forest. Orders [16](../rank28-o16/README.md) and [18](../rank28-o18/README.md) are exhaustively verified at higher girth. Their lower girths, and all later triangle cases when their smaller orders are known, follow by the familiar gates: full four-side cap for a repeated triangle neighbor, a portable marked-triangle switch otherwise when marked, and sterile contraction to the smaller order with an additional spoke mark, lifted by [absorption](../rank18-sterile-triangle-absorbs-spoke-subdivision.md).

For triangle-free seeds the [square and pentagon switches](../rank22-final-transfers/README.md) deal with their two ordinary girths, and the [ambient hexagon switch](../rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) works when a hexagon ring remains unmarked. All gain one matched edge from a rank-drop-two witness, here twelve from rank 26. We only need ordinary girth at least six and decorated girth at least seven below.

## Triangle-free orders 24 through 42

Ordinary orders [24](o24-dense-hall.md) and [26](o26-marked-shores.md) have separate complete dense-Hall proofs. The order-24 proof handles a one-exposed-unit equality obstruction via Gallai–Edmonds and a degree-two quotient reduction. For higher ordinary orders use the [matching quotient and pseudoforest incidence construction](../rank24-reduction/README.md#ordinary-orders-2034-with-decorated-girth-at-least-seven). For $h$ maximum matching edges and $t$ exposed ordinary vertices, the induced-forest lower bound by Alon–Mubayi–Thomas is $(27+h+t)/4$, sufficient for thirteen when $h+t\ge22$. If the quotient has $c_Q$ components, [Shi–Xu, Theorem 2](https://archive.ymsc.tsinghua.edu.cn/pacm_download/138/9019-Shi_et_al-2017-Journal_of_Graph_Theory.pdf) summed over them yields $(5(h+t)+135-5c_Q)/19$, which is greater than twelve when $h+t\ge20$ and $c_Q=1$, or $h+t\ge21$ and $c_Q\le2$.

With a suitable maximum matching, the unit-incidence Hall bound leaves at most two units exposed at thirteen, twelve, or nine marks and at most one at ten, by the same girth-six endpoint-count or bridgeless Hall arguments used at rank 24. Moreover the quotient has at most as many components as the ordinary seed with its $t$ exposed ordinary vertices deleted, using the pseudoforest detours for exposed units. Deleting at most one ordinary vertex leaves connectivity in a bridgeless cubic seed. When $O=28$ or 30, deleting two ordinary vertices leaves at most two components: three components would each need two crossing links at minimum, with at most six in total. Each would then be a shore of a two-edge cut, with order at least 14 by the Moore argument. The internal order is far too small for three such shores.

| Ordinary order | Lower bound on maximum matching size $h$ | Outcomes not immediate from $h+t\ge22$ |
|---:|---:|:---|
| 28 | 19 | $h=19$ implies $t\ge1$. For $t\le1$ the quotient is connected. At $h=19,t=2$, it has at most two components and $h+t=21$. |
| 30 | 19 | $h=19$ forces $t\ge2$ and thus only $t=2$ needs the two-component bound. Higher $h$ with $h+t<22$ has $t\le1$. |
| 32 | 20 | $t\le1$ in the non-immediate cases, so the quotient is connected. |
| 34 | 21 | $h=21$ means two exposed vertices and Hall leaves at least one ordinary exposed. |
| 36 | 21 | $h=21$ means three exposed vertices and Hall leaves at least one ordinary exposed. |
| 38, 40, 42 | 22 | None. |

These matching size bounds follow by the Tutte–Berge bound $d\le R/3$ and the parity of $d$. They finish all triangle-free orders 24 through 42. Completing the two unsettled orders 20 and 22 would let sterile-triangle induction proceed from complete order 18 and give the unrestricted upper bound.

## Lower witness

Attach a square by an edge to the thirteen-module rank-27 amplifier. The graph has 126 vertices and 153 edges, so its cycle rank is 28. The line graph has exact inertia $(83,1,69)$ with signature 14, independently given by rational congruence and its characteristic polynomial.

```sh
python3 verify_rank28_witness.py
python3 verify_rank28_witness_charpoly.py
```

The characteristic-polynomial coefficient stream after removing its zero factor has SHA-256 `ab713d7dcc99f1a1852eadd0d0e0f99ff5d18a68a086ee52ad17c1058372c476`.
