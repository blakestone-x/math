import StabilityDual
import StabilityExchange
import Saturation
import Mathlib.MeasureTheory.Integral.Lebesgue.Markov
set_option linter.unnecessarySeqFocus false
noncomputable section
namespace HaightStability
open Set MeasureTheory ENNReal
open Haight (Admissible extremizer ae_mul_preserve)
theorem equality_integral_and_support (cert:Certified) {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:(volume S).toReal+(volume (S\extremizer)).toReal/59=1141/720) :
    (∫⁻ x in S,profile x)=ENNReal.ofReal (1141/720:ℝ) ∧
    (∀ᵐ x ∂(volume:Measure ℝ), x∈S → x∈extremizer ∪ exchangeHoles) := by
  classical
  let f : ℝ→ℝ≥0∞ := fun x=>1+(extremizerᶜ).indicator (fun _=>ENNReal.ofReal (1/59:ℝ)) x
  have hf : Measurable f := measurable_const.add (measurable_const.indicator Haight.extremizer_measurable.compl)
  have hbound : ∀ᵐ x ∂((volume:Measure ℝ).restrict S), f x≤profile x := by
    apply (ae_restrict_iff' hm).mpr
    filter_upwards [ae_cover cert] with x hx hxS
    obtain ⟨h1,h2,h3⟩:=hx (hsub hxS)
    by_cases h:x∈extremizer
    · simpa [f,h] using h1
    · have H : (1:ℝ≥0∞)+ENNReal.ofReal (1/59:ℝ)=ENNReal.ofReal (60/59:ℝ) := by
        rw [← ENNReal.ofReal_one,← ENNReal.ofReal_add (by norm_num : (0:ℝ)≤1) (by norm_num : (0:ℝ)≤1/59)]
        norm_num
      have hf' : f x=1+ENNReal.ofReal (1/59:ℝ) := by simp [f,h]
      rw [hf',H]
      exact h2 h
  have hfin : volume S≠∞ := ne_of_lt ((Haight.sharp_upper hm hS hsub).trans_lt ENNReal.ofReal_lt_top)
  have hO : volume (S\extremizer)≠∞ := ne_of_lt ((measure_mono diff_subset).trans_lt hfin.lt_top)
  have hI : ∫⁻ x in S, f x = ENNReal.ofReal (1141/720:ℝ) := by
    change (∫⁻ x in S, 1+extremizerᶜ.indicator (fun _:ℝ=>ENNReal.ofReal (1/59:ℝ)) x) = _
    rw [lintegral_add_left measurable_const,lintegral_one,Measure.restrict_apply_univ,
      lintegral_indicator_const Haight.extremizer_measurable.compl,Measure.restrict_apply Haight.extremizer_measurable.compl]
    rw [inter_comm]
    change volume S+ENNReal.ofReal (1/59:ℝ)*volume (S\extremizer)=_
    apply (ENNReal.toReal_eq_toReal_iff' (ENNReal.add_ne_top.mpr ⟨hfin,ENNReal.mul_ne_top ENNReal.ofReal_ne_top hO⟩) ENNReal.ofReal_ne_top).mp
    rw [ENNReal.toReal_add hfin (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hO),ENNReal.toReal_mul,
      ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1/59),ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1141/720)]
    linarith
  have hle : ∫⁻ x in S, profile x≤∫⁻ x in S,f x := by
    rw [hI]
    exact (dual_integral_bound hm hS).trans_eq exact_dual_constant
  have heq := ae_eq_of_ae_le_of_lintegral_le hbound (by rw [hI];exact ENNReal.ofReal_ne_top) profile_measurable.aemeasurable hle
  have h' := (ae_restrict_iff' hm).mp heq
  refine ⟨le_antisymm ((dual_integral_bound hm hS).trans_eq exact_dual_constant) (hI ▸ lintegral_mono_ae hbound),?_⟩
  filter_upwards [h',ae_cover cert] with x hx hc hxS
  by_cases h:x∈extremizer
  · exact Or.inl h
  · right
    by_contra hh
    have H := (hc (hsub hxS)).2.2 h hh
    have H' : f x=ENNReal.ofReal (60/59:ℝ) := by
      simp only [f,Set.indicator_of_mem (show x∈extremizerᶜ from h)]
      rw [← ENNReal.ofReal_one,← ENNReal.ofReal_add (by norm_num : (0:ℝ)≤1) (by norm_num : (0:ℝ)≤1/59)]
      norm_num
    exact (ne_of_lt H) (H' ▸ hx hxS)
theorem pullback_union_subset (S:Set ℝ) (j:Fin 9) : (⋃ n:ℕ,pullbackInterval S n j) ⊆dualInterval j := by
  intro x hx
  obtain ⟨n,hn⟩:=mem_iUnion.mp hx
  exact hn.1
theorem weighted_integral_exact {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) :
    ∫⁻ x in S, profile x =
      ∑ j:Fin 9, ENNReal.ofReal ((weights j:ℝ)/3540)*volume (⋃ n:ℕ,pullbackInterval S n j) := by
  unfold profile
  rw [lintegral_finset_sum]
  · apply Finset.sum_congr rfl
    intro j hj
    rw [lintegral_tsum (fun n=>(term_measurable n j).aemeasurable)]
    simp_rw [term_lintegral_restrict S hm]
    rw [ENNReal.tsum_mul_left,← measure_iUnion (pullback_disjoint hS j) (fun n=>pullback_measurable hm n j)]
  · intro j hj
    exact Measurable.ennreal_tsum fun n=>term_measurable n j
theorem ae_saturation_interval {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (_hsub:S⊆Ioi 1)
    (he:(∫⁻ x in S,profile x)=ENNReal.ofReal (1141/720:ℝ)) (j:Fin 9) :
    ∀ᵐ x ∂(volume:Measure ℝ),x∈dualInterval j → ∃ n:ℕ,((n+1:ℕ):ℝ)*x∈S := by
  have hl : ENNReal.ofReal (1141/720:ℝ)≤∫⁻ x in S,profile x := by rw [he]
  rw [weighted_integral_exact hm hS] at hl
  have hsum : (∑ j:Fin 9, ENNReal.ofReal ((weights j:ℝ)/3540)*volume (⋃ n:ℕ,pullbackInterval S n j)) =
       ∑ j:Fin 9, ENNReal.ofReal ((weights j:ℝ)/3540)*volume (dualInterval j) := by
    apply le_antisymm
    · exact Finset.sum_le_sum (fun i hi=>mul_le_mul_right (measure_mono (pullback_union_subset S i)) _)
    · rw [exact_dual_constant]
      exact hl
  have hweights (i:Fin 9) : ENNReal.ofReal ((weights i:ℝ)/3540)≠0 := by
    apply ne_of_gt
    apply ENNReal.ofReal_pos.mpr
    have H: (0:ℝ)<weights i := by exact_mod_cast weights_nonneg i
    positivity
  have hvol : volume (⋃ n:ℕ,pullbackInterval S n j)=volume (dualInterval j) := by
    apply le_antisymm (measure_mono (pullback_union_subset S j))
    by_contra! H
    let f (i:Fin 9):ℝ≥0∞ := ENNReal.ofReal ((weights i:ℝ)/3540)*volume (⋃ n:ℕ,pullbackInterval S n i)
    let g (i:Fin 9):ℝ≥0∞ := ENNReal.ofReal ((weights i:ℝ)/3540)*volume (dualInterval i)
    have hle (i:Fin 9) : f i≤g i := mul_le_mul_right (measure_mono (pullback_union_subset S i)) _
    have hstrict : f j<g j := ENNReal.mul_lt_mul_right (hweights j) ENNReal.ofReal_ne_top H
    have hre : (∑ i∈Finset.univ.erase j,f i)≤∑ i∈Finset.univ.erase j,g i := Finset.sum_le_sum fun i hi=>hle i
    have hfin : (∑ i∈Finset.univ.erase j,g i)≠∞ := by
      apply ne_of_lt
      have hb : (∑ i∈Finset.univ.erase j,g i)≤∑ i,g i :=
        Finset.sum_le_sum_of_subset (Finset.erase_subset _ _)
      have he: (∑ i,g i)=ENNReal.ofReal (1141/720:ℝ) := exact_dual_constant
      exact hb.trans_lt (he ▸ ENNReal.ofReal_lt_top)
    have hlt := (add_le_add hre (le_refl (f j))).trans_lt (ENNReal.add_lt_add_left hfin hstrict)
    rw [Finset.sum_erase_add _ _ (Finset.mem_univ j),Finset.sum_erase_add _ _ (Finset.mem_univ j)] at hlt
    change (∑ i,f i)=∑ i,g i at hsum
    rw [hsum] at hlt
    exact (lt_irrefl _ hlt).elim
  have hfin : volume (⋃ n:ℕ,pullbackInterval S n j)≠∞ := by
    rw [hvol,dualInterval,Real.volume_Ioo]
    exact ENNReal.ofReal_ne_top
  have hdiff : volume (dualInterval j \ ⋃ n:ℕ,pullbackInterval S n j)=0 := by
    rw [measure_diff (pullback_union_subset S j) (MeasurableSet.iUnion (fun n=>pullback_measurable hm n j)).nullMeasurableSet hfin,hvol,tsub_self]
  have hae := (ae_le_set.mpr hdiff : dualInterval j ≤ᵐ[(volume:Measure ℝ)] (⋃ n:ℕ,pullbackInterval S n j))
  filter_upwards [hae] with x hx hI
  obtain ⟨n,hn⟩:=mem_iUnion.mp (hx hI)
  exact ⟨n,hn.2⟩

theorem ae_saturation (cert:Certified) {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:(volume S).toReal+(volume (S\extremizer)).toReal/59=1141/720) :
    ∀ᵐ x ∂(volume:Measure ℝ),
      (∀ n:ℕ,((n+1:ℕ):ℝ)*x∈S→((n+1:ℕ):ℝ)*x∈extremizer∪exchangeHoles) ∧
      (∀ j:Fin 9,x∈dualInterval j→∃ n:ℕ,((n+1:ℕ):ℝ)*x∈S) := by
  obtain ⟨hInt,hSupp⟩:=equality_integral_and_support cert hm hS hsub he
  apply Filter.Eventually.and
  · rw [ae_all_iff]
    intro n
    exact ae_mul_preserve hSupp (by positivity : ((n+1:ℕ):ℝ)≠0)
  · rw [ae_all_iff]
    exact fun j=>ae_saturation_interval hm hS hsub hInt j
theorem allowed_bounds {y:ℝ} (h:y∈extremizer∪exchangeHoles) : y<7 := by
  rcases h with h|h
  · exact (Haight.extremizer_subset h).2
  · simp only [exchangeHoles,Set.mem_union,Set.mem_Ioo] at h
    rcases h with ((h|h)|h) <;> linarith [h.2]
theorem allowed_mult4 {t:ℝ} (ht:t∈swapInterval) {n:ℕ}
    (h:((n+1:ℕ):ℝ)*((1/4:ℝ)*t)∈extremizer∪exchangeHoles) : n=0 ∨ n=3 := by
  have hn : n≤5 := by
    have H:=allowed_bounds h
    have hnt : ((n+1:ℕ):ℝ)<7 := by nlinarith [ht.1,show 0≤(n:ℝ) by positivity]
    have H':n+1<7:=by exact_mod_cast hnt
    omega
  rcases h with h|h
  · obtain ⟨i,hi⟩:=mem_iUnion.mp h
    interval_cases n <;> fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi ⊢ <;> linarith [ht.1,ht.2,hi.1,hi.2]
  · simp only [exchangeHoles,Set.mem_union,Set.mem_Ioo] at h
    rcases h with ((h|h)|h) <;> interval_cases n <;> norm_num at h ⊢ <;> linarith [ht.1,ht.2,h.1,h.2]
theorem allowed_mult5 {t:ℝ} (ht:t∈swapInterval) {n:ℕ}
    (h:((n+1:ℕ):ℝ)*((1/5:ℝ)*t)∈extremizer∪exchangeHoles) : n=1 ∨ n=4 := by
  have hn : n≤5 := by
    have H:=allowed_bounds h
    have hnt : ((n+1:ℕ):ℝ)<7 := by nlinarith [ht.1,show 0≤(n:ℝ) by positivity]
    have H':n+1<7:=by exact_mod_cast hnt
    omega
  rcases h with h|h
  · obtain ⟨i,hi⟩:=mem_iUnion.mp h
    interval_cases n <;> fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi ⊢ <;> linarith [ht.1,ht.2,hi.1,hi.2]
  · simp only [exchangeHoles,Set.mem_union,Set.mem_Ioo] at h
    rcases h with ((h|h)|h) <;> interval_cases n <;> norm_num at h ⊢ <;> linarith [ht.1,ht.2,h.1,h.2]
theorem allowed_mult6 {t:ℝ} (ht:t∈swapInterval) {n:ℕ}
    (h:((n+1:ℕ):ℝ)*((1/6:ℝ)*t)∈extremizer∪exchangeHoles) : n=1 ∨ n=5 := by
  have hn : n≤5 := by
    have H:=allowed_bounds h
    have hnt : ((n+1:ℕ):ℝ)<7 := by nlinarith [ht.1,show 0≤(n:ℝ) by positivity]
    have H':n+1<7:=by exact_mod_cast hnt
    omega
  rcases h with h|h
  · obtain ⟨i,hi⟩:=mem_iUnion.mp h
    interval_cases n <;> fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi ⊢ <;> linarith [ht.1,ht.2,hi.1,hi.2]
  · simp only [exchangeHoles,Set.mem_union,Set.mem_Ioo] at h
    rcases h with ((h|h)|h) <;> interval_cases n <;> norm_num at h ⊢ <;> linarith [ht.1,ht.2,h.1,h.2]

theorem ae_exchange_indicators (cert:Certified) {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:(volume S).toReal+(volume (S\extremizer)).toReal/59=1141/720) :
    ∀ᵐ t ∂(volume:Measure ℝ), t∈swapInterval →
      (((1/4:ℝ)*t∈S) ↔ t∉S) ∧ (((1/3:ℝ)*t∈S) ↔ t∉S) ∧ (((2/5:ℝ)*t∈S) ↔ t∉S) := by
  have H:=ae_saturation cert hm hS hsub he
  have H4:=ae_mul_preserve H (by norm_num : (1/4:ℝ)≠0)
  have H5:=ae_mul_preserve H (by norm_num : (1/5:ℝ)≠0)
  have H6:=ae_mul_preserve H (by norm_num : (1/6:ℝ)≠0)
  filter_upwards [H4,H5,H6] with t ht4 ht5 ht6 ht
  have h4:(1/4:ℝ)*t∈dualInterval 7 := by
    change 1200/720<(1/4:ℝ)*t ∧ (1/4:ℝ)*t<1215/720
    constructor <;> linarith [ht.1,ht.2]
  have h5:(1/5:ℝ)*t∈dualInterval 4 := by
    change 960/720<(1/5:ℝ)*t ∧ (1/5:ℝ)*t<972/720
    constructor <;> linarith [ht.1,ht.2]
  have h6:(1/6:ℝ)*t∈dualInterval 1 := by
    change 800/720<(1/6:ℝ)*t ∧ (1/6:ℝ)*t<810/720
    constructor <;> linarith [ht.1,ht.2]
  constructor
  · constructor
    · intro hA hB
      have h:=hS ((1/4:ℝ)*t) (by linarith [ht.1]) 1 4 (by decide) (by decide)
        (by simpa using hA) (by convert hB using 1 <;> norm_num <;> ring)
      omega
    · intro hnot
      obtain ⟨n,hn⟩:=ht4.2 7 h4
      rcases allowed_mult4 ht (ht4.1 n hn) with h|h
      · simpa [h] using hn
      · exact (hnot (by convert hn using 1 <;> simp [h])).elim
  constructor
  · constructor
    · intro hA hB
      have h:=hS ((1/6:ℝ)*t) (by linarith [ht.1]) 2 6 (by decide) (by decide)
        (by convert hA using 1 <;> norm_num <;> ring) (by convert hB using 1 <;> norm_num <;> ring)
      omega
    · intro hnot
      obtain ⟨n,hn⟩:=ht6.2 1 h6
      rcases allowed_mult6 ht (ht6.1 n hn) with h|h
      · convert hn using 1 <;> simp [h] <;> ring
      · exact (hnot (by convert hn using 1 <;> simp [h])).elim
  · constructor
    · intro hA hB
      have h:=hS ((1/5:ℝ)*t) (by linarith [ht.1]) 2 5 (by decide) (by decide)
        (by convert hA using 1 <;> norm_num <;> ring) (by convert hB using 1 <;> norm_num <;> ring)
      omega
    · intro hnot
      obtain ⟨n,hn⟩:=ht5.2 4 h5
      rcases allowed_mult5 ht (ht5.1 n hn) with h|h
      · convert hn using 1 <;> simp [h] <;> ring
      · exact (hnot (by convert hn using 1 <;> simp [h])).elim

theorem ae_match_added (cert:Certified) {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:(volume S).toReal+(volume (S\extremizer)).toReal/59=1141/720) :
    S\extremizer=ᵐ[(volume:Measure ℝ)] exchange (swapInterval\S)\extremizer := by
  have H:=ae_exchange_indicators cert hm hS hsub he
  have H4:=ae_mul_preserve H (by norm_num : (4:ℝ)≠0)
  have H3:=ae_mul_preserve H (by norm_num : (3:ℝ)≠0)
  have H25:=ae_mul_preserve H (by norm_num : (5/2:ℝ)≠0)
  obtain ⟨_,hSupp⟩:=equality_integral_and_support cert hm hS hsub he
  have hT : swapInterval\S⊆swapInterval := diff_subset
  change ∀ᵐ x ∂(volume:Measure ℝ),(x∈S\extremizer)=(x∈exchange (swapInterval\S)\extremizer)
  rw [(exchange_difference hT).1]
  filter_upwards [H4,H3,H25,hSupp] with x hx4 hx3 hx25 hxSupp
  apply propext
  constructor
  · intro hx
    have h:=hxSupp hx.1
    rcases h with h|h
    · exact (hx.2 h).elim
    · simp only [exchangeHoles,Set.mem_union,Set.mem_Ioo] at h
      rcases h with ((h|h)|h)
      · have hi : (4:ℝ)*x∈swapInterval := by
          change (20/3:ℝ)<4*x ∧ 4*x<27/4
          constructor <;> linarith [h.1,h.2]
        have hh:= (hx4 hi).1
        have hh' : ((1/4:ℝ)* (4*x))∈S := by simpa [show (1/4:ℝ)*(4*x)=x by ring] using hx.1
        exact Or.inl (Or.inl ⟨hi,hh.mp hh'⟩)
      · have hi : (3:ℝ)*x∈swapInterval := by
          change (20/3:ℝ)<3*x ∧ 3*x<27/4
          constructor <;> linarith [h.1,h.2]
        have hh':((1/3:ℝ)*(3*x))∈S := by simpa [show (1/3:ℝ)*(3*x)=x by ring] using hx.1
        exact Or.inl (Or.inr ⟨hi,(hx3 hi).2.1.mp hh'⟩)
      · have hi : (5/2:ℝ)*x∈swapInterval := by
          change (20/3:ℝ)<(5/2)*x ∧ (5/2)*x<27/4
          constructor <;> linarith [h.1,h.2]
        have hh':((2/5:ℝ)*((5/2)*x))∈S := by simpa [show (2/5:ℝ)*((5/2)*x)=x by ring] using hx.1
        exact Or.inr ⟨hi,(hx25 hi).2.2.mp hh'⟩
  · intro hx
    have hn : x∉extremizer := fun h=>Set.disjoint_left.mp (holes_disjoint_extremizer hT) h hx
    refine ⟨?_,hn⟩
    rcases hx with ((h|h)|h)
    · have hh := (hx4 h.1).1.mpr h.2
      simpa [show (1/4:ℝ)*(4*x)=x by ring] using hh
    · have hh := (hx3 h.1).2.1.mpr h.2
      simpa [show (1/3:ℝ)*(3*x)=x by ring] using hh
    · have hh := (hx25 h.1).2.2.mpr h.2
      simpa [show (2/5:ℝ)*((5/2)*x)=x by ring] using hh
theorem equality_exchange (cert:Certified) {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:(volume (symmDiff S extremizer)).toReal=119*(1141/720-(volume S).toReal)) :
    S=ᵐ[(volume:Measure ℝ)] exchange (swapInterval\S) := by
  classical
  have hfin : volume S≠∞ := ne_of_lt ((Haight.sharp_upper hm hS hsub).trans_lt ENNReal.ofReal_lt_top)
  have hEfin : volume extremizer≠∞ := by rw [Haight.extremizer_volume]; exact ENNReal.ofReal_ne_top
  have hO : volume (S\extremizer)≠∞ := ne_of_lt ((measure_mono diff_subset).trans_lt hfin.lt_top)
  have hR : volume (extremizer\S)≠∞ := ne_of_lt ((measure_mono diff_subset).trans_lt hEfin.lt_top)
  have hI : volume (S∩extremizer)≠∞ := ne_of_lt ((measure_mono inter_subset_left).trans_lt hfin.lt_top)
  have hs : volume (S\extremizer)+volume (S∩extremizer)=volume S := by
    rw [← measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.2)) (hm.inter Haight.extremizer_measurable)]
    congr 1; ext x; simp
  have hE : volume (extremizer\S)+volume (S∩extremizer)=volume extremizer := by
    rw [← measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.1)) (hm.inter Haight.extremizer_measurable)]
    congr 1; ext x; by_cases h:x∈S <;> simp [h]
  have hs' := congrArg ENNReal.toReal hs
  have he' := congrArg ENNReal.toReal hE
  rw [ENNReal.toReal_add hO hI] at hs'
  rw [ENNReal.toReal_add hR hI,Haight.extremizer_volume,ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1141/720)] at he'
  rw [symmDiff_def] at he
  change (volume ((S\extremizer) ∪ (extremizer\S))).toReal = _ at he
  rw [measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.1)) (Haight.extremizer_measurable.diff hm),ENNReal.toReal_add hO hR] at he
  have heq : (volume S).toReal+(volume (S\extremizer)).toReal/59=1141/720 := by linarith
  let T:=swapInterval\S
  have hT : T⊆swapInterval := diff_subset
  have hmT : MeasurableSet T := measurableSet_Ioo.diff hm
  have htfin : volume T≠∞ := ne_of_lt ((measure_mono (hT.trans swapInterval_subset)).trans_lt hEfin.lt_top)
  have hmatch := ae_match_added cert hm hS hsub heq
  have hadd : volume (S\extremizer)=ENNReal.ofReal (59/60:ℝ)*volume T :=
    (measure_congr hmatch).trans (exchange_added_volume hT hmT)
  have hadd' := congrArg ENNReal.toReal hadd
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤59/60)] at hadd'
  have hrem : (volume (extremizer\S)).toReal=(volume T).toReal := by linarith
  have hrem' : volume (extremizer\S)=volume T := (ENNReal.toReal_eq_toReal_iff' hR htfin).mp hrem
  have htSub:T⊆extremizer\S := fun x hx=>⟨swapInterval_subset hx.1,hx.2⟩
  have hzero:volume ((extremizer\S)\T)=0 := by
    rw [measure_diff htSub hmT.nullMeasurableSet htfin,hrem',tsub_self]
  have hAE : extremizer\S=ᵐ[(volume:Measure ℝ)] T :=
    ((ae_le_set.mpr hzero : extremizer\S≤ᵐ[(volume:Measure ℝ)]T).antisymm htSub.eventuallyLE)
  have hEX := (exchange_difference hT).2
  filter_upwards [hmatch,hAE] with x hx hx'
  apply propext
  change (x∈S) ↔ x∈exchange T
  have hh : x∈extremizer\exchange T ↔ x∈T := by rw [hEX]
  change (x∈extremizer ∧ x∉exchange T) ↔ x∈T at hh
  have hx' := Iff.of_eq hx'
  change (x∈extremizer ∧ x∉S) ↔ x∈T at hx'
  have hx := Iff.of_eq hx
  change (x∈S ∧ x∉extremizer) ↔ (x∈exchange T ∧ x∉extremizer) at hx
  by_cases h:x∈extremizer <;> simp [h] at hx hx' hh ⊢
  · simpa using not_congr (hx'.trans hh.symm)
  · exact hx
end HaightStability

#print axioms HaightStability.equality_integral_and_support
#print axioms HaightStability.pullback_union_subset
#print axioms HaightStability.weighted_integral_exact
#print axioms HaightStability.ae_saturation_interval
#print axioms HaightStability.ae_saturation
#print axioms HaightStability.allowed_bounds
#print axioms HaightStability.allowed_mult4
#print axioms HaightStability.allowed_mult5
#print axioms HaightStability.allowed_mult6
#print axioms HaightStability.ae_exchange_indicators
#print axioms HaightStability.ae_match_added
#print axioms HaightStability.equality_exchange
