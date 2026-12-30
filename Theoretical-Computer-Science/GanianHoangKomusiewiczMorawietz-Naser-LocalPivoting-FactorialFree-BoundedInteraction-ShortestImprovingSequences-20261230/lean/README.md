# Factorial-free bounded-interaction pivoting — Lean proof

The package accompanies *Factorial-free pivoting to a nearest local optimum under bounded interactions*, which sharpens the previously established FPT result of H. Naser for the pivoting question of Ganian, Hoang, Komusiewicz and Morawietz, *A Parameterized-Complexity Framework for Finding Local Optima*, ITCS 2026, §7 ([arXiv:2601.00560](https://arxiv.org/abs/2601.00560)). No first FPT or first-resolution claim is made.

## Main formal results

Let $A$ be a finite set of variables, with a finite value type and an explicit finite domain for each variable. A feasible initial assignment $x^0$ is given. A move replaces one variable by a different value from its own domain, strictly increasing a rational-valued potential. Let the undirected interaction graph have maximum degree $\Delta$, with the property that improvement of a proposed move depends only on the assignment in the variable's closed neighbourhood. The locality hypothesis is required only on **feasible** assignments, as in the manuscript.

Write $\ell$ for the minimum length of any strictly improving path from $x^0$ to a genuine local optimum.

**Exact support and state-count theorem** — `PivotSupport.actual_nearest_pivot` in `Domain.lean`:

- Every initially improving variable must be covered by the closed neighbourhoods of the support of a path to local optimality. A length-$d$ path therefore has at most $(\Delta+1)d$ initially improving variables.
- Every component of the moved support is rooted at an initially improving variable. This is expressed constructively by `RootReach`, with an actual rooted-support theorem for arbitrary legal paths.
- A deterministic minimum-frontier include/exclude enumerator is complete and sound for all rooted supports of size at most $d$. With the initial-root pruning condition, the exact number of emitted leaves is bounded by

$$
\binom{(2\Delta+2)d}{d}.
$$

  The formal proof uses a decreasing local potential $|\mathrm{frontier}|+\Delta(d-|I|)$, where $I$ is the included set, and proves the binomial branch bound using Pascal's identity. It does not enumerate orderings of a support.
- The finite reachable-state layers exactly represent all improving paths of length at most $d$ using that support. If individual domain sizes are at most $q$, each layer on a support $S$ has at most $q^{|S|}$ states. The restricted-state count is obtained by an explicit equivalence with the dependent product of the finite domains on $S$.
- The depth test is exact, including genuine local-optimum checking against all original moves. The first successful depth is exactly $\ell$.

**Actual executable shortest-path search** — `PivotSupport.executable_nearest_pivot` in `Run.lean`:

With an effective move-improvement decision procedure and fixed finite orders on variables, values, assignments and moves, `SearchUpTo` returns the pair $(\ell,l)$ where $l$ is a full legal strictly improving move sequence, $|l|=\ell$, its endpoint is a genuine local optimum, and every other legal path to a local optimum has length at least $\ell$. The theorem does **not** require $\ell$ as an input. A universal finite-state cardinality bound supplies termination fuel; depths are tested in increasing order and the first success returns. The actual finite algorithm builds deduplicated reachable-state layers, selects a local-optimum state, and recovers a path by deterministic least-predecessor and least-move selection.

The proof covers the stated feasible-only dependency assumption by a repair map that is the identity on feasible states. This permits the general all-state support arguments without imposing a stronger dependency assumption on invalid assignments.

## Mathematical source-to-Lean mapping

| Module | Actual theorem or algorithm | Declarations |
|---|---|---:|
| Support | roots coverage/count, rooted connectivity of legal support, path-locality and unchanged-coordinate lemmas | 19 |
| Enumerate | actual deterministic frontier recursion, soundness and completeness | 11 |
| Bound | local potential, exact binomial branch and support-list count | 5 |
| Final | exact depth test, feasible domains, restricted-state product cardinality, finite local optimum and nearest depth | 7 |
| Layers | exact finite reachability layers and $q^{|S|}$ bound | 7 |
| Domain | feasible-only locality by repair, exact source theorem `actual_nearest_pivot` | 12 |
| Exec | decidable finite roots/edges/layers, parent recovery soundness/completeness | 7 |
| Search | actual local check, support search and exact bounded-depth full-path return | 8 |
| Run | increasing depth search, termination by strict-path distinctness, `executable_nearest_pivot` | 7 |
| **Total** | | **83** |

## Scope and machine-complexity status

The finite mathematical algorithm and its correctness, shortest-path output, support-list cardinality and reachable-state cardinality are formalized. The manuscript's binary-input computational cost statement $(O(q(\Delta+1)))^\ell\operatorname{poly}(|I|)$ follows in the ordinary algorithmic model by performing polynomial work per enumerated support/state and absorbing the extra depth factor. That machine-model runtime bound, external PLS-completeness facts for specific Max-Cut/Flip and Max-2SAT/Flip classes, and unrestricted-degree hardness are **not** formal Lean complexity-class theorems. Explicit finite orders and effective comparison procedures are inputs to the executable formal routine. No claim is made of a first FPT result, human peer review, or generic PLS classification.

## Reproduction

Pinned Lean 4.30.0-rc1 (commit `714601baf118066cbf3f282361339c6d06665b2a`); Mathlib `a090f46da78e9af11fee348cd7ee47bf8dd219d2` with its pinned Lake dependencies. Prepare a clean checkout and normal compiled Mathlib caches, then run:

```bash
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean bash build.sh
```

The script checks the toolchain and manifest dependency revisions, compiles each source into a new directory in dependency order, independently imports each compiled module using its Check file, verifies report names/count/equality and standard axiom sets, and rejects warnings/errors. No network access or source-tree modification; no public CI assertion.

Independent portable-wrapper local replay passed: 83 declarations and 166 matching standard-or-fewer source/importer axiom reports. [Receipt](portable-replay-receipt.txt).
