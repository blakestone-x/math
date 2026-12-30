# Formal lattice-width results for Reznick's conjecture

The first 40 declarations establish actual concrete geometry for the two clean lattice tetrahedra T(3,5,23) and T(3,5,17). The formalization uses Mathlib's real convex hull of four literal vertices, actual topological interior and frontier, integer point classifications via exact rational barycentric inequalities, and minimum lattice width over all nonzero integer linear functionals with actual real image extrema.

Endpoint theorems `Reznick.reznick23_counterexample` and `Reznick.reznick17_counterexample`: the clean frontier, exactly two/three interior lattice points, width exactly three, minimizing directions, and missing strictly intermediate planes are proved. These are the explicit negative witnesses in [the parent paper](../../README.md). The companion module ReznickDiscrete contains 25 declarations. Its endpoint `Reznick.actual_width_bound_of_volume` proves the actual lattice-width inequality for k ≥ 6 under N ≤ 36(k+1), via explicit integer range anticodes and pigeonhole modulo N. The external volume bound and small-k classification remain cited prose inputs.

Reproduce with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
