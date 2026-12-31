import Alka.Large
namespace Alka
open scoped BigOperators
set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem square_exp_bound (n : ℕ) (hn : 16≤n) : 64*n^2≤2^n := by
  induction n,hn using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    have H : (n+1)^2≤2*n^2 := by nlinarith
    calc
      _ ≤ 64*(2*n^2) := Nat.mul_le_mul_left _ H
      _ = 2*(64*n^2) := by ring
      _ ≤ 2*2^n := Nat.mul_le_mul_left _ ih
      _ = _ := by rw [pow_succ]; ring

theorem c_normalized_bound (n : ℕ) (hn : 16≤n) :
    |(c n:ℝ)/2^n|≤1/32 := by
  obtain ⟨h0,h1⟩:=c_bounds n
  have h0' : (0:ℝ)≤c n := by exact_mod_cast h0
  have h1' : (c n:ℝ)≤2*(n:ℝ)^2 := by exact_mod_cast h1
  have H : (64:ℝ)*(n:ℝ)^2≤2^n := by exact_mod_cast square_exp_bound n hn
  rw [abs_of_nonneg (div_nonneg h0' (by positivity))]
  apply (div_le_iff₀ (by positivity)).2
  linarith

noncomputable def normValue (b : ℕ→ℤ) (n : ℕ) : ℝ := (n:ℝ)*(b n:ℝ)/2^n

theorem error_identity (b : ℕ→ℤ) (h : Recurrence b) (n : ℕ) (hn : 2<n) :
    normValue b n-(s n:ℝ)=(c n:ℝ)/2^n+∑ d∈rest n,(term b n d:ℝ)/2^n := by
  have H := congrArg (fun z : ℤ=>(z:ℝ)) (reduced_recurrence b h n hn)
  push_cast at H
  unfold normValue
  rw [← Finset.sum_div]
  have hp : (2:ℝ)^n≠0 := by positivity
  field_simp
  linarith

theorem error_bound (b : ℕ→ℤ) (h : Recurrence b) (n : ℕ) (hn : 256≤n)
    (hB : ∀ d,129≤d→d<n→d*(b d).natAbs≤4*2^d) :
    |normValue b n-(s n:ℝ)|<1 := by
  have K := error_identity b h n (by omega)
  rw [K]
  have Hc := c_normalized_bound n (by omega)
  have Hsmall := small_part_bound b h n hn
  have Hlarge := large_part_bound b n hn hB
  have hlarge : 64/(n:ℝ)≤1/4 := by
    apply (div_le_iff₀ (by positivity : 0<(n:ℝ))).2
    have H : (256:ℝ)≤n := by exact_mod_cast hn
    linarith
  have Hnorm : |∑ d∈rest n,(term b n d:ℝ)/2^n| ≤ ∑ d∈rest n,normalizedTerm b n d := by
    apply le_trans (Finset.abs_sum_le_sum_abs _ _)
    apply le_of_eq
    apply Finset.sum_congr rfl
    intro d hd
    have H := (mem_rest n d).mp hd
    exact normalized_term_eq b n d (by omega) H.2.2
  have Hsplit :
      ∑ d∈rest n,normalizedTerm b n d =
      (∑ d∈(rest n).filter (fun d=>d≤128),normalizedTerm b n d)+
      (∑ d∈(rest n).filter (fun d=>128<d),normalizedTerm b n d) := by
    simpa only [not_le] using (Finset.sum_filter_add_sum_filter_not (rest n) (fun d=>d≤128) (normalizedTerm b n)).symm
  rw [Hsplit] at Hnorm
  have Hall := abs_add_le ((c n:ℝ)/2^n) (∑ d∈rest n,(term b n d:ℝ)/2^n)
  linarith

theorem norm_sign_bound (b : ℕ→ℤ) (n : ℕ) (hn : 0<n)
    (H : |normValue b n-(s n:ℝ)|<1) :
    (if n%4=0 then 0<b n else b n<0) ∧ n*(b n).natAbs≤4*2^n := by
  have hnpos : (0:ℝ)<n := by exact_mod_cast hn
  have hp : (0:ℝ)<(2:ℝ)^n := by positivity
  have hNorm : |normValue b n|<4 := by
    have Hs : |(s n:ℝ)|≤3 := by unfold s; by_cases h : n%4=0 <;> simp [h]
    have HH := abs_add_le (normValue b n-(s n:ℝ)) (s n:ℝ)
    rw [sub_add_cancel] at HH
    linarith
  have hbound : (n:ℝ)*|(b n:ℝ)|<4*2^n := by
    unfold normValue at hNorm
    rw [abs_div,abs_mul,abs_of_nonneg (le_of_lt hnpos),abs_of_nonneg (le_of_lt hp)] at hNorm
    exact (div_lt_iff₀ hp).1 hNorm
  have hnat : n*(b n).natAbs≤4*2^n := by
    have H' : (n:ℝ)*((b n).natAbs:ℝ)≤4*2^n := by
      rw [Nat.cast_natAbs,Int.cast_abs]
      exact le_of_lt hbound
    exact_mod_cast H'
  refine ⟨?_,hnat⟩
  have H' := abs_lt.mp H
  by_cases hs : n%4=0
  · rw [if_pos hs]
    have Hs : s n=3 := by simp [s,hs]
    rw [Hs] at H'
    have Hpos : 0<normValue b n := by push_cast at H'; linarith
    unfold normValue at Hpos
    have Hmul : 0<(n:ℝ)*(b n:ℝ) := (div_pos_iff.mp Hpos).elim (fun h=>h.1) (fun h=>(not_lt_of_ge (le_of_lt hp) h.2).elim)
    exact_mod_cast (pos_of_mul_pos_right Hmul (le_of_lt hnpos))
  · rw [if_neg hs]
    have Hs : s n= -1 := by simp [s,hs]
    rw [Hs] at H'
    have Hneg : normValue b n<0 := by push_cast at H'; linarith
    unfold normValue at Hneg
    have Hmul : (n:ℝ)*(b n:ℝ)<0 := by
      have := (div_lt_iff₀ hp).1 Hneg
      simpa using this
    exact_mod_cast (neg_of_mul_neg_right Hmul (le_of_lt hnpos))

theorem uniform_sign_and_bound (b : ℕ→ℤ) (h : Recurrence b) :
    ∀ n : ℕ,(5≤n→if n%4=0 then 0<b n else b n<0) ∧
      (129≤n→n*(b n).natAbs≤4*2^n) := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hN : n<256
    · refine ⟨?_,?_⟩
      · intro hn
        rw [matches_table b h n (by omega) hN]
        exact (base_certificate ⟨n,hN⟩).2.1 hn
      · intro hn
        rw [matches_table b h n (by omega) hN]
        exact (base_certificate ⟨n,hN⟩).2.2.2 hn
    · have H := error_bound b h n (by omega) (fun d hd hdn=>(ih d hdn).2 hd)
      have H' := norm_sign_bound b n (by omega) H
      exact ⟨fun _=>H'.1,fun _=>H'.2⟩

theorem full_sign_conjecture (b : ℕ→ℤ) (h : Recurrence b) (n : ℕ) (hn : 5≤n) :
    if n%4=0 then 0<b n else b n<0 :=
  (uniform_sign_and_bound b h n).1 hn

theorem all_original_signs (b : ℕ→ℤ) (h : Recurrence b) (k : ℕ) (hk : 1≤k) :
    0<b (4*k) ∧ b (4*k+1)<0 ∧ b (4*k+2)<0 ∧ b (4*k+3)<0 := by
  refine ⟨?_,?_,?_,?_⟩
  · by_cases H : k=1
    · subst k
      rw [show 4*1=4 by decide,matches_table b h 4 (by decide) (by decide),initial_constants.2.2.2]
      decide
    · have HH := full_sign_conjecture b h (4*k) (by omega)
      simpa using HH
  · have HH := full_sign_conjecture b h (4*k+1) (by omega)
    simpa using HH
  · have HH := full_sign_conjecture b h (4*k+2) (by omega)
    simpa using HH
  · have HH := full_sign_conjecture b h (4*k+3) (by omega)
    simpa using HH

end Alka

#print axioms Alka.square_exp_bound
#print axioms Alka.c_normalized_bound
#print axioms Alka.error_identity
#print axioms Alka.error_bound
#print axioms Alka.norm_sign_bound
#print axioms Alka.uniform_sign_and_bound
#print axioms Alka.full_sign_conjecture
#print axioms Alka.all_original_signs
