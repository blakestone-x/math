import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Data.Finset.Max
import Mathlib.Tactic

open scoped BigOperators
open Real Finset
namespace ReciprocalEnergy
set_option linter.unnecessarySeqFocus false
noncomputable section

structure ArcSystem (V E : Type*) where
  tail : E → V
  rev : E → E
  angle : E → ℝ
  value : V → ℝ
  rev_rev : ∀ e, rev (rev e) = e
  rev_ne : ∀ e, rev e ≠ e
  angle_rev : ∀ e, angle (rev e) = angle e
  angle_pos : ∀ e, 0 < angle e
  angle_lt : ∀ e, angle e < π/2
  value_pos : ∀ v, 0 < value v

variable {V E : Type*} (G : ArcSystem V E)

def head (e : E) : V := G.tail (G.rev e)
def slope (e : E) : ℝ := (G.value (head G e) - G.value (G.tail e)*cos (G.angle e))/sin (G.angle e)
def energy (e : E) : ℝ := G.value (G.tail e)^2 + slope G e ^ 2
def field (e : E) (t : ℝ) : ℝ := G.value (G.tail e)*cos t + slope G e * sin t
def derivative (e : E) (t : ℝ) : ℝ := -G.value (G.tail e)*sin t + slope G e * cos t

theorem sin_angle_pos (e : E) : 0 < sin (G.angle e) :=
  sin_pos_of_pos_of_lt_pi (G.angle_pos e) (by linarith [G.angle_lt e, Real.pi_pos])

theorem slope_rev (e : E) :
    slope G (G.rev e) =
      (G.value (G.tail e)-G.value (head G e)*cos (G.angle e))/sin (G.angle e) := by
  simp [slope,head,G.rev_rev,G.angle_rev]

theorem field_sine_interpolation (e : E) (t : ℝ) :
    field G e t = (sin (G.angle e-t)*G.value (G.tail e)+sin t*G.value (head G e))/sin (G.angle e) := by
  unfold field slope
  rw [sin_sub]
  field_simp [ne_of_gt (sin_angle_pos G e)]
  <;> ring

