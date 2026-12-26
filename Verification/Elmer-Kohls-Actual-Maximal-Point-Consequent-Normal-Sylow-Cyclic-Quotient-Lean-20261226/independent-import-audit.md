# ElmerGlobal two-module actual global σ necessity — independent standalone PASS
Exact new note <frozen proof artifact> 6559B SHA3d960600a67384aefc15802ad57bd1eea50bb976dbdf882f2f94871dbe1aa962, actual staged same bytes/hash. Earlier core exact16055B SHA60a67e6638400057cffdcaec14571e74856cda16095066c691568d5d7cf305e9. Root fresh object dir <fresh build directory> Core1005432B SHA9faca56e2c1ad65305ee47686757f6cc9ed07cab728d95e65b24b4a488dd596a; Global507320B SHA3d646015500057c9f17f51de1cdd86ba814ae406b4a7604146ab3fb5c0d882d0; Check2740B SHA49aa46e477ed6d3c0b1446d39dc78ebc301d6b501c8ffe63080ff259d4908fba. Independent standalone importer with exact root objects and restored official pinned Lean4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, EXIT0 47 standard-only reports; no sorryAx or new axioms. No writes.

## Actual scope
Primary Elmer–Kohls arXiv1308.0991 p1 sigma definition and p15 Conj4.9. New module genuinely supplies prior missing global witness attainment. Dual coordinate polynomial associated to nonzero x is nonzero by evaluating on basis vectors. Every orbit vector nonzero because inverse group action returns v. Product over orbit vectors nonzero domain, homogeneous of degree |G|. Infinite-field identity principle gives some dual form nonzero on entire orbit. Actual norm product over group of composed linear forms homogeneous degree |G|, invariant by right group permutation, nonzero at v. Thus actual pointwise upper and global bound for all n, all actual coordinate representations (Fin n→K), all nonzero points. GlobalBound quantifies positive j≤d and actual homogeneous/invariant nonvanishing polynomial. σ is Nat.find least such bound, not assumed max witness. If σ=|G|, global bound fails at |G|−1; quantifier negation gives actual n,ρ,v nonzero and all 0<j<|G| invariants vanish. Prior core then proves actual global necessity with character, all m-th root fibers p^a, actual cardinality kernel p^a, normal Sylow subgroup and cyclic quotient. No excluded trivial group or m1 case. Routine transport by finite-dimensional basis and evaluated-polynomial invariance identification over infinite field still prose; source algebraically closed is sufficient, formal theorem actually holds for infinite fields with pointwise invariant definition. Converse prior Thm4.3 remains outside this package; no separating βsep classification claim.

