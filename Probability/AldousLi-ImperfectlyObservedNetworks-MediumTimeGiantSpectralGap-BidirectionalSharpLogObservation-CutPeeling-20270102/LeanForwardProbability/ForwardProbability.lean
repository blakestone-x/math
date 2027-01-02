import LargeCutProbability
noncomputable section
namespace AldousLi
open MeasureTheory ProbabilityTheory
open Finset
open scoped NNReal BigOperators
variable {Ω V : Type*} [MeasurableSpace Ω] [Fintype V] [LinearOrder V]

theorem gap_degree_upper (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (hsym : ∀ a b,w a b=w b a)
    (D g : ℝ) (hdeg : ∀ a,degree w Finset.univ a≤D) (hn : 2≤Fintype.card V)
    (hgap : GapAtLeast w Finset.univ g) :
    g≤2*D := by
  classical
  have hn' : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨a⟩ := hn'
  have hA : ({a}:Finset V)⊆Finset.univ := Finset.subset_univ _
  have hb : 0<((Finset.univ : Finset V)\{a}).card := by
    rw [Finset.card_sdiff_of_subset hA]
    simp
    omega
  have hh := gap_cut_lower w hsym Finset.univ {a} g hA (by simp) hb hgap
  have hcut := cut_le_degree_sum w hw ({a}:Finset V)
  change cut w {a} (Finset.univ\{a})≤_ at hcut
  simp only [Finset.card_singleton,Finset.card_univ,Nat.cast_one] at hh
  simp at hcut
  have hd := hdeg a
  have hsize : ((Finset.univ : Finset V)\{a}).card=Fintype.card V-1 := by rw [Finset.card_sdiff_of_subset hA]; simp
  have hhalf : (Fintype.card V:ℝ)≤2*((Finset.univ : Finset V)\{a}).card := by
    exact_mod_cast (show Fintype.card V≤2*((Finset.univ : Finset V)\{a}).card by omega)
  have hpos : 0<(((Finset.univ : Finset V)\{a}).card:ℝ) := by exact_mod_cast hb
  have hd0 : 0≤D := (Finset.sum_nonneg (fun b _=>hw a b)).trans hd
  by_contra! hbad
  nlinarith [mul_lt_mul_of_pos_right hbad hpos,mul_le_mul_of_nonneg_left hhalf hd0,
    mul_le_mul_of_nonneg_right (hcut.trans hd) (show 0≤(Fintype.card V:ℝ) by positivity)]

theorem forward_probability (μ : Measure Ω) (N : Edge V→Ω→ℕ) (rate : Edge V→ℝ≥0)
    (t : ℝ≥0) (ht : 0<t) (hind : iIndepFun N μ)
    (hN : ∀ e,AEMeasurable (N e) μ) (hlaw : ∀ e,μ.map (N e)=poissonMeasure (t*rate e))
    (g D : ℝ) (hg : 0<g) (r : ℕ) (hr : 0<r) (hrn : 4*r≤Fintype.card V)
    (hobs : 32*Real.log (Real.exp 1*(Fintype.card V:ℝ)/r)≤(t:ℝ)*g)
    (hgap : GapAtLeast (trueWeight rate) Finset.univ g)
    (hdeg : ∀ a,degree (trueWeight rate) Finset.univ a≤D) :
    μ.real {ω | ¬∃ W : Finset V,Fintype.card V-r+1≤W.card ∧
      Expands (observedWeight N t ω) W (g/64) ∧
      (∀ a∈W,degree (observedWeight N t ω) W a≤6*D) ∧
      GapAtLeast (observedWeight N t ω) W (g^2/(49152*D))}≤
        3*Real.exp (-(t:ℝ)*g*r/256) := by
  classical
  haveI := hind.isProbabilityMeasure
  have hG := gap_degree_upper (trueWeight rate) (edgeLift_nonneg _ (fun e=>NNReal.coe_nonneg _))
    (edgeLift_symm _) D g hdeg (by omega) hgap
  have hD : 0<D := by linarith
  let L := trimThreshold (Fintype.card V) r t g D
  have hL := threshold_at_least_half (Fintype.card V) r t g D (by exact_mod_cast ht) hg.le hG
  have hcap := threshold_cap (Fintype.card V) r t g D
    (by exact_mod_cast (show 0<Fintype.card V by omega)) (by exact_mod_cast hr)
    (by exact_mod_cast ht) hg hG (by exact_mod_cast hrn) hobs
  let B1 := {ω | ¬LargeCuts (observedWeight N t ω) r g}
  let B2 := {ω | g*(r:ℝ)/64<excess (observedWeight N t ω) L}
  have hsubset : {ω | ¬∃ W : Finset V,Fintype.card V-r+1≤W.card ∧
      Expands (observedWeight N t ω) W (g/64) ∧
      (∀ a∈W,degree (observedWeight N t ω) W a≤6*D) ∧
      GapAtLeast (observedWeight N t ω) W (g^2/(49152*D))}⊆B1∪B2 := by
    intro ω hω
    by_contra h
    have h1 : LargeCuts (observedWeight N t ω) r g := by
      by_contra hh; exact h (Or.inl hh)
    have h2 : excess (observedWeight N t ω) L≤g*(r:ℝ)/64 := by
      by_contra! hh; exact h (Or.inr hh)
    exact hω (forward_spectral_deterministic _ (edgeLift_nonneg _ (fun e=>by positivity)) (edgeLift_symm _)
      g L D hg hL hD hcap r hr hrn h1 h2)
  have h1 := large_cut_failure_probability μ N rate t ht hind hN hlaw g hg r hr hrn hobs hgap
  have h2 := excess_tail μ N rate t ht hind hN hlaw D g hg hdeg r hr (by omega)
  calc
    _ ≤ μ.real (B1∪B2) := measureReal_mono hsubset
    _ ≤ μ.real B1+μ.real B2 := measureReal_union_le _ _
    _ ≤ 2*Real.exp (-(t:ℝ)*g*r/32)+Real.exp (-(t:ℝ)*g*r/256) := add_le_add h1 h2
    _ ≤ _ := by
      have hm : Real.exp (-(t:ℝ)*g*r/32)≤Real.exp (-(t:ℝ)*g*r/256) := by
        apply Real.exp_le_exp.mpr
        have hh : 0≤(t:ℝ)*g*(r:ℝ) := by positivity
        linarith
      linarith

end AldousLi

#print axioms AldousLi.gap_degree_upper
#print axioms AldousLi.forward_probability
