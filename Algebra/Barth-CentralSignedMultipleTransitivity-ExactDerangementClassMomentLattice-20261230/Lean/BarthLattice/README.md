# Lean formalization of the derangement class-moment lattice

The modules formalize prime-local lattice synthesis, the class moment counting identities, and a prime-local construction for remainder at least four. They use actual permutations and cycle types, not a finite range substituted for the theorem.

- `BarthLattice.lean`: 29 declarations (including lattice equality given the stated local pair certificates, disjoint edge/cycle incidence counts, and factorial valuations).
- `BarthClasses.lean`: 17 additional declarations, including actual class cardinality and denominator identities, actual moment-column membership, and the completed prime-local case for (4\le r<p).

Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`. Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 are pinned. Build both modules and separate importers; reports must match.

The exact unconditional lattice theorem in the manuscript additionally uses the remaining prime-local remainder cases and an odd-class incidence parity argument, which are not yet formalized here.
