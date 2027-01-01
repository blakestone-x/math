import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
namespace DonkinCameron
open Finset
def targetProduct (q:ℕ→ℕ) (i:ℕ) : ℕ := 2*∏ j∈range i,q j
theorem targetProduct_zero (q:ℕ→ℕ) : targetProduct q 0=2 := by simp [targetProduct]
theorem targetProduct_succ (q:ℕ→ℕ) (i:ℕ) :
    targetProduct q (i+1)=targetProduct q i*q i := by simp [targetProduct,Finset.prod_range_succ,mul_assoc]
def processProduct (P:ℕ) : ℕ→ℕ
  | 0=>2
  | i+1=>processProduct P i * Nat.minFac (P*processProduct P i+1)
def selected (P i:ℕ) : ℕ := Nat.minFac (P*processProduct P i+1)
theorem processProduct_succ (P i:ℕ) : processProduct P (i+1)=processProduct P i*selected P i := rfl
theorem processProduct_pos (P i:ℕ) : 0<processProduct P i := by
  induction i with
  | zero => simp [processProduct]
  | succ i ih => exact Nat.mul_pos ih (Nat.minFac_pos _)
theorem selected_prime {P:ℕ} (hP:0<P) (i:ℕ) : Nat.Prime (selected P i) := by
  unfold selected
  apply Nat.minFac_prime
  have H:=Nat.mul_pos hP (processProduct_pos P i)
  omega
