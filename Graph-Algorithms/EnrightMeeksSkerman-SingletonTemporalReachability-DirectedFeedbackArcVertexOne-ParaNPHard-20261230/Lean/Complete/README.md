# Complete finite combinatorial reduction and exact optimum

For the explicit padded oriented graph in the [temporal reachability paper](../../README.md), the Lean package establishes the entire finite reduction: the graph is weakly connected and admits a feedback arc and feedback vertex of size one, certified sharp by an actual directed triangle. Every feasible ordering yields a vertex cover of size at most h. Conversely, every such cover produces a canonical pre/post ordering, with actual increasing walks and reachability counts controlled.

The construction compresses its distinct numeric times to consecutive integers 1 through the exact number of arcs, preserving reachability. The checked exact optimum equals K on Vertex Cover yes-instances and K+1 otherwise. This proves the finite mathematics underlying the sharp zero/one feedback-number complexity boundary; the complexity-class argument and polynomial-size reduction inference remain in prose.

The package includes the exact earlier necessity source plus the complete supplement so it can build independently. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
