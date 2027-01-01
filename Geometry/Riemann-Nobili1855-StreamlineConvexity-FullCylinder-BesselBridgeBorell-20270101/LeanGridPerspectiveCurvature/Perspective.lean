import Grid
import Mathlib.MeasureTheory.Constructions.BorelSpace.Order
import Mathlib.Analysis.Normed.Lp.MeasurableSpace
import Mathlib.MeasureTheory.Constructions.Pi
open Set MeasureTheory
namespace Nobili
noncomputable section
theorem grid_event_measurable {ι κ : Type*} [Countable ι] [Countable κ] (c : Option ℝ)
    (β α : ℝ) (last : ι) (offset : κ → Four) (x : Point) :
    MeasurableSet (gridEvent c β α last offset x) := by
  have hv (i : ι) (h : ℝ) : MeasurableSet {y : Grid ι κ | |x.2+x.1*y.1 i|<h} := by
    apply measurableSet_lt _ measurable_const
    have hf : Measurable (fun y : Grid ι κ => x.2+x.1*y.1 i) := measurable_const.add (measurable_const.mul ((measurable_pi_apply i).comp measurable_fst))
    simpa only [Real.norm_eq_abs] using hf.norm
  have hr (j : κ) (h : ℝ) : MeasurableSet {y : Grid ι κ | ‖x.1 • (offset j+y.2 j)‖<h} := by
    apply measurableSet_lt _ measurable_const
    exact (measurable_const.smul (measurable_const.add ((measurable_pi_apply j).comp measurable_snd))).norm
  cases c with
  | none =>
    have he : gridEvent none β α last offset x =
      (⋂ i, {y | |x.2+x.1*y.1 i|<β}) ∩ {y | |x.2+x.1*y.1 last|<α} := by ext; simp [gridEvent]
    rw [he]
    exact (MeasurableSet.iInter (fun i => hv i β)).inter (hv last α)
  | some C =>
    have he : gridEvent (some C) β α last offset x =
      ((⋂ i, {y | |x.2+x.1*y.1 i|<β}) ∩ {y | |x.2+x.1*y.1 last|<α}) ∩
      (⋂ j, {y | ‖x.1 • (offset j+y.2 j)‖<C}) := by ext; simp [gridEvent,and_assoc]
    rw [he]
    exact ((MeasurableSet.iInter (fun i => hv i β)).inter (hv last α)).inter (MeasurableSet.iInter (fun j => hr j C))
def inverseSqrtBBL {E : Type*} [MeasurableSpace E] [Add E] [SMul ℝ E] (μ : Measure E) : Prop :=
    ∀ A B C : Set E, MeasurableSet A → MeasurableSet B → MeasurableSet C →
      0 < μ.real A → 0 < μ.real B → 0 < μ.real C →
      ∀ η θ : ℝ, 0≤η → 0≤θ → η+θ=1 →
      (∀ u∈A,∀ v∈B,η • u+θ • v∈C) →
      (Real.sqrt (μ.real C))⁻¹ ≤ η*(Real.sqrt (μ.real A))⁻¹+θ*(Real.sqrt (μ.real B))⁻¹
