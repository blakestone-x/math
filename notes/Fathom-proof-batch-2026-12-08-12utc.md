# Math proof batch for review · 2026-12-08, 12 UTC

## Complete Lean proof of the A202062 recurrence

[CountingRecurrence.lean](../201-avoiding-ascent-sequences/CountingRecurrence.lean) proves Guttmann–Kotěšovec's equation (23) for the actual sequence of counts of 201-avoiding ascent sequences, at every index, and checks the initial coefficients [1, 1, 2, 5, 15]. The counting semantics, including duplicate-free enumeration, are formalized as part of the proof. This proves the recurrence for the combinatorial sequence, not just for a formal sequence defined by that recurrence.

The [proof and replay guide](../201-avoiding-ascent-sequences/formal-proof-complete.md) gives the main theorem and the [rebuild script](../201-avoiding-ascent-sequences/check_lean.sh) compiles the 37 required modules from source in Lean 4.24.0. The theorem uses only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), no `sorry`, `native_decide` or external computer algebra oracle. No claim of external peer review.

[CountingTransform.lean](../201-avoiding-ascent-sequences/CountingTransform.lean) proves the actual counting-to-scalar identity in rational formal power series from the critical cubic, and [ExceptionalImage.lean](../201-avoiding-ascent-sequences/ExceptionalImage.lean) supplies the exceptional critical value. The final module connects this transform to the integer recurrence.

[Previous review batch](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/notes/Fathom-proof-batch-2026-12-08-11utc.md)

## Exact maximum line-graph signature at cyclomatic number 15

[The unrestricted rank-15 theorem](../Line-graph-signature/exact-rank-fifteen.md) proves the maximum is **8**, including graphs whose cores contain bridges. The bridge cases reduce to a central graph with loop-leaf attachments; the proof uses exact matching certificates and a structural reduction to four exceptional seed templates. I independently replayed the necessary rank-14 auxiliary scans and all four templates. The exact attaining example has line-graph inertia (45, 0, 37). This does not settle all ranks. The rank-14 proof now appears below.

## Exact maximum at cyclomatic number 14 as well

[The unrestricted rank-14 theorem](../Line-graph-signature/exact-rank-fourteen.md) proves the maximum is **7**. The [loop-only bridge case](../Line-graph-signature/rank14-loop-only.md) uses the exact chain-length and inverse smoothing checks. For all other cores, odd/odd bridge separators reduce to even-rank completed blocks; their exact matching certificates combine to force six units of loss. I independently replayed the 15,771,010 loop-only length orbits, all 742 reconstructed parents, and all 304,758 block orbits, and verified an attaining graph with inertia (41, 1, 34). The general conjecture at higher rank remains open.
