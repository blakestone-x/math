# Exact exceptional domination-polynomial evaluations

Formal mathematical core of [Kotek–Preen–Tittmann Problem 8.3](https://github.com/blakestone-x/math/tree/75aff99dfef7af25a68f336f5ed6555ce6f5f768/Theoretical-Computer-Science/KotekPreenTittmann-DominationPolynomial-Problem83-CompleteAlgebraicPointDichotomy-20270101), §§2–4. All finite simple graph objects are literal Mathlib `SimpleGraph` structures on arbitrary finite vertex types, not graph proxies.

- `Domination.D_eq_Dset` identifies Boolean-selection summation with the ordinary domination polynomial evaluated over all finite dominating subsets.
- `graft` is the actual rooted graft graph on old vertices plus disjoint private copies. `graft_dominating` is its exact local domination criterion and `D_graft` proves (2) for arbitrary finite old and private simple graphs, root-neighbor predicate, arbitrary finite copy-index type, and any commutative ring.
- `cycle_weights` and `triangle_weights` prove the exact conditional weights (5), (7) of the four-cycle and triangle-with-two-leaves gadgets, by ordinary kernel reduction on the literal finite graphs.
- `two_color_transform` proves (4), using the bijection between pairs with no crossed adjacency and a choice of color on each actual connected component of the induced subgraph. The connected component type is Mathlib's quotient by reachability.
- `triangle_shift` proves (8) for every finite simple old graph; `cycle_shift` proves the normalized rational identity (6) for every finite copy count.
- `cyclePolynomial_degree`, `cycle_nodes_distinct`, and `cyclePolynomial_unique` prove the exact bounded-degree polynomial recovery from the n+1 fixed-point graft evaluations at the distinct rational nodes. `cyclePolynomial_eval_neg` identifies its value at -t with the entire subgraph-component polynomial Q(G;t,2), for every rational t.

The complexity-class hardness transfers, the prior graph-product hardness theorems, the odd-order algebraic-root and other non-rational extensions in §5, and the algorithmic cost analysis remain prose rather than Lean claims. The two-color identity is credited to prior work in the parent manuscript.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The build checks 48 source axiom reports and 48 matching fresh-import reports, allowing only standard axioms.
