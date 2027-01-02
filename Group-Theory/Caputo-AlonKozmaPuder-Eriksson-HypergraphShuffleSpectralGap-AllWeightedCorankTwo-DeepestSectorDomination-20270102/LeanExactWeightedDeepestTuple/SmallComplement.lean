import TupleBound
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A] {j : ℕ}
theorem projection_zero_small_complement (E : Finset A) (f : Tuple A j→ℂ)
    (hf : ZeroOutside f) (hdel : DeleteZero f) (hk : Eᶜ.card<j) (t : Tuple A j) :
    projection E f t=0 := by
  classical
  by_cases ht : Function.Injective t
  · have main : ∀ d : ℕ,∀ t : Tuple A j,Function.Injective t→deficit E t=d→projection E f t=0 := by
      intro d
      induction d with
      | zero =>
        intro t ht hd
        have hs : support t⊆Eᶜ := by
          intro x hx
          apply Finset.mem_compl.mpr
          intro hxE
          have hmem := Finset.mem_inter.mpr ⟨hx,hxE⟩
          have hp : 0<deficit E t := Finset.card_pos.mpr ⟨x,hmem⟩
          omega
        have hc := Finset.card_le_card hs
        rw [support_card t ht] at hc
        omega
      | succ d ih =>
        intro t ht hd
        have hpo : 0<deficit E t := by omega
        obtain ⟨x,hx⟩ := Finset.card_pos.mp hpo
        obtain ⟨i,hi0,hi⟩ := Finset.mem_image.mp (Finset.mem_inter.mp hx).1
        have hiE : t i∈E := hi ▸ (Finset.mem_inter.mp hx).2
        have hcoef : (0:ℂ)≠((admissibleIn E t i).card:ℂ) := by
          have hp : 0<(admissibleIn E t i).card := by
            apply Finset.card_pos.mpr
            refine ⟨t i,Finset.mem_sdiff.mpr ⟨hiE,?_⟩⟩
            rw [usedOthers_eq t ht]
            simp
          exact_mod_cast hp.ne
        have he := projection_deletion_identity E f hf hdel t ht i hiE
        have hz : (∑ x∈admissibleIn Eᶜ t i,projection E f (replace t i x))=0 := by
          apply Finset.sum_eq_zero
          intro x hx
          have hxu := (Finset.mem_sdiff.mp hx).2
          have hxe := Finset.mem_compl.mp (Finset.mem_sdiff.mp hx).1
          apply ih (replace t i x) ((replace_injective_iff t ht i x).mpr hxu)
          rw [deficit_replace_outside E t ht i hiE x hxe,hd]
          omega
        rw [hz,neg_zero] at he
        exact (mul_eq_zero.mp he).resolve_left hcoef.symm
    exact main (deficit E t) t ht rfl
  · exact projection_zeroOutside E hf t ht
end CaputoTuple

#print axioms CaputoTuple.projection_zero_small_complement