theorem selected_ne_start {P:ℕ} (hP:Nat.Prime P) (i:ℕ) : selected P i≠P := by
  intro h
  have H:=Nat.minFac_dvd (P*processProduct P i+1)
  change selected P i∣_ at H
  rw [h] at H
  have H':P∣P*processProduct P i:=dvd_mul_right _ _
  have hp1:P∣1 := (Nat.dvd_add_iff_right H').mpr H
  exact hP.not_dvd_one hp1
theorem two_dvd_processProduct (P i:ℕ) : 2∣processProduct P i := by
  induction i with
  | zero => exact dvd_rfl
  | succ i ih=> exact ih.trans (dvd_mul_right _ _)
theorem selected_ne_two {P:ℕ} (_hP:0<P) (i:ℕ) : selected P i≠2 := by
  intro h
  have H:=Nat.minFac_dvd (P*processProduct P i+1)
  change selected P i∣_ at H
  rw [h] at H
  have H':2∣P*processProduct P i:=dvd_mul_of_dvd_right (two_dvd_processProduct P i) P
  have hp1:2∣1 := (Nat.dvd_add_iff_right H').mpr H
  omega
theorem product_matches_prefix {P:ℕ} {q:ℕ→ℕ} {L:ℕ}
    (h:∀ i<L,selected P i=q i) : processProduct P L=targetProduct q L := by
  induction L with
  | zero => simp [processProduct,targetProduct]
  | succ L ih => rw [processProduct_succ,targetProduct_succ,ih (fun i hi=>h i (by omega)),h L (by omega)]
theorem minFac_iff_prime_divisor {m q:ℕ} (hm:1<m) (hq:Nat.Prime q) :
    Nat.minFac m=q ↔ q∣m ∧ ∀ p, Nat.Prime p→p<q→¬p∣m := by
  constructor
  · intro h
    refine ⟨h ▸ Nat.minFac_dvd m,?_⟩
    intro p hp hlt hdiv
    have H:=Nat.minFac_le_of_dvd hp.two_le hdiv
    omega
  · rintro ⟨hd,hmin⟩
    apply le_antisymm (Nat.minFac_le_of_dvd hq.two_le hd)
    by_contra! h
    exact hmin _ (Nat.minFac_prime (by omega)) h (Nat.minFac_dvd m)
def LocalAllowed (q:ℕ→ℕ) (L ℓ:ℕ) (r:ZMod ℓ) : Prop :=
  r ≠ 0 ∧ ∀ i < L, (q i = ℓ → r * (targetProduct q i : ZMod ℓ) + 1 = 0) ∧
    (ℓ < q i → r * (targetProduct q i : ZMod ℓ) + 1 ≠ 0)
theorem eval_zero_iff (P Q ℓ:ℕ) :
    (P:ZMod ℓ)*(Q:ZMod ℓ)+1=0 ↔ ℓ∣P*Q+1 := by
  rw [←Nat.cast_mul,←Nat.cast_one,←Nat.cast_add,ZMod.natCast_eq_zero_iff]
theorem actual_prefix_iff {P L T:ℕ} (hP:Nat.Prime P) (hPT:T<P) {q:ℕ→ℕ}
    (hq:∀ i<L,Nat.Prime (q i) ∧ q i≤T) :
    (∀ i<L,selected P i=q i) ↔
      ∀ ℓ, Nat.Prime ℓ→ℓ≤T→LocalAllowed q L ℓ (P:ZMod ℓ) := by
  constructor
  · intro h ℓ hp hℓ
    have hne : (P:ZMod ℓ)≠0 := by
      intro H
      have hd:= (ZMod.natCast_eq_zero_iff P ℓ).mp H
      rcases (Nat.dvd_prime hP).mp hd with he|he
      · exact hp.ne_one he
      · omega
    refine ⟨hne,?_⟩
    intro i hi
    have Hprod:=product_matches_prefix (L:=i) (fun j hj=>h j (lt_trans hj hi))
    have Hnext : Nat.minFac (P*targetProduct q i+1)=q i := by
      rw [←Hprod]
      exact h i hi
    have hm : 1<P*targetProduct q i+1 := by
      rw [←Hprod]
      have H:=Nat.mul_pos hP.pos (processProduct_pos P i)
      omega
    obtain ⟨Hdiv,Hmin⟩:=(minFac_iff_prime_divisor hm (hq i hi).1).mp Hnext
    constructor
    · intro he
      apply (eval_zero_iff _ _ _).mpr
      simpa [←he] using Hdiv
    · intro hlt
      exact fun H=>Hmin ℓ hp hlt ((eval_zero_iff _ _ _).mp H)
  · intro H i hi
    induction i using Nat.strong_induction_on with
    | h i ih =>
      have Hprod:=product_matches_prefix (L:=i) (fun j hj=>ih j hj (lt_trans hj hi))
      change Nat.minFac (P*processProduct P i+1)=q i
      rw [Hprod]
      have hm : 1<P*targetProduct q i+1 := by
        rw [←Hprod]
        have Hpos:=Nat.mul_pos hP.pos (processProduct_pos P i)
        omega
      apply (minFac_iff_prime_divisor hm (hq i hi).1).mpr
      constructor
      · exact (eval_zero_iff _ _ _).mp (((H (q i) (hq i hi).1 (hq i hi).2).2 i hi).1 rfl)
      · intro ℓ hp hlt hd
        exact ((H ℓ hp (hlt.le.trans (hq i hi).2)).2 i hi).2 hlt ((eval_zero_iff _ _ _).mpr hd)

theorem selected_dvd_laterProduct (P i j:ℕ) (h:i<j) :
    selected P i∣processProduct P j := by
  induction j with
  | zero => omega
  | succ j ih =>
    rw [processProduct_succ]
    by_cases he:i=j
    · subst j; exact dvd_mul_left _ _
    · exact (ih (by omega)).trans (dvd_mul_right _ _)
theorem selected_distinct {P i j:ℕ} (hP:0<P) (h:i<j) : selected P i≠selected P j := by
  intro he
  have hd := selected_dvd_laterProduct P i j h
  have hd' : selected P i∣P*processProduct P j := dvd_mul_of_dvd_right hd _
  have H:=Nat.minFac_dvd (P*processProduct P j+1)
  change selected P j∣_ at H
  rw [←he] at H
  have hp1:selected P i∣1 := (Nat.dvd_add_iff_right hd').mpr H
  exact (selected_prime hP i).not_dvd_one hp1
def originalProduct (P:ℕ) : ℕ→ℕ
  | 0=>P
  | n+1=>originalProduct P n*Nat.minFac (originalProduct P n+1)
def originalTerm (P:ℕ) : ℕ→ℕ
  | 0=>P
  | n+1=>Nat.minFac (originalProduct P n+1)
theorem original_second {P:ℕ} (hP:Odd P) (_hpos:0<P) : originalTerm P 1=2 := by
  change Nat.minFac (P+1)=2
  have H:2∣P+1:=by
    obtain ⟨k,hk⟩:=hP
    exact ⟨k+1,by omega⟩
  exact le_antisymm (Nat.minFac_le_of_dvd (by decide) H) (Nat.minFac_prime (by omega)).two_le
theorem originalProduct_shift {P:ℕ} (hP:Odd P) (hpos:0<P) (i:ℕ) :
    originalProduct P (i+1)=P*processProduct P i := by
  induction i with
  | zero =>
    change P*originalTerm P 1=P*2
    rw [original_second hP hpos]
  | succ i ih =>
    change originalProduct P (i+1)*Nat.minFac (originalProduct P (i+1)+1)=P*processProduct P (i+1)
    rw [ih,processProduct_succ,selected,mul_assoc]
theorem originalTerm_shift {P:ℕ} (hP:Odd P) (hpos:0<P) (i:ℕ) :
    originalTerm P (i+2)=selected P i := by
  change Nat.minFac (originalProduct P (i+1)+1)=_
  rw [originalProduct_shift hP hpos]
  rfl
end DonkinCameron


#print axioms DonkinCameron.targetProduct
#print axioms DonkinCameron.targetProduct_zero
#print axioms DonkinCameron.targetProduct_succ
#print axioms DonkinCameron.processProduct
#print axioms DonkinCameron.selected
#print axioms DonkinCameron.processProduct_succ
#print axioms DonkinCameron.processProduct_pos
#print axioms DonkinCameron.selected_prime
#print axioms DonkinCameron.selected_ne_start
#print axioms DonkinCameron.two_dvd_processProduct
#print axioms DonkinCameron.selected_ne_two
#print axioms DonkinCameron.product_matches_prefix
#print axioms DonkinCameron.minFac_iff_prime_divisor
#print axioms DonkinCameron.LocalAllowed
#print axioms DonkinCameron.eval_zero_iff
#print axioms DonkinCameron.actual_prefix_iff
#print axioms DonkinCameron.selected_dvd_laterProduct
#print axioms DonkinCameron.selected_distinct
#print axioms DonkinCameron.originalProduct
#print axioms DonkinCameron.originalTerm
#print axioms DonkinCameron.original_second
#print axioms DonkinCameron.originalProduct_shift
#print axioms DonkinCameron.originalTerm_shift
