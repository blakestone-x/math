import Hamilton.Polynomial
namespace Hamilton
set_option maxRecDepth 10000
set_option maxHeartbeats 0
open Polynomial
open scoped BigOperators
variable {K : Type*} [Field K]

theorem W_unique_below (i j : Exp3) (h : W i=W j) (hk : W i<198) : i=j := by
  rcases i with ⟨a,b,d⟩
  rcases j with ⟨a',b',d'⟩
  rcases exact_three_collision a b d a' b' d' h (by change Weight a b d 0<198 at hk; omega) with H|H
  · exact H
  · change Weight a b d 0<198 at hk
    omega

theorem W_no199 (i : Exp3) : W i≠199 := no_first_three_199 i.1 i.2.1 i.2.2

theorem W_198 (i : Exp3) (h : W i=198) :
    i=(11,0,0) ∨ i=(0,9,0) ∨ i=(0,0,2) := by
  rcases i with ⟨a,b,d⟩
  rcases (exact_198_triples a b d 0).1 h with H|H|H <;>
    simp only [Prod.mk.injEq,and_true] at H <;> obtain ⟨rfl,rfl,rfl⟩:=H <;> simp

noncomputable def Combo (a b z : K) (P Q R : K[X]) (T : Finset Exp3) (c : Exp3→K) : K[X] :=
    ∑ i∈T,C (c i)*Monomial a b z P Q R i

theorem combo_coeff (a b z : K) (P Q R : K[X]) (T : Finset Exp3) (c : Exp3→K) (k : ℕ) :
    (Combo a b z P Q R T c).coeff k=
       ∑ i∈T,c i*(Monomial a b z P Q R i).coeff k := by
  simp [Combo,coeff_C_mul]

theorem lower_coefficients_force_zero (a b z : K) (P Q R : K[X]) (T : Finset Exp3) (c : Exp3→K)
    (hzero : ∀ k<199,(Combo a b z P Q R T c).coeff k=0) :
    ∀ i∈T,W i<198→c i=0 := by
  have IH : ∀ k, k<198 → ∀ i∈T,W i=k→c i=0 := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro hk i hi hwi
      have hsum := hzero k (by omega)
      rw [combo_coeff] at hsum
      have H : (∑ j∈T,c j*(Monomial a b z P Q R j).coeff k)=c i := by
        rw [Finset.sum_eq_single i]
        · rw [← hwi,monomial_leading,mul_one]
        · intro j hj hji
          by_cases jl : W j<k
          · rw [ih (W j) jl (by omega) j hj rfl,zero_mul]
          · have J : k<W j := by
              by_contra HH
              have hw : W j=W i := by omega
              exact hji (W_unique_below j i hw (by omega))
            rw [monomial_below a b z P Q R j k J,mul_zero]
        · exact fun h => (h hi).elim
      rw [H] at hsum
      exact hsum
  exact fun i hi h => IH (W i) h i hi rfl

theorem collision_sum_zero (a b z : K) (P Q R : K[X]) (T : Finset Exp3) (c : Exp3→K)
    (hzero : ∀ k<199,(Combo a b z P Q R T c).coeff k=0) :
    ∑ i∈T, (if W i=198 then c i else 0)=0 := by
  have hlow := lower_coefficients_force_zero a b z P Q R T c hzero
  have hsum := hzero 198 (by decide)
  rw [combo_coeff] at hsum
  convert hsum using 1
  apply Finset.sum_congr rfl
  intro i hi
  by_cases H : W i=198
  · simp only [H,if_true]
    rw [← H,monomial_leading,mul_one]
  · rw [if_neg H]
    by_cases h : W i<198
    · rw [hlow i hi h,zero_mul]
    · rw [monomial_below a b z P Q R i 198 (by omega),mul_zero]

theorem collision_next_common (a b z : K) (P Q R : K[X]) (i : Exp3)
    (h : W i=198) (h1 : L1 a z=0) (h2 : L2 b z=0) :
    (Monomial a b z P Q R i).coeff 199=2*z := by
  have H : W i+1=199 := by omega
  rw [← H,monomial_next]
  rcases W_198 i h with H|H|H <;> rw [H] <;> norm_num
  · unfold L1 at h1
    linear_combination h1
  · unfold L2 at h2
    linear_combination h2

