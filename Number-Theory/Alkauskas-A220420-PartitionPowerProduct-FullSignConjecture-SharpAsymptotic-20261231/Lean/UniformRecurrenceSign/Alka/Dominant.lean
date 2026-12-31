import Alka.Table
namespace Alka
open scoped BigOperators

def rest (n : ℕ) : Finset ℕ :=
  (Finset.Ico 3 n).filter fun d=>d∣n

theorem mem_rest (n d : ℕ) : d∈rest n ↔ 3≤d ∧ d<n ∧ d∣n := by
  simp [rest,Finset.mem_Ico,and_assoc]

theorem dominant_sign (n : ℕ) :
    (-2:ℤ)^n+(if n%2=0 then 2*(-4:ℤ)^(n/2) else 0)=s n*2^n := by
  rw [Int.neg_pow]
  by_cases hn : n%2=0
  · rw [if_pos hn,hn,pow_zero,one_mul,Int.neg_pow]
    have H : (4:ℤ)^(n/2)=(2:ℤ)^n := by
      rw [show (4:ℤ)=(2:ℤ)^2 by norm_num,← pow_mul,show 2*(n/2)=n by omega]
    rw [H]
    by_cases h4 : n%4=0
    · have h : n/2%2=0 := by omega
      simp [s,h4,h]
      ring
    · have h : n/2%2=1 := by omega
      simp [s,h4,h]
      ring
  · have h : n%2=1 := by omega
    have h4 : n%4≠0 := by omega
    simp [s,h,h4]

theorem reduced_recurrence (b : ℕ→ℤ) (h : Recurrence b) (n : ℕ) (hn : 2<n) :
    (n:ℤ)*b n=c n+s n*2^n+∑ d∈rest n,term b n d := by
  have hB1 : b 1=2 := (matches_table b h 1 (by decide) (by decide)).trans initial_constants.1
  have hB2 : b 2=4 := (matches_table b h 2 (by decide) (by decide)).trans initial_constants.2.1
  have h1 : 1∈proper n := (mem_proper n 1).mpr ⟨by decide,by omega,one_dvd _⟩
  have H := Finset.sum_erase_add (proper n) (term b n) h1
  have H1 : term b n 1=(-2:ℤ)^n := by simp [term,hB1]
  have H2 : term b n 2=2*(-4:ℤ)^(n/2) := by simp [term,hB2]
  have main := h n (by omega)
  rw [← H,H1] at main
  by_cases h2 : n%2=0
  · have hh : 2∈(proper n).erase 1 := by
      rw [Finset.mem_erase,mem_proper]
      refine ⟨by decide,by decide,hn,?_⟩
      omega
    have HH := Finset.sum_erase_add ((proper n).erase 1) (term b n) hh
    have HR : ((proper n).erase 1).erase 2=rest n := by
      ext d
      simp [Finset.mem_erase,mem_proper,mem_rest]
      omega
    rw [HR,H2] at HH
    rw [← HH] at main
    have HD := dominant_sign n
    rw [if_pos h2] at HD
    linarith
  · have HR : (proper n).erase 1=rest n := by
      ext d
      simp [Finset.mem_erase,mem_proper,mem_rest]
      by_cases hD : d=2
      · subst d
        simp [show ¬2∣n by omega]
      · omega
    rw [HR] at main
    have HD := dominant_sign n
    rw [if_neg h2,add_zero] at HD
    linarith

noncomputable def normalizedTerm (b : ℕ→ℤ) (n d : ℕ) : ℝ :=
    d*(|(b d:ℝ)|/2^d)^(n/d)

theorem normalized_term_eq (b : ℕ→ℤ) (n d : ℕ) (hd : 0<d) (hD : d∣n) :
    |(term b n d:ℝ)/2^n|=normalizedTerm b n d := by
  unfold normalizedTerm term
  push_cast
  rw [abs_div,abs_mul,abs_of_nonneg (by positivity : 0≤(d:ℝ)),abs_pow,abs_neg,
    abs_of_nonneg (by positivity : 0≤(2:ℝ)^n),div_pow,mul_div_assoc]
  have H : (2:ℝ)^n=((2:ℝ)^d)^(n/d) := by
    rw [← pow_mul,Nat.mul_comm,Nat.div_mul_cancel hD]
  rw [H]

theorem normalizedTerm_nonneg (b : ℕ→ℤ) (n d : ℕ) : 0≤normalizedTerm b n d := by
  unfold normalizedTerm
  positivity

end Alka

#print axioms Alka.mem_rest
#print axioms Alka.dominant_sign
#print axioms Alka.reduced_recurrence
#print axioms Alka.normalized_term_eq
#print axioms Alka.normalizedTerm_nonneg
