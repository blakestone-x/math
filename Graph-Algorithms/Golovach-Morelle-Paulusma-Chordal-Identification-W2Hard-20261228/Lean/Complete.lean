import Sound
import Mathlib.Data.Finset.Max

namespace ChordalId
open Finset
variable {U J : Type*} [Fintype U] [DecidableEq U] [Fintype J] [DecidableEq J]
variable {L : ℕ}

def merge (H : Finset U) : V U J L → V U J L
| .inl (some x) => if x ∈ H then g else u x
| v => v

def level : V U J L → ℕ
| .inl _ => 2
| .inr (_,_,i) => if i = 2 then 1 else 0

omit [Fintype U] [Fintype J] [DecidableEq J] in
theorem merge_ne_g {H : Finset U} {v : V U J L} (hv : merge H v ≠ g) :
    merge H v = v := by
  cases v with
  | inl o =>
    cases o with
    | none => exact False.elim (hv rfl)
    | some x =>
      by_cases h : x ∈ H
      · exact False.elim (hv (by simp [merge,h]))
      · simp [merge,h,u]
  | inr p => rfl

theorem merge_fiber_g (H : Finset U) :
    fiber (merge H : V U J L → V U J L) g = insert g (H.image u) := by
  classical
  ext v
  simp only [mem_fiber,mem_insert,mem_image]
  cases v with
  | inl o =>
    cases o with
    | none => simp [merge,g]
    | some x =>
      by_cases h : x ∈ H <;> simp [merge,h,g,u]
  | inr p => simp [merge,g,u]

theorem merge_cost (H : Finset U) : cost (merge H : V U J L → V U J L) = H.card := by
  classical
  unfold cost
  rw [Finset.sum_eq_single g]
  · rw [merge_fiber_g, card_insert_of_notMem (by simp [g,u]), card_image_of_injective _ (by intro x y h; simpa [u] using h)]
    omega
  · intro y hy hne
    have hcard : (fiber (merge H : V U J L → V U J L) y).card ≤ 1 := by
      apply card_le_one.mpr
      intro v hv w hw
      rw [mem_fiber] at hv hw
      have h1 := merge_ne_g (H:=H) (v:=v) (hv ▸ hne)
      have h2 := merge_ne_g (H:=H) (v:=w) (hw ▸ hne)
      exact h1.symm.trans (hv.trans (hw.symm.trans h2))
    omega
  · intro hv
    exfalso
    exact hv (mem_image.mpr ⟨g, mem_univ _, rfl⟩)

