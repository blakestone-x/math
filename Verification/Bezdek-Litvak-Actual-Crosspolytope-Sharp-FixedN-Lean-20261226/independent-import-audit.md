# BezdekLitvakCore independent exact object import PASS

Root's fresh object directory <fresh build directory>. Exact frozen source <frozen audit artifact> 10630 UTF-8 bytes SHA256 333aee1de56cf66fad43bad7ed3949bcb1dafe04d2d9155f3317c79d0adb3787 independently computed and exactly matched staged BezdekLitvakCore.lean on filesystem. Staged Check.lean 570 bytes SHA256 1e8567202c7d13a0c0cf97af98681ef6d6f876ef6f147851fb1c9a927b0f0b3d. Root fresh BezdekLitvakCore.olean 482608 bytes SHA256 69de193ae5d892ac0a9b8a38b76c8302bb17265904e186df2703400b8982d9c0.

Independent read-only worker ran actual standalone importer: set LEAN_PATH to that fresh object directory then nine restored pinned dependencies. Verified exact Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Cli f7d0ca7c926cdde0562af20394dd25d028b839a5; LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843; Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057; aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21; batteries bf597c77bf9b8e66720d724928207f5911533113; importGraph 4411c5f89c797401c609b3a946c8874569e69731; mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; plausible 264309b5c0c10e569025a53ab6440a45c03133e4; proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf. Actual lean -j1 --root=<root fresh obj> Check.lean exited 0, all 9 axiom reports standard only, 2 actual theorem type checks.

Scope: actual CrossBody = finite real coordinates with L1 sum≤1; InPlank actual closed |x_i|≤1/(N−r+1), ordinary coordinate range attained [-1,1], actual r-cover by counting strict outside coordinates, exact total relative width N/(N−r+1). Strict cost<r for 2≤r<N; explicit N3,r2 3/2. General lower bound is conditional on hBall for the actual one-cover subfamilies; no Lean formal proof of Ball's ordinary affine plank theorem or external geometric instantiation for arbitrary convex sets is claimed. Combinatorial fixed subset averaging and subfamily cover are actual fully quantified finite statements.

Actual compiler output:
'BezdekLitvak.coordinate_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.coordinate_attained' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.crosspolytope_actual_r_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.crosspolytope_total_relative_width' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.crosspolytope_cost_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.octahedral_double_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.fixed_subset_average' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.subfamily_is_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'BezdekLitvak.fixed_N_lower_from_Ball' depends on axioms: [propext, Classical.choice, Quot.sound]
BezdekLitvak.octahedral_double_cover :
  (∀ (x : Fin 3 → ℝ), BezdekLitvak.CrossBody x → 2 ≤ BezdekLitvak.coverCount 2 x) ∧
    ∑ _i, (BezdekLitvak.threshold 3 2 - -BezdekLitvak.threshold 3 2) / (1 - -1) = 3 / 2
BezdekLitvak.fixed_N_lower_from_Ball.{u_1} {X : Type u_1} {N r : ℕ} (hr : 1 ≤ r) (hrN : r ≤ N) (p : Fin N → X → Prop)
  (w : Fin N → ℝ) (hcover : ∀ (x : X), r ≤ {i | p i x}.card)
  (hBall : ∀ (s : Finset (Fin N)), (∀ (x : X), ∃ i ∈ s, p i x) → 1 ≤ ∑ i ∈ s, w i) : ↑N / ↑(N - r + 1) ≤ ∑ i, w i
PASS_STANDALONE_IMPORT

