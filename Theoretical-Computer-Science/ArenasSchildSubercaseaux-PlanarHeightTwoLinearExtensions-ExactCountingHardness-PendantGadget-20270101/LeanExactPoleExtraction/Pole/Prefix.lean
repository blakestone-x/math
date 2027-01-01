import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic
namespace Pole
noncomputable section
open Classical Finset
variable {U : Type*} [Fintype U] {n h : ℕ}
def pref (σ : Equiv.Perm (Fin n)) (k : ℕ) : Finset (Fin n) :=
  (Finset.univ.filter fun i : Fin n=>i.val<k).map σ.toEmbedding
omit [Fintype U] in theorem mem_prefix (σ : Equiv.Perm (Fin n)) (k : ℕ) (i : Fin n) :
    i∈pref σ k ↔ (σ.symm i).val<k := by
  unfold pref
  simp only [Finset.mem_map,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨a,ha,he⟩
    change σ a=i at he
    simpa [←he] using ha
  · intro hi
    exact ⟨σ.symm i,hi,σ.apply_symm_apply i⟩
omit [Fintype U] in theorem prefix_card (σ : Equiv.Perm (Fin n)) (k : ℕ) :
    (pref σ k).card=min n k := by
  rw [pref,Finset.card_map,Fin.card_filter_val_lt]
omit [Fintype U] in theorem prefix_mono (σ : Equiv.Perm (Fin n)) {i j : ℕ} (h : i≤j) :
    pref σ i⊆pref σ j := by
  intro a ha
  rw [mem_prefix] at ha ⊢
  exact ha.trans_le h
def cover (S : Fin n→Finset U) (A : Finset (Fin n)) : Finset U := A.biUnion S
omit [Fintype U] in theorem cover_card_le (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (A : Finset (Fin n)) :
    (cover S A).card≤3*A.card := by
  apply Finset.card_biUnion_le.trans
  simp [hS,Nat.mul_comm]
omit [Fintype U] in theorem cover_mono (S : Fin n→Finset U) {A B : Finset (Fin n)} (hAB : A⊆B) :
    cover S A⊆cover S B := by
  intro x hx
  obtain ⟨i,hi,hx⟩ := Finset.mem_biUnion.mp hx
  exact Finset.mem_biUnion.mpr ⟨i,hAB hi,hx⟩
omit [Fintype U] in theorem cover_union (S : Fin n→Finset U) (A B : Finset (Fin n)) :
    cover S (A∪B)=cover S A∪cover S B := by
  ext x
  simp only [cover,Finset.mem_biUnion,Finset.mem_union]
  constructor
  · rintro ⟨a,ha,hx⟩
    rcases ha with h|h
    · exact Or.inl ⟨a,h,hx⟩
    · exact Or.inr ⟨a,h,hx⟩
  · rintro (⟨a,ha,hx⟩|⟨a,ha,hx⟩)
    · exact ⟨a,Or.inl ha,hx⟩
    · exact ⟨a,Or.inr ha,hx⟩
def coveredPrefix (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (k : ℕ) : Finset U := cover S (pref σ k)
def c (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) : ℕ :=
  (coveredPrefix S σ k∩J).card
def d (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) : ℕ :=
  (coveredPrefix S σ k\J).card
omit [Fintype U] in theorem cd_sum (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) :
    c S σ J k+d S σ J k=(coveredPrefix S σ k).card := by
  unfold c d
  exact Finset.card_inter_add_card_sdiff _ _
omit [Fintype U] in theorem cd_le (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) : c S σ J k+d S σ J k≤3*k := by
  rw [cd_sum]
  calc
    _ ≤ 3*(pref σ k).card := cover_card_le S hS _
    _ ≤ 3*k := by rw [prefix_card]; exact Nat.mul_le_mul_left _ (min_le_right _ _)
theorem cd_univ_bound (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) :
    c S σ J k+d S σ J k≤Fintype.card U := by rw [cd_sum]; exact Finset.card_le_univ _
def vanish (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) : Prop :=
  (k:ℚ)-c S σ J k/3+d S σ J k=0
omit [Fintype U] in theorem vanish_iff (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) :
    vanish S σ J k ↔ c S σ J k=3*k ∧ d S σ J k=0 := by
  have hb := cd_le S hS σ J k
  unfold vanish
  constructor
  · intro he
    have he' : c S σ J k=3*k+3*d S σ J k := by
      have hh : (c S σ J k:ℚ)=3*k+3*d S σ J k := by linarith
      exact_mod_cast hh
    omega
  · rintro ⟨hc,hd⟩
    rw [hc,hd]
    push_cast
    ring
omit [Fintype U] in theorem vanish_prefix_iff (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) :
    vanish S σ J k ↔ (coveredPrefix S σ k).card=3*k ∧ coveredPrefix S σ k⊆J := by
  rw [vanish_iff S hS]
  constructor
  · rintro ⟨hc,hd⟩
    refine ⟨by rw [←cd_sum S σ J k,hc,hd,Nat.add_zero],?_⟩
    exact Finset.sdiff_eq_empty_iff_subset.mp (Finset.card_eq_zero.mp hd)
  · rintro ⟨hc,hsub⟩
    have hd : d S σ J k=0 := Finset.card_eq_zero.mpr (Finset.sdiff_eq_empty_iff_subset.mpr hsub)
    exact ⟨by have hh:=cd_sum S σ J k; omega,hd⟩
/-- Exact-cover pref at full universe size, literal finite sets. -/
def exactCover (S : Fin n→Finset U) (A : Finset (Fin n)) (h : ℕ) : Prop := A.card=h ∧ cover S A=Finset.univ
theorem top_vanish_iff (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (hn : h≤n) (σ : Equiv.Perm (Fin n)) (J : Finset U) :
    vanish S σ J h ↔ J=Finset.univ ∧ exactCover S (pref σ h) h := by
  rw [vanish_prefix_iff S hS]
  constructor
  · rintro ⟨hc,hs⟩
    have hu : coveredPrefix S σ h=Finset.univ := Finset.eq_univ_of_card _ (hc.trans hm.symm)
    have hj : J=Finset.univ := Finset.eq_univ_of_forall fun u=>hs (by rw [hu]; exact Finset.mem_univ u)
    exact ⟨hj,by rw [exactCover,prefix_card,min_eq_right hn]; exact ⟨rfl,hu⟩⟩
  · rintro ⟨rfl,_,hu⟩
    exact ⟨by simp [coveredPrefix,hu,hm],Finset.subset_univ _⟩
theorem no_vanish_above (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) {k : ℕ} (hk : h<k) : ¬vanish S σ J k := by
  intro hvan
  have hc := (vanish_iff S hS σ J k).mp hvan
  have hb := cd_univ_bound S σ J k
  omega
end
end Pole

#print axioms Pole.pref
#print axioms Pole.mem_prefix
#print axioms Pole.prefix_card
#print axioms Pole.prefix_mono
#print axioms Pole.cover
#print axioms Pole.cover_card_le
#print axioms Pole.cover_mono
#print axioms Pole.cover_union
#print axioms Pole.coveredPrefix
#print axioms Pole.c
#print axioms Pole.d
#print axioms Pole.cd_sum
#print axioms Pole.cd_le
#print axioms Pole.cd_univ_bound
#print axioms Pole.vanish
#print axioms Pole.vanish_iff
#print axioms Pole.vanish_prefix_iff
#print axioms Pole.exactCover
#print axioms Pole.top_vanish_iff
#print axioms Pole.no_vanish_above
