# The complete twelve-hull case of Erdős–Pach #132 at seventeen points

**Theorem.** Every planar set of seventeen distinct points with exactly twelve strictly extreme vertices has two distinct positive distances each occurring at most seventeen times. The other five points may lie on hull edges. This theorem uses the published finite-distance classification pinned below. It does not assert the conjecture for all seventeen-point sets or for arbitrary sizes.

If there were a counterexample, the pinned [seventeen-point reduction and no-three-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) would force exactly eight distinct distances. The diameter occurs, and the seven shorter lengths each occur at least eighteen times, so there are at most `binom(17,2)-7×18=10` diameter pairs. There must be at least four: if there were at most three, choosing one endpoint from each would give a diameter cover of size at most three, contrary to the pinned theorem.

Every remaining diameter multiplicity is now eliminated:

| Diameter pairs | Completed proof |
|---:|---|
| 4 | [Batch 948](../../../notes/Fathom-proof-batch-2026-12-10-948utc.md) |
| 5 | [Exact certificate in this batch](five-diameters.md) |
| 6 | [Batch 945](../../../notes/Fathom-proof-batch-2026-12-10-945utc.md) |
| 7 | [Batch 946](../../../notes/Fathom-proof-batch-2026-12-10-946utc.md) |
| 8 | [Batch 940](../../../notes/Fathom-proof-batch-2026-12-10-940utc.md) |
| 9 | [Batch 942](../../../notes/Fathom-proof-batch-2026-12-10-942utc.md) |
| 10 | [Batch 926](../../../notes/Fathom-proof-batch-2026-12-10-926utc.md) |

This enumerates all possible diameter multiplicities without requiring a blanket forest reduction. Other hull sizes and the full conjecture are outside this theorem.
