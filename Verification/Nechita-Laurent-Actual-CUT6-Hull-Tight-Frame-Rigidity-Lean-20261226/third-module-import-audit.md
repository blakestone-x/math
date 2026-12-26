# Nechita–Laurent exact triple-module independent standalone PASS

All three fresh compiled objects and exact checker in <fresh build directory> independently replayed with official Lean 4.30.0-rc1 and pinned restored Mathlib dependency set, direct invocation lean -j1 --root=<object directory> Check.lean, LEAN_PATH fresh object directory followed by all dependency .lake/build/lib/lean paths. Exit 0, 85 reports, every one exactly [propext, Classical.choice, Quot.sound]. No additional axioms, sorry or admit in this scope. Fresh object hashes:
- NechitaRigidity.olean 6905752 B SHA7fc6ebdc05e5104117ae0575486dd8a289986fbbd3ce0e74db20357d3287fd43.
- NechitaCut.olean 901408 B SHAada39ae332773b58f6c9c82c5b32003e31fb2f568bd1ec987626ff33b25dd207.
- NechitaGeneral.olean 792104 B SHA7e9d314da9e7e1938802a27b10e08e6ee09abef6b88a6de82da2f787c9eae136.
Exact staged sources match previously frozen Core SHAfa2fdc307f85ba22d06e871bacefb24c0c861e41143e95770f1c14af236b32e0, Cut SHAb53958584b5511bebab0bb4fd03bc9c67515d2af18e966058f9fc515d5b177f0, General 12750 B SHAa8266897c6ab8a246578aabbd3a489fad32b3709fa7698096fd4738323540a23. Checker 4657 B SHAa3e5409b231bcb9a690ff6bdce311e742d075adc40cbddda319ad1215142cefc. Independently also direct-elaborated General exact source plus its 21 checker reports on earlier fresh Core/Cut objects: exit 0, same standard axioms.

Semantic PASS for General: L=Fin 3 ⊕ Fin 3 is six labelled indices, Vec actual real 3-vectors. UGram is literal dot products; UCont=(I+2UGram)/3. Actual assumptions unit norm, UFullTight 2I, UMax all sign sums squared ≤10 (all 64 unrestricted sign assignments). FacetTypes asserts every listed coefficient vector squared norm≥3 and equality forces all coefficients signed zero. CompleteFacets explicitly asserts the credited finite CUT6 facet sufficiency in the symmetric diagonal-one affine space, not a proof of the facet list. CutHull literal nonnegative weights on all 64 sign outer products, total1. General proves trace Gram²=12 and contracted objective10. A strict sign vertex exists using all-plus and each single flip; all saturated would force each total-vector dot u_i=1, hence total norm²=6 conflicting with 10. Every facet value is ≥1 by positivity; if all strict, finite ray from a strict vertex beyond contraction satisfies facets while objective >10, contradiction. Active facet yields squared coefficient norm3 and zero signed sum. Signed-zero support has card exactly3; extracted labels pairwise distinct, each coefficient ±1 and vector sum zero coordinatewise. No oriented-triangle assumption at this stage. Core/Cut earlier separately audited oriented-coordinate rigidity and credited exposed-ray reduction; bridge that maps arbitrary selected zero triangle into the specific oriented coordinates and source quantum reduction remain outside current triple theorem. Thus this is a genuine arbitrary-six initial-triangle result conditional on credited CUT6 premise; no unconditional source-level full theorem formalization claim.

