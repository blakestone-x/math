import Lead.Independent
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J I : Type*} [Fintype J] [DecidableEq J] [Fintype I] [DecidableEq I]

theorem joint_tail_measure (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (i j : J) (hij : i≠j) (a b : ℝ) :
    productLaw ν {x | a<x i ∧ b<x j} = ν i (Ioi a)*ν j (Ioi b) := by
  let S : Finset J := {i,j}
  let f : J→Set ℝ := fun k => if k=i then Ioi a else Ioi b
  have he : {x : J→ℝ | a<x i ∧ b<x j} = (↑S : Set J).pi f := by
    ext x
    constructor
    · intro hx k hk
      have hh : k=i ∨ k=j := by simpa [S] using hk
      rcases hh with rfl|rfl
      · simpa [f] using hx.1
      · simpa [f,Ne.symm hij] using hx.2
    · intro hx
      exact ⟨by simpa [f] using hx i (by simp [S]),by simpa [f,Ne.symm hij] using hx j (by simp [S])⟩
  rw [he,productLaw,Measure.pi_pi_finset]
  simp [S,f,hij,Ne.symm hij]

theorem two_tail_cover (i j : J) (a b : ℝ) : leader (I:=I) (vector (J:=J)) ⊆
    {x | ∀ k:I, x k i≤a} ∪ {x | ∀ k:I, x k j≤b} ∪ ⋃ k:I, {x | a < x k i ∧ b < x k j} := by
  intro x hx
  obtain ⟨k,hk⟩ := hx
  by_cases hi : ∀ l:I, x l i≤a
  · exact Or.inl (Or.inl hi)
  by_cases hj : ∀ l:I, x l j≤b
  · exact Or.inl (Or.inr hj)
  push Not at hi hj
  obtain ⟨l,hl⟩ := hi
  obtain ⟨m,hm⟩ := hj
  exact Or.inr (mem_iUnion.mpr ⟨k,lt_of_lt_of_le hl (hk l i),lt_of_lt_of_le hm (hk m j)⟩)

theorem product_tail_bound (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (i j : J) (hij : i≠j) (a b : ℝ) :
    (iid (I:=I) (productLaw ν)).real (leader vector) ≤
      (1-(ν i).real (Ioi a))^Fintype.card I+(1-(ν j).real (Ioi b))^Fintype.card I+
        (Fintype.card I : ℝ)*(ν i).real (Ioi a)*(ν j).real (Ioi b) := by
  let μ := productLaw ν
  have H₁ : iid (I:=I) μ {x | ∀ k:I, x k i≤a} = ν i (Iic a)^Fintype.card I := by
    rw [show {x : I→(J→ℝ) | ∀ k:I, x k i≤a} = {x | ∀ k:I, x k ∈ {y | y i∈Iic a}} by rfl,all_measure,coordinate_measure ν i _ measurableSet_Iic]
  have H₂ : iid (I:=I) μ {x | ∀ k:I, x k j≤b} = ν j (Iic b)^Fintype.card I := by
    rw [show {x : I→(J→ℝ) | ∀ k:I, x k j≤b} = {x | ∀ k:I, x k ∈ {y | y j∈Iic b}} by rfl,all_measure,coordinate_measure ν j _ measurableSet_Iic]
  have H₃ : iid (I:=I) μ (⋃ k:I, {x | a<x k i ∧ b<x k j}) ≤ (Fintype.card I : ℝ≥0∞)*ν i (Ioi a)*ν j (Ioi b) := by
    calc
      _ ≤ ∑ k:I, iid μ {x | a<x k i ∧ b<x k j} := by simpa [tsum_fintype] using measure_iUnion_le (μ:=iid (I:=I) μ) (fun k:I => {x | a<x k i ∧ b<x k j})
      _ = _ := by
        have he (k : I) : iid μ {x : I→(J→ℝ) | a<x k i ∧ b<x k j} = ν i (Ioi a)*ν j (Ioi b) := by
          exact (single_measure μ {x | a<x i ∧ b<x j} k).trans (joint_tail_measure ν i j hij a b)
        simp [he,nsmul_eq_mul,mul_assoc]
  have H : iid (I:=I) μ (leader vector) ≤ ν i (Iic a)^Fintype.card I+ν j (Iic b)^Fintype.card I+(Fintype.card I : ℝ≥0∞)*ν i (Ioi a)*ν j (Ioi b) := by
    calc
      _ ≤ iid μ ({x | ∀ k:I, x k i≤a} ∪ {x | ∀ k:I, x k j≤b} ∪ ⋃ k:I, {x | a<x k i ∧ b<x k j}) := measure_mono (two_tail_cover i j a b)
      _ ≤ iid μ ({x | ∀ k:I, x k i≤a} ∪ {x | ∀ k:I, x k j≤b}) + iid μ (⋃ k:I, {x | a<x k i ∧ b<x k j}) := measure_union_le _ _
      _ ≤ _ := by rw [←H₁,←H₂]; exact add_le_add (measure_union_le _ _) H₃
  have hf₁ := ENNReal.pow_ne_top (n:=Fintype.card I) (measure_ne_top (ν i) (Iic a))
  have hf₂ := ENNReal.pow_ne_top (n:=Fintype.card I) (measure_ne_top (ν j) (Iic b))
  have hf₃ := ENNReal.mul_ne_top (ENNReal.mul_ne_top (by simp : (Fintype.card I : ℝ≥0∞) ≠ ⊤) (measure_ne_top (ν i) (Ioi a))) (measure_ne_top (ν j) (Ioi b))
  have H' := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨ENNReal.add_ne_top.mpr ⟨hf₁,hf₂⟩,hf₃⟩) H
  rw [ENNReal.toReal_add (ENNReal.add_ne_top.mpr ⟨hf₁,hf₂⟩) hf₃,ENNReal.toReal_add hf₁ hf₂] at H'
  have hc₁ : (ν i).real (Iic a) = 1-(ν i).real (Ioi a) := by simpa using measureReal_compl (μ:=ν i) (s:=Ioi a) measurableSet_Ioi
  have hc₂ : (ν j).real (Iic b) = 1-(ν j).real (Ioi b) := by simpa using measureReal_compl (μ:=ν j) (s:=Ioi b) measurableSet_Ioi
  simpa [measureReal_def,ENNReal.toReal_pow,ENNReal.toReal_mul,← measureReal_def,hc₁,hc₂] using H'

theorem one_sub_pow_exp (r : ℝ) (n : ℕ) (hr : r≤1) (hn : 0<(n:ℝ)) : (1-r)^n ≤ Real.exp (-(n:ℝ)*r) := by
  have H : (n:ℝ)*r≤n := mul_le_of_le_one_right hn.le hr
  have h := Real.one_sub_div_pow_le_exp_neg (n:=n) H
  rw [show (n:ℝ)*r/n=r by field_simp] at h
  simpa [neg_mul] using h

theorem topAtomic_necessary (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (hL : leaderProperty (productLaw ν) vector) :
    ∀ i j, ¬topAtomic (ν i) → ¬topAtomic (ν j) → i=j := by
  intro i j hi hj
  by_contra hij
  obtain ⟨ε,hε,N,hN⟩ := hL
  obtain ⟨C,hC,hsmall⟩ := exp_small_constant 1 (ε/4) (by norm_num) (by positivity)
  have hsmall' : Real.exp (-C) < ε/8 := by linarith
  let q₀ := min 1 (ε/(4*(C+1)))
  have hq₀ : 0<q₀ := by dsimp [q₀]; positivity
  obtain ⟨b,hb,hb'⟩ := strict_tail_small (ν j) hj (ENNReal.ofReal q₀) (by simpa using hq₀)
  let q := (ν j).real (Ioi b)
  have hq : 0<q := ENNReal.toReal_pos (ne_of_gt hb) (measure_ne_top _ _)
  have hqsmall : q<q₀ := by
    have H := ENNReal.toReal_strict_mono ENNReal.ofReal_ne_top hb'
    simpa [q,measureReal_def,ENNReal.toReal_ofReal hq₀.le] using H
  let r₀ := min 1 (min q (C/(N+1)))
  have hr₀ : 0<r₀ := by dsimp [r₀]; positivity
  obtain ⟨a,ha,ha'⟩ := strict_tail_small (ν i) hi (ENNReal.ofReal r₀) (by simpa using hr₀)
  let r := (ν i).real (Ioi a)
  have hr : 0<r := ENNReal.toReal_pos (ne_of_gt ha) (measure_ne_top _ _)
  have hrsmall : r<r₀ := by
    have H := ENNReal.toReal_strict_mono ENNReal.ofReal_ne_top ha'
    simpa [r,measureReal_def,ENNReal.toReal_ofReal hr₀.le] using H
  have hr1 : r≤1 := le_of_lt (lt_of_lt_of_le hrsmall (min_le_left _ _))
  have hq1 : q≤1 := le_of_lt (lt_of_lt_of_le hqsmall (min_le_left _ _))
  have hrq : r≤q := le_of_lt (lt_of_lt_of_le hrsmall (le_trans (min_le_right _ _) (min_le_left _ _)))
  have hrN : r<C/(N+1) := lt_of_lt_of_le hrsmall (le_trans (min_le_right _ _) (min_le_right _ _))
  let n := ⌈C/r⌉₊
  have hnC : C/r≤(n:ℝ) := Nat.le_ceil _
  have hn : N≤n := by
    have H : (N:ℝ)+1<C/r := (lt_div_iff₀ hr).mpr (by
      have hh := (lt_div_iff₀ (show 0<(N:ℝ)+1 by positivity)).mp hrN
      nlinarith)
    exact_mod_cast (show (N:ℝ)≤n by linarith)
  have hn0 : 0<(n:ℝ) := lt_of_lt_of_le (div_pos hC hr) hnC
  have hnr : C≤(n:ℝ)*r := (div_le_iff₀ hr).mp hnC
  have hnq : C≤(n:ℝ)*q := le_trans hnr (mul_le_mul_of_nonneg_left hrq hn0.le)
  have hnupper : (n:ℝ)*r≤C+1 := by
    have H : (n:ℝ)<C/r+1 := Nat.ceil_lt_add_one (by positivity)
    have HH := mul_lt_mul_of_pos_right H hr
    rw [add_mul,div_mul_cancel₀ _ hr.ne',one_mul] at HH
    linarith
  have H₁ : (1-r)^n≤Real.exp (-C) := le_trans (one_sub_pow_exp r n hr1 hn0) (Real.exp_le_exp.mpr (by linarith))
  have H₂ : (1-q)^n≤Real.exp (-C) := le_trans (one_sub_pow_exp q n hq1 hn0) (Real.exp_le_exp.mpr (by linarith))
  have H₃ : (n:ℝ)*r*q < ε/4 := by
    have hh : q<ε/(4*(C+1)) := lt_of_lt_of_le hqsmall (min_le_right _ _)
    have hq' := (lt_div_iff₀ (show 0<4*(C+1) by positivity)).mp hh
    have H := mul_le_mul_of_nonneg_right hnupper hq.le
    nlinarith
  have H := product_tail_bound (I:=Fin n) ν i j hij a b
  simp only [Fintype.card_fin] at H
  change leaderProb (productLaw ν) vector n ≤ (1-r)^n+(1-q)^n+(n:ℝ)*r*q at H
  have HH := hN n hn
  linarith

theorem independent_leader_iff (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] :
    leaderProperty (productLaw ν) vector ↔ (∀ i j, ¬topAtomic (ν i) → ¬topAtomic (ν j) → i=j) :=
  ⟨topAtomic_necessary ν,topAtomic_sufficient ν⟩

end Lead

#print axioms Lead.joint_tail_measure
#print axioms Lead.two_tail_cover
#print axioms Lead.product_tail_bound
#print axioms Lead.one_sub_pow_exp
#print axioms Lead.topAtomic_necessary
#print axioms Lead.independent_leader_iff
