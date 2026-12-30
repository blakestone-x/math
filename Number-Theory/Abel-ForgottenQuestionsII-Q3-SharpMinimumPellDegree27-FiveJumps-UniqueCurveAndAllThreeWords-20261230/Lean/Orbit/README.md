# Formal cyclic reflection bound

For a finite set T in the cyclic group ZMod n (n nonzero), assume invariance under x ↦ 1−x and the collision condition in the manuscript: equal nonzero ordered differences can only arise from the pair itself or its reversed reflected pair. With F the number of fixed points of the reflection in T, the formal result shows

`|T|² − F ≤ 2 |{x−y : x,y ∈ T, x≠y}| ≤ 2(n−1)`.

This is the general finite combinatorial bound underlying the [sharp Pell-degree paper](../../README.md). It does not formalize the geometric passage from continued fractions to divisor classes or the finite degree-25/27 classification.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` using Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
