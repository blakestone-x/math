# Full genuine two-one all-length strict-cycle exclusion at p=1/16
Actual theorem RiisTwoFullActual.two_no_triangle_all: for every natural n, and every three actual binary words with exactly two ones among their first n positions, impossible to have W(p,n,n,a,b)>1/2, W(p,n,n,b,c)>1/2, W(p,n,n,c,a)>1/2. Lean4.19.0 compiler EXIT0, standard axioms [propext, Classical.choice, Quot.sound]. Not full Q2 (higher counts remain).

All length branches independently compiled EXIT0:
* n≤13: exact rank census/disjoint adjacent exception checker.
* n14–27 and n84–85: actual hybrid finite gate (prefix dominance, tighter exact signed-mass rank gate and packed direct score certificates).
* n28–83: strengthened Abel actual finite gate, 17,651 candidates across 56 lengths, 4,093 near pairs with exact integer Abel inequality and 195 permitted disjoint adjacent pairs; no polynomial residual score computation needed.
* n86–236: uniform exact block certificate (two intervals, chunked 4,799-profile second table).
* n≥237: prior exact genuine analytical two-one tail.

New Abel theorem: exact normalized affine error ≤(24 n u/μ_A) Σ |prefixMass(δ,d+1)|; integer decision gate proved sound for actual W. Permitting arbitrary orientations of disjoint adjacent rank pairs suffices to exclude triangles. The finite list covers all genuine candidate shapes by length/cardinality and exact sortedness.

Build in pinned Lean4.19.0 (6caaee842e94), Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, after previous published Riis foundational modules (finite rank/census/residual/verifier/exception, uniform finite gate/check/conclude, analytical tail237).
Execute ./build.sh in the pinned environment after copying the sources.

Do not trust Python generators: the exact source lists are kernel checked. No native_decide, sorry, admit or nonstandard axioms. Existing mathematical Q2 full result remains published but current Lean formalization stops at low-count complete subcase.

Explicit external direct imports (already compiled and published in earlier Riis packages): Mathlib, RiisActualUniformKernelFormal, RiisFiniteExceptFormal, RiisFiniteIntegerRankFormal, RiisFiniteResidualFormal, RiisFiniteVerifierFormal, RiisTwoOneTail237Formal, RiisUniformFiniteConcludeFormal. All seven external Riis .olean files were confirmed present in the pinned build environment. Their transitive dependencies are those documented in the earlier source packages. The generators are optional and refer to the earlier published author checker; compilation uses the included immutable Lean source, not the generator.

Together with previously checked three-one all-length and the source common-composition/zero-or-one-count proof, this completes formal verification of all low-count cases (≤3 ones). It does not establish the all-higher-count exclusion.

**Further Lean bridge:** [Unified low-count triangle reduction and higher-count catalog geometry](../Riis-Lean-Higher-Count-Catalog-Geometry-0433/README.md) establishes actual score/rank equivalences whenever the two residuals are listed. Exhaustive higher-count residual coverage and global tail still required.

## Clean-checkout reproduction
The [standalone verification project](../../Verification/Riis-Two-One/README.md) locates the 92-file transitive dependency closure by exact SHA-256 and includes the five exact compiler-tested source versions not previously available at matching bytes. It uses a pinned Lean 4.19.0/Mathlib toolchain and requires no local `/tmp` installation. The prepare-only smoke test checked all 92 source hashes and topological import ordering. The fresh full CI replay is a separate verification step; the earlier actual Lean compilation and standard-axiom receipt remain valid evidence. See [the CI workflow](../../.github/workflows/riis-two-one-lean.yml).
