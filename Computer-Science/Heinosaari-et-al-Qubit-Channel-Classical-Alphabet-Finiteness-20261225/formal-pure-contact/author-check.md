# Author source and fresh pinned wrapper PASS: exact affine ball rank-two pure contact obstruction

Frozen 2026-12-25. Formalization by Recovery4, independent of the original prose theorem's authorship (Recovery4 audited that earlier prose theorem). **Author-local source compile and fresh object rebuild/standalone import succeeded.** Not independent public-checkout replay; that must be performed by a separate agent after publication.

## Exact actual final proposition
Lean's independently imported theorem:
```
QubitTangent.affine_ball_rank_two_pure_contact.{u_1, u_2} {E : Type u_1} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {F : Type u_2} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ E] (L : F →ₗ[ℝ] E) (c : E)
  (hrank : 2 ≤ Module.finrank ℝ ↥L.range) (w : F) (hw : ‖w‖ ≤ 1) (hcontact : ‖c + L w‖ = 1) (P : Finset E)
  (hP : ∀ x ∈ P, ‖x‖ ≤ 1) : ¬∀ (z : F), ‖z‖ ≤ 1 → c + L z ∈ (convexHull ℝ) ↑P
```
This is the actual rank-at-least-two geometric sphere-contact obstruction, not a scalar illustration or assumed convex hull abstraction. It quantifies arbitrary finite sets P of unit-ball vertices, arbitrary finite-dimensional real inner product output space E, any real inner product input space F and linear map L, arbitrary contact preimage w in the unit ball, and arbitrary translation c. It proves the full affine unit-ball image cannot be contained in the actual Mathlib convex hull of P. It does not assume a tangent, sphere preimage, positivity of L or CPTP. A sphere-contact affine image already satisfying K⊂B is a special case.

The preceding general theorem applies without finite-dimensional output if the image has a vector outside the line of L w. The intermediate theorem establishes sphere preimage rigorous from nonconstancy: for interior w, tiny ± steps in any noncollapsed direction imply two sphere-supporting outputs, both equal the contact by unit support equality. Contradiction. The arbitrary tangent is constructed by Gram–Schmidt on a vector whose image is not in span(L w); dimension estimates prove its existence from rank≥2. In the actual convex hull, a finite supporting slope persists by affine convexity, constructed by finite maximum over quotient gaps; each gap vanishes only at the unique contact point. Rational parametrization of the circle has exact unit norm. Comparing all real t in rational tangent path, supporting inequality forces tangent perpendicular to contact; finite supporting slope forces tangent squared norm zero. No differentiability, limiting angle formalization, or omitted equality case.

Source manuscript: `the corresponding research note`, SHA2824550e8e9964b530e97ec902e12e73c936bdc9d80c2ccff5fef0bb23d1a44e. Its pure-output contact lemma is precisely formalized and dimension-independent. **Scope boundary:** the nonnegative-rank/polytope equivalence, strict interior quantitative finiteness via polyhedral lifts, rank-zero/one classical communication, Bloch correspondence and complete quantum communication theorem remain prose. Only this exact geometric obstruction is formal-verified locally.

## Exact immutable source and reproducibility files
All durable note byte counts and hashes were read back and recalculated after writing. Prefix in every note is `the corresponding research note`, suffix `-20261225`:

| Filename | Bytes | SHA256 |
|---|---:|---|
| QubitTangent.lean | 14727 | 750b329e9e7d9b202ba0022db730a06d876ae1633450b60a8ff5df7ea9ebed97 |
| Check.lean | 602 | 1f12164dc1cfc1b1ba15acab46745995b717c699d51c62a33fd6231481e31ff0 |
| build.sh | 1639 | 2475770fc1f84d2265daea50e19a052b5d3946471268d17a25fcd18f53501015 |
| lean-toolchain |29|1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76|
| lakefile.lean |242|5fd67f72fb8fe5eba9ea46721599dac69df2e4ec2abce47d4004a4e241acba6f|
| lake-manifest.json |3186|81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0|

## Actual verification
Local workspace `the local working directory`. Official Lean 4.30.0-rc1 release binary, commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Locked dependency versions checked by wrapper (all nine git HEADs). Actual command from workspace:
```bash
ROOT=$(dirname "$PWD")
QUBIT_TANGENT_DEPS="$ROOT/simplex-pegden-cold/.lake/packages" \
 LEAN_BIN="$ROOT/lean-4.30.0-rc1-linux/bin/lean" bash build.sh
```
Fresh object build the fresh proof directory Source compiled EXIT0, independent importer `Check.lean` EXIT0. Wrapper complete exit code 0. No candidate source was imported from author object directory. The fresh importer module uses `module; public import QubitTangent`, verifies the exact five final propositions and prints axioms. Source and importer both print only [propext, Classical.choice, Quot.sound]. Source checks 10 declarations, separate importer repeats 5, total 15 standard axiom reports. No sorryAx; source text scan no sorry/admit/axiom declaration. Earlier iterations had errors and were fixed; this exact final source had no warnings or errors.
Fresh objects:
- QubitTangent.olean SHA129f17446faa14681955e58299d85300f950089fe25b38d601a9e897af2b5eac
- QubitTangent.olean.private SHAcf88ca22b890725f4374ad33497a00c873679478bdf0b7c03522cf8cd6e6f97f
- QubitTangent.olean.server SHAef37ca06bd73e780ca11a92bac88e14ab2d53eeb8a2ff366f9b7fa7715ac6653

Public replay instructions: create separate checkout exact source files and manifest, install the pinned toolchain, run lake update/cache fetch using the locked manifest and ensure package HEADs match wrapper; execute `bash build.sh` with default .lake/packages or a separate pinned dependency cache. The wrapper builds proof objects in a fresh mktemp and launches standalone importer; no copying proof objects is allowed for independent verification. This receipt records no external peer review or public independent replay. No extra solve count.
