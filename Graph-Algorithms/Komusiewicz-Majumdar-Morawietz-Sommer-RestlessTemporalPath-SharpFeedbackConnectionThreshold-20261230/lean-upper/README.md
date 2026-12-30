# Lean verification: two-token reverse-path scheduler for Restless Temporal Path

This is the substantive finite-state scheduling component of the polynomial algorithm at feedback connection number at most one in the accompanying manuscript, following Komusiewicz–Majumdar–Morawietz–Sommer arXiv:2612.39701v1. The source acyclicity/local nonbacktracking facts and the mathematical derivation of mutual reverse-route uniqueness are prose; this module verifies the actual scheduler theorem under its explicit bridge premise.

## Literal state paths and residual reachability

There are two arbitrary types A,B of local states (in the application, oriented last-contact and current-vertex states), a common vertex type V, physical position functions pa:A→V and pb:B→V, step relations sa,sb, and terminal predicates fa,fb.

- A valid continuation from state s is a literal list l of future states such that s::l is a List.IsChain of the step relation.
- A complete continuation additionally has a successful last state.
- The physical route is the literal current vertex followed by the map of the position function over the future states.
- Residual reachability to a physical vertex is existence of a valid continuation whose route contains it, not an assumed oracle truth.
- `PairComplete` means both local continuations are complete and the actual physical route lists are disjoint, quantified via exact membership. The completion lists are explicit throughout.

Successful terminals are assumed absorbing for completeness, as in the manuscript's local-state construction. Individual local temporal paths' simplicity follows in the application from the source temporally acyclic nonbacktracking lemma, not from this abstract scheduler alone.

## Explicit mutual reverse-prefix premise

`Bridge` for states a,b is an actual common vertex list R starting at pa(a) with next u, whose reverse starts at pb(b) with next v. Its two requirements are:

* Every valid left continuation visiting pb(b) has R as its physical prefix.
* Every valid right continuation visiting pa(a) has reverse(R) as its physical prefix.

The source residual mutual reachability lemma supplies precisely this premise when both cross-reaches exist. The bridge is not a postulated disjoint completion or a soundness conclusion. The theorem derives that visiting the old other position forces visiting its next bridge vertex, and that a continuation reaching the other position must actually start with the designated first bridge edge. These facts are proved by list prefix membership and cons equality.

## Actual scheduler and proof

`Permitted` is a genuine binary relation on pairs of local states. Its three move types specify exactly the physical collision checks and local legal transitions:

1. Left single move when the right side cannot residually reach the old left position, or when the left move uses its first bridge edge.
2. Right single move under the symmetric condition.
3. Both move when a mutual bridge exists and each moves off its designated bridge first edge, checking both old/new positions and distinct new positions.

Freezing an absorbing successful token is covered by the unreachable rule, since a terminal cannot reach a different physical vertex.

The kernel checks each actual backward-extension case: `left_prepend_sound`, `right_prepend_sound`, `both_prepend_sound`. A disjoint pair of complete destination continuations is prepended with the permitted contact state(s), preserving local chain validity and disjoint physical vertex lists. The mutual bridge guard is used exactly where the paper's potential collision with a discarded position would otherwise occur. `permitted_backward` then proves the abstract extension lemma for the whole move relation.

`scheduler_sound` proves by backward induction on a successful reachability sequence that a disjoint pair of full continuations exists at its starting state. It does not discard or assume away old positions.

`scheduler_progress` proves that any existing disjoint pair of complete continuation lists is either at an accepting state or admits one actual permitted move toward strictly shorter total remaining lists. It considers finished tokens, one-way nonreachability, and all mutual bridge first-edge cases. This uses the explicit premise that mutual residual reachability between distinct positions supplies a Bridge. `scheduler_complete` uses strong induction on total remaining contacts to prove reachability of an accepting pair state.

Finally `scheduler_iff` proves the precise conditional finite-state theorem:

    (there exist two disjoint complete continuations at start)
      ↔ (an accepting pair is reachable by Permitted from start).

This is the exact two-token scheduling equivalence, not a mere arithmetic check. The derivation of the bridge premise from temporal acyclicity, individual temporal simplicity from local nonbacktracking, feedback-edge guessing and recognition, the full contact-state implementation, and polynomial running-time/complexity inference remain prose. No claim is made here about a scheduler for three or more tokens.

## Build

Pinned Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and exact manifest dependencies. After normal pinned dependency/cache preparation:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

This compiles the actual source into a fresh build directory and independently imports it in Check.lean. It compares 23 source/importer axiom reports; warnings, errors, unexpected axioms and dependency revision mismatches are rejected. The original pinned standalone exact source run passed cleanly; independent fresh module/importer replay is performed before release.
