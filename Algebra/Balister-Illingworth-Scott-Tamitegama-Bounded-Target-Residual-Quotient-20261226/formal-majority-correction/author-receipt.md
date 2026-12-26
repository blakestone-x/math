# BISTMajority author direct Lean elaboration PASS (2026-12-26 UTC)

Exact 14525 B source [private source locator omitted] SHA256 4e4de6a1db23a7d4d9d44a10e3fcaf7d7364fd642354e18916522e686d147c24. Exact Check same stem -Check-20261226.lean 1757 B SHA256 bda290d6670f5460ced8050ac70d687c34bf541780449754651c080d49a8d310. Wrapper same stem -Build-20261226.sh 1639 B SHA256 bf5a50b497948e08ea87355c2e855cdf401d23ee1db554638e023cbd483f0d50.

Matches exact source BIST bounded targets Section 2 (9e85ba455e975553d583fc4eaf35d45ec516ae2f) and linear/projective matrix targets Section 4 (66188856…). Actual finite groups G,H arbitrary, f:G→H, N=Fintype.card G, e=mined violations count of ordered pairs (x,y) with f(xy)≠f(x)f(y). Per a actual ratio f(ax)f(x)⁻¹, mode chosen by exact maximal fibre cardinal. Injective transformations (x,y)↦(y,y⁻¹x) and (x,y)↦(ay,y⁻¹x); two satisfied hom equations give same ratio. Thus collision bad pairs≤2e; partition by first coordinate and maximal fibre yields N*|modeBad(a)|≤2e, N*modeFrequency≥N²−2e. Exact uniqueness proof from two distinct disjoint fibres and six-epsilon threshold. Shift mode bad sets preserve cardinal; union of three error sets has cardinal<N if 6e<N²; an actual common good point witnesses telescoping and yields multiplicativity, identity, actual Lean MonoidHom. If f(a) differs from corrected mode, every mode-agreeing sample in its row is a violation; finite row sum proves exact bound b*(N²−2e)≤N*e for discrepancy count b. In particular 40e<N² ⇒10b<N, matching source δ<1/40, ε=1/10. Proof is fully noncommutative and uses integer counts only. No probabilistic sample/VC bound or statistical full reconstruction theorem claimed, but supplies genuine correction existence assumed by previous BISTOverlap finite deterministic theorem.

Pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. Source direct elaboration twice EXIT0 no warnings (unused section variable linter disabled only). 21 theorem/definition reports, four only propext/Quot.sound, seventeen all standard [propext, Classical.choice, Quot.sound], no sorryAx. Fresh root wrapper pending; no public replay claim, no GitHub writes. Actual second direct signature and axiom replay EXIT0 3.862086987s:
```
'BISTMajority.mode_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.lift₁_injective' depends on axioms: [propext, Quot.sound]
'BISTMajority.lift₂_injective' depends on axioms: [propext, Quot.sound]
'BISTMajority.ratio_equal_two_good' depends on axioms: [propext, Quot.sound]
'BISTMajority.collision_count_le_two_errors' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.pair_card_rows' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.mode_bad_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.shifted_mode_bad_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.three_modes_good' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.ratio_telescoping' depends on axioms: [propext, Quot.sound]
'BISTMajority.mode_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.correctedHom' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.good_mode_wrong_row' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.wrong_row_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.row_error_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.discrepancy_precise' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.discrepancy_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.majority_correction_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.majority_correction_source' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.mode_frequency' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMajority.unique_mode' depends on axioms: [propext, Classical.choice, Quot.sound]
BISTMajority.mode_max.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H] (f : G → H)
  (a : G) (v : H) :
  (BISTMajority.fibre (BISTMajority.ratio f a) v).card ≤
    (BISTMajority.fibre (BISTMajority.ratio f a) (BISTMajority.mode f a)).card
BISTMajority.lift₁_injective.{u_1} {G : Type u_1} [Group G] [Fintype G] : Function.Injective BISTMajority.lift₁
BISTMajority.lift₂_injective.{u_1} {G : Type u_1} [Group G] [Fintype G] (a : G) :
  Function.Injective (BISTMajority.lift₂ a)
BISTMajority.ratio_equal_two_good.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a x y : G) (h1 : f (y * (y⁻¹ * x)) = f y * f (y⁻¹ * x))
  (h2 : f (a * y * (y⁻¹ * x)) = f (a * y) * f (y⁻¹ * x)) : BISTMajority.ratio f a x = BISTMajority.ratio f a y
BISTMajority.collision_count_le_two_errors.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (f : G → H) (a : G) : (BISTMajority.collisionBad f a).card ≤ 2 * (BISTMajority.violations f).card
BISTMajority.pair_card_rows.{u_1} {G : Type u_1} [Group G] [Fintype G] (P : G → G → Prop) [DecidableRel P] :
  {p | P p.1 p.2}.card = ∑ x, {y | P x y}.card
BISTMajority.mode_bad_count.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a : G) : Fintype.card G * (BISTMajority.modeBad f a).card ≤ 2 * (BISTMajority.violations f).card
BISTMajority.shifted_mode_bad_card.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a b : G) : (BISTMajority.shiftedModeBad f a b).card = (BISTMajority.modeBad f a).card
BISTMajority.three_modes_good.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a b : G) (hf : 6 * (BISTMajority.violations f).card < Fintype.card G * Fintype.card G) :
  ∃ x,
    BISTMajority.ratio f (a * b) x = BISTMajority.mode f (a * b) ∧
      BISTMajority.ratio f a (b * x) = BISTMajority.mode f a ∧ BISTMajority.ratio f b x = BISTMajority.mode f b
BISTMajority.ratio_telescoping.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a b x : G) : BISTMajority.ratio f (a * b) x = BISTMajority.ratio f a (b * x) * BISTMajority.ratio f b x
BISTMajority.mode_mul.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H] (f : G → H)
  (hf : 6 * (BISTMajority.violations f).card < Fintype.card G * Fintype.card G) (a b : G) :
  BISTMajority.mode f (a * b) = BISTMajority.mode f a * BISTMajority.mode f b
BISTMajority.correctedHom.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (hf : 6 * (BISTMajority.violations f).card < Fintype.card G * Fintype.card G) : G →* H
BISTMajority.good_mode_wrong_row.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a : G) (ha : a ∈ BISTMajority.wrong f) (x : G) (hx : BISTMajority.ratio f a x = BISTMajority.mode f a) :
  x ∈ BISTMajority.rowBad f a
BISTMajority.wrong_row_lower.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a : G) (ha : a ∈ BISTMajority.wrong f) :
  Fintype.card G * Fintype.card G - 2 * (BISTMajority.violations f).card ≤
    Fintype.card G * (BISTMajority.rowBad f a).card
BISTMajority.row_error_sum.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) : ∑ a, (BISTMajority.rowBad f a).card = (BISTMajority.violations f).card
BISTMajority.discrepancy_precise.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) :
  (BISTMajority.wrong f).card * (Fintype.card G * Fintype.card G - 2 * (BISTMajority.violations f).card) ≤
    Fintype.card G * (BISTMajority.violations f).card
BISTMajority.discrepancy_small.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (hf : 40 * (BISTMajority.violations f).card < Fintype.card G * Fintype.card G) :
  10 * (BISTMajority.wrong f).card < Fintype.card G
BISTMajority.majority_correction_counts.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (f : G → H) (hf : 6 * (BISTMajority.violations f).card < Fintype.card G * Fintype.card G) :
  ∃ h,
    {a | f a ≠ h a}.card * (Fintype.card G * Fintype.card G - 2 * (BISTMajority.violations f).card) ≤
        Fintype.card G * (BISTMajority.violations f).card ∧
      ∀ (a : G), Fintype.card G * {x | BISTMajority.ratio f a x ≠ h a}.card ≤ 2 * (BISTMajority.violations f).card
BISTMajority.majority_correction_source.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (f : G → H) (hf : 40 * (BISTMajority.violations f).card < Fintype.card G * Fintype.card G) :
  ∃ h, 10 * {a | f a ≠ h a}.card < Fintype.card G
BISTMajority.mode_frequency.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a : G) :
  Fintype.card G * Fintype.card G ≤
    Fintype.card G * (BISTMajority.fibre (BISTMajority.ratio f a) (BISTMajority.mode f a)).card +
      2 * (BISTMajority.violations f).card
BISTMajority.unique_mode.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (a : G) (hf : 6 * (BISTMajority.violations f).card < Fintype.card G * Fintype.card G) (v : H)
  (hv :
    (BISTMajority.fibre (BISTMajority.ratio f a) (BISTMajority.mode f a)).card ≤
      (BISTMajority.fibre (BISTMajority.ratio f a) v).card) :
  v = BISTMajority.mode f a

```
