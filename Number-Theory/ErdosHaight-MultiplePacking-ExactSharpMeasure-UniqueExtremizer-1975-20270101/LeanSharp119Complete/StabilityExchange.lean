import StabilityDual
import Saturation
noncomputable section
namespace HaightStability
open Set MeasureTheory ENNReal
open Haight (Admissible extremizer)
def swapInterval : Set ℝ := Ioo (20/3) (27/4)
def scaledSwap (a:ℝ) (T:Set ℝ) : Set ℝ := (fun x:ℝ=>a*x) ⁻¹' T
def exchange (T:Set ℝ) : Set ℝ :=
  (extremizer\T) ∪ scaledSwap 4 T ∪ scaledSwap 3 T ∪ scaledSwap (5/2) T
theorem exchange_measurable {T:Set ℝ} (hT:MeasurableSet T) : MeasurableSet (exchange T) := by
  unfold exchange scaledSwap
  exact (((Haight.extremizer_measurable.diff hT).union
    (hT.preimage (measurable_const.mul measurable_id))).union
    (hT.preimage (measurable_const.mul measurable_id))).union
    (hT.preimage (measurable_const.mul measurable_id))
theorem swapInterval_subset : swapInterval⊆extremizer := by
  intro x hx
  exact mem_iUnion.mpr ⟨4,by simpa [Haight.lo,Haight.hi,swapInterval] using hx⟩
theorem scaledSwap_bounds {T:Set ℝ} (hT:T⊆swapInterval) {x:ℝ} {a:ℝ} (ha:0<a)
    (hx:x∈scaledSwap a T) : (20/3:ℝ)/a<x ∧ x<(27/4:ℝ)/a := by
  have h := hT hx
  exact ⟨(div_lt_iff₀ ha).mpr (by simpa [mul_comm] using h.1),
    (lt_div_iff₀ ha).mpr (by simpa [mul_comm] using h.2)⟩
theorem scaledSwap_volume {T:Set ℝ} {a:ℝ} (ha:0<a) :
    volume (scaledSwap a T)=ENNReal.ofReal a⁻¹*volume T := by
  rw [scaledSwap,Real.volume_preimage_mul_left ha.ne',abs_of_nonneg (inv_nonneg.mpr ha.le)]
theorem exchange_subset {T:Set ℝ} (hT:T⊆swapInterval) : exchange T⊆Ioi 1 := by
  intro x hx
  rcases hx with (((h|h)|h)|h)
  · exact (Haight.extremizer_subset h.1).1
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<4) h
    change 1<x
    linarith [H.1]
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<3) h
    change 1<x
    linarith [H.1]
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<5/2) h
    change 1<x
    linarith [H.1]
theorem swap_multiple_choices {T:Set ℝ} (hT:T⊆swapInterval) {x:ℝ} (hx:1<x) {n:ℕ} (hn:0<n)
    (h:(n:ℝ)*x∈scaledSwap 4 T ∪ scaledSwap 3 T ∪ scaledSwap (5/2) T) :
    (n=1 ∧ 4*x∈T) ∨ (n=1 ∧ 3*x∈T) ∨ (n=2 ∧ 6*x∈T) ∨ (n=1 ∧ (5/2:ℝ)*x∈T) ∨ (n=2 ∧ 5*x∈T) := by
  rcases h with ((h|h)|h)
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<4) h
    have hnlt : n<2 := by
      have hn' : (0:ℝ)<n := by exact_mod_cast hn
      have Hn : (n:ℝ)<2 := by nlinarith [mul_lt_mul_of_pos_left hx hn',H.2]
      exact_mod_cast Hn
    have he:n=1:=by omega
    left
    refine ⟨he,?_⟩
    simpa [scaledSwap,he] using h
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<3) h
    have hnlt : n<3 := by
      have hn' : (0:ℝ)<n := by exact_mod_cast hn
      have Hn : (n:ℝ)<3 := by nlinarith [mul_lt_mul_of_pos_left hx hn',H.2]
      exact_mod_cast Hn
    interval_cases n
    · exact Or.inr (Or.inl ⟨rfl,by simpa [scaledSwap] using h⟩)
    · refine Or.inr (Or.inr (Or.inl ⟨rfl,?_⟩))
      change (3:ℝ)*(((2:ℕ):ℝ)*x)∈T at h
      rw [←mul_assoc] at h
      norm_num at h
      exact h
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<5/2) h
    have hnlt : n<3 := by
      have hn' : (0:ℝ)<n := by exact_mod_cast hn
      have Hn : (n:ℝ)<3 := by nlinarith [mul_lt_mul_of_pos_left hx hn',H.2]
      exact_mod_cast Hn
    interval_cases n
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,by simpa [scaledSwap] using h⟩)))
    · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl,?_⟩)))
      change (5/2:ℝ)*(((2:ℕ):ℝ)*x)∈T at h
      rw [←mul_assoc] at h
      simpa [show (5/2:ℝ)*((2:ℕ):ℝ)=5 by norm_num] using h
