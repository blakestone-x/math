import Core
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Data.Int.Interval
open BigOperators
namespace Gerling
noncomputable section
theorem rational_interval_independence {ι : Type*} [Fintype ι]
    (r : ι→ℝ) (M : ι→ℤ) (D : ℝ) (b : ℤ) (hb : 0≤b)
    (happrox : ∀ i, |D*r i-(M i:ℝ)|≤1)
    (hcert : ∀ c : ι→ℤ,(∀ i,-b≤c i ∧ c i≤b) → (∃ i,c i≠0) →
       (Fintype.card ι:ℤ)*b < |∑ i,c i*M i|) :
    ∀ c : ι→ℤ,(∀ i,-b≤c i ∧ c i≤b) → (∃ i,c i≠0) → (∑ i,(c i:ℝ)*r i)≠0 := by
  intro c hc hne hz
  have he : ∑ i,(c i:ℝ)*(D*r i-(M i:ℝ)) = -(∑ i,(c i:ℝ)*(M i:ℝ)) := by
    simp_rw [mul_sub,Finset.sum_sub_distrib]
    have hh : ∑ i,(c i:ℝ)*(D*r i) = D*(∑ i,(c i:ℝ)*r i) := by rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
    rw [hh,hz,mul_zero,zero_sub]
  have hbound : |∑ i,(c i:ℝ)*(D*r i-(M i:ℝ))|≤(Fintype.card ι:ℝ)*(b:ℝ) := by
    calc
      _ ≤ ∑ i, |(c i:ℝ)*(D*r i-(M i:ℝ))| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i, (b:ℝ) := by
        apply Finset.sum_le_sum
        intro i hi
        rw [abs_mul]
        have hh : |(c i:ℝ)|≤(b:ℝ) := abs_le.mpr ⟨by exact_mod_cast (hc i).1,by exact_mod_cast (hc i).2⟩
        simpa only [mul_one] using (mul_le_mul hh (happrox i) (abs_nonneg _) (by exact_mod_cast hb))
      _ = _ := by simp
  rw [he,abs_neg] at hbound
  have h : (Fintype.card ι:ℝ)*(b:ℝ) < |∑ i,(c i:ℝ)*(M i:ℝ)| := by exact_mod_cast hcert c hc hne
  linarith
def areaRadicand : Faces→ℕ := ![274,376,1768,162]
def areaRound : Faces→ℤ := ![16552,19390,42047,12727]
def lengthRadicand : Fin 6→ℕ := ![121,19,43,104,22,17]
def lengthRound : Fin 6→ℤ := ![11000,4358,6557,10198,4690,4123]
theorem sqrt_approx_from_squared_bounds (q : ℕ) (m : ℤ) (hm : 0≤m)
    (hl : (m:ℝ)^2 ≤ 1000000*(q:ℝ)) (hu : 1000000*(q:ℝ) ≤ ((m:ℝ)+1)^2) :
    |1000*Real.sqrt q-(m:ℝ)|≤1 := by
  have hs := Real.sq_sqrt (by positivity : 0≤(q:ℝ))
  have h₁ : (m:ℝ) ≤ 1000*Real.sqrt q := by
    apply (sq_le_sq₀ (by exact_mod_cast hm) (by positivity)).mp
    nlinarith
  have h₂ : 1000*Real.sqrt q ≤ (m:ℝ)+1 := by
    apply (sq_le_sq₀ (by positivity) (by exact_mod_cast (show 0≤m+1 by omega))).mp
    nlinarith
  exact abs_le.mpr ⟨by linarith,by linarith⟩
theorem area_round_encloses (i : Faces) : |1000*Real.sqrt (areaRadicand i)-(areaRound i:ℝ)|≤1 := by
  apply sqrt_approx_from_squared_bounds
  all_goals fin_cases i <;> norm_num [areaRound,areaRadicand]
theorem length_round_encloses (i : Fin 6) : |1000*Real.sqrt (lengthRadicand i)-(lengthRound i:ℝ)|≤1 := by
  apply sqrt_approx_from_squared_bounds
  all_goals fin_cases i <;> norm_num [lengthRound,lengthRadicand]
def signed5 (i : Fin 5) : ℤ := (i.val:ℤ)-2
def signed3 (i : Fin 3) : ℤ := (i.val:ℤ)-1
theorem signed5_surj (c : ℤ) (hc : -2≤c ∧ c≤2) : ∃ i : Fin 5,signed5 i=c := by
  refine ⟨⟨(c+2).toNat,by omega⟩,?_⟩
  change (↑(c+2).toNat:ℤ)-2=c
  rw [Int.toNat_of_nonneg (by omega)]
  omega
theorem signed3_surj (c : ℤ) (hc : -1≤c ∧ c≤1) : ∃ i : Fin 3,signed3 i=c := by
  refine ⟨⟨(c+1).toNat,by omega⟩,?_⟩
  change (↑(c+1).toNat:ℤ)-1=c
  rw [Int.toNat_of_nonneg (by omega)]
  omega
