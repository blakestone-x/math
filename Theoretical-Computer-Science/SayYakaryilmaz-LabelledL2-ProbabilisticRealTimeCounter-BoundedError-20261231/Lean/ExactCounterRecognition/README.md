# Exact counter automata for Say–Yakaryılmaz L1 complement and labelled L2

The actual eight-symbol words, projections, signed counter, finite control, labels and exact rational acceptance probabilities are formalized for both pinned manuscripts.

* **Words**: literal alphabet and projections, counts, syntax and the four-language complement identity, including malformed words.
* **Counter**: literal one-counter selected projection checker, finite phases and single increments from −1,0,+1; exact types 1/2/3 and the crucial zero counter on every successful selected check.
* **L1**: actual D0 and D2 transitions and flags, all four branches, exact uniform four-branch probability and final thinning: completeness 1 and soundness acceptance at most 3/4; after thinning 4/7 and at most 3/7.
* **Labelled**: actual labelled input alphabet and block encoding, finite global control including dirty/done flags, one input symbol per transition, no counter reset. Each successful label carries the existing zero counter into the next fresh selection; incorrect tests enter the permanent sink. Exact rational branching recurrence and product of per-block probabilities on all nonempty encoded block lists.
* **Format**: literal format soundness of the state machine, malformed input probability zero, full L2 theorem (acceptance 1 on members, at most 1/2 otherwise) and final thinning (2/3 and at most 1/3).
* **RealTime**: explicitly checks that global control uses only the zero test and that increments are independent of the counter value; signed unary-stack realization with one push/pop/no update using a distinguished bottom-most occupied token.
* **PDA**: actual word-by-word signed-stack implementation of all four branches and exact union recognition. This supplies the concrete stack-automaton simulation underlying the context-free conclusion. A general PDA-to-context-free-grammar equivalence is not separately formalized.

Key declarations: `QCounter.source_L1_complement`, `QCounter.source_four_branches`, `QCounter.source_L1_probability`, `QCounter.source_L1_two_sided`, `QCounter.source_L1_stack_union`, `QCounter.source_type_correct`, `QCounter.source_selected_zero`, `QCounter.source_block_update`, `QCounter.source_L2_encoded_probability`, `QCounter.source_malformed_reject`, `QCounter.source_L2_probability`, `QCounter.source_L2_two_sided`.

The second result concerns the fully labelled L2, with a label after every block, not the distinct last-block-unlabelled version discussed in the Kravcevs thesis. No claim about L3, quantum automata in general, or optimality of error bounds is made. Probabilistic acceptance is modeled by the literal finite-state transition branching recurrence; the rational final-state thinning is an exact independent-coin scaling.

## Reproduce

Use a built Mathlib checkout at a090f46da78e9af11fee348cd7ee47bf8dd219d2 and Lean 4.30.0-rc1:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The build checks source hashes, compiles the modules into a fresh temporary directory, imports them anew, compares all axiom reports and accepts only standard Lean axioms. No binary oleans are included.