theorem inverseSqrtBBL_from_measure_form {E : Type*} [MeasurableSpace E]
    [AddCommGroup E] [Module ℝ E] (μ : Measure E) [IsFiniteMeasure μ]
    (hBBL : ∀ A B C : Set E, MeasurableSet A → MeasurableSet B → MeasurableSet C →
      0 < μ.real A → 0 < μ.real B → 0 < μ.real C →
      ∀ η θ : ℝ, 0<η → 0<θ → η+θ=1 →
      (∀ u∈A,∀ v∈B,η • u+θ • v∈C) →
      (η*(Real.sqrt (μ.real A))⁻¹+θ*(Real.sqrt (μ.real B))⁻¹)⁻¹^2 ≤ μ.real C) :
    inverseSqrtBBL μ := by
  intro A B C hA hB hC ha hb hc η θ hη hθ hsum hsub
  have hAn : A.Nonempty := by
    by_contra! h
    rw [h] at ha
    simp at ha
  have hBn : B.Nonempty := by
    by_contra! h
    rw [h] at hb
    simp at hb
  rcases lt_or_eq_of_le hη with he|he
  · rcases lt_or_eq_of_le hθ with ht|ht
    · have h := hBBL A B C hA hB hC ha hb hc η θ he ht hsum hsub
      let R := η*(Real.sqrt (μ.real A))⁻¹+θ*(Real.sqrt (μ.real B))⁻¹
      have hR : 0<R := add_pos (mul_pos he (inv_pos.mpr (Real.sqrt_pos.2 ha))) (mul_pos ht (inv_pos.mpr (Real.sqrt_pos.2 hb)))
      have hh : R⁻¹≤Real.sqrt (μ.real C) := by
        have hh := Real.sqrt_le_sqrt h
        rw [Real.sqrt_sq (inv_nonneg.mpr hR.le)] at hh
        exact hh
      have hh' := inv_anti₀ (inv_pos.mpr hR) hh
      simpa [R] using hh'
    · subst θ
      have hη1 : η=1 := by linarith
      obtain ⟨v,hv⟩:=hBn
      have hAC : A⊆C := by
        intro u hu
        simpa [hη1] using hsub u hu v hv
      have hh := inv_anti₀ (Real.sqrt_pos.2 ha) (Real.sqrt_le_sqrt (measureReal_mono (μ:=μ) hAC))
      simpa [hη1] using hh
  · subst η
    have hθ1 : θ=1 := by linarith
    obtain ⟨u,hu⟩:=hAn
    have hBC : B⊆C := by
      intro v hv
      simpa [hθ1] using hsub u hu v hv
    have hh := inv_anti₀ (Real.sqrt_pos.2 hb) (Real.sqrt_le_sqrt (measureReal_mono (μ:=μ) hBC))
    simpa [hθ1] using hh
def gridMass {ι κ : Type*} (μ : Measure (Grid ι κ)) (c : Option ℝ) (β α : ℝ)
    (last : ι) (offset : κ → Four) (x : Point) : ℝ :=
    μ.real (gridEvent c β α last offset x)
def fluxPerspective (w : Point → ℝ) (x : Point) : ℝ := x.1/Real.sqrt (w x)
theorem grid_BBL_flux_convex {ι κ : Type*} [Countable ι] [Countable κ]
    (μ : Measure (Grid ι κ)) (c : Option ℝ) (β α : ℝ) (last : ι) (offset : κ → Four)
    (hBBL : inverseSqrtBBL μ) (hpos : ∀ x∈cylinder c β,0 < gridMass μ c β α last offset x) :
    ConvexOn ℝ (cylinder c β) (fluxPerspective (gridMass μ c β α last offset)) := by
  refine ⟨cylinder_convex c β,?_⟩
  intro x hx y hy a b ha hb hab
  let z := a • x+b • y
  have hz : z ∈ cylinder c β := (cylinder_convex c β) hx hy ha hb hab
  let R := a*x.1+b*y.1
  let η := a*x.1/R
  let θ := b*y.1/R
  have hW := perspective_weights x.1 y.1 a b hx.1 hy.1 ha hb hab
  dsimp at hW
  have h := hBBL (gridEvent c β α last offset x) (gridEvent c β α last offset y)
    (gridEvent c β α last offset z)
    (grid_event_measurable c β α last offset x) (grid_event_measurable c β α last offset y)
    (grid_event_measurable c β α last offset z) (hpos x hx) (hpos y hy) (hpos z hz)
    η θ hW.2.1 hW.2.2.1 hW.2.2.2.1
    (fun u hu v hv => grid_perspective_inclusion c β α last offset x y hx hy a b ha hb hab u v hu hv)
  have h' := mul_le_mul_of_nonneg_left h hW.1.le
  change R * (Real.sqrt (μ.real (gridEvent c β α last offset z)))⁻¹ ≤
    R*(η*(Real.sqrt (μ.real (gridEvent c β α last offset x)))⁻¹+θ*(Real.sqrt (μ.real (gridEvent c β α last offset y)))⁻¹) at h'
  rw [mul_add,←mul_assoc,←mul_assoc,hW.2.2.2.2.1,hW.2.2.2.2.2] at h'
  simpa only [fluxPerspective,gridMass,div_eq_mul_inv,smul_eq_mul,mul_assoc] using h'