theorem exchange_admissible {T:Set ℝ} (hT:T⊆swapInterval) : Admissible (exchange T) := by
  intro x hx m n hm hn hmx hnx
  have split (k:ℕ) (h:(k:ℝ)*x∈exchange T) :
      (k:ℝ)*x∈extremizer\T ∨ (k:ℝ)*x∈scaledSwap 4 T ∪ scaledSwap 3 T ∪ scaledSwap (5/2) T := by
    rcases h with (((h|h)|h)|h)
    · exact Or.inl h
    · exact Or.inr (Or.inl (Or.inl h))
    · exact Or.inr (Or.inl (Or.inr h))
    · exact Or.inr (Or.inr h)
  rcases split m hmx with h|h <;> rcases split n hnx with h'|h'
  · exact Haight.extremizer_admissible x hx m n hm hn h.1 h'.1
  · obtain h'|h'|h'|h'|h':=swap_multiple_choices hT hx hn h'
    all_goals rcases h' with ⟨hn',hT'⟩
    · have H:=Haight.extremizer_admissible x hx m 4 hm (by decide) h.1 (swapInterval_subset (hT hT'))
      exact (h.2 (by simpa [H] using hT')).elim
    · have H:=Haight.extremizer_admissible x hx m 3 hm (by decide) h.1 (swapInterval_subset (hT hT'))
      exact (h.2 (by simpa [H] using hT')).elim
    · have H:=Haight.extremizer_admissible x hx m 6 hm (by decide) h.1 (swapInterval_subset (hT hT'))
      exact (h.2 (by simpa [H] using hT')).elim
    · have H:=hT hT'
      have hi:=Haight.extremizer_subset h.1
      have hm3:m<3:=by
        have Hm:(m:ℝ)<3:=by nlinarith [hi.2,H.1]
        exact_mod_cast Hm
      interval_cases m
      · omega
      · exfalso
        obtain ⟨i,hi⟩:=mem_iUnion.mp h.1
        fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi <;> linarith [H.1,H.2,hi.1,hi.2]
    · have H:=Haight.extremizer_admissible x hx m 5 hm (by decide) h.1 (swapInterval_subset (hT hT'))
      exact (h.2 (by simpa [H] using hT')).elim
  · obtain h|h|h|h|h:=swap_multiple_choices hT hx hm h
    all_goals rcases h with ⟨hm',hT'⟩
    · have H:=Haight.extremizer_admissible x hx n 4 hn (by decide) h'.1 (swapInterval_subset (hT hT'))
      exact (h'.2 (by simpa [H] using hT')).elim
    · have H:=Haight.extremizer_admissible x hx n 3 hn (by decide) h'.1 (swapInterval_subset (hT hT'))
      exact (h'.2 (by simpa [H] using hT')).elim
    · have H:=Haight.extremizer_admissible x hx n 6 hn (by decide) h'.1 (swapInterval_subset (hT hT'))
      exact (h'.2 (by simpa [H] using hT')).elim
    · have H:=hT hT'
      have hi:=Haight.extremizer_subset h'.1
      have hn3:n<3:=by
        have Hn:(n:ℝ)<3:=by nlinarith [hi.2,H.1]
        exact_mod_cast Hn
      interval_cases n
      · omega
      · exfalso
        obtain ⟨i,hi⟩:=mem_iUnion.mp h'.1
        fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi <;> linarith [H.1,H.2,hi.1,hi.2]
    · have H:=Haight.extremizer_admissible x hx n 5 hn (by decide) h'.1 (swapInterval_subset (hT hT'))
      exact (h'.2 (by simpa [H] using hT')).elim
  · obtain h|h|h|h|h:=swap_multiple_choices hT hx hm h <;>
      obtain h'|h'|h'|h'|h':=swap_multiple_choices hT hx hn h'
    all_goals rcases h with ⟨he,hT1⟩; rcases h' with ⟨he',hT2⟩
    all_goals first | omega | (exfalso; have A:=hT hT1; have B:=hT hT2; exact (by linarith [A.1,A.2,B.1,B.2] : False))

theorem holes_disjoint_extremizer {T:Set ℝ} (hT:T⊆swapInterval) :
    Disjoint extremizer (scaledSwap 4 T ∪ scaledSwap 3 T ∪ scaledSwap (5/2) T) := by
  apply Set.disjoint_left.mpr
  intro x hx h
  obtain ⟨i,hi⟩:=mem_iUnion.mp hx
  rcases h with ((h|h)|h)
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<4) h
    fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi <;> linarith [hi.1,hi.2,H.1,H.2]
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<3) h
    fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi <;> linarith [hi.1,hi.2,H.1,H.2]
  · have H:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<5/2) h
    fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi <;> linarith [hi.1,hi.2,H.1,H.2]
theorem holes_pairwise {T:Set ℝ} (hT:T⊆swapInterval) :
    Disjoint (scaledSwap 4 T) (scaledSwap 3 T) ∧
    Disjoint (scaledSwap 4 T ∪ scaledSwap 3 T) (scaledSwap (5/2) T) := by
  constructor
  · apply Set.disjoint_left.mpr
    intro x h h'
    have A:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<4) h
    have B:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<3) h'
    linarith [A.2,B.1]
  · apply Set.disjoint_left.mpr
    intro x h h'
    have B:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<5/2) h'
    rcases h with h|h
    · have A:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<4) h
      linarith [A.2,B.1]
    · have A:=scaledSwap_bounds hT (by norm_num : (0:ℝ)<3) h
      linarith [A.2,B.1]
