import Hamilton.Polynomial
namespace Hamilton
open Polynomial
variable {K : Type*} [Field K]

theorem power_zero_of_normal (P : K[X]) (h : P.coeff 0=1) (n : ℕ) :
    (P^n).coeff 0=1 := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ,product_zero,ih,h,mul_one]

theorem offset_power_factor (P Q : K[X]) (ell n : ℕ) (he : 0<ell)
    (hP : P.coeff 0=1) :
    ∃ D : K[X], (P+X^ell*Q)^n-P^n=X^ell*D ∧ D.coeff 0=(n:K)*Q.coeff 0 := by
  induction n with
  | zero => exact ⟨0,by simp,by simp⟩
  | succ n ih =>
    obtain ⟨D,hD,hd⟩:=ih
    let E := D*(P+X^ell*Q)+P^n*Q
    refine ⟨E,?_,?_⟩
    · dsimp [E]
      calc
        _ = ((P+X^ell*Q)^n-P^n)*(P+X^ell*Q)+P^n*(X^ell*Q) := by rw [pow_succ,pow_succ]; ring
        _ = _ := by rw [hD]; ring
    · have h0 : (P+X^ell*Q).coeff 0=1 := by
        rw [coeff_add,hP,coeff_X_pow_mul',if_neg (by omega : ¬ ell≤0),add_zero]
      dsimp [E]
      rw [coeff_add,product_zero,product_zero,hd,h0,power_zero_of_normal P hP,mul_one,one_mul]
      push_cast
      ring

theorem offset_power_first (P Q : K[X]) (ell n : ℕ) (he : 0<ell) (hP : P.coeff 0=1) :
    (∀ j<ell,((P+X^ell*Q)^n-P^n).coeff j=0) ∧
      ((P+X^ell*Q)^n-P^n).coeff ell=(n:K)*Q.coeff 0 := by
  obtain ⟨D,hD,hd⟩:=offset_power_factor P Q ell n he hP
  constructor
  · intro j hj
    rw [hD,coeff_X_pow_mul',if_neg (by omega : ¬ ell≤j)]
  · rw [hD,coeff_X_pow_mul',if_pos (le_refl _),Nat.sub_self,hd]

theorem canonical_offset (P Q : K[X]) (w ell n : ℕ) (he : 0<ell) (hP : P.coeff 0=1) :
    (∀ j<w*n+ell, ((X^w*(P+X^ell*Q))^n-(X^w*P)^n).coeff j=0) ∧
    ((X^w*(P+X^ell*Q))^n-(X^w*P)^n).coeff (w*n+ell)=(n:K)*Q.coeff 0 := by
  obtain ⟨D,hD,hd⟩:=offset_power_factor P Q ell n he hP
  have H : (X^w*(P+X^ell*Q))^n-(X^w*P)^n=X^(w*n+ell)*D := by
    simp only [mul_pow,← pow_mul]
    rw [← mul_sub,hD,pow_add,mul_assoc]
  constructor
  · intro j hj
    rw [H,coeff_X_pow_mul',if_neg (by omega : ¬ w*n+ell≤j)]
  · rw [H,coeff_X_pow_mul',if_pos (le_refl _),Nat.sub_self,hd]

noncomputable def eliminate (M : ℕ→K[X]) (p : K[X]) : List ℕ→K[X]
  | [] => p
  | s::ss => eliminate M (p-C (p.coeff s)*M s) ss

theorem reduction_stability (M N : ℕ→K[X]) (p q : K[X]) (I : List ℕ) (h : ℕ)
    (hI : ∀ s∈I,s<h) (hM : ∀ s∈I,∀ j≤h,(M s).coeff j=(N s).coeff j)
    (hp : ∀ j<h,p.coeff j=q.coeff j) :
    (∀ j<h,(eliminate M p I).coeff j=(eliminate N q I).coeff j) ∧
      (eliminate M p I).coeff h-(eliminate N q I).coeff h=p.coeff h-q.coeff h := by
  induction I generalizing p q with
  | nil => exact ⟨hp,rfl⟩
  | cons s ss ih =>
    have hs : s<h := hI s (by simp)
    have hMs : ∀ j≤h,(M s).coeff j=(N s).coeff j := hM s (by simp)
    have H : ∀ j<h,(p-C (p.coeff s)*M s).coeff j=(q-C (q.coeff s)*N s).coeff j := by
      intro j hj
      rw [coeff_sub,coeff_sub,coeff_C_mul,coeff_C_mul,hp j hj,hp s hs,hMs j (by omega)]
    obtain ⟨hh,hhd⟩:=ih (p-C (p.coeff s)*M s) (q-C (q.coeff s)*N s)
      (fun t ht=>hI t (by simp [ht])) (fun t ht=>hM t (by simp [ht])) H
    refine ⟨hh,?_⟩
    change (eliminate M (p-C (p.coeff s)*M s) ss).coeff h-
      (eliminate N (q-C (q.coeff s)*N s) ss).coeff h=p.coeff h-q.coeff h
    rw [hhd,coeff_sub,coeff_sub,coeff_C_mul,coeff_C_mul,hp s hs,hMs h (le_refl _)]
    ring

end Hamilton

#print axioms Hamilton.power_zero_of_normal
#print axioms Hamilton.offset_power_factor
#print axioms Hamilton.offset_power_first
#print axioms Hamilton.canonical_offset
#print axioms Hamilton.reduction_stability
