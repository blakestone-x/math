# Exact 48-vertex regular cograph spectral counterexample

This formalization establishes the finite counterexample in [the immutable source manuscript](https://github.com/blakestone-x/math/tree/127e0efc45e0e7a0c034e787cded5ea4f8631090/Graph-Theory/AllemChenTura-WangHuang-MannaMandalTura-RegularCographSpectralDetermination-Negative-SimultaneousEightMatrixExponentialMateFibers-20270102). 

The vertex type is literally `Fin 4 × Fin 12`. Blocks 0 and 1 contain four disjoint triangles each, blocks 2 and 3 contain three disjoint squares each. The block joins for P are 0–1 and 2–3, for R they are 0–2 and 1–3. `graph false` and `graph true` are P and R; their complements are G and H. The induced-four-vertex-path-free definition `P4Free` is the standard forbidden-induced-subgraph characterization of cographs (the proof gives pairwise distinctness via the three edges and three nonedges). Both complements are connected and 33-regular. They are not graph-isomorphic: the property of having a neighbor with exactly 13 common neighbors distinguishes the triangle and square blocks in P and R, and is constant along edges only in P. 

`exact_orthogonal_similarity` proves the literal rational Householder conjugation, with U = I − vvᵀ/12 and v equal to +1 on block 1, −1 on block 2, and zero otherwise. `counterexample` combines the actual graph statements and characteristic polynomial equality for Mathlib's adjacency and Laplacian matrices. `simultaneous_three_matrix_span` gives conjugacy for any rational linear combination of I, J and the complementary adjacency matrix. The infinite exponential family and all eight named matrix definitions are not formalized here. 

## Reproduction

Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with dependencies built. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. It verifies source bytes, compiles five isolated modules, then independently imports the final module and checks all 59 axiom reports match and contain only standard axioms. No native decision oracle is used; finite local checks use kernel `decide`.
