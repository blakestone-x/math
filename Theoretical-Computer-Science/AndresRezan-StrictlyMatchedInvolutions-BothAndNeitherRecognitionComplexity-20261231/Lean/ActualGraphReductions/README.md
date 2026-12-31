# Exact strictly matched involution graph reductions in Lean 4

This formalizes the actual graph constructions, equivalences and size bounds underlying the recognition-complexity theorems of the pinned manuscript. Graphs are literal symmetric irreflexive adjacency relations; automorphisms preserve adjacency in both directions; a matched involution must move each moved vertex to an adjacent vertex and its fixed vertices must form a clique. The fixed-free version forbids any fixed vertices.

* **Base**: exact disjoint-union SMI characterization, two-copy reduction, and complementary copy-swap.
* **Prune**: removes exactly the vertices of isolated K2 components. It proves MI preservation, that no K2 remains, and the unique-K2 obstruction to an SMI in the complement. The simultaneous-absence reduction is an iff for actual graphs.
* **Colored** and **Actions**: the literal F₂ global pair, variable cliques, clause cliques and each clause-variable incidence. The full color-preserving automorphism group is proved to consist exactly of the indicated translations, not just a selected subgroup. Colored fixed-free SMIs correspond to satisfying assignments of formulas with distinct variables per clause and every variable occurring.
* **Markers** and **Uncolor**: the actual marker vertices, complete attachments and exact degree formulas. The disjoint degree bands force all automorphisms to preserve each original and marker class. A colored fixed-free SMI extends by an explicit involutive marker pairing, and every uncolored fixed-free SMI restricts to a colored one.
* **Final**: literal uncolored fixed-free SMI iff satisfiability, explicit path connectivity and size bound N+2N³, N=2+4|I|+8|C|. The two-copy construction gives the exact simultaneous-existence reduction from SAT. Original colored translations with global flip one are uniquely determined by their assignments.

The main declarations are `SMI.source_neither_reduction`, `SMI.source_both_reduction`, `SMI.source_exact_colored_actions`, `SMI.source_marker_color_removal`, `SMI.source_sat_reduction`, `SMI.source_sat_connected`, `SMI.source_sat_size_bound`, and `SMI.source_sat_both`.

The finite SAT construction assumes nonempty clauses (a nonempty clause index type), three distinct variables in each clause and every retained variable occurring. The manuscript handles restriction preprocessing and constant yes/no outputs separately. Turing complexity classes, ordinary SMI's earlier NP-completeness, general 3SAT preprocessing, and the closed double-factorial witness-count formula are not formalized. Thus the actual graph reductions establishing the mathematical content of the complexity proof are formalized; this is not a Lean statement of NP/coNP-completeness in a general computation model.

## Reproduce

Use a built Mathlib at a090f46da78e9af11fee348cd7ee47bf8dd219d2 and Lean 4.30.0-rc1:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The build checks source hashes, compiles modules into a fresh temporary directory, imports them anew, compares axiom reports and permits only standard Lean axioms. No binary oleans are included.
