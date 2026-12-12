# The exact line-graph signature maximum at cycle rank 18

**Theorem.** For every finite connected simple graph `G` with 18 independent cycles, the adjacency signature `s(L(G))` of its line graph is at most 9. This bound is attained, so `f(18)=9`. There is no bound on the number of vertices, the lengths of subdivisions, or the attached trees of `G`. This proves the `c=18` case of [Paone and Paone's Conjecture 5.4](https://doi.org/10.5281/zenodo.21706797), not the conjecture for every cycle rank.

Here the adjacency signature is the number of positive adjacency eigenvalues minus the number of negative ones, both counted with multiplicity. The upper bound combines exact finite certificates with structural reductions valid at arbitrary graph order.

## Upper bound

The [rank-18 reduction](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank-eighteen-reduction.md) proves the following sufficiency statement. To bound `s(L(G))` by 9 for all connected simple roots of cycle rank 18, it suffices to prove an eight-edge acyclic matching for each connected simple bridgeless cubic seed of ordinary order 20 or 22, after any seven or six distinct edges, respectively, are subdivided once. An acyclic matching here means that the subgraph induced by all its endpoints is a forest.

The reduction uses the already established smaller-rank signature bounds and the stronger [rank-16](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank-sixteen-exact-max.md) and [rank-17](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank-seventeen-exact-max.md) seven-edge witnesses on connected simple bridgeless unit graphs. Its cases address non-loop bridge splits, loop-only compression, doubled bundles, and long chains. It also settles the other ordinary seed orders, either structurally or with exact certificates at orders 10, 12, 14, 16, and 18. These are not restrictions on the original graph. In particular the cubic-expansion forest lemma gives $s(L(G))\le c(G)-1-h$ from a qualifying forest matching of size `h`; it allows arbitrary original subdivisions and attached trees, and needs no converse.

The two required seed orders are now both covered:

| Remaining seed order | Distinct once-subdivided edges | Exact coverage |
|---:|---:|---|
| 20 | 7 | [Complete order-20 proof](https://github.com/blakestone-x/math/blob/3e364ca66278bd5eb96b9f2a0a12a55cc8b5e479/Line-graph-signature/rank-eighteen-ordinary-twenty-one-triangle.md). Its conclusion combines girth four, five, and at least six, plus the three triangle-bearing residual lanes and their complementary local transfers. |
| 22 | 6 | [Triangle-bearing seeds](rank18-all-triangle-bearing-o22-by-absorption.md), [girth four](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank18-o22-girth-four-exact/README.md), [girth five](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank18-o22-girth-five-exact/README.md), and [girth at least six](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank-eighteen-ordinary-twenty-two-girth-six.md). |

At order 22 those four classes are exhaustive and disjoint by girth. The triangle-bearing theorem uses an existing marked-triangle transfer or replaces one sterile triangle by a single extra subdivision on an order-20 core and lifts the matching back. Its two-edge-cut inputs cover the bridgeless case that is not 3-edge-connected. Thus neither seed order leaves a case outside the rank-18 sufficiency statement. Substituting $c=18, h=8$ gives $s(L(G))\le17-8=9$.

## Attainment and independent exact verification

Use the [Paone amplifier](https://aletheia-technologies.it/en/research/unbounded-signature-line-graphs/reader/) starting from a pentagon, with eight successive quadrilateral–pentagon modules. Append the final bridged quadrilateral from the [even-rank construction](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/). The graph has 81 vertices, 98 edges and `98-81+1=18` independent cycles. Its line-graph adjacency inertia, in positive/zero/negative order, is (`53,1,44`), giving signature 9.

The existing [rational congruence verifier](verify_rank18_witness.py) reproduces that inertia. The independent [characteristic-polynomial check](verify_rank18_witness_charpoly.py) reconstructs the graph, computes the exact integer characteristic polynomial, removes its one zero root, and counts sign variations for positive and negative roots. Since the matrix is symmetric, all roots are real; the two sign-variation counts add to the degree and hence equal the exact positive and negative root counts by Descartes' rule. Both checks reproduce the same result.

```sh
python3 verify_rank18_witness.py
python3 verify_rank18_witness_charpoly.py
```

The second check requires SymPy. Neither a spectral floating-point test nor a new order-22 enumeration is required for this synthesis.
