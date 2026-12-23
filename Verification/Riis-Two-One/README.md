# Reproduce the actual two-one all-length proof (Lean)
This project is a clean-checkout build of the actual equal-length strict-triangle exclusion at p=1/16 for exactly two ones per word. It checks **all 92 transitive Riis source modules**, including those distributed across earlier publication folders. The source lock identifies the immutable byte hash and exact repository-relative path of every module, in dependency order. Five source files in supplement/ were absent or different in the earlier public tree; these are the exact compiler-tested versions required by the transitive closure. Earlier historical copies are preserved unchanged.

Use Lean 4.19.0 (commit 6caaee842e94), with Lake. Mathlib is pinned in lakefile.lean and every transitive package is locked in lake-manifest.json. From here, run `bash build.sh`, which obtains the pinned Mathlib cache and recompiles all research modules without prior research .olean files. Alternatively run the GitHub Actions workflow "Riis p16 two-one Lean proof". No credentials are needed. The prepare-only flag verifies the entire source lock without claiming compilation.

The final Lean command prints the actual proposition and demands exactly [propext, Classical.choice, Quot.sound]. No Python theorem oracle or native_decide is used. The proof is for exactly two ones at every length, not the full Q2.

## Independent clean-checkout CI: passed

The [official GitHub Actions run 51250378566](https://github.com/blakestone-x/math/actions/runs/51250378566) completed successfully on commit `e2b123dc83e45874e096fa308f736bbd306b6fbf` at 2026-12-23 05:04:51 UTC. All 92 exact locked research modules were compiled independently from checkout, with Lean 4.19.0 and pinned Mathlib. The actual checked proposition and standard axioms were:

```lean
RiisTwoFullActual.two_no_triangle_all
  (a b c : RiisUnequal.Bits) (n : ℕ)
  (HA : RiisProfile.ones a n = 2)
  (HB : RiisProfile.ones b n = 2)
  (HC : RiisProfile.ones c n = 2) :
  ¬(1 / 2 < RiisUnequal.W RiisP16Normalization.p n n a b ∧
    1 / 2 < RiisUnequal.W RiisP16Normalization.p n n b c ∧
    1 / 2 < RiisUnequal.W RiisP16Normalization.p n n c a)
```

Exact final axiom report: `[propext, Classical.choice, Quot.sound]`. The result is **clean-checkout kernel verified for precisely this all-length two-one proposition**. It does not prove the full Q2 theorem or establish external peer review. A timestamped [CI receipt](CI-PASS-51250378566.txt) records the exact source-lock, compilation, and final proposition evidence.