## Exact importer output
```
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
3d646015500057c9f17f51de1cdd86ba814ae406b4a7604146ab3fb5c0d882d0  <fresh build directory>
9faca56e2c1ad65305ee47686757f6cc9ed07cab728d95e65b24b4a488dd596a  <fresh build directory>
49aa46e477ed6d3c0b1446d39dc78ebc301d6b501c8ffe63080ff259d4908fba  <fresh build directory>
ElmerKohls.coeff_homogeneous.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G]
  [Fintype G] [Fintype ι] [DecidableEq ι] (ρ : ElmerKohls.Rep G ι K) (L : ElmerKohls.Form ι K) (j : ℕ)
  (hj : j ≤ Fintype.card G) : (ElmerKohls.coeffPoly ρ L j).IsHomogeneous j
ElmerKohls.coeff_invariant.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G] [Fintype G]
  [Fintype ι] [DecidableEq ι] (ρ : ElmerKohls.Rep G ι K) (L : ElmerKohls.Form ι K) (j : ℕ) :
  ElmerKohls.Invariant ρ (ElmerKohls.coeffPoly ρ L j)
ElmerKohls.actual_orbit_power_identity.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G]
  [Fintype G] [Fintype ι] [DecidableEq ι] (ρ : ElmerKohls.Rep G ι K) (v : ElmerKohls.V ι K)
  (hv : ElmerKohls.MaxPoint ρ v) (L : ElmerKohls.Form ι K) :
  ElmerKohls.orbitScalar ρ L v = Polynomial.X ^ Fintype.card G - Polynomial.C (L v ^ Fintype.card G)
ElmerKohls.action_on_line.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G] [Fintype G]
  [Fintype ι] [DecidableEq ι] (ρ : ElmerKohls.Rep G ι K) (v : ElmerKohls.V ι K) (i : ι) (hi : v i ≠ 0)
  (hv : ElmerKohls.MaxPoint ρ v) (g : G) : (ρ g) v = ElmerKohls.eigenScalar ρ v i g • v
ElmerKohls.scalar_orbit_identity.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G]
  [Fintype G] [Fintype ι] [DecidableEq ι] (ρ : ElmerKohls.Rep G ι K) (v : ElmerKohls.V ι K) (i : ι) (hi : v i ≠ 0)
  (hv : ElmerKohls.MaxPoint ρ v) :
  ∏ g, (Polynomial.X - Polynomial.C ↑((ElmerKohls.eigenChar ρ v i hi hv) g)) = Polynomial.X ^ Fintype.card G - 1
ElmerKohls.scalar_root_fiber.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G]
  [Fintype G] [Fintype ι] [DecidableEq ι] {p a m : ℕ} [Fact (Nat.Prime p)] [CharP K p] (ρ : ElmerKohls.Rep G ι K)
  (v : ElmerKohls.V ι K) (i : ι) (hi : v i ≠ 0) (hv : ElmerKohls.MaxPoint ρ v) (hN : Fintype.card G = p ^ a * m)
  (hm : ¬p ∣ m) (ζ : K) (hζ : ζ ^ m = 1) : {g | ζ = ↑((ElmerKohls.eigenChar ρ v i hi hv) g)}.card = p ^ a
ElmerKohls.actual_kernel_card.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G]
  [Fintype G] [Fintype ι] [DecidableEq ι] {p a m : ℕ} [Fact (Nat.Prime p)] [CharP K p] (ρ : ElmerKohls.Rep G ι K)
  (v : ElmerKohls.V ι K) (i : ι) (hi : v i ≠ 0) (hv : ElmerKohls.MaxPoint ρ v) (hN : Fintype.card G = p ^ a * m)
  (hm : ¬p ∣ m) : Nat.card ↥(ElmerKohls.eigenChar ρ v i hi hv).ker = p ^ a
ElmerKohls.actual_normal_sylow_quotient.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K] [Group G]
  [Fintype G] [Fintype ι] [DecidableEq ι] {p a m : ℕ} [Fact (Nat.Prime p)] [CharP K p] (ρ : ElmerKohls.Rep G ι K)
  (v : ElmerKohls.V ι K) (i : ι) (hi : v i ≠ 0) (hv : ElmerKohls.MaxPoint ρ v) (hN : Fintype.card G = p ^ a * m)
  (hm : ¬p ∣ m) :
  ∃ P, ↑P = (ElmerKohls.eigenChar ρ v i hi hv).ker ∧ (↑P).Normal ∧ IsCyclic (G ⧸ (ElmerKohls.eigenChar ρ v i hi hv).ker)
ElmerKohls.actual_modular_maximal_point_necessity.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K]
  [Group G] [Fintype G] [Fintype ι] [DecidableEq ι] {p a m : ℕ} [Fact (Nat.Prime p)] [CharP K p]
  (ρ : ElmerKohls.Rep G ι K) (v : ElmerKohls.V ι K) (hnv : v ≠ 0) (hv : ElmerKohls.MaxPoint ρ v)
  (hN : Fintype.card G = p ^ a * m) (hm : ¬p ∣ m) :
  ∃ χ,
    (∀ (g : G), (ρ g) v = ↑(χ g) • v) ∧
      (∀ (ζ : K), ζ ^ m = 1 → {g | ζ = ↑(χ g)}.card = p ^ a) ∧
        Nat.card ↥χ.ker = p ^ a ∧ ∃ P, ↑P = χ.ker ∧ (↑P).Normal ∧ IsCyclic (G ⧸ χ.ker)
'ElmerKohls.coordinates_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.linPoly_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.linPoly_homogeneous' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.symbol_map_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.coeff_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.orbitScalar_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.coeff_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.coeff_homogeneous' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.orbit_scalar_monic' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.orbit_scalar_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.orbit_scalar_root' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.orbit_only_extremes' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.actual_orbit_power_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.all_annihilators' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.annihForm_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.action_on_line' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.eigenScalar_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.eigenScalar_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.eigenScalar_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.eigenChar_action' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.unitForm_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.scalar_orbit_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.frobenius_orbit_power' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.scalar_root_multiset' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.scalar_root_fiber' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.scalar_image_is_root' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.actual_kernel_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.actual_index_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.actual_normal_sylow_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerKohls.actual_modular_maximal_point_necessity' depends on axioms: [propext, Classical.choice, Quot.sound]
ElmerGlobal.actual_pointwise_degree_bound.{u_1, u_2, u_3} {K : Type u_1} {G : Type u_2} {ι : Type u_3} [Field K]
  [Group G] [Fintype G] [Fintype ι] [DecidableEq ι] [Infinite K] (ρ : ElmerKohls.Rep G ι K) (v : ElmerKohls.V ι K)
  (hv : v ≠ 0) : ∃ f, f.IsHomogeneous (Fintype.card G) ∧ ElmerKohls.Invariant ρ f ∧ (MvPolynomial.eval v) f ≠ 0
ElmerGlobal.global_bound_card.{u_1, u_2} {K : Type u_1} {G : Type u_2} [Field K] [Group G] [Fintype G] [Infinite K] :
  ElmerGlobal.GlobalBound G K (Fintype.card G)
ElmerGlobal.sigma_is_bound.{u_1, u_2} {K : Type u_1} {G : Type u_2} [Field K] [Group G] [Fintype G] [Infinite K] :
  ElmerGlobal.GlobalBound G K (ElmerGlobal.sigma G K)
ElmerGlobal.maximal_sigma_actual_point.{u_1, u_2} {K : Type u_1} {G : Type u_2} [Field K] [Group G] [Fintype G]
  [Infinite K] (h : ElmerGlobal.sigma G K = Fintype.card G) : ∃ n ρ v, v ≠ 0 ∧ ElmerKohls.MaxPoint ρ v
ElmerGlobal.actual_global_sigma_necessity.{u_1, u_2} {K : Type u_1} {G : Type u_2} [Field K] [Group G] [Fintype G]
  {p a m : ℕ} [Fact (Nat.Prime p)] [CharP K p] [Infinite K] (h : ElmerGlobal.sigma G K = Fintype.card G)
  (hN : Fintype.card G = p ^ a * m) (hm : ¬p ∣ m) :
  ∃ χ,
    (∀ (ζ : K), ζ ^ m = 1 → {g | ζ = ↑(χ g)}.card = p ^ a) ∧
      Nat.card ↥χ.ker = p ^ a ∧ ∃ P, ↑P = χ.ker ∧ (↑P).Normal ∧ IsCyclic (G ⧸ χ.ker)
'ElmerGlobal.dualForm_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.dualForm_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.dualPoly_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.orbit_vector_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.dualOrbitNorm_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.dualOrbitNorm_homogeneous' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.exists_form_nonzero_on_orbit' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.normPoly_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.normPoly_homogeneous' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.normPoly_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.actual_pointwise_degree_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.global_bound_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.global_bound_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.sigma_is_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.sigma_le_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.maximal_sigma_actual_point' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerGlobal.actual_global_sigma_necessity' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT:0
```
