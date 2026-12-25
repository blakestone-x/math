# Bausch–Cubitt all-fixed-power doubly stochastic divisibility: actual even sign rigidity Lean author receipt, December 25, 2026

Author-local source build AND fresh wrapper and separate standalone importer EXIT0. This formalizes the exact finite-real-matrix sign-rigidity argument in Lemma 2 of the reviewed v3 manuscript (SHA256 2d4e8f7c68f069d3ce7c502fc653fb9a1ce6e7ac8d3ac9ca0fa8568c382461ea), under its explicit spectator decomposition, not the complete hardness theorem. The final statement derives E²=F² from a common real orthogonal signed eigenbasis, derives D signed row sums from the constant eigenline, derives E nonnegativity and row stochasticity by averaging the actual 3×3 flag blocks, establishes |D|≤3E/2 entrywise and the row L1 difference ≤291/500, rules out the opposite eigenvalue sign by the maximum-coordinate eigenvector bound, and obtains D=sE and B≥0 from c>0 and actual flag nonnegativity. It assumes E,F symmetric, F diagonal≥47/50, all lam≥93/100, signed spectral equations, a constant eigenline of eigenvalue1, and nonnegative row-stochastic actual flag matrix. It does not construct the common spectral decomposition from arbitrary root candidates, prove the spectral separation lemma or the ∃R reduction.

Official Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a. Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; wrapper guards all nine git dependency revision pins, uses only dependency objects and creates entirely fresh proof-object directory. On public clone, from package folder run `lake update` using included manifest/lean-toolchain, `lake exe cache get` (official mathlib cache), then `bash build.sh`; alternatively use `DS_EVEN_DEPS=/path/.lake/packages LEAN_BIN=/path/lean bash build.sh`. The author's run used pinned existing dependency cache, no reuse of DSEvenSign objects. This is not yet independent public-source replay. Standalone modern importer uses module/public import; actual proposition printed and axiomchecked. No sorry, admit or custom axiom declarations; all 17 source axiom reports and three importer reports standard [propext, Classical.choice, Quot.sound].

Exact source and configuration SHA256 values:
```
4d656a4d923ed9cf1754372dca6e5025df41ec418da043f8fd0c64541c31a4c4  DSEvenSign.lean
495927f32b623090fd8ebf3f29ac79679c89e5b6dfb09535a6774d24bf2306af  Check.lean
768b43cd68a0f99930b2ffb540f130f5d02c52a1f382f394de251996e7bbe639  build.sh
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
f174234b476ab8105f28802bba923f5b04df0d345efc20d00a4b923341e2bb7c  lakefile.lean
81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0  lake-manifest.json
```

Author fresh-object wrapper: EXIT0. Public object SHA256 6f40bd12e2924538cfc3afa1b87d4aa928a6c6b1ad411713d26c6a78c789ba1b; private proof object SHA256 104817d63f7d9badcd2bdd2c0d66cec498147cecb145f584f875d6df6e620419; complete build log SHA256 4029391bfbfe8b4350b1b66c45c8c4a7cbec0af779b8ed03acaf4158590d3aa3. Harmless unused section-variable linter warnings only.

