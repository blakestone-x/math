# Injective restricted context-free rewriting: exact protocol verification

The total per-symbol signed guard map on all active and private inert
symbols is **injective** (`source_guard_injective`). All actual productions
of the full machine grammar have right-hand sides of length at most two
(`source_full_rhs_bound`). The rewrite relation acts on literal lists of
terminal/nonterminal symbols and tests the signed guard on the complete
pre-rewrite sentential word.

The asynchronous decrement reservation protocol has an explicit invariant:
all successful completions remove exactly one physical counter token,
restore clean auxiliaries, and preserve the other counter. A completion
exists exactly for a strictly positive counter. This is proved both in
the structured suffix model and for literal signed rewriting
(`source_signed_decrement_sound`, `source_signed_decrement_iff`).
The literal-to-structured correspondence checks arbitrary positions, not
just the intended schedule.

The return-address protocol reaches an ordinary state exactly when its
name matches the unique marker (`source_dispatch_iff`). The generic
filtering/lifting lemmas prove these restricted macro statements with
arbitrary harmless padding (terminal output and inactive marker/counter
symbols), preserving the entire deleted subsequence.

The complete production family for arbitrary two-counter program
instructions is defined in Full.lean. Isolation in that full grammar
is verified: every full rewrite before decrement completion must be
the active reservation rule; every full rewrite before dispatch return
must be its actual dispatch rule. Theorems
`source_full_decrement_sound` and `source_full_dispatch_sound` lift
these statements to arbitrary first-completion paths in the full grammar.
`source_zero_isolation` and `source_zero_test_iff` prove exact zero
branch eligibility in a clean request. Ordinary boundary words have
exactly the source's first-step alternatives
(`source_boundary_rule_exact`); the no-control terminal remnant cannot
rewrite and is terminal-only iff both counters are empty
(`source_no_control_deadlock`, `source_halt_terminals_iff`).

This is literal guard-map, individual instruction/phase protocol, and
local no-spurious-success verification. The final global theorem joining
all successive phase paths into a complete machine-history simulation,
and the classical two-counter universality/RE completeness theorem, are
not claimed Lean-formalized. No new axioms or placeholders are used.

Build with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2,
setting MATHLIB_ROOT and LEAN_BIN. All source and fresh-import theorem
reports must agree and use only standard axioms.
