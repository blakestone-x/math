import StabilityProfile
import Tail
noncomputable section
namespace HaightStability
open Set MeasureTheory ENNReal
open Haight (harmonicIndices harmonic_mem_bounds harmonic_open_bound)
open scoped BigOperators
def Good (s:ℝ) : Prop := ∀ (n:ℕ) (j:Fin 10), 720*s≠(n+1:ℕ)*(bps j:ℝ)
theorem scaled_weight_majorant {s:ℝ} (hgood:Good s) {n:ℕ}
    (hl:(n+1:ℕ)<s) (hu:s<2*(n+1:ℕ))
    (_hnot:s≠(3/2:ℝ)*(n+1:ℕ)) :
    ∃ j:Fin 9, s∈scaledDualInterval n j ∧ (if s<(3/2:ℝ)*(n+1:ℕ) then 7080 else 3540)≤weights j := by
  classical
  let r:ℝ:=720*s/((n+1:ℕ):ℝ)
  have hn:0<((n+1:ℕ):ℝ):=by positivity
  have hr1:720<r := by dsimp [r]; apply (lt_div_iff₀ hn).mpr; nlinarith
  have hr2:r<1440 := by dsimp [r]; apply (div_lt_iff₀ hn).mpr; nlinarith
  have hne (i:Fin 10) : r≠(bps i:ℝ) := by
    intro h; dsimp [r] at h
    exact hgood n i (by simpa only [mul_comm (bps i:ℝ)] using (div_eq_iff hn.ne').mp h)
  have hr108 : r<(1080:ℝ) ↔ s<(3/2:ℝ)*(n+1:ℕ) := by
    dsimp [r]
    rw [div_lt_iff₀ hn]
    constructor <;> intro h <;> nlinarith
  have hI (j:Fin 9) (h1:(bps j.castSucc:ℝ)<r) (h2:r<(bps j.succ:ℝ)) : s∈scaledDualInterval n j := by
    unfold scaledDualInterval
    dsimp [r] at h1 h2
    rw [lt_div_iff₀ hn] at h1
    rw [div_lt_iff₀ hn] at h2
    constructor
    · apply (div_lt_iff₀ (by norm_num : (0:ℝ)<720)).mpr
      simpa [mul_comm] using h1
    · apply (lt_div_iff₀ (by norm_num : (0:ℝ)<720)).mpr
      simpa [mul_comm] using h2
  by_cases hcase0:r<800
  · refine ⟨0,hI 0 (by norm_num [bps]; exact hr1) (by norm_num [bps]; exact hcase0),?_⟩
    rw [if_pos (hr108.mp (by linarith [hcase0]))]
    decide
  have h800 : 800<r := lt_of_le_of_ne (not_lt.mp hcase0) (by simpa [bps] using (hne 1).symm)
  by_cases hcase1:r<810
  · refine ⟨1,hI 1 (by norm_num [bps]; exact h800) (by norm_num [bps]; exact hcase1),?_⟩
    rw [if_pos (hr108.mp (by linarith [hcase1]))]
    decide
  have h810 : 810<r := lt_of_le_of_ne (not_lt.mp hcase1) (by simpa [bps] using (hne 2).symm)
  by_cases hcase2:r<900
  · refine ⟨2,hI 2 (by norm_num [bps]; exact h810) (by norm_num [bps]; exact hcase2),?_⟩
    rw [if_pos (hr108.mp (by linarith [hcase2]))]
    decide
  have h900 : 900<r := lt_of_le_of_ne (not_lt.mp hcase2) (by simpa [bps] using (hne 3).symm)
  by_cases hcase3:r<960
  · refine ⟨3,hI 3 (by norm_num [bps]; exact h900) (by norm_num [bps]; exact hcase3),?_⟩
    rw [if_pos (hr108.mp (by linarith [hcase3]))]
    decide
  have h960 : 960<r := lt_of_le_of_ne (not_lt.mp hcase3) (by simpa [bps] using (hne 4).symm)
  by_cases hcase4:r<972
  · refine ⟨4,hI 4 (by norm_num [bps]; exact h960) (by norm_num [bps]; exact hcase4),?_⟩
    rw [if_pos (hr108.mp (by linarith [hcase4]))]
    decide
  have h972 : 972<r := lt_of_le_of_ne (not_lt.mp hcase4) (by simpa [bps] using (hne 5).symm)
  by_cases hcase5:r<1080
  · refine ⟨5,hI 5 (by norm_num [bps]; exact h972) (by norm_num [bps]; exact hcase5),?_⟩
    rw [if_pos (hr108.mp (by linarith [hcase5]))]
    decide
  have h1080 : 1080<r := lt_of_le_of_ne (not_lt.mp hcase5) (by simpa [bps] using (hne 6).symm)
  by_cases hcase6:r<1200
  · refine ⟨6,hI 6 (by norm_num [bps]; exact h1080) (by norm_num [bps]; exact hcase6),?_⟩
    rw [if_neg (fun H=>hcase5 (hr108.mpr H))]
    decide
  have h1200 : 1200<r := lt_of_le_of_ne (not_lt.mp hcase6) (by simpa [bps] using (hne 7).symm)
  by_cases hcase7:r<1215
  · refine ⟨7,hI 7 (by norm_num [bps]; exact h1200) (by norm_num [bps]; exact hcase7),?_⟩
    rw [if_neg (fun H=>hcase5 (hr108.mpr H))]
    decide
  have h1215 : 1215<r := lt_of_le_of_ne (not_lt.mp hcase7) (by simpa [bps] using (hne 8).symm)
  refine ⟨8,hI 8 (by norm_num [bps]; exact h1215) (by norm_num [bps]; exact hr2),?_⟩
  rw [if_neg (fun H=>hcase5 (hr108.mpr H))]
  decide
theorem term_sum_majorant {s:ℝ} (hgood:Good s) {n:ℕ}
    (hl:(n+1:ℕ)<s) (hu:s<2*(n+1:ℕ))
    (hnot:s≠(3/2:ℝ)*(n+1:ℕ)) :
    (if s<(3/2:ℝ)*(n+1:ℕ) then 2 else 1)/(n+1:ℕ)≤∑ j:Fin 9,termR n j s := by
  obtain ⟨j,hj,hw⟩:=scaled_weight_majorant hgood hl hu hnot
  apply le_trans ?_ (Finset.single_le_sum (fun i hi=>term_nonneg n i s) (Finset.mem_univ j))
  classical
  rw [termR,if_pos hj,coeffR]
  have hpos : 0<((n+1:ℕ):ℝ) := by positivity
  split_ifs at hw ⊢ with H
  · have hw' : (7080:ℝ)≤weights j := by exact_mod_cast hw
    apply (div_le_div_iff₀ hpos (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right hw' hpos.le]
  · have hw' : (3540:ℝ)≤weights j := by exact_mod_cast hw
    apply (div_le_div_iff₀ hpos (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right hw' hpos.le]
theorem strong_harmonic_tail {s:ℝ} (hs:72≤s) :
    60/59<2*(∑ n∈harmonicIndices (2*s/3) s, (1:ℝ)/(n+1:ℕ))+
        ∑ n∈harmonicIndices (s/2) (2*s/3), (1:ℝ)/(n+1:ℕ) := by
  have hpos:0<s:=by linarith
  have H1:=harmonic_open_bound (A:=2*s/3) (B:=s) (by linarith) (by linarith)
  have H2:=harmonic_open_bound (A:=s/2) (B:=2*s/3) (by linarith) (by linarith)
  have h1 : Real.log (s/(2*s/3+1)) ≥ Real.log (3/2)-3/(2*s) := by
    have he : s/(2*s/3+1)=(3/2)/(1+3/(2*s)) := by field_simp
    rw [he,Real.log_div (by norm_num : (3/2:ℝ)≠0) (by positivity)]
    have H:=Real.log_le_sub_one_of_pos (show 0<1+3/(2*s) by positivity)
    linarith
  have h2 : Real.log ((2*s/3)/(s/2+1)) ≥ Real.log (4/3)-2/s := by
    have he : (2*s/3)/(s/2+1)=(4/3)/(1+2/s) := by field_simp; ring
    rw [he,Real.log_div (by norm_num : (4/3:ℝ)≠0) (by positivity)]
    have H:=Real.log_le_sub_one_of_pos (show 0<1+2/s by positivity)
    linarith
  have hlogs : 2*Real.log (3/2)+Real.log (4/3)=Real.log 3 := by
    have Hlog:=Real.log_pow (3/2:ℝ) 2
    norm_num at Hlog
    rw [← Hlog,← Real.log_mul (by norm_num : (9/4:ℝ)≠0) (by norm_num : (4/3:ℝ)≠0)]
    norm_num
  have H : (5:ℝ)/s≤5/72 := by
    apply (div_le_div_iff₀ hpos (by norm_num : (0:ℝ)<72)).mpr
    linarith
  have he : 2*(3/(2*s))+2/s=5/s := by field_simp; ring
  have Hlog:=Real.sum_range_le_log_div (x:=1/2) (by norm_num) (by norm_num) 4
  norm_num [Finset.sum_range_succ] at Hlog
  linarith
theorem tail_cover {s:ℝ} (hs:72≤s) (hgood:Good s) : ENNReal.ofReal (60/59:ℝ)<profile s := by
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
  have hHi : ∀ n∈H, 2/(n+1:ℕ)≤∑ j:Fin 9,termR n j s := by
    intro n hn
    have h:=harmonic_mem_bounds (by linarith : (0:ℝ)≤2*s/3) hn
    have h' : s<(3/2:ℝ)*(n+1:ℕ) := by linarith [h.1]
    have H' := term_sum_majorant hgood h.2 (by linarith [h.1]) h'.ne
    rw [if_pos h'] at H'
    exact H'
  have hLo : ∀ n∈L, 1/(n+1:ℕ)≤∑ j:Fin 9,termR n j s := by
    intro n hn
    have h:=harmonic_mem_bounds (by linarith : (0:ℝ)≤s/2) hn
    have h' : (3/2:ℝ)*(n+1:ℕ)<s := by linarith [h.2]
    have H' := term_sum_majorant hgood (by linarith [h.2]) (by linarith [h.1]) h'.ne.symm
    rw [if_neg (not_lt_of_gt h')] at H'
    exact H'
  have hsum := add_le_add (Finset.sum_le_sum hHi) (Finset.sum_le_sum hLo)
  rw [← Finset.sum_union hdis] at hsum
  have hsum2 := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun i:ℕ=>∑ j:Fin 9,termR i j s) (Finset.union_subset hHs hLs) (fun i hi hni => Finset.sum_nonneg fun j hj=>term_nonneg i j s)
  have htail:=strong_harmonic_tail hs
  change 60/59<2*(∑ n∈H, (1:ℝ)/(n+1:ℕ)) + ∑ n∈L, (1:ℝ)/(n+1:ℕ) at htail
  rw [Finset.mul_sum] at htail
  simp_rw [← mul_div_assoc,mul_one] at htail
  have hbound : 60/59<∑ n∈R,∑ j:Fin 9,termR n j s := lt_of_lt_of_le htail (hsum.trans hsum2)
  have H' := ENNReal.ofReal_lt_ofReal_iff_of_nonneg (by norm_num : (0:ℝ)≤60/59) |>.mpr hbound
  exact H'.trans_le (profile_lower_partial s _)
end HaightStability

#print axioms HaightStability.Good
#print axioms HaightStability.scaled_weight_majorant
#print axioms HaightStability.term_sum_majorant
#print axioms HaightStability.strong_harmonic_tail
#print axioms HaightStability.tail_cover
