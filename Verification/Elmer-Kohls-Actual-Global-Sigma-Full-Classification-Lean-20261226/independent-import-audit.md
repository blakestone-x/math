# Elmer–Kohls full actual global classification — independent standalone and direct fresh elaboration PASS
Exact source staged local temporary path ElmerKohls.lean16055B SHA60a67e6638400057cffdcaec14571e74856cda16095066c691568d5d7cf305e9, ElmerGlobal.lean6559B SHA3d960600a67384aefc15802ad57bd1eea50bb976dbdf882f2f94871dbe1aa962, new ElmerRegular.lean17833B SHA6cea5f8cc4bd1257851fbbb31aedba8d2a592aa1fbb0ef485cd3b72445805ad1, Check4437B SHAa98a5dfce8f36c9c0c7188cc92e7a9a8289c0a03a08afebe74aa21b2b255683f. Root fresh object dir local temporary path Kohls1005432B SHA9faca56e2c1ad65305ee47686757f6cc9ed07cab728d95e65b24b4a488dd596a, Global507320B SHA3d646015500057c9f17f51de1cdd86ba814ae406b4a7604146ab3fb5c0d882d0, Regular1126392B SHA31b7d0051c5caf25bf420ea076fd30ec1733358a0b2097beda5378f2dd4baacf. Root full fresh wrapper confirmed EXIT0. Independent standalone exact Check import EXIT0, all74 standard-only reports (some subset of propext/Classical.choice/Quot.sound), and independently direct fresh stdin elaboration of exact new source against exact earlier module objects with all27 own reports EXIT0. No fresh object creation in read-only worker (root fresh object dir used); no filesystem writes. Pinned Lean4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

## Semantic scope
Prior primary arXiv1308.0991 p15 Conj4.9 global sigma maximal implies normal Sylow p, cyclic quotient classification with prior Theorem4.3 converse. Earlier two modules actual coordinate all reps/global least positive degree witness verified separately. New module genuinely proves converse, without assuming maximal-point existence. Actual regular representation on finite ι≃G is coordinate pullback by inverse left multiplication; actual nonzero character vector χ(e j)^−1 transforms with scalar χ(g) (orientation checked). Homogeneous evaluation under scaling gives primitive q-root forces q|d. Actual polynomial invariance for infinite K identified with rename via homogeneous funext; coefficients constant under monomial permutation. Actual finite support inherited MulAction of character kernel, p-group from order p^a. Weight is coefficient times full coordinate power product, invariant because χ trivial along kernel. Sum of weights actual polynomial evaluation. Nonzero sum forces fixed monomial: separate weights by value, if no nonzero-weight fixed point then each nonzero level set has cardinal divisible p by p-group action fixed-point count congruence, so sum zero. Fixed exponents constant along left kernel fibers, size actual Nat.card ker=p^a by literal equivalence with multiplication by chosen group representative. Thus p^a divides actual homogeneous degree. Coprime q gives |G| divides d, so every positive lower degree vanishes; nonzero regular vector lower bounds actual global sigma via sigma_is_bound and exact upper.

When normal Sylow P quotient cyclic, source algebraically closed K char p, q p'-part. Actual quotient card q from subgroup index and P cardinal p^a via Sylow multiplicity. q-root primitive exists in algebraically closed field (q nonzero in K), roots of unity group cyclic cardinal q. Actual quotient multiplicative equivalence with roots, composition χ actual monoid hom, kernel exactly P, surjective to primitive root. Then preceding regular witness proves sigma=|G|. Final actual_global_sigma_classification has literal actual global sigma iff ∃ P : Sylow p G, NormalCyclicQuotient P (normal + cyclic quotient), including trivial cases. This resolves global classification within finite coordinate model, with routine finite-dimensional basis transport to source. It does not formalize beta_sep gap, normal p-factorization, or other sigma gap. No priority/peer review claim.