theorem field_pos (e : E) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ G.angle e) :
    0 < field G e t := by
  rw [field_sine_interpolation]
  apply div_pos _ (sin_angle_pos G e)
  have hsin : 0 ≤ sin t := sin_nonneg_of_nonneg_of_le_pi ht (by linarith [G.angle_lt e,Real.pi_pos])
  have hsin' : 0 ≤ sin (G.angle e-t) := sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith [G.angle_lt e,Real.pi_pos])
  by_cases h : t=0
  · subst t
    simp [sin_angle_pos G e, G.value_pos]
  · have hst : 0 < sin t := sin_pos_of_pos_of_lt_pi (lt_of_le_of_ne ht (Ne.symm h)) (by linarith [G.angle_lt e,Real.pi_pos])
    exact add_pos_of_nonneg_of_pos (mul_nonneg hsin' (G.value_pos _).le) (mul_pos hst (G.value_pos _))

theorem field_end (e : E) : field G e (G.angle e) = G.value (head G e) := by
  rw [field_sine_interpolation]
  simp [ne_of_gt (sin_angle_pos G e)]

theorem derivative_end (e : E) : derivative G e (G.angle e) = -slope G (G.rev e) := by
  rw [slope_rev]
  unfold derivative slope
  have htrig := sin_sq_add_cos_sq (G.angle e)
  field_simp [ne_of_gt (sin_angle_pos G e)]
  <;> nlinarith [congrArg (fun x : ℝ => x*G.value (G.tail e)) htrig]

theorem field_derivative (e : E) (t : ℝ) :
    HasDerivAt (field G e) (derivative G e t) t := by
  unfold field derivative
  convert ((Real.hasDerivAt_cos t).const_mul (G.value (G.tail e))).add
    ((Real.hasDerivAt_sin t).const_mul (slope G e)) using 1 <;> ring

theorem derivative_derivative (e : E) (t : ℝ) :
    HasDerivAt (derivative G e) (-field G e t) t := by
  unfold field derivative
  convert ((Real.hasDerivAt_sin t).const_mul (-G.value (G.tail e))).add
    ((Real.hasDerivAt_cos t).const_mul (slope G e)) using 1 <;> ring

theorem energy_conserved (e : E) (t : ℝ) :
    field G e t ^ 2 + derivative G e t ^ 2 = energy G e := by
  unfold field derivative energy
  have htrig := sin_sq_add_cos_sq t
  calc
    _ = (G.value (G.tail e)^2+slope G e^2)*(sin t^2+cos t^2) := by ring
    _ = _ := by rw [htrig,mul_one]

theorem energy_rev (e : E) : energy G (G.rev e) = energy G e := by
  have h := energy_conserved G e (G.angle e)
  rw [field_end, derivative_end, neg_sq] at h
  exact h

theorem slope_sum_pos (e : E) : 0 < slope G e + slope G (G.rev e) := by
  rw [slope_rev]
  unfold slope
  rw [← add_div]
  apply div_pos _ (sin_angle_pos G e)
  have hc : cos (G.angle e) < 1 := by
    have hs := sin_angle_pos G e
    have hc := cos_le_one (G.angle e)
    have htrig := sin_sq_add_cos_sq (G.angle e)
    nlinarith
  calc
    _ = (G.value (G.tail e)+G.value (head G e))*(1-cos (G.angle e)) := by ring
    _ > 0 := mul_pos (add_pos (G.value_pos _) (G.value_pos _)) (sub_pos.mpr hc)

/-- The source reciprocal inequality expressed in outgoing slopes. -/
theorem reciprocal_pair_identity {e f : E} (h : G.tail e = G.tail f) :
    G.value (head G e)*sin (G.angle f) + G.value (head G f)*sin (G.angle e) -
      G.value (G.tail e)*sin (G.angle e+G.angle f) =
      sin (G.angle e)*sin (G.angle f)*(slope G e+slope G f) := by
  unfold slope
  rw [← h,sin_add]
  field_simp [ne_of_gt (sin_angle_pos G e),ne_of_gt (sin_angle_pos G f)]
  <;> ring

theorem reciprocal_pair_outer {e f : E} (h : G.tail e = G.tail f) :
    G.value (G.tail e) ≤
      (G.value (head G e)*sin (G.angle f)+G.value (head G f)*sin (G.angle e)) /
        sin (G.angle e+G.angle f) ↔ 0 ≤ slope G e+slope G f := by
  have hpos : 0 < sin (G.angle e+G.angle f) :=
    sin_pos_of_pos_of_lt_pi (by linarith [G.angle_pos e,G.angle_pos f])
      (by linarith [G.angle_lt e,G.angle_lt f])
  have hprod : 0 < sin (G.angle e)*sin (G.angle f) :=
    mul_pos (sin_angle_pos G e) (sin_angle_pos G f)
  have hident := reciprocal_pair_identity G h
  rw [le_div_iff₀ hpos]
  constructor
  · intro he
    by_contra hn
    have hneg := mul_neg_of_pos_of_neg hprod (lt_of_not_ge hn)
    linarith
  · intro hs
    have hnon := mul_nonneg hprod.le hs
    linarith

theorem reciprocal_pair_inner {e f : E} (h : G.tail e = G.tail f) :
    (G.value (head G e)*sin (G.angle f)+G.value (head G f)*sin (G.angle e)) /
        sin (G.angle e+G.angle f) ≤ G.value (G.tail e) ↔ slope G e+slope G f ≤ 0 := by
  have hpos : 0 < sin (G.angle e+G.angle f) :=
    sin_pos_of_pos_of_lt_pi (by linarith [G.angle_pos e,G.angle_pos f])
      (by linarith [G.angle_lt e,G.angle_lt f])
  have hprod : 0 < sin (G.angle e)*sin (G.angle f) :=
    mul_pos (sin_angle_pos G e) (sin_angle_pos G f)
  have hident := reciprocal_pair_identity G h
  rw [div_le_iff₀ hpos]
  constructor
  · intro he
    by_contra hn
    have hpos' := mul_pos hprod (lt_of_not_ge hn)
    linarith
  · intro hs
    have hnon := mul_nonpos_of_nonneg_of_nonpos hprod.le hs
    linarith

def tight (e f : E) : Prop :=
  G.tail e = G.tail f ∧ e ≠ f ∧ slope G e + slope G f = 0

def localSign (outer : Bool) : Prop :=
  ∀ e f, G.tail e = G.tail f → e ≠ f →
    0 ≤ (if outer then slope G e + slope G f else -(slope G e + slope G f))

theorem tight_symm {e f : E} (h : tight G e f) : tight G f e :=
  ⟨h.1.symm,h.2.1.symm,by linarith [h.2.2]⟩

theorem tight_energy {e f : E} (h : tight G e f) : energy G e = energy G f := by
  unfold energy
  rw [h.1]
  have hh : slope G f = -slope G e := by linarith [h.2.2]
  rw [hh,neg_sq]

theorem local_abs_min {outer : Bool} (hs : localSign G outer)
    {e f a : E} (ht : tight G e f) (ha : G.tail a = G.tail e) :
    |slope G e| ≤ |slope G a| := by
  by_cases he : a=e
  · simp [he]
  by_cases hf : a=f
  · rw [hf]
    have hh : slope G f = -slope G e := by linarith [ht.2.2]
    rw [hh,abs_neg]
  have h₁ := hs a e ha he
  have h₂ := hs a f (ha.trans ht.1) hf
  cases outer <;> simp at h₁ h₂
  all_goals
    by_cases he0 : 0 ≤ slope G e <;> by_cases ha0 : 0 ≤ slope G a <;>
      simp [abs_of_nonneg,abs_of_neg, he0,ha0,lt_of_not_ge] <;> linarith [ht.2.2]

theorem local_energy_min {outer : Bool} (hs : localSign G outer)
    {e f a : E} (ht : tight G e f) (ha : G.tail a = G.tail e) :
    energy G e ≤ energy G a := by
  have h := local_abs_min G hs ht ha
  unfold energy
  rw [ha]
  nlinarith [sq_abs (slope G e),sq_abs (slope G a), abs_nonneg (slope G e)]

theorem equal_energy_tight {e f a : E} (ht : tight G e f)
    (ha : G.tail a = G.tail e) (hE : energy G a = energy G e) :
    ∃ b, tight G a b := by
  by_cases he : a=e
  · exact ⟨f,he.symm ▸ ht⟩
  by_cases hf : a=f
  · exact ⟨e,hf.symm ▸ tight_symm G ht⟩
  unfold energy at hE
  rw [ha] at hE
  have hp : (slope G a - slope G e)*(slope G a + slope G e) = 0 := by nlinarith
  rcases mul_eq_zero.mp hp with h|h
  · exact ⟨f,ha.trans ht.1,hf,by linarith [ht.2.2]⟩
  · exact ⟨e,ha,he,h⟩

def phase (e : E) : ℝ := arctan (slope G e / G.value (G.tail e))

theorem phase_bounds (e : E) : -(π/2) < phase G e ∧ phase G e < π/2 :=
  ⟨neg_pi_div_two_lt_arctan _,arctan_lt_pi_div_two _⟩

theorem phase_tight {e f : E} (h : tight G e f) : phase G f = -phase G e := by
  unfold phase
  rw [← arctan_neg, h.1]
  congr 1
  have hh : slope G f = -slope G e := by linarith [h.2.2]
  rw [hh,neg_div]

/-- Positive field rotates the signed logarithmic slope through exactly the edge angle. -/
theorem phase_edge (e : E) :
    phase G e + phase G (G.rev e) = G.angle e := by
  let a := phase G e
  let v := G.value (G.tail e)
  let w := G.value (head G e)
  let d := slope G e
  let θ := G.angle e
  have hv : 0 < v := G.value_pos _
  have hw : 0 < w := G.value_pos _
  have hca : 0 < cos a := cos_arctan_pos _
  have htan : tan a = d/v := tan_arctan _
  have hsin : sin a = d/v*cos a := by
    rw [← htan,tan_eq_sin_div_cos,div_mul_cancel₀ _ (ne_of_gt hca)]
  have hfield : v*cos θ + d*sin θ = w := field_end G e
  have hderiv : -v*sin θ + d*cos θ = -slope G (G.rev e) := derivative_end G e
  have hc : cos (a-θ) = (cos a/v)*w := by
    rw [cos_sub,hsin,← hfield]
    field_simp
  have hs : sin (a-θ) = (cos a/v)*(-slope G (G.rev e)) := by
    rw [sin_sub,hsin,← hderiv]
    field_simp <;> ring
  have hcpos : 0 < cos (a-θ) := by rw [hc]; positivity
  have ha := phase_bounds G e
  change -(π/2) < a ∧ a < π/2 at ha
  have hlo : -(π/2) < a-θ := by
    by_contra hn
    push Not at hn
    have hcos := cos_nonpos_of_pi_div_two_le_of_le (x := -(a-θ))
      (by linarith) (by linarith [G.angle_lt e,Real.pi_pos] )
    rw [cos_neg] at hcos
    linarith
  have hhi : a-θ < π/2 := by linarith [G.angle_pos e]
  have htan' : tan (a-θ) = -slope G (G.rev e)/w := by
    rw [tan_eq_sin_div_cos,hs,hc]
    field_simp
  have h := arctan_tan hlo hhi
  rw [htan',neg_div,arctan_neg] at h
  change -phase G (G.rev e) = a-θ at h
  change a + phase G (G.rev e) = θ
  linarith

/-- A positive-length nonbacktracking chain, with exact slope matching at every internal vertex. -/
inductive Route : E → E → ℝ → Prop where
  | one (e : E) : Route e e (G.angle e)
  | prepend {e f b : E} {l : ℝ} : tight G (G.rev e) f →
      Route f b l → Route e b (G.angle e+l)

theorem route_energy {a b : E} {l : ℝ} (h : Route G a b l) :
    energy G a = energy G b := by
  induction h with
  | one => rfl
  | @prepend e f b l ht h ih =>
    rw [← energy_rev G e,tight_energy G ht,ih]

theorem route_phase {a b : E} {l : ℝ} (h : Route G a b l) :
    l = phase G a + phase G (G.rev b) := by
  induction h with
  | one e => exact (phase_edge G e).symm
  | @prepend e f b l ht h ih =>
    have hp := phase_tight G ht
    have he := phase_edge G e
    linarith

theorem route_short {a b : E} {l : ℝ} (h : Route G a b l) :
    0 < l ∧ l < π := by
  constructor
  · induction h with
    | one e => exact G.angle_pos e
    | @prepend e f b l ht h ih => exact add_pos (G.angle_pos e) ih
  · rw [route_phase G h]
    linarith [(phase_bounds G a).2,(phase_bounds G (G.rev b)).2]

theorem field_shift_tight {e f : E} (ht : tight G (G.rev e) f) (t : ℝ) :
    field G e (G.angle e+t) = field G f t := by
  have he := field_end G e
  have hd := derivative_end G e
  have hvalue : G.value (G.tail f) = G.value (head G e) := by rw [← ht.1]; rfl
  have hslope : slope G f = -slope G (G.rev e) := by linarith [ht.2.2]
  unfold field at he ⊢
  unfold derivative at hd
  rw [cos_add, sin_add, hvalue, hslope, ← he, ← hd]
  ring

theorem route_field_end {a b : E} {l : ℝ} (h : Route G a b l) :
    field G a l = G.value (head G b) := by
  induction h with
  | one e => exact field_end G e
  | @prepend e f b l ht hr ih =>
    rw [field_shift_tight G ht,ih]

theorem route_sine_interpolation {a b : E} {l : ℝ} (h : Route G a b l) (t : ℝ) :
    field G a t =
      (sin (l-t)*G.value (G.tail a)+sin t*G.value (head G b))/sin l := by
  have hl := route_short G h
  have hsl := sin_pos_of_pos_of_lt_pi hl.1 hl.2
  have he := route_field_end G h
  rw [← he]
  unfold field
  rw [sin_sub]
  field_simp [ne_of_gt hsl]
  <;> ring

theorem route_append {a b c d : E} {l m : ℝ}
    (h₁ : Route G a b l) (ht : tight G (G.rev b) c) (h₂ : Route G c d m) :
    Route G a d (l+m) := by
  induction h₁ with
  | one e => exact Route.prepend ht h₂
  | @prepend e f b l hfirst hrest ih =>
    rw [add_assoc]
    exact Route.prepend hfirst (ih ht)

theorem route_reverse {a b : E} {l : ℝ} (h : Route G a b l) :
    Route G (G.rev b) (G.rev a) l := by
  induction h with
  | one e =>
    rw [← G.angle_rev e]
    exact Route.one _
  | @prepend e f b l ht hr ih =>
    have hturn : tight G (G.rev (G.rev f)) (G.rev e) := by
      rw [G.rev_rev]
      exact tight_symm G ht
    have h' := route_append G ih hturn (Route.one (G.rev e))
    rw [G.angle_rev,add_comm] at h'
    exact h'

section finite
variable [Fintype E] [DecidableEq V]

def rank (e : E) : ℕ := (univ.filter (fun a : E => slope G a < slope G e)).card

omit [DecidableEq V] in
theorem rank_lt {e f : E} (h : slope G f < slope G e) : rank G f < rank G e := by
  unfold rank
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  constructor
  · intro a ha
    simp only [mem_filter,mem_univ,true_and] at ha ⊢
    exact ha.trans h
  · intro he
    have hf : f ∈ (univ.filter (fun a : E => slope G a < slope G e)) := by simp [h]
    rw [← he] at hf
    simp at hf

omit [DecidableEq V] in
theorem step_rank {e f : E} (ht : tight G (G.rev e) f) : rank G f < rank G e := by
  apply rank_lt G
  linarith [ht.2.2,slope_sum_pos G e]

theorem continuation_to_resolved {outer : Bool} (hs : localSign G outer)
    (U : Finset V) (A : ℝ)
    (hmin : ∀ v ∈ U, ∃ e f, G.tail e = v ∧ tight G e f ∧ A ≤ energy G e)
    (a : E) (ha : energy G a = A) :
    ∃ b l, Route G a b l ∧ head G b ∉ U := by
  have aux : ∀ n : ℕ, ∀ a : E, rank G a = n → energy G a = A →
      ∃ b l, Route G a b l ∧ head G b ∉ U := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro a hRank ha
      by_cases hv : head G a ∈ U
      · obtain ⟨e,f,he,ht,hminE⟩ := hmin _ hv
        have he' : G.tail (G.rev a) = G.tail e := he.symm
        have hle := local_energy_min G hs ht he'
        have hrev := energy_rev G a
        have heq : energy G (G.rev a) = energy G e := by linarith
        obtain ⟨c,hc⟩ := equal_energy_tight G ht he' heq
        have hcr := step_rank G hc
        have hcE : energy G c = A := by
          rw [← tight_energy G hc,hrev,ha]
        obtain ⟨b,l,hr,hn⟩ := ih (rank G c) (by omega) c rfl hcE
        exact ⟨b,G.angle a+l,Route.prepend hc hr,hn⟩
      · exact ⟨a,G.angle a,Route.one a,hv⟩
  exact aux (rank G a) a rfl ha

/-- A minimal-energy unresolved vertex gives a two-sided tight arc between
resolved vertices, with strictly sub-pi total angle. -/
theorem minimal_energy_short_arc {outer : Bool} (hs : localSign G outer)
    (U : Finset V) (hU : U.Nonempty)
    (hpair : ∀ v ∈ U, ∃ e f, G.tail e = v ∧ tight G e f) :
    ∃ v ∈ U, ∃ e f a b l m,
      G.tail e = v ∧ tight G e f ∧ Route G e a l ∧ Route G f b m ∧
      head G a ∉ U ∧ head G b ∉ U ∧
      Route G (G.rev a) b (l+m) ∧ 0 < l+m ∧ l+m < π := by
  classical
  let F : V → ℝ := fun v => if hv : v ∈ U then energy G (Classical.choose (hpair v hv)) else 0
  obtain ⟨v,hv,hmin⟩ := Finset.exists_min_image U F hU
  let e := Classical.choose (hpair v hv)
  obtain ⟨f,he,ht⟩ := Classical.choose_spec (hpair v hv)
  change G.tail e = v at he
  change tight G e f at ht
  have hFe : F v = energy G e := by simp [F,hv,e]
  have hmin' (w : V) (hw : w ∈ U) :
      ∃ c d, G.tail c = w ∧ tight G c d ∧ energy G e ≤ energy G c := by
    let c := Classical.choose (hpair w hw)
    obtain ⟨d,hc,hd⟩ := Classical.choose_spec (hpair w hw)
    have hFc : F w = energy G c := by simp [F,hw,c]
    exact ⟨c,d,hc,hd,by rw [← hFe,← hFc]; exact hmin w hw⟩
  obtain ⟨a,l,hl,ha⟩ := continuation_to_resolved G hs U (energy G e) hmin' e rfl
  obtain ⟨b,m,hm,hb⟩ := continuation_to_resolved G hs U (energy G e) hmin' f (tight_energy G ht).symm
  have hturn : tight G (G.rev (G.rev e)) f := by simpa [G.rev_rev] using ht
  have hr := route_append G (route_reverse G hl) hturn hm
  have hshort := route_short G hr
  exact ⟨v,hv,e,f,a,b,l,m,he,ht,hl,hm,ha,hb,hr,hshort.1,hshort.2⟩

/-- Actual reciprocal chord at a missing vertex is certified by resolved endpoints
and the two positive angular sublengths, obtained rather than assumed. -/
theorem minimal_energy_endpoint_chord {outer : Bool} (hs : localSign G outer)
    (U : Finset V) (hU : U.Nonempty)
    (hpair : ∀ v ∈ U, ∃ e f, G.tail e = v ∧ tight G e f) :
    ∃ v ∈ U, ∃ e f a b l m,
      G.tail e = v ∧ tight G e f ∧ Route G e a l ∧ Route G f b m ∧
      head G a ∉ U ∧ head G b ∉ U ∧
      Route G (G.rev a) b (l+m) ∧
      0 < l ∧ 0 < m ∧ l+m < π ∧
      G.value v =
        (sin m * G.value (head G a) + sin l * G.value (head G b))/sin (l+m) := by
  obtain ⟨v,hv,e,f,a,b,l,m,he,ht,hl,hm,ha,hb,hr,_,hshort⟩ :=
    minimal_energy_short_arc G hs U hU hpair
  have hleft := route_field_end G (route_reverse G hl)
  have hv' : head G (G.rev e) = v := by simp [head,G.rev_rev,he]
  rw [hv'] at hleft
  have hinterp := route_sine_interpolation G hr l
  rw [hleft] at hinterp
  have hhead : G.tail (G.rev a) = head G a := rfl
  rw [hhead,show l+m-l=m by ring] at hinterp
  exact ⟨v,hv,e,f,a,b,l,m,he,ht,hl,hm,ha,hb,hr,(route_short G hl).1,
    (route_short G hm).1,hshort,hinterp⟩

/-- Abstract skeleton update rule: a short reciprocal chord between resolved
endpoints resolves the central vertex. This is geometric source behavior,
not a termination assumption. -/
def chordUpdate (U W : Finset V) : Prop :=
  ∀ v e f a b l m,
    G.tail e = v → tight G e f → Route G e a l → Route G f b m →
    head G a ∉ U → head G b ∉ U → 0 < l → 0 < m → l+m < π →
    G.value v =
      (sin m * G.value (head G a)+sin l*G.value (head G b))/sin (l+m) →
    v ∉ W

theorem update_strict {outer : Bool} (hs : localSign G outer)
    (U W : Finset V) (hU : U.Nonempty) (hmon : W ⊆ U)
    (hpair : ∀ v ∈ U, ∃ e f, G.tail e = v ∧ tight G e f)
    (hupdate : chordUpdate G U W) : W.card < U.card := by
  obtain ⟨v,hv,e,f,a,b,l,m,he,ht,hl,hm,ha,hb,hr,hlpos,hmpos,hshort,hchord⟩ :=
    minimal_energy_endpoint_chord G hs U hU hpair
  have hn := hupdate v e f a b l m he ht hl hm ha hb hlpos hmpos hshort hchord
  apply card_lt_card
  exact Finset.ssubset_iff_subset_ne.mpr ⟨hmon,fun heq => hn (heq ▸ hv)⟩

/-- Linear termination of any decreasing unresolved-set evolution implementing
the source reciprocal chord update and tight-pair property. -/
theorem linear_termination {outer : Bool} (hs : localSign G outer)
    (U : ℕ → Finset V)
    (hmon : ∀ k, U (k+1) ⊆ U k)
    (hpair : ∀ k v, v ∈ U k → ∃ e f, G.tail e = v ∧ tight G e f)
    (hupdate : ∀ k, chordUpdate G (U k) (U (k+1))) :
    U ((U 0).card) = ∅ := by
  have hbound (k : ℕ) : (U k).card ≤ (U 0).card-k := by
    induction k with
    | zero => simp
    | succ k ih =>
      by_cases he : U k = ∅
      · have hle := card_le_card (hmon k)
        rw [he] at hle
        simp at hle
        simp [hle]
      · have hnon := Finset.nonempty_iff_ne_empty.mpr he
        have hstrict := update_strict G hs (U k) (U (k+1)) hnon
          (hmon k) (hpair k) (hupdate k)
        omega
  apply card_eq_zero.mp
  have h := hbound ((U 0).card)
  omega

end finite
end
end ReciprocalEnergy

#print axioms ReciprocalEnergy.sin_angle_pos
#print axioms ReciprocalEnergy.slope_rev
#print axioms ReciprocalEnergy.field_sine_interpolation
#print axioms ReciprocalEnergy.field_pos
#print axioms ReciprocalEnergy.field_end
#print axioms ReciprocalEnergy.derivative_end
#print axioms ReciprocalEnergy.field_derivative
#print axioms ReciprocalEnergy.derivative_derivative
#print axioms ReciprocalEnergy.energy_conserved
#print axioms ReciprocalEnergy.energy_rev
#print axioms ReciprocalEnergy.slope_sum_pos
#print axioms ReciprocalEnergy.reciprocal_pair_identity
#print axioms ReciprocalEnergy.reciprocal_pair_outer
#print axioms ReciprocalEnergy.reciprocal_pair_inner
#print axioms ReciprocalEnergy.tight_symm
#print axioms ReciprocalEnergy.tight_energy
#print axioms ReciprocalEnergy.local_abs_min
#print axioms ReciprocalEnergy.local_energy_min
#print axioms ReciprocalEnergy.equal_energy_tight
#print axioms ReciprocalEnergy.phase_bounds
#print axioms ReciprocalEnergy.phase_tight
#print axioms ReciprocalEnergy.phase_edge
#print axioms ReciprocalEnergy.route_energy
#print axioms ReciprocalEnergy.route_phase
#print axioms ReciprocalEnergy.route_short
#print axioms ReciprocalEnergy.field_shift_tight
#print axioms ReciprocalEnergy.route_field_end
#print axioms ReciprocalEnergy.route_sine_interpolation
#print axioms ReciprocalEnergy.route_append
#print axioms ReciprocalEnergy.route_reverse
#print axioms ReciprocalEnergy.rank_lt
#print axioms ReciprocalEnergy.step_rank
#print axioms ReciprocalEnergy.continuation_to_resolved
#print axioms ReciprocalEnergy.minimal_energy_short_arc
#print axioms ReciprocalEnergy.minimal_energy_endpoint_chord
#print axioms ReciprocalEnergy.update_strict
#print axioms ReciprocalEnergy.linear_termination
