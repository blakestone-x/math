# Rank 20: every 3-edge-connected ordinary-order-24 or ordinary-order-26 seed

**Theorem.** Take a finite simple 3-edge-connected cubic graph on 24 or 26 vertices and subdivide seven or six distinct links, respectively, once. The resulting graph has a nine-edge acyclic matching. Thus only the two-edge-cut cases at these orders remain in the [unrestricted rank-20 reduction](../rank20-reduction/README.md).

## Triangles and higher girth

The [decorated girth-at-least-five theorem](../rank20-o24-decorated-girth-five.md) is already complete at these two orders. It remains to deal with triangles and squares of the seed. A triangle whose internal edge or spoke is marked falls to the [earlier strict marked-triangle transfer](../rank-eighteen-port-refinement.md#other-inherited-local-exclusions). If no such mark is present, contract the sterile triangle, keeping the ordinary marks and adding one artificial mark on a spoke of the contracted center. Distinct exterior neighbors follow from 3-edge connectivity: a repetition gives a diamond with a cut of size at most two, or the entire four-vertex graph. The simple cubic core stays 3-edge-connected, since a cut of the core lifts by putting the triangle on the side of its new center. The [spoke absorption lemma](../rank18-sterile-triangle-absorbs-spoke-subdivision.md) restores the triangle without losing a matching edge. At order 24 use [full order 22](../rank20-o22-complete/README.md); at order 26 use the 3-edge-connected order-24 theorem proved here first. Thus the proof uses no bridgeless order-24 two-edge-cut assumption.

## A square in the triangle-free case

Choose a square and label its exterior ordinary neighbors $p_0,p_1,p_2,p_3$ in cyclic order. If two neighbors coincide, the square with the repeated outside vertex is a five-vertex side of a three-edge cut (girth four forbids an outside vertex from seeing adjacent square corners). The [already proved five-side transfer](../rank-eighteen-port-refinement.md) covers that case. With distinct exterior ports, the exterior has minimum degree two, and is connected: every exterior component needs at least three of the four cut links.

If the exterior had a bridge, each side of that bridge would need at least two square spokes to reach three cut edges in the original graph. Hence each has exactly two and is a three-edge-cut shore in the seed. The shores have odd order, each at least five: distinct ports rule out one vertex, and triangle-freeness rules out a three-vertex cubic three-cut shore. Their orders sum to 20 or 22. At order 24 one shore has size at most nine, so the [portable five/seven/nine-side certificates](../rank20-o20-cut-triangle-complete/README.md) settle it. At order 26 the same holds unless both sides have order eleven; then one has at most three internal marks among the six total, and the [eleven-side cap-three certificate](../rank-eighteen-ordinary-twenty-two-eleven-side.md) gives its rank-drop-two lift. Thus if the target is not already covered, the exterior is connected and bridgeless.

The [strict-gain square transfer](../rank20-o22-complete/square-case.md) covers a marked square side or two opposite marked spokes. Here the total number of marks is at most seven, so all these local states are within its original cap. The remaining square patterns are bare, one marked spoke, or two adjacent marked spokes, up to symmetry.

## Fixed neutral-gain profiles and the long-chain shortcut

The original local module includes any units on its marked spokes. Delete the four square vertices and these local units, and use the two paths pairing $p_0$ with $p_2$, and $p_1$ with $p_3$. The path-unit counts are $(1,1)$ for a bare square, $(2,1)$ for a single mark on spoke 0, and $(2,2)$ for marks on spokes 0 and 1.

The fixed local checker computes each profile by two independent algorithms (perfect-matchable endpoint sets with forest reachability, and literal matching-edge subsets with DSU). For every replacement state with a given exterior matching mask, the original has a state with at least the same size, a subset of the local port occupancy, and no new connection among selected ports. The 244 replacement states all pass. The component-incidence argument for gluing the two induced forests then lifts a nine-edge matching without loss.

The substituted graph is simple because each new path has at least one new vertex, even if its two exterior ports already have a link. It is connected and bridgeless by the exterior's connectedness and bridgelessness. Its ordinary order falls by four, its unit count increases by two, and its rank stays 20. When suppressing units, an existing opposite port link can produce a double bundle. Both bare and nonbare cases with such a bundle are already treated by the [nonsimple seed and long-chain reductions](../rank20-reduction/README.md#loop-only-unit-graph-and-local-reductions), which give a nine-edge unit witness. This does not require the exterior port links to be absent.

Otherwise the suppressed seed is simple. For the bare configuration the result is the complete [order-20](../rank20-o20-complete/README.md) or [order-22](../rank20-o22-complete/README.md) case at rank 20, with distinct single subdivisions. For either nonbare configuration at least one new path has two consecutive units. Since its suppressed core link is not duplicated, remove these two units and retain a simple connected bridgeless unit graph. Its fictitious rank drops by two; take the rank-18 eight-edge unit witness and restore the chain using the [one-edge chain lift](../rank20-reduction/README.md#loop-only-unit-graph-and-local-reductions). This builds a nine-edge matching in the replacement graph; the square profile comparison lifts it to the original. The nonbare switch thus does not depend on a same-rank theorem for any intermediate order.

This closes the order-24 3-edge-connected class, then the order-26 one. The proof has no ordinary-seed census.

```sh
set -eu
timeout -k 1 45 python3 verify_opposite_paths.py > fresh.txt
cmp replay.txt fresh.txt
```
