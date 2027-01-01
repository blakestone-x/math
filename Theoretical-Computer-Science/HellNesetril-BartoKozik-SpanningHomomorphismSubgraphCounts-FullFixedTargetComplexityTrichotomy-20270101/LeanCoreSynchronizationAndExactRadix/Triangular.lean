import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic
namespace HRadix
open scoped BigOperators

def transform (M:ℕ) (b:ℕ→ℤ) (i:ℕ) : ℤ :=
  ∑j∈Finset.range (i+1),(-1:ℤ)^(i-j)*(Nat.choose (M-j) (i-j):ℤ)*b j

theorem triangular (M:ℕ) (b:ℕ→ℤ) (i:ℕ) :
    transform M b i=(∑j∈Finset.range i,(-1:ℤ)^(i-j)*(Nat.choose (M-j) (i-j):ℤ)*b j)+b i := by
  unfold transform
  rw [Finset.sum_range_succ]
  simp

theorem triangular_injective (M:ℕ) (b d:ℕ→ℤ) (h:∀i≤M,transform M b i=transform M d i) :
    ∀i≤M,b i=d i := by
  intro i hi
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have H:=h i hi
    rw [triangular,triangular] at H
    have he : (∑j∈Finset.range i,(-1:ℤ)^(i-j)*(Nat.choose (M-j) (i-j):ℤ)*b j)=
        ∑j∈Finset.range i,(-1:ℤ)^(i-j)*(Nat.choose (M-j) (i-j):ℤ)*d j := by
      apply Finset.sum_congr rfl
      intro j hj
      have hji:=Finset.mem_range.mp hj
      rw [ih j hji (hji.le.trans hi)]
    rw [he] at H
    exact add_left_cancel H

theorem unique_rounding (x:ℚ) (j k:ℤ) (h1:|x-(j:ℚ)|<1/4) (h2:|x-(k:ℚ)|≤1/2) :
    j=k := by
  have H:|(j:ℚ)-(k:ℚ)|<1 := by
    obtain ⟨h11,h12⟩:=abs_lt.mp h1
    obtain ⟨h21,h22⟩:=abs_le.mp h2
    exact abs_lt.mpr ⟨by linarith,by linarith⟩
  have H' : |j-k|<1 := by exact_mod_cast H
  have H0 : 1∣j-k := one_dvd _
  have hzero:=Int.eq_zero_of_abs_lt_dvd H0 H'
  omega

end HRadix

#print axioms HRadix.triangular
#print axioms HRadix.triangular_injective
#print axioms HRadix.unique_rounding
