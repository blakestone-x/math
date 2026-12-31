import Lead.Thinning
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω I J : Type*} [MeasurableSpace Ω] [Fintype I] [Fintype J] [DecidableEq I]

theorem lower_bound (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : J → ℝ) (t c : ℝ≥0∞)
    (hz : ∀ j, Measurable (fun x => z x j)) (ht : ∀ j, μ {x | u j < z x j} ≤ t)
    (hc : c ≠ 0) (hca : c ≤ μ (upper z u)) :
    (Fintype.card I : ℝ≥0∞)*c*(1-((Fintype.card J : ℝ≥0∞)*t+c))^(Fintype.card I-1) ≤ iid (I:=I) μ (leader z) := by
  let r := c/μ (upper z u)
  let ν := coin r
  letI : IsProbabilityMeasure ν := coin_probability r (ratio_le _ _ hc hca (measure_ne_top μ _))
  let ρ := μ.prod ν
  let z' : Ω×Bool → J → ℝ := fun x => z x.1
  let A : Set (Ω×Bool) := upper z u ×ˢ {true}
  let C : Set (Ω×Bool) := (lower z u ×ˢ Set.univ) \ A
  have hA : MeasurableSet A := (measurable_upper z u hz).prod (measurableSet_singleton true)
  have hC : MeasurableSet C := ((measurable_lower z u hz).prod MeasurableSet.univ).diff hA
  have ha : ρ A = c := by
    rw [show ρ A = μ (upper z u) * ν {true} by exact Measure.prod_prod _ _]
    rw [show ν {true} = r by exact coin_true _]
    exact ratio_exact _ _ hc hca (measure_ne_top μ _)
  have hc' : 1-((Fintype.card J : ℝ≥0∞)*t+c) ≤ ρ C := by
    apply measure_real_lower_from_compl ρ C hC
    have hcomp : Cᶜ = A ∪ ((lower z u)ᶜ ×ˢ (Set.univ : Set Bool)) := by ext x; simp [C,Set.compl_diff]
    rw [hcomp]
    calc
      _ ≤ ρ A + ρ ((lower z u)ᶜ ×ˢ Set.univ) := measure_union_le _ _
      _ = c + μ (lower z u)ᶜ := by rw [ha]; change c + (μ.prod ν) ((lower z u)ᶜ ×ˢ Set.univ) = _; rw [Measure.prod_prod,measure_univ,mul_one]
      _ ≤ _ := by rw [add_comm]; gcongr; exact upper_bad_bound μ z u t ht
  have hd : Disjoint A C := Set.disjoint_left.mpr (fun x hx hxC => hxC.2 hx)
  have h1 : A ⊆ upper z' u := by intro x hx; exact hx.1
  have h2 : C ⊆ lower z' u := by intro x hx; exact hx.1.1
  have H := tagged_lower_bound (I:=I) ρ z' u A C hA hC hd h1 h2
  rw [ha] at H
  have hforget : iid (I:=I) ρ (leader z') = iid (I:=I) μ (leader z) := by
    have eq : leader (I:=I) z' = (fun x : I → Ω×Bool => fun i => (x i).1) ⁻¹' leader z := rfl
    rw [eq]; exact iid_forget (I:=I) μ ν _ (measurable_leader (I:=I) z hz)
  rw [hforget] at H
  exact le_trans (by gcongr) H

theorem measurable_extremes (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) : MeasurableSet (extremes (I:=I) z) := by
  have h : antileader (I:=I) z = leader (fun x j => -z x j) := by ext x; simp [antileader,leader]
  exact (measurable_leader z hz).inter (h ▸ measurable_leader (fun x j => -z x j) (fun j => (hz j).neg))

theorem both_bound (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (l u : J → ℝ) (t c₁ c₂ : ℝ≥0∞)
    (hz : ∀ j, Measurable (fun x => z x j)) (hlu : ∀ j, l j ≤ u j)
    (hu : ∀ j, μ {x | u j < z x j} ≤ t) (hl : ∀ j, μ {x | z x j < l j} ≤ t)
    (hdis : Disjoint (upper z u) (lower z l))
    (hc₁ : c₁ ≠ 0) (hc₂ : c₂ ≠ 0) (hc₁a : c₁ ≤ μ (upper z u)) (hc₂a : c₂ ≤ μ (lower z l)) :
    (((Fintype.card I)*(Fintype.card I-1) : ℕ) : ℝ≥0∞)*c₁*c₂*(1-((Fintype.card J : ℝ≥0∞)*t+(Fintype.card J : ℝ≥0∞)*t+c₁+c₂))^(Fintype.card I-2) ≤ iid (I:=I) μ (extremes z) := by
  let r₁ := c₁/μ (upper z u)
  let r₂ := c₂/μ (lower z l)
  let ν₁ := coin r₁
  let ν₂ := coin r₂
  letI : IsProbabilityMeasure ν₁ := coin_probability r₁ (ratio_le _ _ hc₁ hc₁a (measure_ne_top μ _))
  letI : IsProbabilityMeasure ν₂ := coin_probability r₂ (ratio_le _ _ hc₂ hc₂a (measure_ne_top μ _))
  let ν := ν₁.prod ν₂
  let ρ := μ.prod ν
  let z' : Ω×(Bool×Bool) → J → ℝ := fun x => z x.1
  let A : Set (Ω×(Bool×Bool)) := upper z u ×ˢ ({true} ×ˢ Set.univ)
  let B : Set (Ω×(Bool×Bool)) := lower z l ×ˢ (Set.univ ×ˢ {true})
  let C : Set (Ω×(Bool×Bool)) := ((upper z l ∩ lower z u) ×ˢ Set.univ) \ (A ∪ B)
  have hA : MeasurableSet A := (measurable_upper z u hz).prod ((measurableSet_singleton true).prod MeasurableSet.univ)
  have hB : MeasurableSet B := (measurable_lower z l hz).prod (MeasurableSet.univ.prod (measurableSet_singleton true))
  have hC : MeasurableSet C := (((measurable_upper z l hz).inter (measurable_lower z u hz)).prod MeasurableSet.univ).diff (hA.union hB)
  have ha : ρ A = c₁ := by
    rw [show ρ A = μ (upper z u)*ν₁ {true} by change (μ.prod (ν₁.prod ν₂)) (upper z u ×ˢ ({true} ×ˢ Set.univ)) = _; rw [Measure.prod_prod,Measure.prod_prod,measure_univ,mul_one]]
    rw [show ν₁ {true} = r₁ by exact coin_true _]
    exact ratio_exact _ _ hc₁ hc₁a (measure_ne_top μ _)
  have hb : ρ B = c₂ := by
    rw [show ρ B = μ (lower z l)*ν₂ {true} by change (μ.prod (ν₁.prod ν₂)) (lower z l ×ˢ (Set.univ ×ˢ {true})) = _; rw [Measure.prod_prod,Measure.prod_prod,measure_univ,one_mul]]
    rw [show ν₂ {true} = r₂ by exact coin_true _]
    exact ratio_exact _ _ hc₂ hc₂a (measure_ne_top μ _)
  have hc : 1-((Fintype.card J : ℝ≥0∞)*t+(Fintype.card J : ℝ≥0∞)*t+c₁+c₂) ≤ ρ C := by
    apply measure_real_lower_from_compl ρ C hC
    have he : Cᶜ = (A ∪ B) ∪ (((upper z l)ᶜ ∪ (lower z u)ᶜ) ×ˢ (Set.univ : Set (Bool×Bool))) := by
      classical
      ext x; simp [C,Set.compl_diff,not_and_or]; tauto
    rw [he]
    calc
      _ ≤ ρ (A∪B) + ρ (((upper z l)ᶜ ∪ (lower z u)ᶜ) ×ˢ Set.univ) := measure_union_le _ _
      _ ≤ (ρ A + ρ B) + μ ((upper z l)ᶜ ∪ (lower z u)ᶜ) := by
        rw [show ρ (((upper z l)ᶜ ∪ (lower z u)ᶜ) ×ˢ Set.univ) = μ ((upper z l)ᶜ ∪ (lower z u)ᶜ) by change (μ.prod ν) (((upper z l)ᶜ ∪ (lower z u)ᶜ) ×ˢ Set.univ) = _; rw [Measure.prod_prod,measure_univ,mul_one]]
        gcongr; exact measure_union_le _ _
      _ ≤ (c₁+c₂) + ((Fintype.card J : ℝ≥0∞)*t+(Fintype.card J : ℝ≥0∞)*t) := by
        rw [ha,hb]; gcongr
        exact le_trans (measure_union_le _ _) (add_le_add (lower_bad_bound μ z l t hl) (upper_bad_bound μ z u t hu))
      _ = _ := by ac_rfl
  have hab : Disjoint A B := Set.disjoint_left.mpr (fun x hxa hxb => Set.disjoint_left.mp hdis hxa.1 hxb.1)
  have hac : Disjoint A C := Set.disjoint_left.mpr (fun x hx hxC => hxC.2 (Or.inl hx))
  have hbc : Disjoint B C := Set.disjoint_left.mpr (fun x hx hxC => hxC.2 (Or.inr hx))
  have H := tagged_extremes_bound (I:=I) ρ z' l u A B C hA hB hC hab hac hbc hlu (fun _ x => x.1) (fun _ x => x.1) (fun _ x => x.1.1.1) (fun _ x => x.1.1.2)
  rw [ha,hb] at H
  have hforget : iid (I:=I) ρ (extremes z') = iid (I:=I) μ (extremes z) := by
    have eq : extremes (I:=I) z' = (fun x : I → Ω×(Bool×Bool) => fun i => (x i).1) ⁻¹' extremes z := rfl
    rw [eq]; exact iid_forget (I:=I) μ ν _ (measurable_extremes (I:=I) z hz)
  rw [hforget] at H
  exact le_trans (by gcongr) H

end Lead

#print axioms Lead.lower_bound
#print axioms Lead.measurable_extremes
#print axioms Lead.both_bound
