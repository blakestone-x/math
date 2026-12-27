import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic

open MeasureTheory Set Filter
open scoped ENNReal Topology
namespace ClockInverse

def Plateau (f : ℝ → ℝ) (t : ℝ) : Prop :=
  ∃ x y : ℝ, x < y ∧ f x = t ∧ f y = t

theorem plateau_rat (f : ℝ → ℝ) (hf : Monotone f) (t : ℝ) :
    Plateau f t ↔ ∃ p q : ℚ, p < q ∧ f p = t ∧ f q = t := by
  constructor
  · rintro ⟨x,y,hxy,hx,hy⟩
    obtain ⟨p,hxp,hpy⟩ := exists_rat_btwn hxy
    obtain ⟨q,hpq,hqy⟩ := exists_rat_btwn hpy
    refine ⟨p,q,by exact_mod_cast hpq,?_,?_⟩
    · exact le_antisymm (hy ▸ hf hpy.le) (hx ▸ hf hxp.le)
    · exact le_antisymm (hy ▸ hf hqy.le) (hx ▸ hf (hxp.trans hpq).le)
  · rintro ⟨p,q,hpq,hp,hq⟩
    exact ⟨p,q,by exact_mod_cast hpq,hp,hq⟩

theorem plateau_countable (f : ℝ → ℝ) (hf : Monotone f) :
    {t | Plateau f t}.Countable := by
  apply (Set.countable_range (fun q : ℚ => f q)).mono
  intro t ht
  obtain ⟨p,q,hpq,hp,hq⟩ := (plateau_rat f hf t).mp ht
  exact ⟨p,hp⟩

variable {Ω : Type*} [MeasurableSpace Ω]

def plateauPairs (F : Ω → ℝ → ℝ) : Set (Ω × ℝ) := {p | Plateau (F p.1) p.2}

theorem measurable_plateauPairs (F : Ω → ℝ → ℝ) (hM : ∀ ω, Monotone (F ω))
    (hF : ∀ q : ℚ, Measurable (fun ω => F ω q)) : MeasurableSet (plateauPairs F) := by
  have hs : plateauPairs F = ⋃ p : ℚ, ⋃ q : ℚ,
      {z : Ω × ℝ | p < q} ∩ {z | F z.1 p = z.2} ∩ {z | F z.1 q = z.2} := by
    ext z
    simp only [plateauPairs,Set.mem_setOf_eq,Set.mem_iUnion,Set.mem_inter_iff]
    rw [plateau_rat _ (hM _)]
    simp [and_assoc]
  rw [hs]
  apply MeasurableSet.iUnion
  intro p
  apply MeasurableSet.iUnion
  intro q
  have h1 : MeasurableSet {z : Ω × ℝ | p < q} := by
    by_cases h : p < q <;> simp [h]
  exact (h1.inter (measurableSet_eq_fun ((hF p).comp measurable_fst) measurable_snd)).inter
    (measurableSet_eq_fun ((hF q).comp measurable_fst) measurable_snd)

theorem almost_every_level (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : Ω → ℝ → ℝ) (hM : ∀ ω, Monotone (F ω))
    (hF : ∀ q : ℚ, Measurable (fun ω => F ω q)) :
    ∀ᵐ t : ℝ ∂volume, μ {ω | Plateau (F ω) t} = 0 := by
  have hm := measurable_plateauPairs F hM hF
  have hA : ∀ᵐ ω ∂μ, ∀ᵐ t : ℝ ∂volume, ¬ Plateau (F ω) t := by
    apply ae_of_all
    intro ω
    rw [ae_iff]
    simpa using (plateau_countable (F ω) (hM ω)).measure_zero (volume : Measure ℝ)
  have hB := (Measure.ae_ae_comm (μ := μ) (ν := (volume : Measure ℝ))
    (p := fun ω t => ¬ Plateau (F ω) t) (by
      change MeasurableSet (plateauPairs F)ᶜ
      exact hm.compl)).mp hA
  filter_upwards [hB] with t ht
  rw [ae_iff] at ht
  simpa using ht

theorem no_fixed_plateau (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : Ω → ℝ → ℝ) (hM : ∀ ω, Monotone (F ω))
    (hF : ∀ q : ℚ, Measurable (fun ω => F ω q))
    (hscale : ∀ a b : ℝ, 0 < a → 0 < b →
      μ {ω | Plateau (F ω) a} = μ {ω | Plateau (F ω) b})
    (t : ℝ) (ht : 0 < t) : μ {ω | Plateau (F ω) t} = 0 := by
  have hae := almost_every_level μ F hM hF
  by_contra hn
  have hsub : Set.Ioo (0:ℝ) 1 ⊆ {b : ℝ | ¬ μ {ω | Plateau (F ω) b} = 0} := by
    intro b hb
    exact fun h => hn ((hscale t b ht hb.1).trans h)
  rw [ae_iff] at hae
  have hz := measure_mono_null hsub hae
  rw [Real.volume_Ioo] at hz
  norm_num at hz

