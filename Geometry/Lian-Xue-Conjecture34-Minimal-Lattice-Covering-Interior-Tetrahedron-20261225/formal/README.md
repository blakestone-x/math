# Lian–Xue Conjecture 3.4 counterexample — full Lean 4.30 formal proof

**All three exact proof sources independently compiled from fresh objects, and modern standalone import passed.** The final theorem LX104.counterexample_LX34 proves the actual full mathematical counterexample, with standard Lean axioms only: compact convex body with nonempty interior; discrete additive subgroup whose real span is all of three-space; covering of every real point; inclusion-minimal among closed convex covering subsets; full-dimensional tetrahedron from four lattice vertices; whole translate inside the interior.

The exact statement is in RTriple = ℝ×ℝ×ℝ with its usual product topology and real vector structure, equivalent to Euclidean three-space. This is stronger than finding one interior vertex. The formalization is a separate self-contained proof of the geometric assertion, not a proof submitted to the external Formal Conjectures repository. A subsequent fresh public-source build from immutable commit 7ee426afcdb9f3cd934e2d30ab8fb4c7be3b22af passed the unmodified public wrapper, including modern standalone import, with all 19 standard axiom reports. No external human review, novelty guarantee, GitHub CI or fresh dependency download is claimed.

- [Final theorem](LianXue104Counterexample.lean)
- [All-real covering and exact finite data](LianXue104.lean)
- [Actual inclusion-minimality](LianXue104Minimality.lean)
- [Author compilation receipt](author-replay.md)
- [Independent fresh proof and standalone import receipt](independent-replay.md)
- [Clean public-source wrapper replay](public-source-replay.md)
- [Exact source checksum manifest](SOURCE-SHA256SUMS)
- [Dependency lock](lake-manifest.json), [toolchain](lean-toolchain)
- [Replay wrapper](build.sh), [standalone check](Check.lean)

Reproduce with Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and its pinned built dependencies. Set MATHLIB_ROOT and LEAN_BIN, then bash build.sh. This wrapper follows the independently executed three-source compile order and modern importer; the exact unmodified wrapper has passed a fresh public-source rebuild and importer.
