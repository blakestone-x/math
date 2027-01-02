import ReverseProbability
noncomputable section
namespace AldousLi
open MeasureTheory ProbabilityTheory
open scoped NNReal BigOperators
open Finset
variable {Ω V : Type*} [MeasurableSpace Ω] [Fintype V] [LinearOrder V]

theorem reverse_probability_spectral (μ : Measure Ω) (N : Edge V→Ω→ℕ) (rate : Edge V→ℝ≥0)
    (t : ℝ≥0) (ht : 0<t) (hind : iIndepFun N μ)
    (hN : ∀ e,AEMeasurable (N e) μ)
    (hlaw : ∀ e,μ.map (N e)=poissonMeasure (t*rate e))
    (D : ℝ) (hD : 0<D) (hdeg : ∀ a,degree (trueWeight rate) Finset.univ a≤D)
    (s R : ℕ) (g : ℝ) (hg : 0≤g) (hRpos : 0<R)
    (hs : 2*s≤R) (hR : 3*R≤Fintype.card V)
    (hn : ¬∃ W : Finset V,Fintype.card V-R+1≤W.card ∧ GapAtLeast (trueWeight rate) W (g^2/(2048*D))) :
    μ.real {ω | ∃ U : Finset V,Fintype.card V≤U.card+s ∧ GapAtLeast (observedWeight N t ω) U g} ≤
      Real.exp (-(t:ℝ)*g*R/16) := by
  apply reverse_probability μ N rate t ht hind hN hlaw s R g hg hRpos hs hR
  rintro ⟨W,hW,he⟩
  apply hn
  have hh := cheeger_lower (trueWeight rate)
    (edgeLift_nonneg _ (fun e=>NNReal.coe_nonneg _)) (edgeLift_symm _) W (g/32) D
    (by positivity) hD (fun a ha=>(degree_mono _ (edgeLift_nonneg _ (fun e=>NNReal.coe_nonneg _))
      (Finset.subset_univ _) a).trans (hdeg a)) he
  have heq : (g/32)^2/(2*D)=g^2/(2048*D) := by ring
  rw [heq] at hh
  exact ⟨W,hW,hh⟩

end AldousLi

#print axioms AldousLi.reverse_probability_spectral
