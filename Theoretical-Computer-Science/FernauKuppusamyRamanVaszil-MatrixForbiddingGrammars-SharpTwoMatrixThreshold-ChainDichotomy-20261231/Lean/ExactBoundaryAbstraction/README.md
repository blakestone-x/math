# Degree-one matrix forbidding grammars: exact count-vector and boundary abstraction

`Counts.lean` defines actual finite ordered words and rewriting rules
with optional degree-one forbidden symbols; an ordered list of rules
must be completely executed. It proves the exact integer count-change
formula, prefix counts, and the theorem `source_matrix_initial_counts`:
a complete run succeeds iff the same plain applications and terminal
tests succeed and its initial counts meet every prescribed nonterminal
requirement. Negative/conflicting requirements are impossible.

`Decorated.lean` uses target-substring payloads rather than numeric
interval endpoints. An ordinary successful derivation lifts backward
to an exactly compatible target-yield decorated one, and forgetting
decorations yields the ordinary derivation. Terminal tags have singleton
payloads; empty payloads are allowed. `Finite.lean` proves every payload
is in a finite list of target substrings with exactly (L+1)^2 entries
(including possible repetitions).

`Marking.lean` defines the actual marking as a multiset of nonterminal
names with their payloads and a finite set of terminal-presence flags.
The exact abstraction theorem proves any matching decorated occurrence
can realize the indicated multiset update. Every abstract derivation
lifts to a concrete decorated one, preserving the target payload and
terminal validity. `source_target_marking_exact` is the literal target
acceptance equivalence, including the empty word.

`AbstractCounts.lean` links literal word count to marking count and
proves the exact matrix-level count profile on the abstract marking:
`source_abstract_matrix_counts`. `Boundary.lean` proves these
prescribed names are exactly the original tested symbols, and the
matrix can be executed iff its compatible input count vector passes
the exact locked multiset precheck. The nested aggregate place condition
is literally an initial segment in `source_matrix_chain_prechecked`.
`source_full_boundary_abstraction` proves acceptance by the full
finite matrix grammar (any sequence of complete matrices) iff the
exact abstract run with the matrix-boundary prechecks accepts.

These are the central combinatorial reduction ingredients of the paper,
not a Lean proof of Reinhardt's hierarchical inhibitor reachability
decidability, the two-counter universality construction, or the complete
language-family undecidability/frontier theorem. The precheck is modeled
as selection/removal of exact multisets with aggregate zero tests and
complete restoration, not as a separately verified Petri net compiler.

Build with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2,
setting MATHLIB_ROOT and LEAN_BIN. The source and fresh-import theorem
reports must agree and use only standard axioms.
