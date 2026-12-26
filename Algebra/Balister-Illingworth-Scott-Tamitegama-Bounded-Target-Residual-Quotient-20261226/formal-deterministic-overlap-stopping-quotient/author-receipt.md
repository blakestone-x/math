# BISTOverlap author direct Lean elaboration PASS (2026-12-26 UTC)

Exact 18678 B source /agent_notes/BIST-Group-Robust-Overlap-Common-Stopping-Hamming-Residual-Quotient-Lean-PASS-20261226.lean SHA256 8380a2514bc12e71e44c82a5729b01a59db827ef5f69654bb759785bb9006a44. Exact Check same stem -Check-20261226.lean 3012 B SHA256 4afaad801dd4c7049a4e121dd6a8388fb75beaa2187ee310f5329385b7d9b420. Wrapper same stem -Build-20261226.sh 1636 B SHA256 e546d467f54df82923774c514b63afc5c817e9d9b24e22a8c13b51bd9c082987.

Matches exact public BIST bounded-target residual quotient and deterministic postprocessing at commit 9e85ba455e975553d583fc4eaf35d45ec516ae2f, and matrix/projective-target extension commit prefix 66188856, Sections 4-5. Actual finite groups G,H (not assumed commutative), h genuine hom, f arbitrary observed values, b=count label disagreements, N=card G. Actual observed count overlap O(r)=∑ z min(c_f(z),c_f(r⁻¹z)). Direct partition of empirical counts into good and bad labels, true hom-count translation invariance by bijection, disjoint coset support, per-value min and sum inequalities yield N≤O(r)+2b for r∈range h, O(r)≤2b otherwise. Exact threshold 2O(r)>N iff membership for 4b<N. Observed-support-only overlap sum proven equal to full sum, actual retained observed Finset and subgroup closure equal range h; subgroup more-than-half theorem by finite index. Actual samples Q of pairs and product-label triples, disagreement of sampled-consistent map from hom is stopping, repeated positions respected; exact finite union lemma, no-medium stopping band ⇒ common small U contains all small disagreement sets. Genuine hom equalizer subgroup gives distinct homs disagree on ≥N/2; with common small U, 4*distance(f₁,f₂)<N iff corrected true homs equal. Actual heterogeneous finite product row model and hom kernel=intersection, combined correction discrepancy subset U, recovered group equals product hom image, quotient by combined kernel explicitly multiplicatively equivalent to generated subgroup via first isomorphism theorem. Final simultaneous theorem under supplied corrected homs, each discrepancy<k and no stopping band [k,2k], with 4k≤N, yields exact recovered concrete image. No proof of probabilistic good events, majority correction existence, VC dimension algebraic lemma, enumeration of every true hom cluster, runtime/bit complexity or unrestricted statistical query theorem. No external priority or human-review claim.

Actual exact source direct elaboration twice EXIT0 no warnings (unused-section-variable linter only disabled, no unchecked proof or diagnostics suppression). Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, nine pinned dependency HEADs in wrapper. 35 theorem/definition reports, 34 all standard [propext, Classical.choice, Quot.sound], one propext/Quot.sound; no sorryAx. Root fresh object still pending; no immutable public replay or GitHub writes. Second exact direct signatures and axioms replay EXIT0 4.302197045s:

```
'BISTOverlap.sum_countOn' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.sum_count_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_bad_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.hom_count_translation' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_zero_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disjoint_coset_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retained_subgroup_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_image_retained' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.subgroup_more_than_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retained_generates_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.robust_reconstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disagreement_stopping' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.stopping_union' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.stopping_empty' depends on axioms: [propext, Quot.sound]
'BISTOverlap.stopping_small_union' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.common_bad_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disagreement_in_common_bad' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.equalizer_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.distinct_hom_disagree_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.hamming_cluster_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_zero_not_observed' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_on_observed' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retainedRows_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.deterministic_observed_recovery' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_bad_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_recovered_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_recovered_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.simultaneous_common_exception' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.simultaneous_residual_recovered' depends on axioms: [propext, Classical.choice, Quot.sound]
BISTOverlap.sum_countOn.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (s : Finset G) (f : G → H) : ∑ z, BISTOverlap.countOn s f z = s.card
BISTOverlap.sum_count_shift.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (s : Finset G) (f : G → H) (r : H) : ∑ z, BISTOverlap.countOn s f (r⁻¹ * z) = s.card
BISTOverlap.good_bad_card.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f h : G → H) : (BISTOverlap.good f h).card + (BISTOverlap.bad f h).card = Fintype.card G
BISTOverlap.count_split.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f h k : G → H) (z : H) :
  BISTOverlap.count k z = BISTOverlap.countOn (BISTOverlap.good f h) k z + BISTOverlap.countOn (BISTOverlap.bad f h) k z
BISTOverlap.good_counts.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f h : G → H) (z : H) :
  BISTOverlap.countOn (BISTOverlap.good f h) f z = BISTOverlap.countOn (BISTOverlap.good f h) h z
BISTOverlap.hom_count_translation.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h : G →* H) (r : H) (hr : r ∈ h.range) (z : H) : BISTOverlap.count (⇑h) z = BISTOverlap.count (⇑h) (r⁻¹ * z)
BISTOverlap.count_zero_outside.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h : G →* H) (z : H) (hz : z ∉ h.range) : BISTOverlap.count (⇑h) z = 0
BISTOverlap.disjoint_coset_count.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h : G →* H) (r : H) (hr : r ∉ h.range) (z : H) : BISTOverlap.count (⇑h) z = 0 ∨ BISTOverlap.count (⇑h) (r⁻¹ * z) = 0
BISTOverlap.overlap_lower.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (r : H) (hr : r ∈ h.range) :
  Fintype.card G ≤ BISTOverlap.overlap f r + 2 * (BISTOverlap.bad f ⇑h).card
BISTOverlap.overlap_upper.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (r : H) (hr : r ∉ h.range) : BISTOverlap.overlap f r ≤ 2 * (BISTOverlap.bad f ⇑h).card
BISTOverlap.overlap_threshold.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) (r : H) :
  2 * BISTOverlap.overlap f r > Fintype.card G ↔ r ∈ h.range
BISTOverlap.retained_subgroup_le.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  Subgroup.closure (BISTOverlap.retained f) ≤ h.range
BISTOverlap.good_image_retained.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) (x : G) (hx : f x = h x) :
  h x ∈ BISTOverlap.retained f
BISTOverlap.subgroup_more_than_half.{u_1} {G : Type u_1} [Group G] [Fintype G] (J : Subgroup G)
  (hj : Fintype.card G < 2 * Nat.card ↥J) : J = ⊤
BISTOverlap.retained_generates_range.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  Subgroup.closure (BISTOverlap.retained f) = h.range
BISTOverlap.robust_reconstruction.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  (∀ (r : H), 2 * BISTOverlap.overlap f r > Fintype.card G ↔ r ∈ h.range) ∧
    Subgroup.closure (BISTOverlap.retained f) = h.range
BISTOverlap.disagreement_stopping.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (Q : Finset (G × G)) (f : G → H) (h : G →* H) (hf : BISTOverlap.Consistent Q f) :
  BISTOverlap.Stopping Q (BISTOverlap.bad f ⇑h)
BISTOverlap.stopping_union.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) (D E : Finset G)
  (hd : BISTOverlap.Stopping Q D) (he : BISTOverlap.Stopping Q E) : BISTOverlap.Stopping Q (D ∪ E)
BISTOverlap.stopping_empty.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) : BISTOverlap.Stopping Q ∅
BISTOverlap.stopping_small_union.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) (k : ℕ) (hk : 0 < k)
  (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False) (A : Finset (Finset G))
  (ha : ∀ D ∈ A, BISTOverlap.Stopping Q D ∧ D.card < k) :
  BISTOverlap.Stopping Q (A.biUnion id) ∧ (A.biUnion id).card < k
BISTOverlap.common_bad_small.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) (k : ℕ) (hk : 0 < k)
  (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False) :
  BISTOverlap.Stopping Q (BISTOverlap.commonBad Q k) ∧ (BISTOverlap.commonBad Q k).card < k
BISTOverlap.disagreement_in_common_bad.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (Q : Finset (G × G)) (k : ℕ) (f : G → H) (h : G →* H) (hf : BISTOverlap.Consistent Q f)
  (hb : (BISTOverlap.bad f ⇑h).card < k) : BISTOverlap.bad f ⇑h ⊆ BISTOverlap.commonBad Q k
BISTOverlap.equalizer_card.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h₁ h₂ : G →* H) : (BISTOverlap.good ⇑h₁ ⇑h₂).card = Nat.card ↥(h₁.eqLocus h₂)
BISTOverlap.distinct_hom_disagree_half.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (h₁ h₂ : G →* H) (hne : h₁ ≠ h₂) : Fintype.card G ≤ 2 * (BISTOverlap.bad ⇑h₁ ⇑h₂).card
BISTOverlap.hamming_cluster_iff.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f₁ f₂ : G → H) (h₁ h₂ : G →* H) (U : Finset G) (hu : 4 * U.card < Fintype.card G) (hf₁ : ∀ x ∉ U, f₁ x = h₁ x)
  (hf₂ : ∀ x ∉ U, f₂ x = h₂ x) : 4 * (BISTOverlap.bad f₁ f₂).card < Fintype.card G ↔ h₁ = h₂
BISTOverlap.count_zero_not_observed.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (z : H) (hz : z ∉ BISTOverlap.observed f) : BISTOverlap.count f z = 0
BISTOverlap.overlap_on_observed.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (r : H) :
  BISTOverlap.overlap f r = ∑ z ∈ BISTOverlap.observed f, min (BISTOverlap.count f z) (BISTOverlap.count f (r⁻¹ * z))
BISTOverlap.retainedRows_eq.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) : ↑(BISTOverlap.retainedRows f) = BISTOverlap.retained f
BISTOverlap.deterministic_observed_recovery.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  Subgroup.closure ↑(BISTOverlap.retainedRows f) = h.range
BISTOverlap.combined_kernel.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (h : (i : I) → G →* T i) :
  (BISTOverlap.combinedHom h).ker = ⨅ i, (h i).ker
BISTOverlap.combined_bad_subset.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (f : (i : I) → G → T i)
  (h : (i : I) → G →* T i) (U : Finset G) (hf : ∀ (i : I), ∀ x ∉ U, f i x = (h i) x) :
  BISTOverlap.bad (BISTOverlap.combinedRows f) ⇑(BISTOverlap.combinedHom h) ⊆ U
BISTOverlap.combined_recovered_range.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (f : (i : I) → G → T i)
  (h : (i : I) → G →* T i) (U : Finset G) (hu : 4 * U.card < Fintype.card G)
  (hf : ∀ (i : I), ∀ x ∉ U, f i x = (h i) x) :
  Subgroup.closure (BISTOverlap.retained (BISTOverlap.combinedRows f)) = (BISTOverlap.combinedHom h).range
BISTOverlap.combined_recovered_quotient.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (f : (i : I) → G → T i)
  (h : (i : I) → G →* T i) (U : Finset G) (hu : 4 * U.card < Fintype.card G)
  (hf : ∀ (i : I), ∀ x ∉ U, f i x = (h i) x) :
  G ⧸ (BISTOverlap.combinedHom h).ker ≃* ↥(Subgroup.closure (BISTOverlap.retained (BISTOverlap.combinedRows f)))
BISTOverlap.simultaneous_common_exception.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3}
  [Fintype I] [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (Q : Finset (G × G))
  (k : ℕ) (hk : 0 < k) (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False)
  (f : (i : I) → G → T i) (h : (i : I) → G →* T i) (hf : ∀ (i : I), BISTOverlap.Consistent Q (f i))
  (hh : ∀ (i : I), (BISTOverlap.bad (f i) ⇑(h i)).card < k) :
  BISTOverlap.Stopping Q (BISTOverlap.commonBad Q k) ∧
    (BISTOverlap.commonBad Q k).card < k ∧ ∀ (i : I), ∀ x ∉ BISTOverlap.commonBad Q k, f i x = (h i) x
BISTOverlap.simultaneous_residual_recovered.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3}
  [Fintype I] [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (Q : Finset (G × G))
  (k : ℕ) (hk : 0 < k) (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False)
  (hsize : 4 * k ≤ Fintype.card G) (f : (i : I) → G → T i) (h : (i : I) → G →* T i)
  (hf : ∀ (i : I), BISTOverlap.Consistent Q (f i)) (hh : ∀ (i : I), (BISTOverlap.bad (f i) ⇑(h i)).card < k) :
  Subgroup.closure ↑(BISTOverlap.retainedRows (BISTOverlap.combinedRows f)) = (BISTOverlap.combinedHom h).range

```