Actual compiler reports and final importer propositions:
```
'DSEven.block_domination' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.exposed_nonnegative' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.row_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.real_eigenvalue_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.matrix_sign_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.orthogonal_rows_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.signed_difference_abs' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.spectral_alternative_of_signed_basis' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.row_square_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.even_sign_flag_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.flag_average' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.flag_stochastic_average' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.constant_eigenline_rowsum' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.actual_even_sign_flag_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.square_eigenvector' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.square_equal_of_signed_basis' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.even_sign_rigidity_from_spectators' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT0 DSEvenSign
DSEven.even_sign_rigidity_from_spectators.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (E D F B V : ι → ι → ℝ) (c s : ℝ) (lam es ds : ι → ℝ) (hc : 0 < c) (hs : s = 1 ∨ s = -1)
  (hes : ∀ (k : ι), es k = 1 ∨ es k = -1) (hds : ∀ (k : ι), ds k = 1 ∨ ds k = -1) (hlam : ∀ (k : ι), 93 / 100 ≤ lam k)
  (horth : ∀ (i j : ι), ∑ k, V i k * V j k = if i = j then 1 else 0)
  (hEeig : ∀ (i k : ι), ∑ j, E i j * V j k = es k * lam k * V i k)
  (hDeig : ∀ (i k : ι), ∑ j, D i j * V j k = ds k * lam k * V i k)
  (hFeig : ∀ (i k : ι), ∑ j, F i j * V j k = lam k * V i k) (hEsym : ∀ (i j : ι), E i j = E j i)
  (hFsym : ∀ (i j : ι), F i j = F j i) (hdiag : ∀ (i : ι), 47 / 50 ≤ F i i) (k0 : ι) (v0 : ℝ) (hv0 : v0 ≠ 0)
  (hconst : ∀ (i : ι), V i k0 = v0) (hlam0 : lam k0 = 1) (hs0 : ds k0 = s)
  (hT : ∀ (a b : Fin 3) (i j : ι), 0 ≤ DSEven.flagBlock E D (fun i j => c * B i j) a b i j)
  (hrows : ∀ (a : Fin 3) (i : ι), ∑ b, ∑ j, DSEven.flagBlock E D (fun i j => c * B i j) a b i j = 1) :
  (∀ (i j : ι), D i j = s * E i j) ∧ ∀ (i j : ι), 0 ≤ B i j
DSEven.actual_even_sign_flag_rigidity.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (E D F C V : ι → ι → ℝ) (s : ℝ) (lam es ds : ι → ℝ) (hs : s = 1 ∨ s = -1) (hes : ∀ (k : ι), es k = 1 ∨ es k = -1)
  (hds : ∀ (k : ι), ds k = 1 ∨ ds k = -1) (hlam : ∀ (k : ι), 93 / 100 ≤ lam k)
  (horth : ∀ (i j : ι), ∑ k, V i k * V j k = if i = j then 1 else 0)
  (hEeig : ∀ (i k : ι), ∑ j, E i j * V j k = es k * lam k * V i k)
  (hDeig : ∀ (i k : ι), ∑ j, D i j * V j k = ds k * lam k * V i k) (hEsym : ∀ (i j : ι), E i j = E j i)
  (hFsym : ∀ (i j : ι), F i j = F j i) (hdiag : ∀ (i : ι), 47 / 50 ≤ F i i)
  (h2 : ∀ (i : ι), ∑ j, E i j * E j i = ∑ j, F i j * F j i) (k0 : ι) (v0 : ℝ) (hv0 : v0 ≠ 0)
  (hconst : ∀ (i : ι), V i k0 = v0) (hlam0 : lam k0 = 1) (hs0 : ds k0 = s)
  (hT : ∀ (a b : Fin 3) (i j : ι), 0 ≤ DSEven.flagBlock E D C a b i j)
  (hrows : ∀ (a : Fin 3) (i : ι), ∑ b, ∑ j, DSEven.flagBlock E D C a b i j = 1) :
  (∀ (i j : ι), D i j = s * E i j) ∧ ∀ (i j : ι), 0 ≤ C i j
DSEven.square_equal_of_signed_basis.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] [Nonempty ι] (E F V : ι → ι → ℝ)
  (lam es : ι → ℝ) (hes : ∀ (k : ι), es k = 1 ∨ es k = -1)
  (horth : ∀ (i j : ι), ∑ k, V i k * V j k = if i = j then 1 else 0)
  (hEeig : ∀ (i k : ι), ∑ j, E i j * V j k = es k * lam k * V i k)
  (hFeig : ∀ (i k : ι), ∑ j, F i j * V j k = lam k * V i k) (i j : ι) : ∑ k, E i k * E k j = ∑ k, F i k * F k j
'DSEven.even_sign_rigidity_from_spectators' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.actual_even_sign_flag_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'DSEven.square_equal_of_signed_basis' depends on axioms: [propext, Classical.choice, Quot.sound]
PASS proof module and standalone importer.
```