omit [Fintype U] [Fintype J] [DecidableEq J] in
theorem merge_clique {H : Finset U} {S : J → Finset U} {x y : V U J L}
    (hx : level x = 2) (hy : level y = 2) (hxy : x ≠ y)
    (hfix : merge H x = x) (hfix' : merge H y = y) : QAdj S (merge H) x y := by
  have hX : ∃ o, x = .inl o := by
    cases x <;> simp_all [level]
    split at hx <;> omega
  have hY : ∃ o, y = .inl o := by
    cases y <;> simp_all [level]
    split at hy <;> omega
  obtain ⟨o,rfl⟩ := hX
  obtain ⟨o',rfl⟩ := hY
  exact ⟨hxy,_,_,hfix,hfix',by simpa [Adj] using hxy⟩

omit [Fintype U] [Fintype J] in
theorem merge_idempotent (H : Finset U) (v : V U J L) :
    merge H (merge H v) = merge H v := by
  by_cases h : merge H v = g
  · rw [h]; rfl
  · have := merge_ne_g h
    conv_lhs => rw [this]

omit [Fintype U] [Fintype J] in
theorem merge_neighbor_fix {H : Finset U} {S : J → Finset U} {x y : V U J L}
    (h : QAdj S (merge H) x y) : merge H y = y := by
  obtain ⟨_,_,w,_,rfl,_⟩ := h
  exact merge_idempotent H w

omit [Fintype U] [Fintype J] [DecidableEq J] in
theorem leaf_neighbors {H : Finset U} {S : J → Finset U} {j : J} {l : Fin L}
    {i : Fin 3} (hi : i ≠ 2) {y : V U J L}
    (h : QAdj S (merge H) (.inr (j,l,i)) y) : y = g ∨ y = c j l := by
  obtain ⟨_,v,w,hv,hw,he⟩ := h
  have hv' := merge_ne_g (H:=H) (v:=v) (by rw [hv]; simp [g])
  rw [hv'] at hv
  subst v
  cases w with
  | inl o =>
    cases o with
    | none => exact Or.inl hw.symm
    | some x => simp [Adj,hi] at he
  | inr p =>
    obtain ⟨j',l',i'⟩ := p
    simp [Adj,hi] at he
    obtain ⟨rfl,rfl,rfl⟩ := he
    exact Or.inr hw.symm

omit [Fintype U] [Fintype J] [DecidableEq J] in
theorem center_high_neighbor {H : Finset U} {S : J → Finset U} {j : J} {l : Fin L}
    {y : V U J L} (h : QAdj S (merge H) (c j l) y)
    (hy : level (c j l : V U J L) ≤ level y) : level y = 2 := by
  obtain ⟨_,v,w,hv,hw,he⟩ := h
  have hv' := merge_ne_g (H:=H) (v:=v) (by rw [hv]; simp [g,c])
  rw [hv'] at hv
  subst v
  cases w with
  | inl o =>
    cases o with
    | none => simp [Adj,c] at he
    | some x =>
      rw [←hw]
      by_cases hx : x ∈ H <;> simp [merge,hx,level,g,u]
  | inr p =>
    obtain ⟨j',l',i'⟩ := p
    simp [Adj,c] at he
    obtain ⟨rfl,rfl,hi⟩ := he
    rw [← hw] at hy
    simp [merge,level,c,hi] at hy

omit [Fintype U] [Fintype J] [DecidableEq J] in
theorem g_c_adj {H : Finset U} {S : J → Finset U} {j : J} {l : Fin L}
    (h : ∃ x ∈ H, x ∈ S j) : QAdj S (merge H) g (c j l) := by
  obtain ⟨x,hx,hS⟩ := h
  exact ⟨by simp [g,c],u x,c j l,by simp [merge,u,hx],rfl,by simp [Adj,u,c,hS]⟩

omit [Fintype U] [Fintype J] [DecidableEq J] in
theorem g_c_adj_rev {H : Finset U} {S : J → Finset U} {j : J} {l : Fin L}
    (h : ∃ x ∈ H, x ∈ S j) : QAdj S (merge H) (c j l) g := by
  obtain ⟨x,hx,hS⟩ := h
  exact ⟨by simp [g,c],c j l,u x,rfl,by simp [merge,u,hx],by simp [Adj,u,c,hS]⟩

def LaterClique {A : Type*} (R : A → A → Prop) (r : A → ℕ) : Prop :=
  ∀ x y z, y ≠ z → R x y → R x z → r x ≤ r y → r x ≤ r z → R y z

omit [Fintype U] [Fintype J] in
theorem merge_later_clique {H : Finset U} {S : J → Finset U}
    (hH : ∀ j, ∃ x ∈ H, x ∈ S j) : LaterClique (QAdj S (merge H : V U J L → V U J L)) level := by
  intro x y z hyz hxy hxz hy hz
  have hyfix := merge_neighbor_fix hxy
  have hzfix := merge_neighbor_fix hxz
  cases x with
  | inl o =>
    have hY : level y = 2 := by
      simp [level] at hy
      cases y with
      | inl => rfl
      | inr p => simp at hy; split at hy <;> omega
    have hZ : level z = 2 := by
      simp [level] at hz
      cases z with
      | inl => rfl
      | inr p => simp at hz; split at hz <;> omega
    exact merge_clique hY hZ hyz hyfix hzfix
  | inr p =>
    obtain ⟨j,l,i⟩ := p
    by_cases hi : i = 2
    · subst i
      exact merge_clique (center_high_neighbor hxy hy) (center_high_neighbor hxz hz) hyz hyfix hzfix
    · rcases leaf_neighbors hi hxy with hy' | hy' <;>
      rcases leaf_neighbors hi hxz with hz' | hz' <;>
      subst y <;> subst z
      · exact False.elim (hyz rfl)
      · exact g_c_adj (hH j)
      · exact g_c_adj_rev (hH j)
      · exact False.elim (hyz rfl)

#print axioms merge
#print axioms level
#print axioms merge_ne_g
#print axioms merge_fiber_g
#print axioms merge_cost
#print axioms merge_clique
#print axioms merge_idempotent
#print axioms merge_neighbor_fix
#print axioms leaf_neighbors
#print axioms center_high_neighbor
#print axioms g_c_adj
#print axioms g_c_adj_rev
#print axioms LaterClique
#print axioms merge_later_clique

end ChordalId