theorem perspective_pointwise_limit (D : Set Point) (hD : Convex ℝ D) (w : ℕ → Point → ℝ) (f : Point → ℝ)
    (hc : ∀ n, ConvexOn ℝ D (fluxPerspective (w n)))
    (hp : ∀ x∈D,0 < f x)
    (hlim : ∀ x∈D, Filter.Tendsto (fun n => w n x) Filter.atTop (nhds (f x))) :
    ConvexOn ℝ D (fluxPerspective f) := by
  refine ⟨hD,?_⟩
  intro x hx y hy a b ha hb hab
  let z := a • x+b • y
  have hz : z∈D := hD hx hy ha hb hab
  have hpt : ∀ p∈D, Filter.Tendsto (fun n => fluxPerspective (w n) p) Filter.atTop (nhds (fluxPerspective f p)) := by
    intro p hp'
    exact tendsto_const_nhds.div ((Real.continuous_sqrt.tendsto _).comp (hlim p hp')) (Real.sqrt_ne_zero'.2 (hp p hp'))
  exact le_of_tendsto_of_tendsto (hpt z hz) ((tendsto_const_nhds.mul (hpt x hx)).add (tendsto_const_nhds.mul (hpt y hy)))
    (Filter.Eventually.of_forall (fun n => (hc n).2 hx hy ha hb hab))
theorem positive_superlevels_convex (D : Set Point) (w : Point → ℝ)
    (hr : ∀ x∈D,0<x.1) (hw : ∀ x∈D,0<w x)
    (hF : ConvexOn ℝ D (fluxPerspective w)) (γ : ℝ) (hγ : 0<γ) :
    Convex ℝ {x : Point | x∈D ∧ γ<w x} := by
  have he : ∀ x∈D, γ<w x ↔ fluxPerspective w x < x.1/Real.sqrt γ := by
    intro x hx
    have h1 := Real.sqrt_pos.2 (hw x hx)
    have h2 := Real.sqrt_pos.2 hγ
    unfold fluxPerspective
    rw [div_lt_div_iff₀ h1 h2]
    constructor
    · intro h
      exact mul_lt_mul_of_pos_left (Real.sqrt_lt_sqrt hγ.le h) (hr x hx)
    · intro h
      have h' := lt_of_mul_lt_mul_left h (hr x hx).le
      exact (Real.sqrt_lt_sqrt_iff hγ.le).mp h'
  intro x hx y hy a b ha hb hab
  have hz := hF.1 hx.1 hy.1 ha hb hab
  refine ⟨hz,(he _ hz).mpr ?_⟩
  have hx' := (he _ hx.1).mp hx.2
  have hy' := (he _ hy.1).mp hy.2
  have h := hF.2 hx.1 hy.1 ha hb hab
  change fluxPerspective w (a • x+b • y) ≤ a*fluxPerspective w x+b*fluxPerspective w y at h
  have hlt : a*fluxPerspective w x+b*fluxPerspective w y < a*(x.1/Real.sqrt γ)+b*(y.1/Real.sqrt γ) := by
    rcases lt_or_eq_of_le ha with H|H
    · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hx' H) (mul_le_mul_of_nonneg_left hy'.le hb)
    · subst a
      have : b=1 := by linarith
      simpa [this] using hy'
  apply h.trans_lt (hlt.trans_le ?_)
  change a*(x.1/Real.sqrt γ)+b*(y.1/Real.sqrt γ)≤(a*x.1+b*y.1)/Real.sqrt γ
  rw [add_div,mul_div_assoc,mul_div_assoc]
end
end Nobili

#print axioms Nobili.grid_event_measurable
#print axioms Nobili.inverseSqrtBBL
#print axioms Nobili.inverseSqrtBBL_from_measure_form
#print axioms Nobili.gridMass
#print axioms Nobili.fluxPerspective
#print axioms Nobili.grid_BBL_flux_convex
#print axioms Nobili.perspective_pointwise_limit
#print axioms Nobili.positive_superlevels_convex
