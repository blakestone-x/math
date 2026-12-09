# Batch 776: an unconditional aperture bound within the diameter-forest residual

In the stipulated 17-point residual (at most eight distances and a subcubic diameter forest with at most ten edges), [the existing circle theorem](https://github.com/blakestone-x/math/blob/a6c7cd65c417135877685510093e60a9aa482879/Erdos-132-convex-lattice/n17-diameter-cover/eight-circle-reductions.md) excludes eight cocircular points. The no-eight-cocircular condition of [batch 770](Fathom-proof-batch-2026-12-09-770utc.md) therefore holds automatically in this residual. **Every connected seven-edge support** has \(T>33/20\), not just the nonmonochromatic ones.

Write \(d\) for the greatest nonunit distance when the diameter is 1, and \(k\) for the number of nontrivial diameter components. The earlier [circular aperture budget](https://github.com/blakestone-x/math/blob/dc00fba38cd362c09071ed0af072618ccaed8446/Erdos-132-convex-lattice/n17-diameter-cover/forest-monochromatic-seven-edge/README.md#additional-exact-circular-aperture) gives \(\sum_i\alpha_i+2k\arccos d\le\pi\). The sum includes the within-component angular span of any connected seven-edge support, since all its edges are ordered in the same lifted semicircle. Its presence thus implies \(k\le4\) by the edge budget and
\[
 d>\cos\!\left(\frac{\pi-33/20}{2k}\right).
\]
This corollary combines the new aperture bound with existing results; it does not settle the full 17-point case.

Separately, the [alternating-core certificate](../Erdos-132/alternating-circle-four-phases/README.md) sharpens the independent degree sieve from batch 773 to **four angles** for any noncentral off-circle point under its seven-label and small-angle hypotheses. It is an independent geometric result, not a new elimination of the alternating core in the 17-point program, where the existing cocircularity theorem already rules out that core.
