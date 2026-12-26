# Elmer–Kohls actual maximal-point necessity — independent exact standalone Lean import and semantic PASS
Exact author source <frozen proof artifact> 16055B SHA256 60a67e6638400057cffdcaec14571e74856cda16095066c691568d5d7cf305e9. Recomputed exact note hash and root fresh staged file hash; equal. Actual root fresh module <fresh build directory> 1005432B SHA9faca56e2c1ad65305ee47686757f6cc9ed07cab728d95e65b24b4a488dd596a. Check.lean 1710B SHAa69274ed08d6e93023ab63f93bd7b1c1a11c565e4b1d1cf857838086bb5f88a2. Root build EXIT0 confirmed. Independently invoked actual standalone checker importing the existing fresh compiled module (not direct duplicate source) with pinned Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a and restored pinned simplex-pegden-cold official dependency objects. No writes. EXIT0, 30 theorem axiom reports, all exactly propext, Classical.choice, Quot.sound; no sorryAx or new axioms. Exact output follows.

## Semantic review
Actual primary https://arxiv.org/pdf/1308.0991 printed p15 Conjecture4.9 is sigma(G)=|G| implies normal Sylow p; classification includes cyclic quotient with prior converse Theorem4.3. Source p1 defines algebraically closed field representation and invariant polynomial functions; pointwise forward-action equality equivalent to invariance using inverse action. Actual Lean Rep is monoid hom G→* Module.End K (ι→K), each group element invertible by group inverse, no formal fake orbit abstraction. Invariant is evaluation equality for every h,x; over the source's infinite field this is identical to polynomial invariant equality (finite field predicate can be stronger). MaxPoint is literal every homogeneous positive-degree invariant of degree < |G| vanishes at v. Coordinate finite-dimensional model adequate after ordinary basis choice; Lean theorem uses finite ι directly.

For every linear form L actual symbolic orbit polynomial has coefficients of degree j via Vieta plus homogeneous linear coordinate polynomial, pointwise invariance by right permutation of group factors. Evaluation gives scalar orbit product; monicity and actual degree ensure no higher coefficients. MaxPoint annihilates interior coefficients, identity root at L(v) supplies constant; actual product equals T^N−L(v)^N. Annihilator forms L_j(x)=x_j−v_j/v_i x_i force all orbit vectors on line Kv. Nonzero v produces a coordinate i, actual eigenScalar multiplication and inverse give nonzero multiplicative G→K× character. Actual normalized unit form gives product over scalar images exactly T^N−1. In characteristic p, N=p^a m gives Frobenius factor (T^m−1)^(p^a), p∤m yields separability and every m-root in K multiplicity exactly p^a by multiset roots. ζ=1 fiber is literal subgroup kernel with Nat.card p^a. Index m, subgroup p-group and p'-index yields actual Sylow p object, normal kernel, quotient cyclic via injective quotientKerEquivRange into finite subgroup of field units. No preassumed cyclicity, no prespecified special representation. All valid, including a=0 or m=1. The global sigma maximal degree implies witness by finite integer degree and norm bound, coordinate transport and prior sufficiency remain prose and are not incidentally formalized. Distinct separating Noether beta_sep Q1 not formalized by this module. Scope label actual maximal-point necessity only.

## Actual independent importer output
```
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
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
EXIT:0
import ElmerKohls
#check ElmerKohls.coeff_homogeneous
#check ElmerKohls.coeff_invariant
#check ElmerKohls.actual_orbit_power_identity
#check ElmerKohls.action_on_line
#check ElmerKohls.scalar_orbit_identity
#check ElmerKohls.scalar_root_fiber
#check ElmerKohls.actual_kernel_card
#check ElmerKohls.actual_normal_sylow_quotient
#check ElmerKohls.actual_modular_maximal_point_necessity
#print axioms ElmerKohls.coordinates_sum
#print axioms ElmerKohls.linPoly_eval
#print axioms ElmerKohls.linPoly_homogeneous
#print axioms ElmerKohls.symbol_map_eval
#print axioms ElmerKohls.coeff_eval
#print axioms ElmerKohls.orbitScalar_invariant
#print axioms ElmerKohls.coeff_invariant
#print axioms ElmerKohls.coeff_homogeneous
#print axioms ElmerKohls.orbit_scalar_monic
#print axioms ElmerKohls.orbit_scalar_degree
#print axioms ElmerKohls.orbit_scalar_root
#print axioms ElmerKohls.orbit_only_extremes
#print axioms ElmerKohls.actual_orbit_power_identity
#print axioms ElmerKohls.all_annihilators
#print axioms ElmerKohls.annihForm_eval
#print axioms ElmerKohls.action_on_line
#print axioms ElmerKohls.eigenScalar_one
#print axioms ElmerKohls.eigenScalar_mul
#print axioms ElmerKohls.eigenScalar_nonzero
#print axioms ElmerKohls.eigenChar_action
#print axioms ElmerKohls.unitForm_eval
#print axioms ElmerKohls.scalar_orbit_identity
#print axioms ElmerKohls.frobenius_orbit_power
#print axioms ElmerKohls.scalar_root_multiset
#print axioms ElmerKohls.scalar_root_fiber
#print axioms ElmerKohls.scalar_image_is_root
#print axioms ElmerKohls.actual_kernel_card
#print axioms ElmerKohls.actual_index_card
#print axioms ElmerKohls.actual_normal_sylow_quotient
#print axioms ElmerKohls.actual_modular_maximal_point_necessity
```