theorem no_order199_when_both_zero (a b z : K) (P Q R : K[X]) (T : Finset Exp3) (c : Exp3→K)
    (h1 : L1 a z=0) (h2 : L2 b z=0)
    (hzero : ∀ k<199,(Combo a b z P Q R T c).coeff k=0) :
    (Combo a b z P Q R T c).coeff 199=0 := by
  have hlow := lower_coefficients_force_zero a b z P Q R T c hzero
  have hsum := collision_sum_zero a b z P Q R T c hzero
  rw [combo_coeff]
  have H : (∑ i∈T,c i*(Monomial a b z P Q R i).coeff 199)=
      (∑ i∈T,if W i=198 then c i else 0)*(2*z) := by
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    by_cases H : W i=198
    · rw [if_pos H,collision_next_common a b z P Q R i H h1 h2]
    · rw [if_neg H,zero_mul]
      by_cases h : W i<198
      · rw [hlow i hi h,zero_mul]
      · have H' : 199<W i := by have := W_no199 i; omega
        rw [monomial_below a b z P Q R i 199 H',mul_zero]
  rw [H,hsum,zero_mul]

def Order199 (p : K[X]) : Prop := (∀ k<199,p.coeff k=0) ∧ p.coeff 199≠0

theorem exact_order199_iff (a b z : K) (P Q R : K[X]) :
    (∃ T : Finset Exp3, ∃ c : Exp3→K, Order199 (Combo a b z P Q R T c)) ↔
      L1 a z≠0 ∨ L2 b z≠0 := by
  constructor
  · rintro ⟨T,c,hzero,hnz⟩
    by_contra h
    push Not at h
    exact hnz (no_order199_when_both_zero a b z P Q R T c h.1 h.2 hzero)
  · intro h
    rcases h with h|h
    · let T : Finset Exp3 := {(11,0,0),(0,0,2)}
      let c : Exp3→K := fun i => if i=(11,0,0) then 1 else -1
      have H : Combo a b z P Q R T c=D1 a z P R := by
        unfold Combo
        change (∑ i∈insert (11,0,0) ({(0,0,2)}:Finset Exp3),C (c i)*Monomial a b z P Q R i)=_
        have hs := Finset.sum_insert (f:=fun i : Exp3 => C (c i)*Monomial a b z P Q R i)
          (show ((11,0,0):Exp3)∉({(0,0,2)}:Finset Exp3) by decide)
        calc
          _ = C (c (11,0,0))*Monomial a b z P Q R (11,0,0)+
              (∑ i∈({(0,0,2)}:Finset Exp3),C (c i)*Monomial a b z P Q R i) := hs
          _ = C (c (11,0,0))*Monomial a b z P Q R (11,0,0)+C (c (0,0,2))*Monomial a b z P Q R (0,0,2) := by
            exact congrArg (fun p : K[X] => C (c (11,0,0))*Monomial a b z P Q R (11,0,0)+p)
              (Finset.sum_singleton (f := fun i : Exp3 => C (c i)*Monomial a b z P Q R i) (a := (0,0,2)))
          _ = _ := by
            have hc1 : c (11,0,0)=1 := by simp [c]
            have hc2 : c (0,0,2)= -1 := by
              exact if_neg (show ((0,0,2):Exp3)≠(11,0,0) by decide)
            rw [hc1,hc2]
            simp [Monomial,D1,sub_eq_add_neg]
      refine ⟨T,c,?_⟩
      rw [H]
      exact ⟨D1_below a z P R,by rw [D1_coeff]; exact h⟩
    · let T : Finset Exp3 := {(0,9,0),(0,0,2)}
      let c : Exp3→K := fun i => if i=(0,9,0) then 1 else -1
      have H : Combo a b z P Q R T c=D2 b z Q R := by
        unfold Combo
        change (∑ i∈insert (0,9,0) ({(0,0,2)}:Finset Exp3),C (c i)*Monomial a b z P Q R i)=_
        have hs := Finset.sum_insert (f:=fun i : Exp3 => C (c i)*Monomial a b z P Q R i)
          (show ((0,9,0):Exp3)∉({(0,0,2)}:Finset Exp3) by decide)
        calc
          _ = C (c (0,9,0))*Monomial a b z P Q R (0,9,0)+
              (∑ i∈({(0,0,2)}:Finset Exp3),C (c i)*Monomial a b z P Q R i) := hs
          _ = C (c (0,9,0))*Monomial a b z P Q R (0,9,0)+C (c (0,0,2))*Monomial a b z P Q R (0,0,2) := by
            exact congrArg (fun p : K[X] => C (c (0,9,0))*Monomial a b z P Q R (0,9,0)+p)
              (Finset.sum_singleton (f := fun i : Exp3 => C (c i)*Monomial a b z P Q R i) (a := (0,0,2)))
          _ = _ := by
            have hc1 : c (0,9,0)=1 := by simp [c]
            have hc2 : c (0,0,2)= -1 := by
              exact if_neg (show ((0,0,2):Exp3)≠(0,9,0) by decide)
            rw [hc1,hc2]
            simp [Monomial,D2,sub_eq_add_neg]
      refine ⟨T,c,?_⟩
      rw [H]
      exact ⟨D2_below b z Q R,by rw [D2_coeff]; exact h⟩

end Hamilton

#print axioms Hamilton.W_unique_below
#print axioms Hamilton.W_no199
#print axioms Hamilton.W_198
#print axioms Hamilton.combo_coeff
#print axioms Hamilton.lower_coefficients_force_zero
#print axioms Hamilton.collision_sum_zero
#print axioms Hamilton.collision_next_common
#print axioms Hamilton.no_order199_when_both_zero
#print axioms Hamilton.exact_order199_iff
