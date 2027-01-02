# Actual chronological token semantics for all lengths

Immutable parent: https://github.com/blakestone-x/math/blob/60fe06b002fc13891444a2e309762eec992dc3ba/Graph-Theory/AndradeAraujoMorelleSauSilva-GoodEdgeLabelings-Question2Negative-BoundedDegreePlanarChains-StrictBackboneFiniteStateCertificate-20270102/proof.md.

This proves the mathematical bridge from the finite normalized-state certificate to a genuine chronological event process on absolute vertex symbols. `GelToken.tokens` gives the actual source identity at every vertex after an arbitrary event list, and `occupiedPatterns` is the set of nonempty occupied membership patterns restricted to active vertices. Fresh-token introduction, exact collision testing, set-union update and forgetting projection are proved. `EncodedRep` identifies every occupied pattern and the active set with the actual token patterns under an injective absolute-to-relative encoding. Every successful normalized event extends the chronological list with no collision, and shift/forget preserve the representation. LiveBound and SeenBound are actual invariants preventing any discarded vertex from reappearing in a later event.

The main theorem `GelChain.absolute_all_length_noCollision` asserts no source-token collision occurs anywhere in the complete chronological list of absolute events for any positive integer M. This is not merely checker success or a finite computation. Together with the earlier generic temporal-Walk uniqueness theorem, actual temporal walks in that absolute event graph are unique.

Remaining distinct scope: converting ordered events to the original weak-label simple-path criterion, the literal graph edge-to-event embedding, and the degree/planarity/pathwidth claims are not part of this packet.

Build against pinned sibling packages and Lean/Mathlib, via a fresh temporary directory with exact manifest checks and matching source/fresh-import reports.