theorem inverse_unique_root (f : ℝ → ℝ) (g : ℕ → ℝ → ℝ)
    (u : ℕ → ℝ) (x t : ℝ)
    (hf : Monotone f) (hg : ∀ n, Monotone (g n))
    (hconv : ∀ a : ℝ, Tendsto (fun n => g n a) atTop (𝓝 (f a)))
    (hroot : f x = t) (hunique : ∀ a, f a = t → a = x)
    (hroots : ∀ n, g n (u n) = t) :
    Tendsto u atTop (𝓝 x) := by
  apply tendsto_order.2
  constructor
  · intro a ha
    have hfa : f a < t := lt_of_le_of_ne (hroot ▸ hf ha.le) (fun h => ha.ne (hunique a h))
    have he : ∀ᶠ n in atTop, g n a < t := (hconv a).eventually_lt_const hfa
    filter_upwards [he] with n hn
    by_contra hh
    have h := hg n (le_of_not_gt hh)
    rw [hroots n] at h
    exact (not_lt_of_ge h) hn
  · intro b hb
    have hfb : t < f b := lt_of_le_of_ne (hroot ▸ hf hb.le) (fun h => hb.ne (hunique b h.symm).symm)
    have he : ∀ᶠ n in atTop, t < g n b := (hconv b).eventually_const_lt hfb
    filter_upwards [he] with n hn
    by_contra hh
    have h := hg n (le_of_not_gt hh)
    rw [hroots n] at h
    exact (not_lt_of_ge h) hn

theorem no_plateau_unique (f : ℝ → ℝ) (t x : ℝ) (hroot : f x = t)
    (hn : ¬ Plateau f t) : ∀ a, f a = t → a = x := by
  intro a ha
  rcases lt_trichotomy a x with h | h | h
  · exact False.elim (hn ⟨a,x,h,ha,hroot⟩)
  · exact h
  · exact False.elim (hn ⟨x,a,h,hroot,ha⟩)

theorem plateau_scaled (f : ℝ → ℝ) (c d t : ℝ) (hc : 0 < c) (hd : 0 < d) :
    Plateau (fun u => c * f (d*u)) t ↔ Plateau f (t/c) := by
  constructor
  · rintro ⟨x,y,hxy,hx,hy⟩
    refine ⟨d*x,d*y,mul_lt_mul_of_pos_left hxy hd,?_,?_⟩
    · apply (eq_div_iff hc.ne').2; linarith only [hx]
    · apply (eq_div_iff hc.ne').2; linarith only [hy]
  · rintro ⟨x,y,hxy,hx,hy⟩
    refine ⟨x/d,y/d,div_lt_div_of_pos_right hxy hd,?_,?_⟩
    · change c*f (d*(x/d)) = t
      rw [show d*(x/d)=x by field_simp,hx]; field_simp
    · change c*f (d*(y/d)) = t
      rw [show d*(y/d)=y by field_simp,hy]; field_simp

theorem measurable_plateau_event (F : Ω → ℝ → ℝ) (hM : ∀ ω, Monotone (F ω))
    (hF : ∀ q : ℚ, Measurable (fun ω => F ω q)) (t : ℝ) :
    MeasurableSet {ω | Plateau (F ω) t} := by
  have hm := measurable_plateauPairs F hM hF
  exact (measurable_id.prodMk measurable_const) hm

theorem no_fixed_plateau_of_dilation (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : Ω → ℝ → ℝ) (hM : ∀ ω, Monotone (F ω))
    (hF : ∀ q : ℚ, Measurable (fun ω => F ω q))
    (hscale : ∀ c : ℝ, 0 < c →
      ∃ T : Ω → Ω, MeasurePreserving T μ μ ∧ ∃ d : ℝ, 0 < d ∧
      ∀ ω u, F (T ω) u = c*F ω (d*u))
    (t : ℝ) (ht : 0 < t) : μ {ω | Plateau (F ω) t} = 0 := by
  apply no_fixed_plateau μ F hM hF _ t ht
  intro a b ha hb
  obtain ⟨T,hT,d,hd,he⟩ := hscale (a/b) (by positivity)
  let E : Set Ω := {ω | Plateau (F ω) a}
  have hEm : MeasurableSet E := measurable_plateau_event F hM hF a
  have hEq : T ⁻¹' E = {ω | Plateau (F ω) b} := by
    ext ω
    change Plateau (F (T ω)) a ↔ Plateau (F ω) b
    rw [show F (T ω) = fun u => (a/b)*F ω (d*u) by funext u; exact he ω u,
      plateau_scaled _ _ _ _ (by positivity) hd]
    rw [show a/(a/b)=b by field_simp]
  exact (hT.measure_preimage hEm.nullMeasurableSet).symm.trans (congrArg μ hEq)


end ClockInverse

#print axioms ClockInverse.Plateau
#print axioms ClockInverse.plateau_rat
#print axioms ClockInverse.plateau_countable
#print axioms ClockInverse.plateauPairs
#print axioms ClockInverse.measurable_plateauPairs
#print axioms ClockInverse.almost_every_level
#print axioms ClockInverse.no_fixed_plateau
#print axioms ClockInverse.inverse_unique_root
#print axioms ClockInverse.no_plateau_unique
#print axioms ClockInverse.plateau_scaled
#print axioms ClockInverse.measurable_plateau_event
#print axioms ClockInverse.no_fixed_plateau_of_dilation