Exact independent importer transcript:
```
NechitaRigidity.actual_oriented_midpoint_classification (s : ℝ) (v : Fin 3 → NechitaRigidity.Vec) (hs : s ^ 2 = 3)
  (hspos : 0 < s) (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1) (hz : ∀ (j : Fin 3), 0 < v j 2)
  (hz2 : ∑ j, v j 2 ^ 2 = 2)
  (hface :
    ∀ (i : Fin 3),
      NechitaRigidity.normSq (NechitaRigidity.addTri s (NechitaRigidity.total v) i 2) = 10 ∧
        NechitaRigidity.normSq (NechitaRigidity.addTri s (NechitaRigidity.total v) i (-2)) = 10)
  (hmax :
    ∀ (i j : Fin 3),
      NechitaRigidity.normSq (NechitaRigidity.addTri s (NechitaRigidity.mix v j) i 2) ≤ 10 ∧
        NechitaRigidity.normSq (NechitaRigidity.addTri s (NechitaRigidity.mix v j) i (-2)) ≤ 10) :
  ∃ q,
    Function.Injective q ∧
      ((∀ (j : Fin 3), ↑(q j) < 3) ∨ ∀ (j : Fin 3), 3 ≤ ↑(q j)) ∧
        ∀ (j : Fin 3),
          v j 0 = ↑(NechitaRigidity.cx (q j)) / 2 ∧ v j 1 = ↑(NechitaRigidity.cy (q j)) / (2 * s) ∧ v j 2 = √(2 / 3)
NechitaRigidity.zero_triangle_satisfied (s : ℝ) (v : Fin 3 → NechitaRigidity.Vec) (hspos : 0 < s)
  (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1) (hz : ∀ (j : Fin 3), 0 < v j 2) (hz2 : ∑ j, v j 2 ^ 2 = 2)
  (a b : Fin 3 → ℝ) (ht : NechitaRigidity.ZeroTriangle s v a b) (i : Fin 3) (d : ℝ) (hd : d = 1 ∨ d = -1) :
  (∑ j, a j * NechitaRigidity.signOne i d j + ∑ j, b j) ^ 2 = 1
NechitaRigidity.actual_cut_face_midpoint_rigidity (s : ℝ) (v : Fin 3 → NechitaRigidity.Vec) (hs : s ^ 2 = 3)
  (hspos : 0 < s) (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1) (hz : ∀ (j : Fin 3), 0 < v j 2)
  (hz2 : ∑ j, v j 2 ^ 2 = 2) (hface : NechitaRigidity.FaceCondition s v) (hmax : NechitaRigidity.MaximumBound s v) :
  ∃ q,
    Function.Injective q ∧
      ((∀ (j : Fin 3), ↑(q j) < 3) ∨ ∀ (j : Fin 3), 3 ≤ ↑(q j)) ∧
        ∀ (j : Fin 3),
          v j 0 = ↑(NechitaRigidity.cx (q j)) / 2 ∧ v j 1 = ↑(NechitaRigidity.cy (q j)) / (2 * s) ∧ v j 2 = √(2 / 3)
NechitaRigidity.finite_face_ray.{u_1} {F : Type u_1} [Fintype F] (C V : F → ℝ) (M y : ℝ) (hC : ∀ (i : F), 1 ≤ C i)
  (hactive : ∀ (i : F), C i = 1 → V i = 1)
  (hmax : ∀ (t : ℝ), 0 < t → (∀ (i : F), 1 ≤ C i + t * (C i - V i)) → M + t * (M - y) ≤ M) (hy : y ≤ M) : y = M
NechitaRigidity.actual_face_from_credited_cut_ray.{u_1} {F : Type u_1} [Fintype F] (s : ℝ)
  (v : Fin 3 → NechitaRigidity.Vec) (c d : F → Fin 3 → ℝ) (ht : NechitaRigidity.FacetTypes c d)
  (hray : NechitaRigidity.CreditedCutRay s v c d) (hm : NechitaRigidity.MaximumBound s v) :
  NechitaRigidity.FaceCondition s v
NechitaRigidity.complementary_normal_nonzero (v : Fin 3 → NechitaRigidity.Vec)
  (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1) (ht : NechitaRigidity.ComplementTight v) (j : Fin 3) :
  v j 2 ≠ 0
NechitaRigidity.actual_unoriented_credited_cut_rigidity.{u_1} {F : Type u_1} [Fintype F] (s : ℝ)
  (v : Fin 3 → NechitaRigidity.Vec) (c d : F → Fin 3 → ℝ) (hfacet : NechitaRigidity.FacetTypes c d)
  (hray : NechitaRigidity.CreditedCutRay s v c d) (hs : s ^ 2 = 3) (hspos : 0 < s)
  (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1) (ht : NechitaRigidity.ComplementTight v)
  (hm : NechitaRigidity.MaximumBound s v) :
  ∃ q,
    Function.Injective q ∧
      ((∀ (j : Fin 3), ↑(q j) < 3) ∨ ∀ (j : Fin 3), 3 ≤ ↑(q j)) ∧
        ∀ (j : Fin 3),
          NechitaRigidity.orientSign v j * v j 0 = ↑(NechitaRigidity.cx (q j)) / 2 ∧
            NechitaRigidity.orientSign v j * v j 1 = ↑(NechitaRigidity.cy (q j)) / (2 * s) ∧
              NechitaRigidity.orientSign v j * v j 2 = √(2 / 3)
'NechitaRigidity.planar_midpoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.middle_height' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.midpoint_constraints' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.midpoint_code' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.code_zero_sum_classifies' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.actual_oriented_midpoint_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.no_one_equals_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.normal_triangle_case' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.one_coeff_sign' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.three_coeff_sign' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.zero_triangle_satisfied' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.signOne_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.constant_sign_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.signTri_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.signedSum_face' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.signedSum_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.face_to_six_norms' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.max_to_six_norms' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.actual_cut_face_midpoint_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.positive_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.finite_face_ray' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.normSq_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.normSq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.contraction_active_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.actual_face_from_credited_cut_ray' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.actual_credited_cut_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.no_zero_height3' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.complementary_normal_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.orient_sign_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.allSigns_square' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.orient_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.orient_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.orient_height' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.signMult_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.signMult_zero_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.signedSum_orient' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.maximum_orient' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.zeroTriangle_orient' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.face_orient' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.actual_unoriented_cut_face_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaRigidity.actual_unoriented_credited_cut_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
NechitaCut.credited_ray_from_cut_hull.{u_1} {F : Type u_1} (s : ℝ) (v : Fin 3 → NechitaRigidity.Vec)
  (c d : F → Fin 3 → ℝ) (hcomplete : NechitaCut.CompleteFacets c d) (hs : s ^ 2 = 3)
  (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1) (hobj : NechitaCut.Obj s v (NechitaCut.Cont s v) = 10)
  (hm : NechitaRigidity.MaximumBound s v) : NechitaRigidity.CreditedCutRay s v c d
NechitaCut.cont_obj_tight (s : ℝ) (v : Fin 3 → NechitaRigidity.Vec) (hs : s ^ 2 = 3)
  (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1) (ht : NechitaCut.FullTight s v) :
  NechitaCut.Obj s v (NechitaCut.Cont s v) = 10
NechitaCut.complement_from_tight (s : ℝ) (v : Fin 3 → NechitaRigidity.Vec) (hs : s ^ 2 = 3)
  (h : NechitaCut.FullTight s v) : NechitaRigidity.ComplementTight v
NechitaCut.actual_tight_cut_hull_rigidity.{u_1} {F : Type u_1} [Fintype F] (s : ℝ) (v : Fin 3 → NechitaRigidity.Vec)
  (c d : F → Fin 3 → ℝ) (hfacet : NechitaRigidity.FacetTypes c d) (hcomplete : NechitaCut.CompleteFacets c d)
  (hs : s ^ 2 = 3) (hspos : 0 < s) (hu : ∀ (j : Fin 3), NechitaRigidity.normSq (v j) = 1)
  (ht : NechitaCut.FullTight s v) (hm : NechitaRigidity.MaximumBound s v) :
  ∃ q,
    Function.Injective q ∧
      ((∀ (j : Fin 3), ↑(q j) < 3) ∨ ∀ (j : Fin 3), 3 ≤ ↑(q j)) ∧
        ∀ (j : Fin 3),
          NechitaRigidity.orientSign v j * v j 0 = ↑(NechitaRigidity.cx (q j)) / 2 ∧
            NechitaRigidity.orientSign v j * v j 1 = ↑(NechitaRigidity.cy (q j)) / (2 * s) ∧
              NechitaRigidity.orientSign v j * v j 2 = √(2 / 3)
'NechitaCut.cutSign_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.pair_square' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.vertex_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.vertex_sym' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.cont_sym' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.cont_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.ray_sym' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.ray_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.facet_ray' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.obj_ray' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.pair_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.facet_vertex' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.vec_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.obj_vertex' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.facet_gram' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.facet_cont' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.cut_obj_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.credited_ray_from_cut_hull' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.gram_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.gram_square_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.cont_obj_tight' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.complement_from_tight' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaCut.actual_tight_cut_hull_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
NechitaGeneral.exists_strict_sign_vertex (u : NechitaCut.L → NechitaRigidity.Vec)
  (hu : ∀ (i : NechitaCut.L), NechitaRigidity.normSq (u i) = 1) (hm : NechitaGeneral.UMax u) :
  ∃ a b,
    NechitaRigidity.AllSigns a ∧ NechitaRigidity.AllSigns b ∧ NechitaRigidity.normSq (NechitaGeneral.USum u a b) < 10
NechitaGeneral.actual_arbitrary_six_has_zero_triangle.{u_1} {F : Type u_1} [Fintype F]
  (u : NechitaCut.L → NechitaRigidity.Vec) (c d : F → Fin 3 → ℝ) (hfacet : NechitaRigidity.FacetTypes c d)
  (hcomplete : NechitaCut.CompleteFacets c d) (hu : ∀ (i : NechitaCut.L), NechitaRigidity.normSq (u i) = 1)
  (ht : NechitaGeneral.UFullTight u) (hm : NechitaGeneral.UMax u) : ∃ p, NechitaGeneral.UZeroTriangle u (c p) (d p)
NechitaGeneral.actual_distinct_signed_zero_triangle.{u_1} {F : Type u_1} [Fintype F]
  (u : NechitaCut.L → NechitaRigidity.Vec) (c d : F → Fin 3 → ℝ) (hfacet : NechitaRigidity.FacetTypes c d)
  (hcomplete : NechitaCut.CompleteFacets c d) (hu : ∀ (i : NechitaCut.L), NechitaRigidity.normSq (u i) = 1)
  (ht : NechitaGeneral.UFullTight u) (hm : NechitaGeneral.UMax u) :
  ∃ i j k,
    i ≠ j ∧
      i ≠ k ∧
        j ≠ k ∧
          ∃ a b e,
            (a = 1 ∨ a = -1) ∧
              (b = 1 ∨ b = -1) ∧ (e = 1 ∨ e = -1) ∧ ∀ (l : Fin 3), a * u i l + b * u j l + e * u k l = 0
'NechitaGeneral.ugram_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.ucont_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.ucont_sym' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_obj_ray' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_obj_vertex' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_facet_gram' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_facet_cont' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_cut_obj_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_gram_square_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_cont_obj_tight' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.flip_a_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.flip_b_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.all_plus_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.flip_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.norm_flip' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.total_dot_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.exists_strict_sign_vertex' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.u_facet_active' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.actual_arbitrary_six_has_zero_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.zero_triangle_actual_labels' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaGeneral.actual_distinct_signed_zero_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]

```
