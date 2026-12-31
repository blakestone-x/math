import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Data.Nat.Choose.Central
namespace DMP
open Finset

theorem choose_mul_le_add (m n a b : ℕ) :
    m.choose a * n.choose b ≤ (m+n).choose (a+b) := by
  rw [Nat.add_choose_eq]
  exact Finset.single_le_sum (a:=(a,b)) (fun i _ => Nat.zero_le (m.choose i.1 * n.choose i.2))
    (Finset.mem_antidiagonal.mpr rfl)

theorem choose_three (A B : ℕ) (hA:3≤A) (hB:1≤B) (hBA:B<A) :
    3≤A.choose B := by
  by_cases he : B=A-1
  · rw [he, Nat.choose_symm (by omega : 1≤A),Nat.choose_one_right]; exact hA
  · have h := choose_mul_le_add (A-B+1) (B-1) 1 (B-1)
    rw [Nat.choose_one_right,Nat.choose_self,mul_one,show A-B+1+(B-1)=A by omega,
      show 1+(B-1)=B by omega] at h
    omega

theorem central_growth (j:ℕ) (hj:1≤j) :
    3*(2*j).choose j ≤ (2*(j+1)).choose (j+1) := by
  have h := Nat.succ_mul_centralBinom_succ j
  change (j+1)*(2*(j+1)).choose (j+1)=2*(2*j+1)*(2*j).choose j at h
  have h' : (j+1)*3 ≤ 2*(2*j+1) := by omega
  have h'' := Nat.mul_le_mul_right ((2*j).choose j) h'
  apply Nat.le_of_mul_le_mul_left (c:=j+1) _ (by omega)
  rw [← mul_assoc,h]
  exact h''

def binomW (A B j:ℕ) : ℚ := ((A*j).choose (B*j):ℚ)

theorem binomW_pos (A B j:ℕ) (hB:B≤A) : 0<binomW A B j := by
  unfold binomW
  exact_mod_cast Nat.choose_pos (Nat.mul_le_mul_right j hB)

theorem binomW_growth (A B j:ℕ) (hB:1≤B) (hBA:B<A) (hj:1≤j) :
    3*binomW A B j≤binomW A B (j+1) := by
  by_cases hA : A=2
  · have hb:B=1 := by omega
    subst A; subst B
    unfold binomW
    simp only [one_mul]
    exact_mod_cast central_growth j hj
  · have h := choose_mul_le_add (A*j) A (B*j) B
    rw [← Nat.mul_succ,←Nat.mul_succ] at h
    have h' := Nat.mul_le_mul_left ((A*j).choose (B*j)) (choose_three A B (by omega) hB hBA)
    unfold binomW
    exact_mod_cast (calc
      3*(A*j).choose (B*j) = (A*j).choose (B*j)*3 := Nat.mul_comm _ _
      _ ≤ (A*j).choose (B*j)*A.choose B := h'
      _ ≤ (A*(j+1)).choose (B*(j+1)) := h)

def normW (W:ℕ→ℚ) (j:ℕ) := W j / (j:ℚ)

theorem normW_zero (W:ℕ→ℚ) : normW W 0=0 := by simp [normW]

theorem normW_pos (W:ℕ→ℚ) (hW:∀ j, 1≤j → 0<W j) (j:ℕ) (hj:1≤j) :
    0<normW W j := by unfold normW; positivity [hW j hj]

theorem normW_step (W:ℕ→ℚ) (hW:∀ j, 1≤j → 0<W j)
    (hG:∀ j, 1≤j → 3*W j≤W (j+1)) (j:ℕ) (hj:2≤j) :
    2*normW W j≤normW W (j+1) := by
  have hjq : (0:ℚ)<j := by exact_mod_cast (by omega : 0<j)
  have hjq' : (0:ℚ)<j+1 := by positivity
  unfold normW
  push_cast
  apply (le_div_iff₀ hjq').mpr
  rw [← mul_div_assoc, div_mul_eq_mul_div, mul_assoc]
  apply (div_le_iff₀ hjq).mpr
  have hg := hG j (by omega)
  have hw := hW j (by omega)
  have hj2 : (2:ℚ)≤j := by exact_mod_cast hj
  nlinarith [mul_nonneg (sub_nonneg.mpr hj2) hw.le, mul_nonneg (sub_nonneg.mpr hg) hjq.le]

theorem dominance (W:ℕ→ℚ) (hW:∀ j, 1≤j → 0<W j)
    (hG:∀ j, 1≤j → 3*W j≤W (j+1)) (m:ℕ) (hm:1≤m) :
    ∑ j∈range m, normW W j < normW W m := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h1:m=0
    · subst m; simp [normW, hW 1 (by omega)]
    · by_cases h2:m=1
      · subst m
        norm_num [Finset.sum_range_succ,normW]
        linarith [hG 1 (by omega),hW 1 (by omega)]
      · rw [Finset.sum_range_succ]
        have hi := ih (by omega)
        have hg := normW_step W hW hG m (by omega)
        linarith

end DMP

#print axioms DMP.choose_mul_le_add
#print axioms DMP.choose_three
#print axioms DMP.central_growth
#print axioms DMP.binomW_pos
#print axioms DMP.binomW_growth
#print axioms DMP.normW_zero
#print axioms DMP.normW_pos
#print axioms DMP.normW_step
#print axioms DMP.dominance
