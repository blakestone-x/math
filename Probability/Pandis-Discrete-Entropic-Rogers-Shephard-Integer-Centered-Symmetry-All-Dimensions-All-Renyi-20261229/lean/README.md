# Lean-verified convex lattice residue counting

10 actual Lean declarations, 20 standard-only axiom reports from fresh proof module and standalone importer. No admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Actual integer-coordinate residues modulo q, divided difference reconstruction and injection, finite-set count and stronger arbitrary-set theorem: if B finite and divided differences of each common-residue pair in A lie in B, then A is finite and |A|≤q^d|B|. Literal convex symmetric real K containing zero yields divided-difference membership for q≥2a≥0 (q positive integer), hence the lattice dilation count including finiteness of the counted dilate. In particular factor 4^d doubling and finite lattice difference-set bound |A−A|≤4^d|A|. No closedness/boundedness/full-dimensionality premise is added.

The Gibbs layer cake, convolution and full Rényi entropy comparison, and half-center counterexamples remain mathematical prose. No full entropy Lean verification claim.

Build with prepared pinned packages and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script verifies pins and compiles fresh proof/importer. Local pinned replay, not public CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full SHA256 `a5c71b423e0d65f3e799301895211bd1da603f429851dc718fc4e399cb95f257`.
