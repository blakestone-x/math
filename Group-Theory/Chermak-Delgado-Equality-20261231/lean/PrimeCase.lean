import SylowSplit
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G]

open scoped Classical
local instance subF : Fintype (Subgroup G) := Fintype.ofFinite _
def cyclics (H : Subgroup G) := (Finset.univ : Finset (Subgroup G)).filter
  (fun K : Subgroup G => IsCyclic K ∧ K ≤ H)
@[simp] theorem mem_cyclics (H U : Subgroup G) :
    U ∈ cyclics H ↔ IsCyclic U ∧ U ≤ H := by simp [cyclics]

theorem cyclic_step {H J : Subgroup G} (hj : J < H) :
    (cyclics J).card + 1 ≤ (cyclics H).card ∧
    (¬ IsCyclic H → (cyclics J).card + 2 ≤ (cyclics H).card) := by
  have notle : ¬ ∀ x ∈ H, x ∈ J := hj.2
  push_neg at notle
  obtain ⟨x,hx,hxj⟩ := notle
  have hxout : zpowers x ∉ cyclics J := by simp [hxj]
  have hsub : insert (zpowers x) (cyclics J) ⊆ cyclics H := by
    intro U hu
    rcases Finset.mem_insert.mp hu with rfl|h
    · exact (mem_cyclics _ _).mpr ⟨(zpowers x).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩,zpowers_le.mpr hx⟩
    · obtain ⟨hc,hle⟩ := (mem_cyclics _ _).mp h
      exact (mem_cyclics _ _).mpr ⟨hc,hle.trans hj.le⟩
  have hs := Finset.card_le_card hsub
  rw [Finset.card_insert_of_not_mem hxout] at hs
  refine ⟨hs,fun hnc => ?_⟩
  have missing : ¬ ∀ y ∈ H, y ∉ J → y ∈ zpowers x := by
    intro all
    apply hnc
    apply H.isCyclic_iff_exists_zpowers_eq_top.mpr
    refine ⟨x, le_antisymm (zpowers_le.mpr hx) ?_⟩
    intro y hy
    by_cases hyj : y ∈ J
    · have hxy : x*y ∉ J := fun h => hxj ((J.mul_mem_cancel_right hyj).mp h)
      exact ((zpowers x).mul_mem_cancel_left (mem_zpowers x)).mp (all _ (H.mul_mem hx hy) hxy)
    exact all _ hy hyj
  push_neg at missing
  obtain ⟨y,hy,hyj,hyx⟩ := missing
  have hne : zpowers y ≠ zpowers x := fun h => hyx (h ▸ mem_zpowers y)
  have hlt : insert (zpowers x) (cyclics J) ⊂ cyclics H := by
    refine ⟨hsub,fun hh => ?_⟩
    have hu := hh (show zpowers y ∈ cyclics H by simp [hy]; exact (zpowers y).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨y,rfl⟩)
    simp [hne,hyj] at hu
  have hlt' := Finset.card_lt_card hlt
  rw [Finset.card_insert_of_not_mem hxout] at hlt'
  omega

theorem power_cyclic_count {p a : ℕ} (hp : p.Prime) (pg : IsPGroup p G)
    {H : Subgroup G} (hc : Nat.card H = p^a) :
    a+1 ≤ (cyclics H).card ∧ (¬ IsCyclic H → a+2 ≤ (cyclics H).card) := by
  induction a generalizing H with
  | zero =>
    have hb : H = ⊥ := Subgroup.card_eq_one.mp (by simpa using hc)
    subst H
    exact ⟨Finset.card_pos.mpr ⟨⊥,by simp; infer_instance⟩, fun h => (h inferInstance).elim⟩
  | succ a ih =>
    have lt : p^a < Nat.card H := hc.symm ▸ pow_lt_pow_right₀ hp.one_lt (Nat.lt_succ_self a)
    obtain ⟨J,hle,he⟩ := Sylow.exists_subgroup_le_card_pow_prime_of_le_card hp pg lt.le
    have hj : J < H := lt_of_le_of_ne hle (by intro h; rw [h] at he; omega)
    have hh := (ih he).1
    obtain ⟨hh₁,hh₂⟩ := cyclic_step hj
    exact ⟨by omega, fun h => by have := hh₂ h; omega⟩

theorem scarce_prime_gap {p a : ℕ} (hp : p.Prime) (hcard : Nat.card G = p^a)
    (hnc : ¬ IsCyclic G) (scarce : ∀ H K : Subgroup G, IsCyclic H → IsCyclic K →
      Maximal H → Maximal K → H = K) : target G ≤ delta G := by
  have ht : ¬ IsCyclic (⊤ : Subgroup G) := fun h =>
    hnc (isCyclic_iff_exists_zpowers_eq_top.mpr
      ((⊤ : Subgroup G).isCyclic_iff_exists_zpowers_eq_top.mp h))
  have hh := (power_cyclic_count hp (IsPGroup.of_card hcard)
    (show Nat.card (⊤ : Subgroup G) = p^a from card_top.trans hcard)).2 ht
  let S := cyclics (⊤ : Subgroup G)
  have hs : (S.filter Maximal).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro H h K k
    rw [Finset.mem_filter,mem_cyclics] at h k
    exact scarce H K h.1.1 k.1.1 h.2 k.2
  have he : (S.filter fun H => ¬Maximal H).card ≤ delta G := by
    letI := Fintype.ofFinite (Subgroup G)
    unfold delta
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
    exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_univ _))
  have key : S.card ≤ (S.filter Maximal).card + (S.filter fun H => ¬Maximal H).card := by
    apply le_trans _ (Finset.card_union_le _ _)
    apply Finset.card_le_card
    intro H hh₁
    by_cases h : Maximal H <;> simp [hh₁,h]
  unfold target
  rw [hcard,tau_prime_pow hp]
  change a + 2 ≤ S.card at hh
  omega
end
end CD
