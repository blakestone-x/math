# Exact four-sheet regular graph spectral lift

Parent manuscript: [Near-quadratic bit exponent — binary adjacency](https://github.com/blakestone-x/math/blob/aed21131a21d09ac700e9bc333640b05efc491ad/Random-Matrix-Theory/SrivastavaTangWang-HermitianIntegerEigenvalueGaps-NearQuadraticBitExponent-BinaryAdjacency-20270101/paper.pdf), Section 3.1.

The Lean module proves the actual regular diameter-two four-sheet construction, with the explicit finite simple graph on I × (Bool × Bool), four vertices per fiber. Each fiber is a K4; between distinct fibers the lift preserves the first coordinate for an original edge and the second for a nonedge. `liftGraph` is a literal Mathlib SimpleGraph. `card_vertices` establishes 4m vertices; `actual_graph_degree` gives degree 2m+1; `actual_diameter_two` proves Mathlib graph diameter exactly two when the original vertex set contains two distinct elements. `adjMatrix_literal` proves equality between the literal lifted matrix and the Mathlib adjacency matrix.

The character χ(g) = (−1)^(g₁) maps an original vector v to the lifted vector v(i)χ(g). `sheet_character_sum` is the exact four-term character computation in every fiber. `exact_intertwine` proves the matrix-vector identity for arbitrary commutative coefficient rings. `lift_injective` and `original_eigenvalue_lift` prove that every nonzero eigenvector of a zero-diagonal binary adjacency matrix with eigenvalue λ lifts to a nonzero eigenvector of the regular graph with eigenvalue 2λ−1. Thus two eigengaps double over the real field. `source_twoA_sub_I` identifies the source restriction with 2A−I.

This package establishes the complete exact algebraic/graph lift lemma, not the whole asymptotic eigenvalue-gap theorem or lower-bound construction.

Build: pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; invoke bash build.sh. The script checks source hashes, compiles in a new temporary directory, and compares 27 source reports with 27 fresh-import reports, standard axioms only.
