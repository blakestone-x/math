# Exact even-uniform CUT sampling in Lean

The endpoint `UniformCut.exact_even_cut_sampling` treats an actual finite hypergraph, with nonnegative real edge weights and positive total weight, uniform positive even rank at least two. The theorem gives the total mass from singleton cuts; the alternating multilinear CUT identity for rainbow edge mass on disjoint cells; an actual halving refinement tree and recursive mass-ratio branch law; the exact acceptance probability r!/r^r over colorings, and conditional output probability w(e)/W for each edge.

The dependent finite-coloring counts and the split identities are checked in the 35 declarations. Repeated rejection trials, capped query complexity and downstream concentration in the parent paper are prose arguments, as are its odd-rank lower bounds.

Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
