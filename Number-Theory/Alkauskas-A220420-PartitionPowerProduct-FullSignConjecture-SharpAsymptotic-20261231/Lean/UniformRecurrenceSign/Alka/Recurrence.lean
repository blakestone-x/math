import Mathlib.Tactic
import Mathlib.Data.Real.Basic
namespace Alka
open scoped BigOperators

def divisors (n : ℕ) : Finset ℕ :=
  (Finset.Icc 1 n).filter fun d=>d∣n

def proper (n : ℕ) : Finset ℕ :=
  (Finset.Ico 1 n).filter fun d=>d∣n

def sigma (n : ℕ) : ℕ := ∑ d∈divisors n,d

def c (n : ℕ) : ℤ := 2*(sigma n:ℤ) - if n%2=0 then 2*(sigma (n/2):ℤ) else 0

def term (b : ℕ→ℤ) (n d : ℕ) : ℤ := d*(-b d)^(n/d)

def Recurrence (b : ℕ→ℤ) : Prop :=
  ∀ (n:ℕ),0<n→(n:ℤ)*b n=c n+∑ d∈proper n,term b n d

def s (n : ℕ) : ℤ := if n%4=0 then 3 else -1

theorem mem_divisors (n d : ℕ) : d∈divisors n ↔ 0<d ∧ d≤n ∧ d∣n := by
  simp [divisors,Finset.mem_Icc,and_assoc]
  omega

theorem mem_proper (n d : ℕ) : d∈proper n ↔ 0<d ∧ d<n ∧ d∣n := by
  simp [proper,Finset.mem_Ico,and_assoc]
  omega

theorem sigma_le_square (n : ℕ) : sigma n≤n*n := by
  unfold sigma
  calc
    _ ≤ ∑ _d∈divisors n,n := Finset.sum_le_sum (fun d hd=>(mem_divisors n d).mp hd |>.2.1)
    _ = (divisors n).card*n := by simp
    _ ≤ _ := Nat.mul_le_mul_right _ (by
      have H := Finset.card_le_card (Finset.filter_subset (fun d=>d∣n) (Finset.Icc 1 n))
      simpa [divisors,Nat.card_Icc] using H)

theorem sigma_half_le (n : ℕ) (h : n%2=0) : sigma (n/2)≤sigma n := by
  unfold sigma
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro d hd
    obtain ⟨hp,hle,hD⟩:=(mem_divisors (n/2) d).mp hd
    apply (mem_divisors n d).mpr
    refine ⟨hp,by omega,?_⟩
    exact dvd_trans hD ⟨2,by omega⟩
  · simp

theorem c_bounds (n : ℕ) : 0≤c n ∧ c n≤2*(n:ℤ)^2 := by
  unfold c
  have H : (sigma n:ℤ)≤(n:ℤ)^2 := by
    rw [pow_two]
    exact_mod_cast sigma_le_square n
  by_cases h : n%2=0
  · rw [if_pos h]
    have H' : (sigma (n/2):ℤ)≤(sigma n:ℤ) := by exact_mod_cast sigma_half_le n h
    omega
  · rw [if_neg h]
    omega

theorem recurrence_unique_initial (b b' : ℕ→ℤ) (h : Recurrence b) (h' : Recurrence b') :
    ∀ n>0,b n=b' n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    have H : ∑ d∈proper n,term b n d=∑ d∈proper n,term b' n d := by
      apply Finset.sum_congr rfl
      intro d hd
      obtain ⟨hd0,hdn,_⟩:=(mem_proper n d).mp hd
      simp [term,ih d hdn hd0]
    have H1 := h n hn
    have H2 := h' n hn
    rw [H] at H1
    have hnz : (n:ℤ)≠0 := by exact_mod_cast (Nat.ne_of_gt hn)
    exact mul_left_cancel₀ hnz (H1.trans H2.symm)

end Alka

#print axioms Alka.mem_divisors
#print axioms Alka.mem_proper
#print axioms Alka.sigma_le_square
#print axioms Alka.sigma_half_le
#print axioms Alka.c_bounds
#print axioms Alka.recurrence_unique_initial