set_option maxHeartbeats 0 in
theorem area_finite_certificate :
    ∀ a b c d : Fin 5,
      signed5 a=0 ∧ signed5 b=0 ∧ signed5 c=0 ∧ signed5 d=0 ∨
      8 < |signed5 a*16552+signed5 b*19390+signed5 c*42047+signed5 d*12727| := by decide
set_option maxHeartbeats 0 in
theorem length_finite_certificate :
    ∀ a b c d e f : Fin 3,
      signed3 a=0 ∧ signed3 b=0 ∧ signed3 c=0 ∧ signed3 d=0 ∧ signed3 e=0 ∧ signed3 f=0 ∨
      6 < |signed3 a*11000+signed3 b*4358+signed3 c*6557+signed3 d*10198+signed3 e*4690+signed3 f*4123| := by decide
theorem area_round_certificate (c : Faces→ℤ) (hc : ∀ i,-2≤c i ∧ c i≤2) (hne : ∃ i,c i≠0) :
    8 < |∑ i,c i*areaRound i| := by
  obtain ⟨a,ha⟩ := signed5_surj _ (hc 0)
  obtain ⟨b,hb⟩ := signed5_surj _ (hc 1)
  obtain ⟨cc,hcc⟩ := signed5_surj _ (hc 2)
  obtain ⟨d,hd⟩ := signed5_surj _ (hc 3)
  rcases area_finite_certificate a b cc d with h|h
  · rw [ha,hb,hcc,hd] at h
    obtain ⟨i,hi⟩ := hne
    fin_cases i <;> simp_all
  · simpa [ha,hb,hcc,hd,Fin.sum_univ_succ,areaRound,add_assoc] using h
theorem length_round_certificate (c : Fin 6→ℤ) (hc : ∀ i,-1≤c i ∧ c i≤1) (hne : ∃ i,c i≠0) :
    6 < |∑ i,c i*lengthRound i| := by
  obtain ⟨a,ha⟩ := signed3_surj _ (hc 0)
  obtain ⟨b,hb⟩ := signed3_surj _ (hc 1)
  obtain ⟨cc,hcc⟩ := signed3_surj _ (hc 2)
  obtain ⟨d,hd⟩ := signed3_surj _ (hc 3)
  obtain ⟨e,he⟩ := signed3_surj _ (hc 4)
  obtain ⟨f,hf⟩ := signed3_surj _ (hc 5)
  rcases length_finite_certificate a b cc d e f with h|h
  · rw [ha,hb,hcc,hd,he,hf] at h
    obtain ⟨i,hi⟩ := hne
    fin_cases i <;> simp_all
  · simpa [ha,hb,hcc,hd,he,hf,Fin.sum_univ_succ,lengthRound,add_assoc] using h
theorem area_exact_independent : areaIndependent (fun i => Real.sqrt (areaRadicand i)/2) := by
  intro c hc hn hz
  have hh := rational_interval_independence (fun i => Real.sqrt (areaRadicand i)) areaRound 1000 2 (by norm_num)
    area_round_encloses (fun c hc hn => by simpa using area_round_certificate c hc hn) c hc hn
  apply hh
  have he : (∑ i,(c i:ℝ)*Real.sqrt (areaRadicand i))/2 = ∑ i,(c i:ℝ)*(Real.sqrt (areaRadicand i)/2) := by
    simp_rw [Finset.sum_div,mul_div_assoc]
  rw [hz] at he
  exact (div_eq_zero_iff.mp he).resolve_right (by norm_num)
theorem length_exact_independent : ∀ c : Fin 6→ℤ,(∀ i,-1≤c i ∧ c i≤1) → (∃ i,c i≠0) → (∑ i,(c i:ℝ)*Real.sqrt (lengthRadicand i))≠0 :=
  rational_interval_independence (fun i => Real.sqrt (lengthRadicand i)) lengthRound 1000 1 (by norm_num)
    length_round_encloses (fun c hc hn => by simpa using length_round_certificate c hc hn)
end
end Gerling

#print axioms Gerling.rational_interval_independence
#print axioms Gerling.areaRadicand
#print axioms Gerling.areaRound
#print axioms Gerling.lengthRadicand
#print axioms Gerling.lengthRound
#print axioms Gerling.sqrt_approx_from_squared_bounds
#print axioms Gerling.area_round_encloses
#print axioms Gerling.length_round_encloses
#print axioms Gerling.signed5
#print axioms Gerling.signed3
#print axioms Gerling.signed5_surj
#print axioms Gerling.signed3_surj
#print axioms Gerling.area_finite_certificate
#print axioms Gerling.length_finite_certificate
#print axioms Gerling.area_round_certificate
#print axioms Gerling.length_round_certificate
#print axioms Gerling.area_exact_independent
#print axioms Gerling.length_exact_independent