theorem exchange_difference {T:Set ℝ} (hT:T⊆swapInterval) :
    exchange T\extremizer=scaledSwap 4 T ∪ scaledSwap 3 T ∪ scaledSwap (5/2) T ∧
    extremizer\exchange T=T := by
  have hd := Set.disjoint_left.mp (holes_disjoint_extremizer hT)
  constructor
  · ext x; constructor
    · rintro ⟨(((h|h)|h)|h),he⟩
      · exact (he h.1).elim
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h
    · intro h
      refine ⟨?_,fun he=>hd he h⟩
      rcases h with ((h|h)|h)
      · exact Or.inl (Or.inl (Or.inr h))
      · exact Or.inl (Or.inr h)
      · exact Or.inr h
  · ext x
    constructor
    · rintro ⟨he,hx⟩
      by_contra ht
      exact hx (Or.inl (Or.inl (Or.inl ⟨he,ht⟩)))
    · intro ht
      have he:=swapInterval_subset (hT ht)
      refine ⟨he,?_⟩
      rintro (((h|h)|h)|h)
      · exact h.2 ht
      · exact hd he (Or.inl (Or.inl h))
      · exact hd he (Or.inl (Or.inr h))
      · exact hd he (Or.inr h)
theorem exchange_added_volume {T:Set ℝ} (hT:T⊆swapInterval) (hm:MeasurableSet T) :
    volume (exchange T\extremizer)=ENNReal.ofReal (59/60:ℝ)*volume T := by
  rw [(exchange_difference hT).1,measure_union (holes_pairwise hT).2 (hm.preimage (measurable_const.mul measurable_id)),
    measure_union (holes_pairwise hT).1 (hm.preimage (measurable_const.mul measurable_id))]
  rw [scaledSwap_volume (by norm_num : (0:ℝ)<4),scaledSwap_volume (by norm_num : (0:ℝ)<3),scaledSwap_volume (by norm_num : (0:ℝ)<5/2)]
  rw [← add_mul,← add_mul,← ENNReal.ofReal_add (by norm_num : (0:ℝ)≤4⁻¹) (by norm_num : (0:ℝ)≤3⁻¹),
    ← ENNReal.ofReal_add (by norm_num : (0:ℝ)≤4⁻¹+3⁻¹) (by norm_num : (0:ℝ)≤(5/2)⁻¹)]
  norm_num

