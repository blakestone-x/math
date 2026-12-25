# Author's fresh pinned Lean verification: FMM restricted-difference simplex components

Exact companion manuscript SHA 932deaa17ec8bf62e8f0abb993b72c81bf499ce3ff516621ebc213287d8a80a7, §§3–4. Actual finite all-dimensional barycentric witness theorem, strict non-equality of simplex difference bodies by missing some vertex difference, and exact centered triangle sector inequality equivalence. Not the entire convex-geometric variational theorem, volume/strict uniform inequality, polygon area integration, or original dimension-four counterexample.

The Lean definition restricted c d explicitly quantifies two barycentric vectors a,b summing to one and satisfying for every i: a_i≥0, b_i≥0, c_i≤a_i+b_i, d_i=a_i−b_i. With c an origin barycentric vector (sum one), this is exactly the source restricted difference condition in affine simplex coordinates. The theorem is stronger algebraically and permits arbitrary c. Forward proof sums and bounds; reverse distributes nonnegative slack uniformly across nonempty finite index I. The second theorem proves the source centered triangle sector inequalities without numerical approximations. The third theorem quantifies every finite I with at least three indices, every nonnegative c summing one, and gives distinct i,j such that the actual difference of coordinate vertices is not restricted. This is stronger than merely certifying a special simplex placement; it is precisely the algebraic obstruction in the strict Rogers–Shephard proof. The assumption c≥0 happens to be unused because sum c=1 suffices; compiler warning only. Actual convex-body volume, transfer between affine coordinates and bodies, John normalization, upper semicontinuity and Rogers–Shephard equality remain prose-reviewed.

Pinned source objects, all fresh wrapper tested (relative public filenames; durable private staging prefix Fradelizi-Manui-Meyer-Ndiaye-Restricted-Difference-Simplex-Lean- plus file name and date suffix):
- FMMRestricted.lean 5709 B b7d47bd66bbc0133fcec3ee5f31ca93498aefb42f2f83a7dedaa58f25866d7ef
- Check.lean 371 B 2fc0c15308cb914c4083ac741a090596f6b064d6adb47a2c816bf2994304e815
- build.sh 1642 B 3e8bb6d2973f0e2c540d3154bf1592e9972df2b25368a93461d9bd7a44dbb0dc
- lean-toolchain 29 B 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
- lakefile.lean 243 B 6438658818816fea6e6f412ad8d90b2e0354f90f656366f9d76c1f53acca1c02
- lake-manifest.json 3186 B 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. Mathlib pin a090f46da78e9af11fee348cd7ee47bf8dd219d2. Wrapper validates all nine dependency commits in manifest, builds proof in new object directory using lean -j1 and standalone Check.lean modern module import. Author fresh run EXIT0 proof and EXIT0 standalone importer: proof object SHA 0412f5db89b96c86f7210cdd8c5ba2e48ee558b2c92f44665f3fdc866087ae54. No sorry, admit or added axioms.

Public reproduction (with pinned toolchain/dependencies): chmod +x build.sh; lake exe cache get; ./build.sh. Or set FMM_RESTRICTED_DEPS to existing exact pinned package directory and LEAN_BIN to pinned Lean executable. Source wrapper verified from fresh objects, not yet independent public checkout. Actual 3 theorem source axiom reports and 3 separate importer reports all exactly [propext, Classical.choice, Quot.sound]. Standalone importer printed:

FMMRestricted.simplex_restricted_iff.{u_1} {I : Type u_1} [Fintype I] [Nonempty I] (c d : I → ℝ) :
  FMMRestricted.restricted c d ↔ ∑ i, d i = 0 ∧ ∑ i, max (c i) |d i| ≤ 2
FMMRestricted.centered_triangle_sector (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
  max (1 / 3) x + max (1 / 3) y + max (1 / 3) (x + y) ≤ 2 ↔ x + y ≤ 1 ∧ x + 2 * y ≤ 5 / 3 ∧ 2 * x + y ≤ 5 / 3
FMMRestricted.simplex_vertex_difference_missing.{u_1} {I : Type u_1} [Fintype I] [Nonempty I] [DecidableEq I]
  (c : I → ℝ) (hc : ∀ (i : I), 0 ≤ c i) (hcs : ∑ i, c i = 1) (hn : 3 ≤ Fintype.card I) :
  ∃ i j, i ≠ j ∧ ¬FMMRestricted.restricted c fun k => (if k = i then 1 else 0) - if k = j then 1 else 0

PASS proof module and standalone importer. Exact scope: author-local machine checked algebra and triangle halfplanes, not full geometric theorem. Another worker must replay exact public sources before elevating to independent public-source verification. 
