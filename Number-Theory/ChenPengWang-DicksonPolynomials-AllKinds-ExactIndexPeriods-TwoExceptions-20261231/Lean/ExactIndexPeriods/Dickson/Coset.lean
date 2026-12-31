import Dickson.Local
import Mathlib.Logic.Equiv.Fin.Rotate
namespace Dickson
open scoped BigOperators

theorem exists_adjacent {n : ℕ} (S : Finset (Fin (n+1))) (hs : n+1<2*S.card) :
    ∃ i∈S,finRotate (n+1) i∈S := by
  classical
  by_contra! h
  let T := S.map (finRotate (n+1)).toEmbedding
  have hd : Disjoint S T := by
    rw [Finset.disjoint_left]
    intro x hx hy
    obtain ⟨i,hi,he⟩ := Finset.mem_map.mp hy
    exact h i hi (he ▸ hx)
  have hc := Finset.card_union_of_disjoint hd
  have hb := Finset.card_le_univ (S∪T)
  have he : T.card=S.card := Finset.card_map _
  rw [Fintype.card_fin] at hb
  omega

theorem rotate_power {G : Type*} [Group G] {n : ℕ} (g : G) (hg : g^(n+1)=1)
    (i : Fin (n+1)) : g^((finRotate (n+1) i).val)=g^i.val*g := by
  rw [finRotate_apply,Fin.val_add_one]
  by_cases h : i=Fin.last n
  · simp only [h,if_true,Fin.val_last,pow_zero]
    rw [←pow_succ,hg]
  · simp [h,pow_succ]

theorem source_coset_closure {G : Type*} [Group G] {n : ℕ} (g x : G) (hg : g^(n+1)=1)
    (S : Finset (Fin (n+1))) (hs : n+1<2*S.card) :
    Subgroup.closure {y : G | ∃ i∈S,y=x*g^i.val} =
      Subgroup.closure {y : G | ∃ i : Fin (n+1), y=x*g^i.val} := by
  let C := Subgroup.closure {y : G | ∃ i∈S,y=x*g^i.val}
  apply le_antisymm
  · exact Subgroup.closure_mono (fun y ⟨i,hi,he⟩=>⟨i,he⟩)
  · apply (Subgroup.closure_le C).mpr
    obtain ⟨i,hi,hj⟩ := exists_adjacent S hs
    have ha : x*g^i.val∈C := Subgroup.subset_closure ⟨i,hi,rfl⟩
    have hb : x*g^((finRotate (n+1) i).val)∈C := Subgroup.subset_closure ⟨_,hj,rfl⟩
    rw [rotate_power g hg,←mul_assoc] at hb
    have hgm : g∈C := by
      have he := C.mul_mem (C.inv_mem ha) hb
      rwa [←mul_assoc,inv_mul_cancel,one_mul] at he
    have hxm : x∈C := by
      have he := C.div_mem ha (C.pow_mem hgm i.val)
      simpa using he
    rintro y ⟨j,rfl⟩
    exact C.mul_mem hxm (C.pow_mem hgm j.val)

theorem source_coset_period {G : Type*} [CommGroup G] {n : ℕ} (g x : G) (hg : g^(n+1)=1)
    (S : Finset (Fin (n+1))) (hs : n+1<2*S.card) (t : ℕ) :
    (∀ i∈S,(x*g^i.val)^t=1) ↔ x^t=1 ∧ g^t=1 := by
  constructor
  · intro hp
    obtain ⟨i,hi,hj⟩ := exists_adjacent S hs
    have ha := hp i hi
    have hb := hp _ hj
    rw [rotate_power g hg,←mul_assoc,mul_pow,ha,one_mul] at hb
    rw [mul_pow,←pow_mul,Nat.mul_comm,pow_mul,hb,one_pow,mul_one] at ha
    exact ⟨ha,hb⟩
  · rintro ⟨hx,hg⟩ i hi
    rw [mul_pow,←pow_mul,Nat.mul_comm,pow_mul,hx,hg,one_pow,mul_one]

theorem source_coset_after_deletions {G : Type*} [CommGroup G] {n : ℕ} (g x : G) (hg : g^(n+1)=1)
    (deleted : Finset (Fin (n+1))) (hd : 2*deleted.card<n+1) :
    Subgroup.closure {y : G | ∃ i : Fin (n+1), i∉deleted ∧ y=x*g^i.val} =
      Subgroup.closure {y : G | ∃ i : Fin (n+1), y=x*g^i.val} := by
  classical
  let S := Finset.univ \ deleted
  have hc : S.card=n+1-deleted.card := by
    simp [S,Finset.card_sdiff]
  have hs : n+1<2*S.card := by omega
  simpa [S] using source_coset_closure g x hg S hs


#print axioms Dickson.exists_adjacent
#print axioms Dickson.rotate_power
#print axioms Dickson.source_coset_closure
#print axioms Dickson.source_coset_period
#print axioms Dickson.source_coset_after_deletions

end Dickson
