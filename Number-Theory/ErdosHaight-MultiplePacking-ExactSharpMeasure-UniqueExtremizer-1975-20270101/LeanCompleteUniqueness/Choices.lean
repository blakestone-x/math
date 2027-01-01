import Saturation
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
def Choices (S:Set ℝ) (x:ℝ) : Prop :=
    (∀ n:ℕ,((n+1:ℕ):ℝ)*x∈S → ((n+1:ℕ):ℝ)*x∈equalityInterval) ∧
    (∀ j:Fin 6,x∈dualInterval j → ∃ n:ℕ,((n+1:ℕ):ℝ)*x∈S)
theorem choice_bound {x:ℝ} {n:ℕ} (hx:1<x) (h:((n+1:ℕ):ℝ)*x∈equalityInterval) : n≤5 := by
  have hu : ((n+1:ℕ):ℝ)*x<27/4 := by
    simp only [equalityInterval,mem_union,mem_Ioo] at h
    rcases h with ((h|h)|h)|h <;> linarith [h.2]
  have hpos : (0:ℝ)<((n+1:ℕ):ℝ) := by positivity
  have hn := mul_lt_mul_of_pos_left hx hpos
  have hh : ((n+1:ℕ):ℝ)<7 := by linarith
  have H : n+1<7 := by exact_mod_cast hh
  omega
theorem multiplier_low {x:ℝ} {n:ℕ} (hl:1<x) (hu:x<10/9)
    (h:((n+1:ℕ):ℝ)*x∈equalityInterval) : n=1 := by
  have H:=choice_bound hl h
  interval_cases n <;> norm_num [equalityInterval] at h ⊢
  all_goals rcases h with ((h|h)|h)|h <;> exfalso <;> linarith [h.1,h.2]
theorem multiplier_I {x:ℝ} {n:ℕ} (hl:10/9<x) (hu:x<9/8)
    (h:((n+1:ℕ):ℝ)*x∈equalityInterval) : n=5 := by
  have H:=choice_bound (by linarith) h
  interval_cases n <;> norm_num [equalityInterval] at h ⊢
  all_goals rcases h with ((h|h)|h)|h <;> exfalso <;> linarith [h.1,h.2]
theorem multiplier_J {x:ℝ} {n:ℕ} (hl:9/8<x) (hu:x<5/4)
    (h:((n+1:ℕ):ℝ)*x∈equalityInterval) : n=3 := by
  have H:=choice_bound (by linarith) h
  interval_cases n <;> norm_num [equalityInterval] at h ⊢
  all_goals rcases h with ((h|h)|h)|h <;> exfalso <;> linarith [h.1,h.2]
theorem multiplier_midA {x:ℝ} {n:ℕ} (hl:5/4<x) (hu:x<4/3)
    (h:((n+1:ℕ):ℝ)*x∈equalityInterval) : n=1 := by
  have H:=choice_bound (by linarith) h
  interval_cases n <;> norm_num [equalityInterval] at h ⊢
  all_goals rcases h with ((h|h)|h)|h <;> exfalso <;> linarith [h.1,h.2]
theorem multiplier_midB {x:ℝ} {n:ℕ} (hl:27/20<x) (hu:x<3/2)
    (h:((n+1:ℕ):ℝ)*x∈equalityInterval) : n=1 := by
  have H:=choice_bound (by linarith) h
  interval_cases n <;> norm_num [equalityInterval] at h ⊢
  all_goals rcases h with ((h|h)|h)|h <;> exfalso <;> linarith [h.1,h.2]
theorem multiplier_high {x:ℝ} {n:ℕ} (hl:27/16<x) (hu:x<2)
    (h:((n+1:ℕ):ℝ)*x∈equalityInterval) : n=0 := by
  have H:=choice_bound (by linarith) h
  interval_cases n <;> norm_num [equalityInterval] at h ⊢
  all_goals rcases h with ((h|h)|h)|h <;> exfalso <;> linarith [h.1,h.2]
theorem force_multiplier {S:Set ℝ} {x:ℝ} (H:Choices S x) (j:Fin 6)
    (hI:x∈dualInterval j) {k:ℕ}
    (hu:∀ n:ℕ,((n+1:ℕ):ℝ)*x∈equalityInterval → n=k) :
    ((k+1:ℕ):ℝ)*x∈S := by
  obtain ⟨n,hn⟩:=H.2 j hI
  have he:=hu n (H.1 n hn)
  rwa [he] at hn