## Independent standalone exact checker output
```
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
a090f46da78e9af11fee348cd7ee47bf8dd219d2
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
ElmerRegular.invariant_weight_nonzero_fixed.{u_1, u_2, u_3} {P : Type u_1} {T : Type u_2} {K : Type u_3} [Group P]
  [MulAction P T] [Fintype T] [Field K] {p : ℕ} [Fact (Nat.Prime p)] [CharP K p] (hp : IsPGroup p P) (w : T → K)
  (hw : ∀ (g : P) (x : T), w (g • x) = w x) (hs : ∑ x, w x ≠ 0) : ∃ x, (∀ (g : P), g • x = x) ∧ w x ≠ 0
ElmerRegular.fixed_monomial_of_nonzero_regular.{u_1, u_2, u_3} {G : Type u_1} {K : Type u_2} {ι : Type u_3} [Group G]
  [Fintype G] [Field K] [Fintype ι] [DecidableEq ι] [Infinite K] {p : ℕ} [Fact (Nat.Prime p)] [CharP K p] (e : ι ≃ G)
  (χ : G →* Kˣ) (P : Subgroup G) (hp : IsPGroup p ↥P) (hker : ∀ (g : ↥P), χ ↑g = 1) (f : MvPolynomial ι K) (d : ℕ)
  (hf : f.IsHomogeneous d) (hi : ElmerKohls.Invariant (ElmerRegular.regularRep e) f)
  (hn : (MvPolynomial.eval (ElmerRegular.charVector e χ)) f ≠ 0) :
  ∃ m ∈ f.support, ∀ (g : ↥P), ElmerRegular.monPerm e (↑g) m = m
ElmerRegular.kernel_dvd_weight_sum.{u_1, u_2} {G : Type u_1} {K : Type u_2} [Group G] [Fintype G] [Field K]
  (χ : G →* Kˣ) (w : G → ℕ) (hw : ∀ (n : ↥χ.ker) (g : G), w (↑n * g) = w g) : Nat.card ↥χ.ker ∣ ∑ g, w g
ElmerRegular.regular_maxPoint.{u_1, u_2, u_3} {G : Type u_1} {K : Type u_2} {ι : Type u_3} [Group G] [Fintype G]
  [Field K] [Fintype ι] [DecidableEq ι] [Infinite K] {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p] (e : ι ≃ G)
  (χ : G →* Kˣ) (hN : Fintype.card G = p ^ a * q) (hcop : (p ^ a).Coprime q) (hker : Nat.card ↥χ.ker = p ^ a)
  (hprim : ∃ g, IsPrimitiveRoot (↑(χ g)) q) :
  ElmerKohls.MaxPoint (ElmerRegular.regularRep e) (ElmerRegular.charVector e χ)
ElmerRegular.actual_character_from_cyclic_quotient.{u_1, u_2} {G : Type u_1} {K : Type u_2} [Group G] [Fintype G]
  [Field K] {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p] [IsAlgClosed K] (P : Subgroup G) [P.Normal]
  (hPcard : Nat.card ↥P = p ^ a) (hcy : IsCyclic (G ⧸ P)) (hN : Fintype.card G = p ^ a * q) (hm : ¬p ∣ q) :
  ∃ χ, Nat.card ↥χ.ker = p ^ a ∧ ∃ g, IsPrimitiveRoot (↑(χ g)) q
ElmerRegular.actual_global_sigma_converse.{u_1, u_2} {G : Type u_1} {K : Type u_2} [Group G] [Fintype G] [Field K]
  {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p] [IsAlgClosed K] (P : Sylow p G) [(↑P).Normal] (hcy : IsCyclic (G ⧸ ↑P))
  (hN : Fintype.card G = p ^ a * q) (hm : ¬p ∣ q) : ElmerGlobal.sigma G K = Fintype.card G
ElmerRegular.actual_global_sigma_classification.{u_1, u_2} {G : Type u_1} {K : Type u_2} [Group G] [Fintype G] [Field K]
  {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p] [IsAlgClosed K] (hN : Fintype.card G = p ^ a * q) (hm : ¬p ∣ q) :
  ElmerGlobal.sigma G K = Fintype.card G ↔ ∃ P, ElmerRegular.NormalCyclicQuotient ↑P
'ElmerRegular.invariant_weight_nonzero_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.labelPerm_apply' depends on axioms: [propext, Quot.sound]
'ElmerRegular.labelPerm_mul' depends on axioms: [propext, Quot.sound]
'ElmerRegular.labelPerm_one' depends on axioms: [propext, Quot.sound]
'ElmerRegular.labelPerm_symm' depends on axioms: [propext, Quot.sound]
'ElmerRegular.regular_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.charVector_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.charVector_action' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.homogeneous_eval_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.primitive_degree_divides' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.monPerm_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.monPerm_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.monPerm_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.regular_invariant_rename' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.regular_coeff_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.charVector_perm_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.eval_monoWeight' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.monoWeight_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.fixed_monomial_of_nonzero_regular' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.equal_kernel_fibers_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.kernel_dvd_weight_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.fixed_monomial_degree_dvd' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.regular_maxPoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.global_sigma_max_of_regular_character' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.actual_character_from_cyclic_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.actual_global_sigma_converse' depends on axioms: [propext, Classical.choice, Quot.sound]
'ElmerRegular.actual_global_sigma_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT:0
```
## Independent direct new source stdin elaboration output
```
ElmerRegular.invariant_weight_nonzero_fixed.{u_1, u_2, u_3} {P : Type u_1} {T : Type u_2} {K : Type u_3} [Group P]
  [MulAction P T] [Fintype T] [Field K] {p : ℕ} [Fact (Nat.Prime p)] [CharP K p] (hp : IsPGroup p P) (w : T → K)
  (hw : ∀ (g : P) (x : T), w (g • x) = w x) (hs : ∑ x, w x ≠ 0) : ∃ x, (∀ (g : P), g • x = x) ∧ w x ≠ 0
ElmerRegular.fixed_monomial_of_nonzero_regular.{u_1, u_2, u_3} {G : Type u_1} {K : Type u_2} {ι : Type u_3} [Group G]
  [Fintype G] [Field K] [Fintype ι] [DecidableEq ι] [Infinite K] {p : ℕ} [Fact (Nat.Prime p)] [CharP K p] (e : ι ≃ G)
  (χ : G →* Kˣ) (P : Subgroup G) (hp : IsPGroup p ↥P) (hker : ∀ (g : ↥P), χ ↑g = 1) (f : MvPolynomial ι K) (d : ℕ)
  (hf : f.IsHomogeneous d) (hi : ElmerKohls.Invariant (ElmerRegular.regularRep e) f)
  (hn : (MvPolynomial.eval (ElmerRegular.charVector e χ)) f ≠ 0) :
  ∃ m ∈ f.support, ∀ (g : ↥P), ElmerRegular.monPerm e (↑g) m = m
ElmerRegular.kernel_dvd_weight_sum.{u_1, u_2} {G : Type u_1} {K : Type u_2} [Group G] [Fintype G] [Field K]
  (χ : G →* Kˣ) (w : G → ℕ) (hw : ∀ (n : ↥χ.ker) (g : G), w (↑n * g) = w g) : Nat.card ↥χ.ker ∣ ∑ g, w g
ElmerRegular.regular_maxPoint.{u_1, u_2, u_3} {G : Type u_1} {K : Type u_2} {ι : Type u_3} [Group G] [Fintype G]
  [Field K] [Fintype ι] [DecidableEq ι] [Infinite K] {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p] (e : ι ≃ G)
  (χ : G →* Kˣ) (hN : Fintype.card G = p ^ a * q) (hcop : (p ^ a).Coprime q) (hker : Nat.card ↥χ.ker = p ^ a)
  (hprim : ∃ g, IsPrimitiveRoot (↑(χ g)) q) :
  ElmerKohls.MaxPoint (ElmerRegular.regularRep e) (ElmerRegular.charVector e χ)
ElmerRegular.actual_character_from_cyclic_quotient.{u_1, u_2} {G