theorem exchange_sharp {T:Set ℝ} (hT:T⊆swapInterval) (hm:MeasurableSet T) :
    (volume (exchange T)).toReal=1141/720-(volume T).toReal/60 ∧
    (volume (symmDiff (exchange T) extremizer)).toReal=119*(1141/720-(volume (exchange T)).toReal) := by
  classical
  have hEfin : volume extremizer≠∞ := by rw [Haight.extremizer_volume]; exact ENNReal.ofReal_ne_top
  have htfin : volume T≠∞ := ne_of_lt ((measure_mono (hT.trans swapInterval_subset)).trans_lt hEfin.lt_top)
  have hXfin : volume (exchange T)≠∞ := ne_of_lt ((Haight.sharp_upper (exchange_measurable hm) (exchange_admissible hT) (exchange_subset hT)).trans_lt ENNReal.ofReal_lt_top)
  have hO : volume (exchange T\extremizer)≠∞ := ne_of_lt ((measure_mono diff_subset).trans_lt hXfin.lt_top)
  have hR : volume (extremizer\exchange T)≠∞ := by rw [(exchange_difference hT).2];exact htfin
  have hS:=exchange_measurable hm
  have hI : volume (exchange T∩extremizer)≠∞ := ne_of_lt ((measure_mono inter_subset_left).trans_lt hXfin.lt_top)
  have hs : volume (exchange T\extremizer)+volume (exchange T∩extremizer)=volume (exchange T) := by
    rw [← measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.2)) (hS.inter Haight.extremizer_measurable)]
    congr 1; ext x; by_cases h:x∈exchange T <;> simp [h]
  have he : volume (extremizer\exchange T)+volume (exchange T∩extremizer)=volume extremizer := by
    rw [← measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.1)) (hS.inter Haight.extremizer_measurable)]
    congr 1; ext x; by_cases h:x∈exchange T <;> simp [h]
  have hs' := congrArg ENNReal.toReal hs
  have he' := congrArg ENNReal.toReal he
  rw [ENNReal.toReal_add hO hI,exchange_added_volume hT hm,ENNReal.toReal_mul,ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤59/60)] at hs'
  rw [ENNReal.toReal_add hR hI,(exchange_difference hT).2,Haight.extremizer_volume,ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1141/720)] at he'
  refine ⟨by linarith,?_⟩
  rw [symmDiff_def]
  change (volume ((exchange T\extremizer) ∪ (extremizer\exchange T))).toReal = _
  rw [measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.1)) (Haight.extremizer_measurable.diff hS),ENNReal.toReal_add hO hR,
    exchange_added_volume hT hm,(exchange_difference hT).2,ENNReal.toReal_mul,ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤59/60)]
  linarith
end HaightStability

#print axioms HaightStability.swapInterval
#print axioms HaightStability.scaledSwap
#print axioms HaightStability.exchange
#print axioms HaightStability.exchange_measurable
#print axioms HaightStability.swapInterval_subset
#print axioms HaightStability.scaledSwap_bounds
#print axioms HaightStability.scaledSwap_volume
#print axioms HaightStability.exchange_subset
#print axioms HaightStability.swap_multiple_choices
#print axioms HaightStability.exchange_admissible
#print axioms HaightStability.holes_disjoint_extremizer
#print axioms HaightStability.holes_pairwise
#print axioms HaightStability.exchange_difference
#print axioms HaightStability.exchange_added_volume
#print axioms HaightStability.exchange_sharp
