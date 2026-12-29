# Kernel-verified bounded-principal-minor theorem

12 actual Lean declarations, 24 standard-only axiom reports after two fresh module/importer checks, Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. No admissions or extra axioms.

For arbitrary finite square matrices over arbitrary commutative rings, the proof establishes the exact expansion of det(I+C) as the sum of principal minors; row divisibility implies determinant divisibility; and if p^k=0 and all but r rows of C are p-divisible, only principal minors of size at most k−1+r are required. The specialization to ZMod(p^k) is proved for arbitrary p,k. This mechanizes the bounded-minor step in the main paper, not the whole automaticity theorem. The continued-fraction block basis, automatic arrays and finite weighted sums, rational coefficient lemma and DFAO construction remain independently audited prose.

Build with a prepared pinned Lean/Mathlib package tree and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks dependency pins and uses fresh temporary outputs, then verifies the standalone importer. Local pinned replay, not a claim of CI or dependency downloads from clean public checkout.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Verification](verification.txt)
Full SHA-256 `93d743fdfd88f954ff0c693afa5cac511ac7b7de212e6ed38b50ae48765a7861`.
