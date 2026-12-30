# End-to-end quadratic graph kernel

`quadratic_kernel_graph` constructs an actual finite loopless symmetric graph from a vertex cover of size k and any common finite rational edge alphabet with at least two values. It preserves the cover size and the existence of a symmetric permitted weighting with different incident sums on every adjacent pair. The reduced vertex count is at most 6k²+2k, or 4k²+2k for a one-sign alphabet. Singleton cases have separate actual degree/sum theorems. The complexity and bit-size analysis remains in the parent manuscript.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` using Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
