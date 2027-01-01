import Profile
import Tail
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
open scoped BigOperators
def Good (s:ℝ) : Prop := ∀ (n:ℕ) (j:Fin 7), 72*s≠(n+1:ℕ)*(bps j:ℝ)
theorem scaled_weight_majorant {s:ℝ} (hgood:Good s) {n:ℕ}
    (hl:(n+1:ℕ)<s) (hu:s<2*(n+1:ℕ))
    (_hnot:s≠(3/2:ℝ)*(n+1:ℕ)) :
    ∃ j:Fin 6, s∈scaledDualInterval n j ∧ (if s<(3/2:ℝ)*(n+1:ℕ) then 120 else 60)≤weights j := by
  classical
  let r:ℝ:=72*s/((n+1:ℕ):ℝ)
  have hn:0<((n+1:ℕ):ℝ):=by positivity
  have hr1:72<r := by dsimp [r]; apply (lt_div_iff₀ hn).mpr; nlinarith
  have hr2:r<144 := by dsimp [r]; apply (div_lt_iff₀ hn).mpr; nlinarith
  have hne (i:Fin 7) : r≠(bps i:ℝ) := by
    intro h; dsimp [r] at h
    exact hgood n i (by simpa only [mul_comm (bps i:ℝ)] using (div_eq_iff hn.ne').mp h)
  have hr108 : r<(108:ℝ) ↔ s<(3/2:ℝ)*(n+1:ℕ) := by
    dsimp [r]
    rw [div_lt_iff₀ hn]
    constructor <;> intro h <;> nlinarith
  have hI (j:Fin 6) (h1:(bps j.castSucc:ℝ)<r) (h2:r<(bps j.succ:ℝ)) : s∈scaledDualInterval n j := by
    unfold scaledDualInterval
    dsimp [r] at h1 h2
    rw [lt_div_iff₀ hn] at h1
    rw [div_lt_iff₀ hn] at h2
    constructor
    · apply (div_lt_iff₀ (by norm_num : (0:ℝ)<72)).mpr
      simpa [mul_comm] using h1
    · apply (lt_div_iff₀ (by norm_num : (0:ℝ)<72)).mpr
      simpa [mul_comm] using h2
  by_cases h0:r<80
  · refine ⟨0,hI 0 (by norm_num [bps]; exact hr1) (by norm_num [bps]; exact h0),?_⟩
    rw [if_pos (hr108.mp (by linarith))]
    decide
  have h80 : 80<r := lt_of_le_of_ne (not_lt.mp h0) (by simpa [bps] using (hne 1).symm)
  by_cases h1:r<81
  · refine ⟨1,hI 1 (by norm_num [bps]; exact h80) (by norm_num [bps]; exact h1),?_⟩
    rw [if_pos (hr108.mp (by linarith))]
    decide
  have h81 : 81<r := lt_of_le_of_ne (not_lt.mp h1) (by simpa [bps] using (hne 2).symm)
  by_cases h2:r<90
  · refine ⟨2,hI 2 (by norm_num [bps]; exact h81) (by norm_num [bps]; exact h2),?_⟩
    rw [if_pos (hr108.mp (by linarith))]
    decide
  have h90 : 90<r := lt_of_le_of_ne (not_lt.mp h2) (by simpa [bps] using (hne 3).symm)
  by_cases h3:r<108
  · refine ⟨3,hI 3 (by norm_num [bps]; exact h90) (by norm_num [bps]; exact h3),?_⟩
    rw [if_pos (hr108.mp h3)]
    decide
  have h108 : 108<r := lt_of_le_of_ne (not_lt.mp h3) (by simpa [bps] using (hne 4).symm)
  by_cases h4:r<120
  · refine ⟨4,hI 4 (by norm_num [bps]; exact h108) (by norm_num [bps]; exact h4),?_⟩
    rw [if_neg (fun H=>h3 (hr108.mpr H))]
    decide
  have h120 : 120<r := lt_of_le_of_ne (not_lt.mp h4) (by simpa [bps] using (hne 5).symm)
  refine ⟨5,hI 5 (by norm_num [bps]; exact h120) (by norm_num [bps]; exact hr2),?_⟩
  rw [if_neg (fun H=>h3 (hr108.mpr H))]
  decide
theorem term_sum_majorant {s:ℝ} (hgood:Good s) {n:ℕ}
    (hl:(n+1:ℕ)<s) (hu:s<2*(n+1:ℕ))
    (hnot:s≠(3/2:ℝ)*(n+1:ℕ)) :
    (if s<(3/2:ℝ)*(n+1:ℕ) then 2 else 1)/(n+1:ℕ)≤∑ j:Fin 6,termR n j s := by
  obtain ⟨j,hj,hw⟩:=scaled_weight_majorant hgood hl hu hnot
  apply le_trans ?_ (Finset.single_le_sum (fun i hi=>term_nonneg n i s) (Finset.mem_univ j))
  classical
  rw [termR,if_pos hj,coeffR]
  have hpos : 0<((n+1:ℕ):ℝ) := by positivity
  split_ifs at hw ⊢ with H
  · have hw' : (120:ℝ)≤weights j := by exact_mod_cast hw
    apply (div_le_div_iff₀ hpos (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right hw' hpos.le]
  · have hw' : (60:ℝ)≤weights j := by exact_mod_cast hw
    apply (div_le_div_iff₀ hpos (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right hw' hpos.le]
theorem tail_cover {s:ℝ} (hs:60≤s) (hgood:Good s) : 1<profile s := by
  classical
  let H:=harmonicIndices (2*s/3) s
  let L:=harmonicIndices (s/2) (2*s/3)
  let R:=Finset.range ⌈s⌉₊
  have hHs : H⊆R := by
    intro n hn
    have h:=harmonic_mem_bounds (by linarith : (0:ℝ)≤2*s/3) hn
    apply Finset.mem_range.mpr
    have H':n+1<⌈s⌉₊ := Nat.lt_ceil.mpr h.2
    omega
  have hLs : L⊆R := by
    intro n hn
    have h:=harmonic_mem_bounds (by linarith : (0:ℝ)≤s/2) hn
    apply Finset.mem_range.mpr
    have H':n+1<⌈s⌉₊ := Nat.lt_ceil.mpr (by linarith [h.2])
    omega
  have hdis : Disjoint H L := Finset.disjoint_left.mpr fun n hn hm=>by
    have h:=harmonic_mem_bounds (by linarith : (0:ℝ)≤2*s/3) hn
    have h':=harmonic_mem_bounds (by linarith : (0:ℝ)≤s/2) hm
    linarith
  have hHi : ∀ n∈H, 2/(n+1:ℕ)≤∑ j:Fin 6,termR n j s := by
    intro n hn
    have h:=harmonic_mem_bounds (by linarith : (0:ℝ)≤2*s/3) hn
    have h' : s<(3/2:ℝ)*(n+1:ℕ) := by linarith [h.1]
    have H' := term_sum_majorant hgood h.2 (by linarith [h.1]) h'.ne
    rw [if_pos h'] at H'
    exact H'
  have hLo : ∀ n∈L, 1/(n+1:ℕ)≤∑ j:Fin 6,termR n j s := by
    intro n hn
    have h:=harmonic_mem_bounds (by linarith : (0:ℝ)≤s/2) hn
    have h' : (3/2:ℝ)*(n+1:ℕ)<s := by linarith [h.2]
    have H' := term_sum_majorant hgood (by linarith [h.2]) (by linarith [h.1]) h'.ne.symm
    rw [if_neg (not_lt_of_gt h')] at H'
    exact H'
  have hsum := add_le_add (Finset.sum_le_sum hHi) (Finset.sum_le_sum hLo)
  rw [← Finset.sum_union hdis] at hsum
  have hsum2 := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun i:ℕ=>∑ j:Fin 6,termR i j s) (Finset.union_subset hHs hLs) (fun i hi hni => Finset.sum_nonneg fun j hj=>term_nonneg i j s)
  have htail:=harmonic_tail_real hs
  change 1<2*(∑ n∈H, (1:ℝ)/(n+1:ℕ)) + ∑ n∈L, (1:ℝ)/(n+1:ℕ) at htail
  rw [Finset.mul_sum] at htail
  simp_rw [← mul_div_assoc,mul_one] at htail
  have hbound : 1<∑ n∈R,∑ j:Fin 6,termR n j s := lt_of_lt_of_le htail (hsum.trans hsum2)
  have H' := ENNReal.ofReal_lt_ofReal_iff_of_nonneg (by norm_num : (0:ℝ)≤1) |>.mpr hbound
  rw [ENNReal.ofReal_one] at H'
  exact H'.trans_le (profile_lower_partial s _)
end Haight

#print axioms Haight.Good
#print axioms Haight.scaled_weight_majorant
#print axioms Haight.term_sum_majorant
#print axioms Haight.tail_cover
