import Alka.Dominant
namespace Alka
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000
open scoped BigOperators
noncomputable def smallMajor (d : ℕ) : ℝ :=
    d*(|(btab d:ℝ)|/2^d)^(initialExponent d)

def smallNumerator (d : ℕ) : ℕ :=
    d*(btab d).natAbs^(initialExponent d)*2^(384-d*initialExponent d)

theorem smallMajor_nonneg (d : ℕ) : 0≤smallMajor d := by unfold smallMajor; positivity

theorem smallMajor_scaled (d : ℕ) (hd : d∈small) :
    smallMajor d*(2:ℝ)^384=smallNumerator d := by
  have hD : d*initialExponent d≤384 := by
    have hd' := Finset.mem_Icc.mp hd
    unfold initialExponent
    have H := Nat.mul_div_le (255+d) d
    omega
  unfold smallMajor smallNumerator
  rw [← Int.cast_abs,← Nat.cast_natAbs,div_pow,← pow_mul]
  push_cast
  have H : (2:ℝ)^384=2^(d*initialExponent d)*2^(384-d*initialExponent d) := by
    rw [← pow_add,show d*initialExponent d+(384-d*initialExponent d)=384 by omega]
  rw [H]
  field_simp

theorem smallMajor_sum : ∑ d∈small,smallMajor d < (3:ℝ)/5 := by
  have H : (∑ d∈small,smallMajor d)*(2:ℝ)^384=∑ d∈small,(smallNumerator d:ℝ) := by
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl (fun d hd=>smallMajor_scaled d hd)
  have hC : (5:ℝ)*(∑ d∈small,(smallNumerator d:ℝ))<3*2^384 := by
    have h := small_sum_certificate
    change 5*(∑ d∈small,smallNumerator d)<3*2^384 at h
    exact_mod_cast h
  rw [← H] at hC
  apply (lt_div_iff₀ (by norm_num : (0:ℝ)<5)).2
  by_contra! hh
  have Hle := mul_le_mul_of_nonneg_right hh (pow_nonneg (by norm_num : (0:ℝ)≤2) 384)
  exact (not_lt_of_ge Hle) (calc
    _ = 5*((∑ d∈small,smallMajor d)*2^384) := by ring
    _ < _ := hC)

theorem small_initialExponent_le (n d : ℕ) (hn : 256≤n) (hd : 0<d) (hD : d∣n) :
    initialExponent d≤n/d := by
  unfold initialExponent
  have H : n/d*d=n := Nat.div_mul_cancel hD
  have hh : (255+d)/d<n/d+1 := by
    apply (Nat.div_lt_iff_lt_mul hd).2
    rw [Nat.add_mul,one_mul,H]
    omega
  omega

theorem small_term_bound (b : ℕ→ℤ) (h : Recurrence b) (n d : ℕ) (hn : 256≤n)
    (hd : d∈small) (hD : d∣n) : normalizedTerm b n d≤smallMajor d := by
  have H := Finset.mem_Icc.mp hd
  have h3 : 3≤d := H.1
  have h128 : d≤128 := H.2
  have hb : b d=btab d := matches_table b h d (by omega) (by omega)
  have hb0 : (btab d).natAbs≤2^d := (base_certificate ⟨d,by omega⟩).2.2.1 ⟨h3,h128⟩
  have hcast : |(btab d:ℝ)|≤(2:ℝ)^d := by
    rw [← Int.cast_abs,← Nat.cast_natAbs]
    exact_mod_cast hb0
  have Hbase : |(btab d:ℝ)|/2^d≤1 := (div_le_iff₀ (by positivity)).2 (by simpa using hcast)
  unfold normalizedTerm smallMajor
  rw [hb]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact pow_le_pow_of_le_one (by positivity) Hbase (small_initialExponent_le n d hn (by omega) hD)

theorem small_part_bound (b : ℕ→ℤ) (h : Recurrence b) (n : ℕ) (hn : 256≤n) :
    ∑ d∈(rest n).filter (fun d=>d≤128),normalizedTerm b n d < (3:ℝ)/5 := by
  apply lt_of_le_of_lt _ smallMajor_sum
  calc
    _ ≤ ∑ d∈(rest n).filter (fun d=>d≤128),smallMajor d := by
      apply Finset.sum_le_sum
      intro d hd
      obtain ⟨hdr,hd128⟩:=Finset.mem_filter.mp hd
      obtain ⟨hd3,_,hD⟩:=(mem_rest n d).mp hdr
      exact small_term_bound b h n d hn (Finset.mem_Icc.mpr ⟨hd3,hd128⟩) hD
    _ ≤ ∑ d∈small,smallMajor d := by
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · intro d hd
        obtain ⟨hdr,hd128⟩:=Finset.mem_filter.mp hd
        exact Finset.mem_Icc.mpr ⟨((mem_rest n d).mp hdr).1,hd128⟩
      · intros
        exact smallMajor_nonneg _

end Alka

#print axioms Alka.smallMajor_nonneg
#print axioms Alka.smallMajor_scaled
#print axioms Alka.smallMajor_sum
#print axioms Alka.small_initialExponent_le
#print axioms Alka.small_term_bound
#print axioms Alka.small_part_bound
