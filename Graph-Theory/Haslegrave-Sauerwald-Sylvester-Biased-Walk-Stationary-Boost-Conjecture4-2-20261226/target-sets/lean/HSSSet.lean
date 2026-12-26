/- Complete finite target-set lifting via stationary-flow quotient.
   HSSPotential establishes all real-r Jensen and original bound. This module
   uses a genuine reversible lumped kernel, collapses A to none, transports
   reachability and conductance normalization, and lifts the already proved
   singleton theorem. α = 1−ε. Sharp exponent optimization and graph
   sharpness/deterministic policy replacement remain the manuscript. -/
import HSSPotential
open Finset BigOperators
noncomputable section
set_option linter.unusedSectionVars false
namespace HSSSet
open HSSPotential

variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]

def fiber (f : V → W) (v : V → ℝ) (w : W) : ℝ :=
  ∑ x ∈ univ.filter (fun x => f x = w), v x

theorem sum_fiber (f : V → W) (v : V → ℝ) : ∑ w, fiber f v w = ∑ x, v x :=
  Finset.sum_fiberwise univ f v

theorem fiber_nonneg (f : V → W) (v : V → ℝ) (hv : ∀ x, 0 ≤ v x) (w : W) :
    0 ≤ fiber f v w := sum_nonneg fun x _ => hv x

theorem fiber_pos (f : V → W) (v : V → ℝ) (hv : ∀ x, 0 < v x)
    (hf : Function.Surjective f) (w : W) : 0 < fiber f v w := by
  obtain ⟨x,hx⟩ := hf w
  exact sum_pos' (fun x _ => (hv x).le) ⟨x, by simp [hx],hv x⟩

theorem fiber_single (f : V → W) (v : V → ℝ) (x : V)
    (hf : ∀ y, f y = f x → y=x) : fiber f v (f x) = v x := by
  unfold fiber
  rw [show univ.filter (fun y => f y = f x) = {x} by
    ext y; simp only [mem_filter,mem_univ,true_and,mem_singleton]; exact ⟨hf y,fun hy => congrArg f hy⟩]
  simp

theorem fiber_mul (f : V → W) (v : V → ℝ) (w : W) (c : ℝ) :
    fiber f (fun x => v x * c) w = fiber f v w * c := by simp [fiber,sum_mul]

theorem fiber_flow_mul (f : V → W) (v : V → ℝ) (u : W → ℝ) (w : W) :
    fiber f (fun x => v x * u (f x)) w = fiber f v w * u w := by
  rw [← fiber_mul]
  unfold fiber
  exact sum_congr rfl fun x hx => by simp only [(mem_filter.mp hx).2]

def flux (K : Kernel V) (f : V → W) (a b : W) : ℝ :=
  fiber f (fun x => fiber f (fun y => K.pi x*K.P x y) b) a

theorem flux_nonneg (K : Kernel V) (f : V → W) (a b : W) : 0 ≤ flux K f a b :=
  fiber_nonneg f _ (fun x => fiber_nonneg f _ (fun y => mul_nonneg (K.pi_pos x).le (K.nonneg x y)) b) a

theorem flux_row (K : Kernel V) (f : V → W) (a : W) :
    ∑ b, flux K f a b = fiber f K.pi a := by
  unfold flux
  conv_lhs => unfold fiber
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  rw [← show (∑ b, fiber f (fun y => K.pi x*K.P x y) b) =
      ∑ b, ∑ y ∈ univ.filter (fun y => f y = b), K.pi x*K.P x y from rfl]
  rw [sum_fiber,← mul_sum,K.row,mul_one]

theorem flux_symm (K : Kernel V) (f : V → W) (a b : W) : flux K f a b = flux K f b a := by
  unfold flux fiber
  rw [sum_comm]
  exact sum_congr rfl fun y _ => sum_congr rfl fun x _ => K.rev x y

