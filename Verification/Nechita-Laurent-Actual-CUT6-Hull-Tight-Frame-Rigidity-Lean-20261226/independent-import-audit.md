# Nechita–Laurent exact four-module independent standalone PASS

Fresh root-built directory <fresh build directory> all 4 actual objects. Independent invocation of official Lean 4.30.0-rc1, -j1 --root=<fresh directory> exact Check.lean, LEAN_PATH fresh object directory and all pinned official Mathlib dependency .lake/build/lib/lean dirs. Exit0, 115 axiom reports, every one standard [propext, Classical.choice, Quot.sound]. All source files scanned no sorry/admit/new axiom declarations. Independent exact Normalize direct stdin replay against previously independently checked General/Cut/Core objects also exit0 and all 30 new reports standard-only. Root confirms full build and own importer exit0.

Exact staged source hashes:
- NechitaRigidity.lean 30430 B SHAfa2fdc307f85ba22d06e871bacefb24c0c861e41143e95770f1c14af236b32e0.
- NechitaCut.lean 10627 B SHAb53958584b5511bebab0bb4fd03bc9c67515d2af18e966058f9fc515d5b177f0.
- NechitaGeneral.lean 12750 B SHAa8266897c6ab8a246578aabbd3a489fad32b3709fa7698096fd4738323540a23.
- NechitaNormalize.lean 13565 B SHAdc60c4c6a2bf2154abff1762318a9f41ddb7a930eda65319fb4c10173fd91dfc.
- Check.lean 6231 B SHA6925ad8cd9ad8a62d5667f991857b7ef1b6c2f6efb9d05a077859d519bb8204d.
Exact fresh objects:
- Rigidity 6905752 B SHA7fc6ebdc05e5104117ae0575486dd8a289986fbbd3ce0e74db20357d3287fd43.
- Cut 901408 B SHAada39ae332773b58f6c9c82c5b32003e31fb2f568bd1ec987626ff33b25dd207.
- General 792104 B SHA7e9d314da9e7e1938802a27b10e08e6ee09abef6b88a6de82da2f787c9eae136.
- Normalize 1578576 B SHA201cd32d7e887d71cb228329f5631d5584e5b281c3dd5a4d28ef21fb401f8ee4.

Semantic PASS. The new theorem actual_arbitrary_six_coordinate_rigidity begins with arbitrary six actual vectors u: Fin3⊕Fin3→Fin3→ℝ, actual unit norms, tight frame ∑u_i u_i^T=2I, all sign-sum norms²≤10, credited finite Fintype FacetTypes and CompleteFacets (actual CUT6 hull sufficient facet inequalities). Does not assume initial zero triangle or preselected orientation. Earlier General derives distinct signed zero triangle. Normalize obtains bijective relabelling e by composition of three swaps preserving previous moved labels, and legal global signs g selecting zero triangle. Outer triple initial signs +1; residual per-label orientSign adjusts height sign and is total, proven ±1 separately in earlier core. For unit signed zero triangle x+y+z=0, dot(x,y)=−1/2, second frame vector (2y+x)/√3 has unit norm and orthogonal x, third cross vector has unit norm orthogonal both. Explicit matrix rows form true B Bᵀ=I; square matrix inverse relation Bᵀ B=I used to prove preservation of all dot products, actual matrix-vector multiplication. It sends signed first three vectors to tri √3 exactly. Sign switching/relabel/rotation carry actual unit, 2I tight, and UMax all 64 signatures; no implicit assumption on transformed facet coefficients because complete global facet implication applies to every matrix. Prior actual_tight_cut_hull_rigidity supplies injective q:Fin3→Fin6 with all three codes in same half (either q<3 all or q≥3 all). After independent orientation of remaining vectors, each has coordinates cx(q)/2, cy(q)/(2√3), positive √(2/3). The actual finite six code table is cx=[0,1,−1,0,−1,1], cy=[2,−1,−1,−2,1,1]. This proves complete coordinate classification up to orthogonal matrix, permutation and sign switching. Distinguish explicit credited CUT6 facet description from internal proof; original physical quantum reduction to the equality hypotheses and identification of the coordinate representative with the named reference tetrahedral edge configuration remain prose. No all-quantum or unconditional facet theorem Lean claim.

Standalone 115-report transcript:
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
NechitaNormalize.rotate_triangle (s : ℝ) (x y z : NechitaRigidity.Vec) (hs : s ^ 2 = 3) (hs0 : s ≠ 0)
  (hx : NechitaRigidity.normSq x = 1) (hy : NechitaRigidity.normSq y = 1) (hz : NechitaRigidity.normSq z = 1)
  (he : ∀ (k : Fin 3), x k + y k + z k = 0) :
  ∃ B,
    B * Matrix.transpose B = 1 ∧
      NechitaNormalize.rotate B x = NechitaRigidity.tri s 0 ∧
        NechitaNormalize.rotate B y = NechitaRigidity.tri s 1 ∧ NechitaNormalize.rotate B z = NechitaRigidity.tri s 2
NechitaNormalize.rotation_norm (B : NechitaNormalize.M3) (h : B * Matrix.transpose B = 1) (x : NechitaRigidity.Vec) :
  NechitaRigidity.normSq (NechitaNormalize.rotate B x) = NechitaRigidity.normSq x
NechitaNormalize.triple_relabel (i j k : NechitaCut.L) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
  ∃ e, e (Sum.inl 0) = i ∧ e (Sum.inl 1) = j ∧ e (Sum.inl 2) = k
NechitaNormalize.actual_arbitrary_six_coordinate_rigidity.{u_1} {F : Type u_1} [Fintype F]
  (u : NechitaCut.L → NechitaRigidity.Vec) (c d : F → Fin 3 → ℝ) (hfacet : NechitaRigidity.FacetTypes c d)
  (hcomplete : NechitaCut.CompleteFacets c d) (hu : ∀ (i : NechitaCut.L), NechitaRigidity.normSq (u i) = 1)
  (ht : NechitaGeneral.UFullTight u) (hm : NechitaGeneral.UMax u) :
  ∃ B e g q,
    B * Matrix.transpose B = 1 ∧
      NechitaNormalize.GlobalSigns g ∧
        Function.Injective q ∧
          ((∀ (j : Fin 3), ↑(q j) < 3) ∨ ∀ (j : Fin 3), 3 ≤ ↑(q j)) ∧
            (∀ (j : Fin 3),
                NechitaNormalize.rotate B (NechitaNormalize.switched u e g (Sum.inl j)) = NechitaRigidity.tri (√3) j) ∧
              have v := fun j => NechitaNormalize.rotate B (NechitaNormalize.switched u e g (Sum.inr j));
              ∀ (j : Fin 3),
                NechitaRigidity.orientSign v j * v j 0 = ↑(NechitaRigidity.cx (q j)) / 2 ∧
                  NechitaRigidity.orientSign v j * v j 1 = ↑(NechitaRigidity.cy (q j)) / (2 * √3) ∧
                    NechitaRigidity.orientSign v j * v j 2 = √(2 / 3)
'NechitaNormalize.dot_comm' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.self_dot' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.norm_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.cross_dot_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.cross_dot_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.cross_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.zero_triangle_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.second_dot' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.second_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.frame_orthonormal' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.row_orthogonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotation_dot' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotation_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotate_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotate_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotate_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotate_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.global_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.global_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.switched_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.switched_tight' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.switched_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotation_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotation_tight' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotate_signed_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.rotation_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.triple_relabel' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.firstSigns_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.switched_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'NechitaNormalize.actual_arbitrary_six_coordinate_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]

```
