import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic
namespace MWS
noncomputable section
open Classical Finset
/-- Integer exceptional digit sets, written increasingly on Fin q. -/
def lowExtra (q : ℕ) (i : Fin q) : ℕ :=
  if q%2=0 then (if i.val=q-1 then q/2 else 0)
  else ((if (2:ℕ) ≤ (i:ℕ) then (1:ℕ) else 0) + (if q-2 ≤ (i:ℕ) then (1:ℕ) else 0))
def lowDigit (q : ℕ) (i : Fin q) : ℕ := i.val+1+lowExtra q i
def lowC (q : ℕ) : ℕ := if q%2=0 then q/2+1 else (q+3)/2

theorem lowExtra_mono (q : ℕ) : Monotone (lowExtra q) := by
  intro i j hij
  have hi : i.val≤j.val := hij
  have h := j.isLt
  unfold lowExtra
  split_ifs <;> omega

theorem lowDigit_strict (q : ℕ) : StrictMono (lowDigit q) := by
  intro i j hij
  have hi : i.val<j.val := hij
  have hm := lowExtra_mono q hij.le
  unfold lowDigit
  omega

theorem lowDigit_bounds {q : ℕ} (hq : 4≤q) (i : Fin q) : 0<lowDigit q i∧lowDigit q i<2*q∧lowDigit q i%q≠0 := by
  have hi := i.isLt
  have hbounds : 0<lowDigit q i∧lowDigit q i<2*q∧lowDigit q i≠q := by
    unfold lowDigit lowExtra
    split_ifs <;> omega
  refine ⟨hbounds.1,hbounds.2.1,?_⟩
  by_cases h : lowDigit q i<q
  · rw [Nat.mod_eq_of_lt h]; exact hbounds.1.ne'
  · have hh : q≤lowDigit q i := by omega
    rw [Nat.mod_eq_sub_mod hh,Nat.mod_eq_of_lt (by omega : lowDigit q i-q<q)]
    omega

theorem lowC_le {q : ℕ} (hq : 4≤q) : lowC q≤q-1 := by unfold lowC; split_ifs <;> omega

theorem sum_val_double (q : ℕ) : 2*(∑ i : Fin q,i.val)=q*(q-1) := by
  have he : (∑ i : Fin q,i.val)=∑ i∈range q,i := by
    exact Fin.sum_univ_eq_sum_range (fun i : ℕ=>i) q
  rw [he,mul_comm,Finset.sum_range_id_mul_two]

theorem sum_base_double {q : ℕ} (hq : 4≤q) : 2*(∑ i : Fin q,(i.val+1))=q*(q+1) := by
  rw [Finset.sum_add_distrib]
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  rw [Nat.mul_add,sum_val_double]
  calc
    _ = q*(q-1)+q*2 := by simp [mul_comm]
    _ = _ := by rw [←Nat.mul_add]; congr 1; omega

theorem count_ge {q a : ℕ} (ha : a≤q) : (∑ i : Fin q,(if a ≤ (i:ℕ) then (1:ℕ) else 0))=q-a := by
  rw [Finset.sum_ite,Finset.sum_const_zero,add_zero,Finset.sum_const,nsmul_eq_mul,mul_one]
  have heq : (Finset.univ.filter fun i : Fin q => a ≤ (i:ℕ))=Finset.univ\(Finset.univ.filter fun i : Fin q=>i.val<a) := by
    ext i; simp
  rw [heq,Finset.card_sdiff_of_subset (Finset.filter_subset _ _),Finset.card_univ,Fintype.card_fin,Fin.card_filter_val_lt,min_eq_right ha]
  rfl

theorem lowDigit_sum {q : ℕ} (hq : 4≤q) : (∑ i : Fin q,lowDigit q i)=q*lowC q := by
  apply Nat.eq_of_mul_eq_mul_left (by decide : 0<2)
  unfold lowDigit lowExtra lowC
  rw [Finset.sum_add_distrib,Nat.mul_add,sum_base_double hq]
  by_cases he : q%2=0
  · simp only [he,if_true]
    have hlast : (∑ i : Fin q,if i.val=q-1 then q/2 else 0)=q/2 := by
      let j : Fin q := ⟨q-1,by omega⟩
      have he' : ∀ i : Fin q,i.val=q-1 ↔ i=j := fun i=>by change i.val=j.val ↔ i=j; exact Fin.ext_iff.symm
      simp [he']
    rw [hlast,show 2*(q/2)=q by omega]
    calc
      _ = q*((q+1)+1) := by ring
      _ = 2*(q*(q/2+1)) := by
        have hh : q+1+1=2*(q/2+1) := by omega
        nth_rw 1 [hh]; ring
  · simp only [he,if_false,Finset.sum_add_distrib]
    rw [count_ge (by omega : 2≤q),count_ge (by omega : q-2≤q)]
    rw [show q-2+(q-(q-2))=q by omega]
    calc
      _ = q*(q+3) := by ring
      _ = 2*(q*((q+3)/2)) := by
        have hh : q+3=2*((q+3)/2) := by omega
        nth_rw 1 [hh]; ring

theorem low_average_le_max {q : ℕ} (hq : 4≤q) : lowC q≤lowDigit q ⟨q-1,by omega⟩ := by
  have h1:=lowC_le hq
  unfold lowDigit
  simp
  omega
end
end MWS

#print axioms MWS.lowExtra
#print axioms MWS.lowDigit
#print axioms MWS.lowC
#print axioms MWS.lowExtra_mono
#print axioms MWS.lowDigit_strict
#print axioms MWS.lowDigit_bounds
#print axioms MWS.lowC_le
#print axioms MWS.sum_val_double
#print axioms MWS.sum_base_double
#print axioms MWS.count_ge
#print axioms MWS.lowDigit_sum
#print axioms MWS.low_average_le_max
