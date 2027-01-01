import Profile
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
theorem term_cell_numerator (k:Fin 208) (n:ℕ) (hn:n<60) (j:Fin 6) {s:ℝ}
    (hl:(cellLo k:ℝ)<72*s) (hu:72*s<(cellHi k:ℝ)) :
    (termNumerator (n+1) j (cellLo k) (cellHi k):ℝ)=
        (60:ℝ)*(Nat.factorial 60:ℝ)*termR n j s := by
  classical
  let n':Fin 60 := ⟨n,hn⟩
  have H := cell_test_constant k n' j.castSucc hl hu
  have H' := cell_test_constant k n' j.succ hl hu
  have hiff : s∈scaledDualInterval n j ↔ 2*(n+1)*bps j.castSucc<cellLo k+cellHi k ∧
      cellLo k+cellHi k<2*(n+1)*bps j.succ := by
    unfold scaledDualInterval
    change _/72<s ∧ s<_/72 ↔ _
    rw [div_lt_iff₀ (by norm_num : (0:ℝ)<72),lt_div_iff₀ (by norm_num : (0:ℝ)<72),mul_comm s 72]
    exact and_congr H.1 H'.2
  unfold termNumerator termR
  rw [hiff]
  split <;> rename_i h
  · push_cast
    have hnpos:0<n+1:=by omega
    have hdiv : n+1∣Nat.factorial 60 := Nat.dvd_factorial hnpos (by omega)
    rw [Nat.cast_div hdiv (by exact_mod_cast hnpos.ne' : ((n+1:ℕ):ℝ)≠0)]
    unfold coeffR
    have hnr : ((n+1:ℕ):ℝ)≠0 := by exact_mod_cast hnpos.ne'
    field_simp
  · simp
theorem finite_real_cover {s:ℝ} {k:Fin 208}
    (hl:(cellLo k:ℝ)<72*s) (hu:72*s<(cellHi k:ℝ)) :
    1≤∑ n∈Finset.range 60, ∑ j:Fin 6,termR n j s := by
  have H := finite_cover_certificate k
  have H' : (60:ℝ)*(Nat.factorial 60:ℝ)≤(profileNumerator (cellLo k) (cellHi k):ℝ) := by exact_mod_cast H
  unfold profileNumerator at H'
  push_cast at H'
  have he : (∑ n∈Finset.range 60, ∑ j:Fin 6,(termNumerator (n+1) j (cellLo k) (cellHi k):ℝ))=
      (60:ℝ)*(Nat.factorial 60:ℝ)*(∑ n∈Finset.range 60, ∑ j:Fin 6,termR n j s) := by
    simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro n hn
    apply Finset.sum_congr rfl
    intro j hj
    exact term_cell_numerator k n (Finset.mem_range.mp hn) j hl hu
  rw [he] at H'
  have hpos : 0<(60:ℝ)*(Nat.factorial 60:ℝ) := by positivity
  exact (le_of_mul_le_mul_left (by simpa using H') hpos)
theorem finite_cover {s:ℝ} (hs:1<s) (hs60:s<60)
    (havoid:∀ i:Fin 209,72*s≠(breakpoints i:ℝ)) :
    1≤profile s := by
  obtain ⟨k,hl,hu⟩:=open_cell_cover hs hs60 havoid
  have H := finite_real_cover hl hu
  have H' := ENNReal.ofReal_le_ofReal H
  rw [ENNReal.ofReal_one] at H'
  exact H'.trans (profile_lower_partial s 60)
end Haight

#print axioms Haight.term_cell_numerator
#print axioms Haight.finite_real_cover
#print axioms Haight.finite_cover