theorem ae_forced_extremizer {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:volume S=ENNReal.ofReal (1141/720:ℝ)) :
    ∀ᵐ y ∂(volume:Measure ℝ),y∈extremizer → y∈S := by
  have H : ∀ᵐ x ∂(volume:Measure ℝ),Choices S x := ae_cover_in_E hm hS hsub he
  have H2 := ae_mul_preserve H (by norm_num : (1/2:ℝ)≠0)
  have H4 := ae_mul_preserve H (by norm_num : (1/4:ℝ)≠0)
  have H6 := ae_mul_preserve H (by norm_num : (1/6:ℝ)≠0)
  filter_upwards [H,H2,H4,H6,(volume:Measure ℝ).ae_ne 2] with y hy hy2 hy4 hy6 hne
  intro h
  obtain ⟨i,hi'⟩:=mem_iUnion.mp h
  fin_cases i
  · norm_num [lo,hi,Matrix.cons_val,Fin.succ,Set.mem_Ioo] at hi'
    have hi' : 27/16<y ∧ y<20/9 := by simpa using hi'
    by_cases hylt:y<2
    · have hx : y∈dualInterval 5 := by change 120/72<y ∧ y<144/72; constructor <;> linarith [hi'.1]
      have h' := force_multiplier hy 5 hx (fun n hn=>multiplier_high hi'.1 hylt hn)
      simpa using h'
    · have hygt:2<y:=lt_of_le_of_ne (not_lt.mp hylt) hne.symm
      have hx : (1/2:ℝ)*y∈dualInterval 0 := by change 72/72<(1/2:ℝ)*y ∧ (1/2:ℝ)*y<80/72;constructor <;> linarith [hi'.2]
      have h' := force_multiplier hy2 0 hx (fun n hn=>multiplier_low (by linarith) (by linarith [hi'.2]) hn)
      convert h' using 1; norm_num; ring
  · norm_num [lo,hi,Matrix.cons_val,Fin.succ,Set.mem_Ioo] at hi'
    have hi' : 5/2<y ∧ y<8/3 := by simpa using hi'
    have hx : (1/2:ℝ)*y∈dualInterval 3 := by change 90/72<(1/2:ℝ)*y ∧ (1/2:ℝ)*y<108/72;constructor <;> linarith [hi'.1,hi'.2]
    have h' := force_multiplier hy2 3 hx (fun n hn=>multiplier_midA (by linarith [hi'.1]) (by linarith [hi'.2]) hn)
    convert h' using 1; norm_num; ring
  · norm_num [lo,hi,Matrix.cons_val,Fin.succ,Set.mem_Ioo] at hi'
    have hi' : 27/10<y ∧ y<3 := by simpa using hi'
    have hx : (1/2:ℝ)*y∈dualInterval 3 := by change 90/72<(1/2:ℝ)*y ∧ (1/2:ℝ)*y<108/72;constructor <;> linarith [hi'.1,hi'.2]
    have h' := force_multiplier hy2 3 hx (fun n hn=>multiplier_midB (by linarith [hi'.1]) (by linarith [hi'.2]) hn)
    convert h' using 1; norm_num; ring
  · norm_num [lo,hi,Matrix.cons_val,Fin.succ,Set.mem_Ioo] at hi'
    have hi' : 9/2<y ∧ y<5 := by simpa using hi'
    have hx : (1/4:ℝ)*y∈dualInterval 2 := by change 81/72<(1/4:ℝ)*y ∧ (1/4:ℝ)*y<90/72;constructor <;> linarith [hi'.1,hi'.2]
    have h' := force_multiplier hy4 2 hx (fun n hn=>multiplier_J (by linarith [hi'.1]) (by linarith [hi'.2]) hn)
    convert h' using 1; norm_num; ring
  · norm_num [lo,hi,Matrix.cons_val,Fin.succ,Set.mem_Ioo] at hi'
    have hi' : 20/3<y ∧ y<27/4 := by simpa using hi'
    have hx : (1/6:ℝ)*y∈dualInterval 1 := by change 80/72<(1/6:ℝ)*y ∧ (1/6:ℝ)*y<81/72;constructor <;> linarith [hi'.1,hi'.2]
    have h' := force_multiplier hy6 1 hx (fun n hn=>multiplier_I (by linarith [hi'.1]) (by linarith [hi'.2]) hn)
    convert h' using 1; norm_num; ring
theorem extremizer_unique_ae {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:volume S=ENNReal.ofReal (1141/720:ℝ)) : S=ᵐ[(volume:Measure ℝ)]extremizer := by
  have H : extremizer≤ᵐ[(volume:Measure ℝ)]S := ae_forced_extremizer hm hS hsub he
  have hvol : volume (extremizer∩S)=volume extremizer := by
    apply measure_congr
    filter_upwards [H] with x hx
    exact propext ⟨fun h=>h.1,fun h=>⟨h,hx h⟩⟩
  have hfin : volume (extremizer∩S)≠∞ := by rw [hvol,extremizer_volume];exact ENNReal.ofReal_ne_top
  have hdiff : volume (S \ (extremizer∩S))=0 := by
    rw [measure_diff Set.inter_subset_right (extremizer_measurable.inter hm).nullMeasurableSet hfin,hvol,extremizer_volume,he,tsub_self]
  have H' := (ae_le_set.mpr hdiff : S≤ᵐ[(volume:Measure ℝ)]((extremizer∩S):Set ℝ))
  exact H'.trans (Set.inter_subset_left.eventuallyLE) |>.antisymm H
end Haight

#print axioms Haight.Choices
#print axioms Haight.choice_bound
#print axioms Haight.multiplier_low
#print axioms Haight.multiplier_I
#print axioms Haight.multiplier_J
#print axioms Haight.multiplier_midA
#print axioms Haight.multiplier_midB
#print axioms Haight.multiplier_high
#print axioms Haight.force_multiplier
#print axioms Haight.ae_forced_extremizer
#print axioms Haight.extremizer_unique_ae
