import TupleDeletion
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A] {j : ℕ}
omit [Fintype A] in
theorem deficit_le_j (E : Finset A) (t : Tuple A j) (ht : Function.Injective t) :
    deficit E t≤j := by
  have h := Finset.card_le_card (Finset.inter_subset_left (s₁:=support t) (s₂:=E))
  unfold deficit
  rwa [support_card t ht] at h
theorem tuple_deletion_ratio_bound (E : Finset A) (f : Tuple A j→ℂ)
    (hf : ZeroOutside f) (hdel : DeleteZero f) (B : ℝ)
    (hbound : ∀ t,Function.Injective t→‖f t‖≤B) (hk : j≤Eᶜ.card)
    (t : Tuple A j) (ht : Function.Injective t) :
    ‖projection E f t‖≤ratio (Eᶜ.card-j) E.card (deficit E t)*B := by
  classical
  let k := Eᶜ.card
  let m := E.card
  have main : ∀ d : ℕ,∀ t : Tuple A j,Function.Injective t→deficit E t=d→
      ‖projection E f t‖≤ratio (k-j) m d*B := by
    intro d
    induction d with
    | zero =>
      intro t ht hd
      have hfix : ∀ i,t i∉E := by
        intro i hi
        have hmem : t i∈support t∩E := Finset.mem_inter.mpr
          ⟨Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩,hi⟩
        have hp : 0<deficit E t := Finset.card_pos.mpr ⟨t i,hmem⟩
        omega
      rw [projection_fixed_outside E f t hfix]
      simpa [ratio] using hbound t ht
    | succ d ih =>
      intro t ht hd
      have hpo : 0<deficit E t := by omega
      obtain ⟨x,hx⟩ := Finset.card_pos.mp hpo
      obtain ⟨i,hi0,hi⟩ := Finset.mem_image.mp (Finset.mem_inter.mp hx).1
      have hiE : t i∈E := hi ▸ (Finset.mem_inter.mp hx).2
      have hdm : d<m := by have := deficit_le E t; omega
      have hdj : d+1≤j := by have := deficit_le_j E t ht; omega
      have hadE : (admissibleIn E t i).card=m-d := by rw [admissibleIn_card E t ht i hiE,hd]; simp [m]
      have hadT : (admissibleIn Eᶜ t i).card=k-j+d+1 := by
        rw [admissibleOutside_card E t ht i hiE,hd]
        omega
      have hmpos : (0:ℝ)<((m-d:ℕ):ℝ) := by exact_mod_cast Nat.sub_pos_of_lt hdm
      have heq := congrArg norm (projection_deletion_identity E f hf hdel t ht i hiE)
      rw [norm_mul,norm_neg,Complex.norm_natCast,hadE] at heq
      have hineq : ((m-d:ℕ):ℝ)*‖projection E f t‖≤
          ((k-j+d+1:ℕ):ℝ)*(ratio (k-j) m d*B) := by
        calc
          _ = ‖∑ x∈admissibleIn Eᶜ t i,projection E f (replace t i x)‖ := heq
          _ ≤ ∑ x∈admissibleIn Eᶜ t i,‖projection E f (replace t i x)‖ := norm_sum_le _ _
          _ ≤ ∑ _x∈admissibleIn Eᶜ t i,ratio (k-j) m d*B := by
            apply Finset.sum_le_sum
            intro x hx
            have hxu := (Finset.mem_sdiff.mp hx).2
            have hxe := Finset.mem_compl.mp (Finset.mem_sdiff.mp hx).1
            have hti := (replace_injective_iff t ht i x).mpr hxu
            apply ih (replace t i x) hti
            rw [deficit_replace_outside E t ht i hiE x hxe,hd]
            omega
          _ = _ := by simp [hadT,nsmul_eq_mul]
      rw [ratio_succ _ _ _ hdm]
      calc
        _ ≤ (((k-j+d+1:ℕ):ℝ)*(ratio (k-j) m d*B))/((m-d:ℕ):ℝ) :=
          (le_div_iff₀ hmpos).2 (by simpa [mul_comm] using hineq)
        _ = _ := by field_simp
  exact main (deficit E t) t ht rfl
end CaputoTuple

#print axioms CaputoTuple.deficit_le_j
#print axioms CaputoTuple.tuple_deletion_ratio_bound