theorem flux_positive_of_edge (K : Kernel V) (f : V → W) {x y : V} (hxy : 0 < K.P x y) :
    0 < flux K f (f x) (f y) := by
  apply lt_of_lt_of_le (mul_pos (K.pi_pos x) hxy)
  unfold flux fiber
  calc
    _ ≤ ∑ z ∈ univ.filter (fun z => f z = f y), K.pi x * K.P x z :=
      single_le_sum (fun z _ => mul_nonneg (K.pi_pos x).le (K.nonneg x z)) (by simp)
    _ ≤ _ := single_le_sum (fun a _ => sum_nonneg fun b _ =>
      mul_nonneg (K.pi_pos a).le (K.nonneg a b)) (by simp)

def quotientKernel (K : Kernel V) (f : V → W) (hf : Function.Surjective f) : Kernel W where
  P a b := flux K f a b / fiber f K.pi a
  pi := fiber f K.pi
  nonneg a b := div_nonneg (flux_nonneg K f a b) (fiber_pos f K.pi K.pi_pos hf a).le
  row a := by rw [← sum_div,flux_row,div_self (fiber_pos f K.pi K.pi_pos hf a).ne']
  pi_pos := fiber_pos f K.pi K.pi_pos hf
  pi_sum := by rw [sum_fiber,K.pi_sum]
  rev a b := by
    have ha := (fiber_pos f K.pi K.pi_pos hf a).ne'
    have hb := (fiber_pos f K.pi K.pi_pos hf b).ne'
    field_simp [ha,hb]
    rw [flux_symm K f a b]

theorem quotient_reach (K : Kernel V) (f : V → W) (hf : Function.Surjective f)
    (o : V) (n : ℕ) (x : V) (h : Reach K o n x) :
    Reach (quotientKernel K f hf) (f o) n (f x) := by
  induction n generalizing x with
  | zero => exact congrArg f h
  | succ n ih =>
    obtain ⟨y,hy,hr⟩ := h
    exact ⟨f y, div_pos (flux_positive_of_edge K f hy) (fiber_pos f K.pi K.pi_pos hf (f x)),
      ih y hr⟩

def lift (f : V → W) (h : W → ℝ) : V → ℝ := h ∘ f

theorem weighted_flux_lift (K : Kernel V) (f : V → W) (hf : Function.Surjective f)
    (h : W → ℝ) (a b : W) :
    weight (quotientKernel K f hf) h a b =
      fiber f (fun x => fiber f (fun y => weight K (lift f h) x y) b) a := by
  have ha := (fiber_pos f K.pi K.pi_pos hf a).ne'
  simp only [weight,quotientKernel,flux,lift,Function.comp_apply]
  rw [show fiber f K.pi a * (fiber f (fun x => fiber f (fun y => K.pi x * K.P x y) b) a /
        fiber f K.pi a) = fiber f (fun x => fiber f (fun y => K.pi x * K.P x y) b) a by field_simp]
  unfold fiber
  rw [sum_mul]
  apply sum_congr rfl
  intro x hx
  rw [sum_mul]
  apply sum_congr rfl
  intro y hy
  simp only [(mem_filter.mp hx).2,(mem_filter.mp hy).2]

theorem mass_lift (K : Kernel V) (f : V → W) (hf : Function.Surjective f)
    (h : W → ℝ) (a : W) : mass (quotientKernel K f hf) h a =
      fiber f (mass K (lift f h)) a := by
  unfold mass
  simp_rw [weighted_flux_lift K f hf h]
  unfold fiber
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  exact sum_fiberwise univ f (fun y => weight K (lift f h) x y)

theorem normalizer_lift (K : Kernel V) (f : V → W) (hf : Function.Surjective f)
    (h : W → ℝ) : normMass (quotientKernel K f hf) h = normMass K (lift f h) := by
  unfold normMass
  simp_rw [mass_lift K f hf h]
  exact sum_fiber f _

section Target
variable (A : Finset V)

abbrev Collapsed := Option {x : V // x ∉ A}

def collapse (x : V) : Collapsed A := if hx : x ∈ A then none else some ⟨x,hx⟩

theorem collapse_none_iff (x : V) : collapse A x = none ↔ x ∈ A := by
  by_cases hx : x ∈ A <;> simp [collapse,hx]

theorem collapse_singleton (x : V) (hx : x ∉ A) :
    ∀ y, collapse A y = collapse A x → y=x := by
  intro y hy
  by_cases hyA : y ∈ A
  · simp [collapse,hyA,hx] at hy
  · simpa [collapse,hyA,hx] using hy

theorem collapse_surj (hn : A.Nonempty) : Function.Surjective (collapse A) := by
  intro w
  cases w with
  | none =>
    obtain ⟨x,hx⟩ := hn
    exact ⟨x,(collapse_none_iff A x).2 hx⟩
  | some x => exact ⟨x.val, by simp [collapse,x.property]⟩

def SetPotential (K : Kernel V) (α : ℝ) (h : V → ℝ) : Prop :=
  (∀ x, 0 < h x ∧ h x ≤ 1) ∧ (∀ x ∈ A, h x = 1) ∧
  ∀ x, x ∉ A → h x = α * ∑ y, K.P x y * max (h x) (h y)

theorem set_mass_on (K : Kernel V) {α : ℝ} {h : V → ℝ} (hp : SetPotential A K α h)
    {x : V} (hx : x ∈ A) : mass K h x = K.pi x := by
  unfold mass weight
  calc
    _ = ∑ y, K.pi x*K.P x y := sum_congr rfl fun y _ => by rw [hp.2.1 x hx,max_eq_left (hp.1 y).2,mul_one]
    _ = _ := by rw [← mul_sum,K.row,mul_one]

theorem set_mass_off (K : Kernel V) {α : ℝ} {h : V → ℝ} (ha : 0 < α) (hp : SetPotential A K α h)
    {x : V} (hx : x ∉ A) : mass K h x = K.pi x*h x/α := by
  unfold mass weight
  calc
    _ = K.pi x*(∑ y,K.P x y*max (h x) (h y)) := by rw [mul_sum]; exact sum_congr rfl fun y _ => by ring
    _ = K.pi x*(α*∑ y,K.P x y*max (h x) (h y))/α := by field_simp [ha.ne']
    _ = _ := by rw [← hp.2.2 x hx]

theorem lift_set_potential (K : Kernel V) (hn : A.Nonempty) {α : ℝ} {h : Collapsed A → ℝ} (ha : 0 < α)
    (hp : Potential (quotientKernel K (collapse A) (collapse_surj A hn)) none α h) :
    SetPotential A K α (lift (collapse A) h) := by
  refine ⟨fun x => hp.1 _,?_,?_⟩
  · intro x hx
    simp [lift,(collapse_none_iff A x).2 hx,hp.2.1]
  · intro x hx
    have hz : collapse A x ≠ none := fun hh => hx ((collapse_none_iff A x).1 hh)
    have hm := mass_nonroot (quotientKernel K (collapse A) (collapse_surj A hn)) none α h ha hp hz
    rw [mass_lift K (collapse A) (collapse_surj A hn) h, fiber_single _ _ _ (collapse_singleton A x hx)] at hm
    change mass K (lift (collapse A) h) x =
        fiber (collapse A) K.pi (collapse A x) * (lift (collapse A) h x) / α at hm
    rw [fiber_single _ _ _ (collapse_singleton A x hx)] at hm
    unfold mass weight at hm
    have hf : (∑ y, K.pi x * K.P x y * max (lift (collapse A) h x) (lift (collapse A) h y)) =
        K.pi x * ∑ y,K.P x y*max (lift (collapse A) h x) (lift (collapse A) h y) := by
      rw [mul_sum]
      exact sum_congr rfl fun y _ => by ring
    rw [hf] at hm
    field_simp [ha.ne'] at hm
    apply (mul_left_cancel₀ (K.pi_pos x).ne')
    nlinarith only [hm]

theorem set_mass_norm_formula (K : Kernel V) {α : ℝ} {h : V → ℝ}
    (ha : 0 < α) (hp : SetPotential A K α h) :
    normMass K h = (∑ x ∈ A,K.pi x) + (∑ x ∈ univ \ A, K.pi x*h x)/α := by
  unfold normMass
  rw [← sum_sdiff (subset_univ A),sum_div]
  rw [add_comm]
  congr 1
  · exact sum_congr rfl fun x hx => set_mass_on A K hp hx
  · exact sum_congr rfl fun x hx => set_mass_off A K ha hp (mem_sdiff.mp hx).2

theorem root_fiber (v : V → ℝ) : fiber (collapse A) v none = ∑ x ∈ A,v x := by
  unfold fiber
  congr 1
  ext x
  simp [collapse_none_iff]

theorem aggregate_mass_lift (K : Kernel V) (hn : A.Nonempty) (h : Collapsed A → ℝ) :
    (∑ x ∈ A, stationary K (lift (collapse A) h) x) =
      stationary (quotientKernel K (collapse A) (collapse_surj A hn)) h none := by
  unfold stationary
  rw [← sum_div,normalizer_lift K (collapse A) (collapse_surj A hn),
    mass_lift K (collapse A) (collapse_surj A hn),root_fiber]

theorem conditional_mass_on (K : Kernel V) (hn : A.Nonempty) {α : ℝ} {h : V → ℝ}
    (ha : 0 < α) (hp : SetPotential A K α h) {x : V} (hx : x ∈ A) :
    stationary K h x / (∑ y ∈ A, stationary K h y) = K.pi x / (∑ y ∈ A,K.pi y) := by
  have hA : 0 < ∑ y ∈ A,K.pi y :=
    sum_pos' (fun y _ => (K.pi_pos y).le) (by obtain ⟨y,hy⟩ := hn; exact ⟨y,hy,K.pi_pos y⟩)
  have hmass : ∀ y, 0 < mass K h y := by
    intro y
    by_cases hy : y ∈ A
    · rw [set_mass_on A K hp hy]; exact K.pi_pos y
    · rw [set_mass_off A K ha hp hy]; exact div_pos (mul_pos (K.pi_pos y) (hp.1 y).1) ha
  have hnorm : 0 < normMass K h := sum_pos' (fun y _ => (hmass y).le) ⟨x,mem_univ x,hmass x⟩
  unfold stationary
  rw [set_mass_on A K hp hx,← sum_div]
  have hs : (∑ y ∈ A,mass K h y) = ∑ y ∈ A,K.pi y := sum_congr rfl fun y hy => set_mass_on A K hp hy
  rw [hs]
  field_simp [hA.ne',hnorm.ne']

theorem aggregate_mass_formula (K : Kernel V) {α : ℝ} {h : V → ℝ}
    (ha : 0 < α) (hp : SetPotential A K α h) :
    (∑ x ∈ A,stationary K h x) =
      (∑ x ∈ A,K.pi x)/((∑ x ∈ A,K.pi x)+(∑ x ∈ univ \ A,K.pi x*h x)/α) := by
  unfold stationary
  rw [← sum_div,set_mass_norm_formula A K ha hp]
  congr 1
  exact sum_congr rfl fun x hx => set_mass_on A K hp hx

theorem common_boost_factor (K : Kernel V) (hn : A.Nonempty) {α : ℝ} {h : V → ℝ}
    (ha : 0 < α) (hp : SetPotential A K α h) {x : V} (hx : x ∈ A) :
    stationary K h x / K.pi x = (∑ y ∈ A,stationary K h y)/(∑ y ∈ A,K.pi y) := by
  have hp0 : 0 < K.pi x := K.pi_pos x
  have hpA : 0 < ∑ y ∈ A,K.pi y :=
    sum_pos' (fun y _ => (K.pi_pos y).le) ⟨x,hx,hp0⟩
  unfold stationary
  rw [set_mass_on A K hp hx,← sum_div]
  have hs : (∑ y ∈ A,mass K h y) = ∑ y ∈ A,K.pi y := sum_congr rfl fun y hy => set_mass_on A K hp hy
  rw [hs]
  field_simp [hp0.ne',hpA.ne']

end Target
section Policy
variable (A : Finset V) (K : Kernel V) {α : ℝ} {h : V → ℝ}

theorem set_mass_pos (ha : 0 < α) (hp : SetPotential A K α h) (x : V) : 0 < mass K h x := by
  by_cases hx : x ∈ A
  · rw [set_mass_on A K hp hx]; exact K.pi_pos x
  · rw [set_mass_off A K ha hp hx]; exact div_pos (mul_pos (K.pi_pos x) (hp.1 x).1) ha

theorem set_boosted_on (hp : SetPotential A K α h) {x : V} (hx : x ∈ A) (y : V) :
    boosted K h x y = K.P x y := by
  unfold boosted weight
  rw [set_mass_on A K hp hx,hp.2.1 x hx,max_eq_left (hp.1 y).2,mul_one]
  field_simp [(K.pi_pos x).ne']

theorem set_boosted_ge (ha : 0 < α) (ha' : α ≤ 1) (hp : SetPotential A K α h) (x y : V) :
    α*K.P x y ≤ boosted K h x y := by
  by_cases hx : x ∈ A
  · rw [set_boosted_on A K hp hx y]
    simpa using mul_le_mul_of_nonneg_right ha' (K.nonneg x y)
  · unfold boosted weight
    apply (le_div_iff₀ (set_mass_pos A K ha hp x)).2
    rw [set_mass_off A K ha hp hx]
    have he : α * K.P x y * (K.pi x * h x / α) = K.pi x * K.P x y * h x := by field_simp [ha.ne']
    rw [he]
    exact mul_le_mul_of_nonneg_left (le_max_left _ _) (mul_nonneg (K.pi_pos x).le (K.nonneg x y))

theorem set_controller_and_stationarity (hn : A.Nonempty) (ha : 0 < α) (ha' : α < 1)
    (hp : SetPotential A K α h) :
    (∀ x y, 0 ≤ controller K α h x y) ∧
    (∀ x, ∑ y, controller K α h x y = 1) ∧
    (∀ x y, K.P x y = 0 → controller K α h x y = 0) ∧
    (∀ x y, boosted K h x y = α*K.P x y+(1-α)*controller K α h x y) ∧
    (∀ x, ∑ y, boosted K h x y = 1) ∧
    (∀ x, 0 < stationary K h x) ∧ (∑ x,stationary K h x) = 1 ∧
    (∀ x y, stationary K h x * boosted K h x y = stationary K h y * boosted K h y x) ∧
    ∀ y, (∑ x, stationary K h x * boosted K h x y) = stationary K h y := by
  have hm := set_mass_pos A K ha hp
  obtain ⟨o,ho⟩ := hn
  have hN : 0 < normMass K h := sum_pos' (fun x _ => (hm x).le) ⟨o,mem_univ o,hm o⟩
  have hrow (x : V) : ∑ y, boosted K h x y = 1 := by
    simp only [boosted,← sum_div]
    change mass K h x / mass K h x = 1
    exact div_self (hm x).ne'
  have hbal (x y : V) : stationary K h x * boosted K h x y = stationary K h y * boosted K h y x := by
    unfold stationary boosted
    rw [weight_symm K h x y]
    field_simp [(hm x).ne',(hm y).ne',hN.ne']
    <;> ring
  refine ⟨?_,?_,?_,?_,hrow,?_,?_,hbal,?_⟩
  · intro x y
    exact div_nonneg (sub_nonneg.mpr (set_boosted_ge A K ha ha'.le hp x y)) (sub_pos.mpr ha').le
  · intro x
    simp only [controller,← sum_div,sum_sub_distrib,← mul_sum]
    rw [hrow,K.row,mul_one,div_self (sub_pos.mpr ha').ne']
  · intro x y hx
    simp [controller,boosted,weight,hx]
  · intro x y
    unfold controller
    field_simp [(sub_pos.mpr ha').ne']
    ring
  · intro x
    exact div_pos (hm x) hN
  · simp only [stationary,← sum_div]
    change normMass K h / normMass K h = 1
    exact div_self hN.ne'
  · intro y
    simp_rw [hbal]
    rw [← mul_sum,hrow,mul_one]

theorem all_target_set_boost (hn : A.Nonempty) (ha : 0 < α) (ha' : α < 1)
    (o : V) (ho : o ∈ A) (conn : ∀ x, ∃ n, Reach K o n x) :
    ∃ h : V → ℝ, SetPotential A K α h ∧
      (∀ x y, 0 ≤ controller K α h x y) ∧
      (∀ x, ∑ y, controller K α h x y = 1) ∧
      (∀ x y, K.P x y = 0 → controller K α h x y = 0) ∧
      (∀ x y, boosted K h x y = α*K.P x y+(1-α)*controller K α h x y) ∧
      (∀ x, ∑ y, boosted K h x y = 1) ∧
      (∀ x, 0 < stationary K h x) ∧ (∑ x,stationary K h x) = 1 ∧
      (∀ x y, stationary K h x * boosted K h x y = stationary K h y * boosted K h y x) ∧
      (∀ y, (∑ x, stationary K h x * boosted K h x y) = stationary K h y) ∧
      (∀ x ∈ A, stationary K h x / (∑ y ∈ A,stationary K h y) = K.pi x/(∑ y ∈ A,K.pi y)) ∧
      α*(1-α^(1/(1-α)))^(1-α)*(∑ y ∈ A,K.pi y)^α ≤ ∑ y ∈ A,stationary K h y ∧
      (α<1/2 → (1-2*α)/(2*(1-α)) ≤ ∑ y ∈ A,stationary K h y) := by
  let Q := quotientKernel K (collapse A) (collapse_surj A hn)
  have hc : ∀ x : Collapsed A, ∃ n, Reach Q none n x := by
    intro x
    obtain ⟨y,rfl⟩ := collapse_surj A hn x
    obtain ⟨n,hy⟩ := conn y
    refine ⟨n,?_⟩
    rw [← (collapse_none_iff A o).2 ho]
    exact quotient_reach K (collapse A) (collapse_surj A hn) o n y hy
  obtain ⟨g,hg,-,-,-,-,-,-,-,-,hpow,hstrong⟩ := all_finite_stationary_boost Q none ha ha' hc
  let h := lift (collapse A) g
  have hp : SetPotential A K α h := lift_set_potential A K hn ha hg
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := set_controller_and_stationarity A K hn ha ha' hp
  have hagg : (∑ x ∈ A,stationary K h x) = stationary Q g none :=
    aggregate_mass_lift A K hn g
  have hpi : Q.pi none = ∑ x ∈ A,K.pi x := root_fiber A K.pi
  rw [hpi] at hpow
  refine ⟨h,hp,h1,h2,h3,h4,h5,h6,h7,h8,h9,?_,?_,?_⟩
  · intro x hx
    exact conditional_mass_on A K hn ha hp hx
  · rw [hagg]; exact hpow
  · intro hh
    rw [hagg]; exact hstrong hh

end Policy
end HSSSet

#print axioms HSSSet.sum_fiber
#print axioms HSSSet.fiber_nonneg
#print axioms HSSSet.fiber_pos
#print axioms HSSSet.fiber_single
#print axioms HSSSet.fiber_mul
#print axioms HSSSet.fiber_flow_mul
#print axioms HSSSet.flux_nonneg
#print axioms HSSSet.flux_row
#print axioms HSSSet.flux_symm
#print axioms HSSSet.flux_positive_of_edge
#print axioms HSSSet.quotient_reach
#print axioms HSSSet.weighted_flux_lift
#print axioms HSSSet.mass_lift
#print axioms HSSSet.normalizer_lift
#print axioms HSSSet.collapse_none_iff
#print axioms HSSSet.collapse_singleton
#print axioms HSSSet.collapse_surj
#print axioms HSSSet.set_mass_on
#print axioms HSSSet.set_mass_off
#print axioms HSSSet.lift_set_potential
#print axioms HSSSet.set_mass_norm_formula
#print axioms HSSSet.root_fiber
#print axioms HSSSet.aggregate_mass_lift
#print axioms HSSSet.conditional_mass_on
#print axioms HSSSet.aggregate_mass_formula
#print axioms HSSSet.common_boost_factor
#print axioms HSSSet.set_mass_pos
#print axioms HSSSet.set_boosted_on
#print axioms HSSSet.set_boosted_ge
#print axioms HSSSet.set_controller_and_stationarity
#print axioms HSSSet.all_target_set_boost
