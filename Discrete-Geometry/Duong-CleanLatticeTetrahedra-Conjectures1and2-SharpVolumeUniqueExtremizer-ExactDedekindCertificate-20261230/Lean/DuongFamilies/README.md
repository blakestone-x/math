# Duong’s clean tetrahedron extremizer and residue families in Lean

The endpoint `Duong.duong_actual_extremizer` proves, for every natural number k, that the literal tetrahedron with vertices 0, e₁, e₂ and (2k+1,4k+3,12k+8) has only its vertices on the lattice frontier, exactly k interior integer points, and integer determinant 12k+8.

The companion declarations prove the general interior-lattice-point/height-one bijection under nonzero residue hypotheses, unit rescaling of residue counts, and exact count and equality properties of the three explicit residue families. This formalizes the extremal construction and its arithmetic geometry. The global volume upper bound and the exhaustive effective classification of all residue families in the parent paper remain the separate computer-assisted proof.

Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh` from a repository checkout.
