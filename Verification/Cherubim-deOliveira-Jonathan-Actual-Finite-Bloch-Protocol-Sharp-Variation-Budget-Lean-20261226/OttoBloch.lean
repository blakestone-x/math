import Mathlib.Geometry.Euclidean.Angle.Unoriented.TriangleInequality
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic

open Real InnerProductGeometry
open scoped RealInnerProductSpace
noncomputable section
namespace OttoBloch

abbrev Bloch := EuclideanSpace ℝ (Fin 3)
def vec (x y z : ℝ) : Bloch := WithLp.toLp 2 ![x,y,z]

@[simp] theorem vec_zero (x y z : ℝ) : vec x y z 0 = x := rfl
@[simp] theorem vec_one (x y z : ℝ) : vec x y z 1 = y := rfl
@[simp] theorem vec_two (x y z : ℝ) : vec x y z 2 = z := rfl

theorem inner_coordinates (a b : Bloch) :
    inner ℝ a b = a 0*b 0+a 1*b 1+a 2*b 2 := by
  rw [PiLp.inner_apply]
  rw [Fin.sum_univ_three]
  change b 0*a 0+b 1*a 1+b 2*a 2 = _
  ring

def meridian (u : ℝ) : Bloch := vec (sin u) 0 (cos u)
def ground (u : ℝ) : Bloch := meridian (u+π)

theorem meridian_unit (u : ℝ) : ‖meridian u‖ = 1 := by
  have h : ‖meridian u‖ ^ 2 = 1 := by
    rw [EuclideanSpace.real_norm_sq_eq]
    simp [Fin.sum_univ_three,meridian,sin_sq_add_cos_sq]
  nlinarith [norm_nonneg (meridian u)]

theorem meridian_inner (u v : ℝ) :
    inner ℝ (meridian u) (meridian v) = cos (u-v) := by
  rw [inner_coordinates, Real.cos_sub]
  simp [meridian]
  ring

theorem ground_unit (u : ℝ) : ‖ground u‖=1 := meridian_unit _

theorem meridian_angle (u v : ℝ) (h : |u-v|≤π) :
    angle (meridian u) (meridian v)=|u-v| := by
  unfold angle
  rw [meridian_inner, meridian_unit, meridian_unit]
  simp only [mul_one, div_one]
  rw [← Real.cos_abs, Real.arccos_cos (abs_nonneg _) h]

def rotY (u : ℝ) (r : Bloch) : Bloch :=
  vec (cos u*r 0+sin u*r 2) (r 1) (-sin u*r 0+cos u*r 2)
def rotZ (u : ℝ) (r : Bloch) : Bloch :=
  vec (cos u*r 0-sin u*r 1) (sin u*r 0+cos u*r 1) (r 2)

theorem rotY_inner (u : ℝ) (a b : Bloch) :
    inner ℝ (rotY u a) (rotY u b) = inner ℝ a b := by
  rw [inner_coordinates,inner_coordinates]
  simp [rotY]
  linear_combination (a 0*b 0+a 2*b 2)*sin_sq_add_cos_sq u

theorem rotZ_inner (u : ℝ) (a b : Bloch) :
    inner ℝ (rotZ u a) (rotZ u b) = inner ℝ a b := by
  rw [inner_coordinates,inner_coordinates]
  simp [rotZ]
  linear_combination (a 0*b 0+a 1*b 1)*sin_sq_add_cos_sq u

theorem rotY_norm (u : ℝ) (r : Bloch) : ‖rotY u r‖ = ‖r‖ := by
  have h := rotY_inner u r r
  rw [real_inner_self_eq_norm_sq,real_inner_self_eq_norm_sq] at h
  nlinarith [norm_nonneg (rotY u r), norm_nonneg r]

theorem rotZ_norm (u : ℝ) (r : Bloch) : ‖rotZ u r‖ = ‖r‖ := by
  have h := rotZ_inner u r r
  rw [real_inner_self_eq_norm_sq,real_inner_self_eq_norm_sq] at h
  nlinarith [norm_nonneg (rotZ u r), norm_nonneg r]

theorem rotY_meridian (u v : ℝ) : rotY u (meridian v)=meridian (v+u) := by
  ext i
  fin_cases i <;> simp [rotY,meridian,Real.sin_add,Real.cos_add] <;> ring

theorem rotZ_meridian_zero (u : ℝ) : rotZ u (meridian π)=meridian π := by
  ext i
  fin_cases i <;> simp [rotZ,meridian]

theorem rotZ_zero (r : Bloch) : rotZ 0 r=r := by
  ext i
  fin_cases i <;> simp [rotZ]

theorem rotY_cancel (u : ℝ) (r : Bloch) : rotY u (rotY (-u) r)=r := by
  ext i
  fin_cases i <;> simp [rotY,Real.sin_neg,Real.cos_neg] <;>
    first | linear_combination (r 0)*sin_sq_add_cos_sq u | linear_combination (r 2)*sin_sq_add_cos_sq u

theorem rotZ_pi_meridian (v : ℝ) : rotZ π (meridian v)=meridian (-v) := by
  ext i
  fin_cases i <;> simp [rotZ,meridian,Real.sin_neg,Real.cos_neg]

def hold (u t : ℝ) (r : Bloch) : Bloch := rotY u (rotZ t (rotY (-u) r))

theorem hold_norm (u t : ℝ) (r : Bloch) : ‖hold u t r‖ = ‖r‖ := by
  simp [hold,rotY_norm,rotZ_norm]

theorem hold_inner (u t : ℝ) (r s : Bloch) :
    inner ℝ (hold u t r) (hold u t s) = inner ℝ r s := by
  simp [hold,rotY_inner,rotZ_inner]

theorem hold_ground (u t : ℝ) : hold u t (ground u)=ground u := by
  unfold hold ground
  rw [rotY_meridian, show u+π+(-u)=π by ring, rotZ_meridian_zero, rotY_meridian]
  congr 1
  ring

theorem hold_angle (u t : ℝ) (r : Bloch) :
    angle (hold u t r) (ground u)=angle r (ground u) := by
  conv_lhs => rw [← hold_ground u t]
  unfold angle
  rw [hold_norm,hold_norm,hold_inner]

theorem hold_zero (u : ℝ) (r : Bloch) : hold u 0 r=r := by
  simp [hold,rotZ_zero,rotY_cancel]

theorem hold_pi (u v : ℝ) : hold u π (meridian v)=meridian (2*u-v) := by
  rw [hold,rotY_meridian,rotZ_pi_meridian,rotY_meridian]
  congr 1
  ring

theorem meridian_period (v : ℝ) : meridian (v+2*π)=meridian v := by
  ext i
  fin_cases i <;> simp [meridian,Real.sin_add_two_pi,Real.cos_add_two_pi]

theorem hold_pi_error (u e : ℝ) :
    hold u π (meridian (u+π+e))=meridian (u+π-e) := by
  rw [hold_pi, ← meridian_period (2*u-(u+π+e))]
  congr 1
  ring

def protocolVariation (u : ℝ) : List (ℝ×ℝ) → ℝ
  | []=>0
  | (v,_)::xs=>|v-u|+protocolVariation v xs
def finishAngle (u : ℝ) : List (ℝ×ℝ) → ℝ
  | []=>u
  | (v,_)::xs=>finishAngle v xs
def evolve (u : ℝ) (r : Bloch) : List (ℝ×ℝ) → Bloch
  | []=>r
  | (v,t)::xs=>evolve v (hold u t r) xs

theorem evolve_norm (p : List (ℝ×ℝ)) (u : ℝ) (r : Bloch) :
    ‖evolve u r p‖ = ‖r‖ := by
  induction p generalizing u r with
  | nil=> rfl
  | cons head tail ih=>
    rcases head with ⟨v,t⟩
    simp [evolve,ih,hold_norm]

theorem protocol_angle_bound (p : List (ℝ×ℝ)) (u : ℝ) (r : Bloch)
    (h : ∀ a ∈ p.map Prod.fst, 0≤a ∧ a≤π) (hu : 0≤u ∧ u≤π) :
    angle (evolve u r p) (ground (finishAngle u p)) ≤
      angle r (ground u)+protocolVariation u p := by
  induction p generalizing u r with
  | nil=> simp [evolve,finishAngle,protocolVariation]
  | cons head tail ih=>
    rcases head with ⟨v,t⟩
    have hv := h v (by simp)
    have ht : ∀ a∈tail.map Prod.fst, 0≤a ∧ a≤π := fun a ha=>h a (by simp [ha])
    have hb := ih v (hold u t r) ht hv
    have htri := angle_le_angle_add_angle (hold u t r) (ground u) (ground v)
    rw [hold_angle] at htri
    have hg : angle (ground u) (ground v) = |v-u| := by
      unfold ground
      rw [meridian_angle]
      · rw [show u+π-(v+π)=u-v by ring, abs_sub_comm]
      · rw [show u+π-(v+π)=u-v by ring, abs_le]
        exact ⟨by linarith [hu.1,hv.2],by linarith [hu.2,hv.1]⟩
    rw [hg] at htri
    simp only [evolve,finishAngle,protocolVariation]
    linarith

def adiabaticity (r : Bloch) (u : ℝ) : ℝ := (1+inner ℝ r (ground u))/2

theorem adiabaticity_angle (r : Bloch) (u : ℝ) (hr : ‖r‖=1) :
    adiabaticity r u = cos (angle r (ground u)/2)^2 := by
  have hc := cos_angle r (ground u)
  rw [hr,ground_unit,mul_one,div_one] at hc
  rw [adiabaticity,←hc]
  have hh := Real.cos_two_mul (angle r (ground u)/2)
  rw [show 2*(angle r (ground u)/2)=angle r (ground u) by ring] at hh
  linarith

theorem protocol_probability_bound (p : List (ℝ×ℝ)) (u : ℝ)
    (h : ∀ a ∈ p.map Prod.fst, 0≤a ∧ a≤π) (hu : 0≤u ∧ u≤π) :
    cos (min (protocolVariation u p) π/2)^2 ≤
      adiabaticity (evolve u (ground u) p) (finishAngle u p) := by
  have hunit : ‖evolve u (ground u) p‖=1 := by rw [evolve_norm,ground_unit]
  rw [adiabaticity_angle _ _ hunit]
  have hnonzero : ground u ≠ 0 := by
    intro hz
    have hnorm := ground_unit u
    simp [hz] at hnorm
  have hb := protocol_angle_bound p u (ground u) h hu
  rw [angle_self hnonzero,zero_add] at hb
  have ha := angle_nonneg (evolve u (ground u) p) (ground (finishAngle u p))
  have hp := angle_le_pi (evolve u (ground u) p) (ground (finishAngle u p))
  have hh := le_min hb hp
  have hc := Real.cos_le_cos_of_nonneg_of_le_pi (show 0≤angle (evolve u (ground u) p) (ground (finishAngle u p))/2 by linarith)
    (show min (protocolVariation u p) π/2≤π by have := min_le_right (protocolVariation u p) π; nlinarith [Real.pi_pos])
    (show angle (evolve u (ground u) p) (ground (finishAngle u p))/2≤min (protocolVariation u p) π/2 by linarith)
  have hcos : 0≤cos (min (protocolVariation u p) π/2) :=
    Real.cos_nonneg_of_mem_Icc ⟨by have := le_trans ha hh; linarith [Real.pi_pos],
      by have := min_le_right (protocolVariation u p) π; linarith⟩
  nlinarith


def signHold (e d : ℝ) : ℝ := if 0≤e*d then π else 0
def nextError (e d : ℝ) : ℝ := if 0≤e*d then -e-d else e-d

theorem nextError_abs (e d : ℝ) : |nextError e d|=|e|+|d| := by
  unfold nextError
  by_cases he : 0≤e <;> by_cases hd : 0≤d
  · rw [if_pos (mul_nonneg he hd),abs_of_nonpos (by linarith),abs_of_nonneg he,abs_of_nonneg hd]; ring
  · by_cases hz : e=0
    · subst e; simp
    · have hp : 0<e := lt_of_le_of_ne he (Ne.symm hz)
      rw [if_neg (not_le_of_gt (mul_neg_of_pos_of_neg hp (lt_of_not_ge hd))),
        abs_of_nonneg (by linarith),abs_of_nonneg he,abs_of_nonpos (le_of_lt (lt_of_not_ge hd))]; ring
  · by_cases hz : d=0
    · subst d; simp
    · have hp : 0<d := lt_of_le_of_ne hd (Ne.symm hz)
      rw [if_neg (not_le_of_gt (mul_neg_of_neg_of_pos (lt_of_not_ge he) hp)),
        abs_of_nonpos (by linarith),abs_of_nonpos (le_of_lt (lt_of_not_ge he)),abs_of_nonneg hd]; ring
  · rw [if_pos (mul_nonneg_of_nonpos_of_nonpos (le_of_lt (lt_of_not_ge he)) (le_of_lt (lt_of_not_ge hd))),
      abs_of_nonneg (by linarith),abs_of_nonpos (le_of_lt (lt_of_not_ge he)),abs_of_nonpos (le_of_lt (lt_of_not_ge hd))]; ring

theorem signHold_actual (u v e : ℝ) :
    hold u (signHold e (v-u)) (meridian (u+π+e)) =
      meridian (v+π+nextError e (v-u)) := by
  unfold signHold nextError
  split
  · rw [hold_pi_error]
    congr 1
    ring
  · rw [hold_zero]
    congr 1
    ring

def attainingProtocol (u e : ℝ) : List ℝ → List (ℝ×ℝ)
  | []=>[]
  | v::vs=>(v,signHold e (v-u))::attainingProtocol v (nextError e (v-u)) vs
def finalError (u e : ℝ) : List ℝ → ℝ
  | []=>e
  | v::vs=>finalError v (nextError e (v-u)) vs
def pathVariation (u : ℝ) : List ℝ → ℝ
  | []=>0
  | v::vs=>|v-u|+pathVariation v vs
def pathEnd (u : ℝ) : List ℝ → ℝ
  | []=>u
  | v::vs=>pathEnd v vs

theorem attainingProtocol_angles (p : List ℝ) (u e : ℝ) :
    (attainingProtocol u e p).map Prod.fst=p := by
  induction p generalizing u e with
  | nil=>rfl
  | cons v vs ih=>simp [attainingProtocol,ih]

theorem attaining_variation (p : List ℝ) (u e : ℝ) :
    protocolVariation u (attainingProtocol u e p)=pathVariation u p := by
  induction p generalizing u e with
  | nil=>rfl
  | cons v vs ih=>simp [attainingProtocol,protocolVariation,pathVariation,ih]

theorem attaining_endpoint (p : List ℝ) (u e : ℝ) :
    finishAngle u (attainingProtocol u e p)=pathEnd u p := by
  induction p generalizing u e with
  | nil=>rfl
  | cons v vs ih=>simp [attainingProtocol,finishAngle,pathEnd,ih]

theorem finalError_abs (p : List ℝ) (u e : ℝ) :
    |finalError u e p|=|e|+pathVariation u p := by
  induction p generalizing u e with
  | nil=>simp [finalError,pathVariation]
  | cons v vs ih=>
    simp [finalError,pathVariation,ih,nextError_abs]
    ring

theorem attaining_actual_state (p : List ℝ) (u e : ℝ) :
    evolve u (meridian (u+π+e)) (attainingProtocol u e p) =
      meridian (pathEnd u p+π+finalError u e p) := by
  induction p generalizing u e with
  | nil=>rfl
  | cons v vs ih=>
    simp only [evolve,attainingProtocol,pathEnd,finalError]
    rw [signHold_actual,ih]

theorem exact_attaining_protocol (p : List ℝ) (u : ℝ)
    (h : pathVariation u p≤π) :
    adiabaticity (evolve u (ground u) (attainingProtocol u 0 p)) (finishAngle u (attainingProtocol u 0 p)) =
      cos (pathVariation u p/2)^2 := by
  rw [attaining_endpoint]
  have heq : evolve u (ground u) (attainingProtocol u 0 p) =
    meridian (pathEnd u p+π+finalError u 0 p) := by
    simpa [ground] using attaining_actual_state p u 0
  rw [heq,adiabaticity_angle _ _ (meridian_unit _)]
  have ha : |finalError u 0 p|=pathVariation u p := by simpa using finalError_abs p u 0
  unfold ground
  rw [meridian_angle]
  · rw [show pathEnd u p+π+finalError u 0 p-(pathEnd u p+π)=finalError u 0 p by ring,ha]
  · simpa [show pathEnd u p+π+finalError u 0 p-(pathEnd u p+π)=finalError u 0 p by ring,ha] using h


def roundTrips (u v : ℝ) : ℕ → List ℝ
  | 0=>[]
  | k+1=>v::u::roundTrips u v k

theorem pathVariation_append (p q : List ℝ) (u : ℝ) :
    pathVariation u (p++q)=pathVariation u p+pathVariation (pathEnd u p) q := by
  induction p generalizing u with
  | nil=>simp [pathVariation,pathEnd]
  | cons v vs ih=>simp [pathVariation,pathEnd,ih]; ring

theorem pathEnd_append (p q : List ℝ) (u : ℝ) :
    pathEnd u (p++q)=pathEnd (pathEnd u p) q := by
  induction p generalizing u with
  | nil=>rfl
  | cons v vs ih=>simp [pathEnd,ih]

theorem roundTrips_end (u v : ℝ) (k : ℕ) : pathEnd u (roundTrips u v k)=u := by
  induction k with
  | zero=>rfl
  | succ k ih=>simp [roundTrips,pathEnd,ih]

theorem roundTrips_variation (u v : ℝ) (h : u≤v) (k : ℕ) :
    pathVariation u (roundTrips u v k)=2*k*(v-u) := by
  induction k with
  | zero=>simp [roundTrips,pathVariation]
  | succ k ih=>
    simp [roundTrips,pathVariation,ih,abs_of_nonneg (sub_nonneg.mpr h),abs_of_nonpos (sub_nonpos.mpr h)]
    ring

theorem roundTrips_bounded (u v : ℝ) (h : u≤v) (k : ℕ) :
    ∀ a∈roundTrips u v k, u≤a ∧ a≤v := by
  induction k with
  | zero=>simp [roundTrips]
  | succ k ih=>
    intro a ha
    simp only [roundTrips,List.mem_cons] at ha
    rcases ha with rfl|rfl|ha
    · exact ⟨h,le_rfl⟩
    · exact ⟨le_rfl,h⟩
    · exact ih a ha

theorem exact_budget_path (u v A : ℝ) (huv : u<v) (hA : v-u≤A) :
    ∃ p : List ℝ, pathEnd u p=v ∧ pathVariation u p=A ∧
      ∀ a∈p, u≤a ∧ a≤v := by
  let d := v-u
  have hd : 0<d := sub_pos.mpr huv
  let x := (A-d)/(2*d)
  have hx : 0≤x := div_nonneg (sub_nonneg.mpr hA) (by positivity)
  let k := ⌊x⌋₊
  have hk1 : (k:ℝ)≤x := Nat.floor_le hx
  have hk2 : x<(k:ℝ)+1 := Nat.lt_floor_add_one x
  let w := (A-d)/2-k*d
  have hw1 : 0≤w := by
    have h1 := (le_div_iff₀ (show 0<2*d by positivity)).mp hk1
    dsimp [w]
    linarith
  have hw2 : w<d := by
    have h1 := (div_lt_iff₀ (show 0<2*d by positivity)).mp hk2
    dsimp [w]
    linarith
  let p := roundTrips u v k ++ [u+w,u,v]
  refine ⟨p,?_,?_,?_⟩
  · simp [p,pathEnd_append,pathEnd]
  · rw [show p=roundTrips u v k ++ [u+w,u,v] from rfl,pathVariation_append,roundTrips_end,roundTrips_variation u v huv.le]
    simp only [pathVariation,add_zero,show u+w-u=w by ring,show u-(u+w)=-w by ring,
      abs_of_nonneg hw1,abs_neg,abs_of_nonneg (sub_nonneg.mpr huv.le)]
    dsimp [w,d]
    ring
  · intro a ha
    rw [show p=roundTrips u v k ++ [u+w,u,v] from rfl,List.mem_append] at ha
    rcases ha with ha|ha
    · exact roundTrips_bounded u v huv.le k a ha
    · simp only [List.mem_cons,List.not_mem_nil,or_false] at ha
      rcases ha with rfl|rfl|rfl
      · exact ⟨by linarith,by dsimp [d] at hw2; linarith⟩
      · exact ⟨le_rfl,huv.le⟩
      · exact ⟨huv.le,le_rfl⟩

theorem actual_sharp_variation_budget (u v B : ℝ) (huv : u<v) (hu : 0≤u)
    (hv : v≤π) (hB : v-u≤B) :
    ∃ p : List (ℝ×ℝ), finishAngle u p=v ∧
      (∀ a∈p.map Prod.fst,u≤a ∧ a≤v) ∧
      (∀ q∈p.map Prod.snd,q=0 ∨ q=π) ∧
      protocolVariation u p≤B ∧
      adiabaticity (evolve u (ground u) p) (finishAngle u p) = cos (min B π/2)^2 := by
  have hd : v-u≤π := by linarith
  obtain ⟨s,hs,hvar,hbound⟩ := exact_budget_path u v (min B π) huv (le_min hB hd)
  let p := attainingProtocol u 0 s
  have hholds (s : List ℝ) (u e : ℝ) : ∀ q∈(attainingProtocol u e s).map Prod.snd,q=0 ∨ q=π := by
    induction s generalizing u e with
    | nil=>simp [attainingProtocol]
    | cons a s ih=>
      intro q hq
      simp only [attainingProtocol,List.map_cons,List.mem_cons] at hq
      rcases hq with rfl|hq
      · unfold signHold; split <;> simp
      · exact ih a (nextError e (a-u)) q hq
  refine ⟨p,?_,?_,hholds s u 0,?_,?_⟩
  · exact (attaining_endpoint s u 0).trans hs
  · simpa [p,attainingProtocol_angles] using hbound
  · change protocolVariation u (attainingProtocol u 0 s)≤B
    rw [attaining_variation,hvar]
    exact min_le_left _ _
  · change adiabaticity (evolve u (ground u) (attainingProtocol u 0 s)) (finishAngle u (attainingProtocol u 0 s)) = _
    rw [exact_attaining_protocol s u (by rw [hvar]; exact min_le_right _ _),hvar]


theorem protocolVariation_nonneg (p : List (ℝ×ℝ)) (u : ℝ) :
    0≤protocolVariation u p := by
  induction p generalizing u with
  | nil=>simp [protocolVariation]
  | cons h t ih=>
    rcases h with ⟨a,b⟩
    simp only [protocolVariation]
    exact add_nonneg (abs_nonneg _) (ih a)

theorem finite_budget_universal_lower (u v B : ℝ) (p : List (ℝ×ℝ))
    (huv : u<v) (hu : 0≤u) (hv : v≤π)
    (hp : ∀ a∈p.map Prod.fst,u≤a ∧ a≤v) (hB : protocolVariation u p≤B) :
    cos (min B π/2)^2 ≤ adiabaticity (evolve u (ground u) p) (finishAngle u p) := by
  have h0 : ∀ a∈p.map Prod.fst,0≤a ∧ a≤π := by
    intro a ha
    exact ⟨le_trans hu (hp a ha).1,le_trans (hp a ha).2 hv⟩
  have hl := protocol_probability_bound p u h0 ⟨hu,by linarith⟩
  have hvar := protocolVariation_nonneg p u
  have hmin := min_le_min_right π hB
  have hnonneg : 0≤ min (protocolVariation u p) π := le_min hvar Real.pi_pos.le
  have hc := Real.cos_le_cos_of_nonneg_of_le_pi (show 0≤min (protocolVariation u p) π/2 by linarith)
    (show min B π/2≤π by have := min_le_right B π; linarith [Real.pi_pos])
    (show min (protocolVariation u p) π/2≤min B π/2 by linarith)
  have hcos : 0≤cos (min B π/2) :=
    Real.cos_nonneg_of_mem_Icc ⟨by linarith [Real.pi_pos],by have := min_le_right B π; linarith⟩
  exact le_trans (by nlinarith) hl

theorem finite_budget_exact_optimum (u v B : ℝ) (huv : u<v) (hu : 0≤u) (hv : v≤π)
    (hB : v-u≤B) :
    IsLeast {P : ℝ | ∃ p : List (ℝ×ℝ), finishAngle u p=v ∧
        (∀ a∈p.map Prod.fst,u≤a ∧ a≤v) ∧ protocolVariation u p≤B ∧
        P=adiabaticity (evolve u (ground u) p) (finishAngle u p)}
      (cos (min B π/2)^2) := by
  obtain ⟨p,hend,ha,_,hv',hopt⟩ := actual_sharp_variation_budget u v B huv hu hv hB
  refine ⟨⟨p,hend,ha,hv',hopt.symm⟩,?_⟩
  rintro P ⟨q,_,hq,hBq,rfl⟩
  exact finite_budget_universal_lower u v B q huv hu hv hq hBq

theorem quench_probability (u v : ℝ) :
    adiabaticity (ground u) v=(1+cos (u-v))/2 := by
  unfold adiabaticity ground
  rw [meridian_inner,show u+π-(v+π)=u-v by ring]

theorem explicit_three_jump_inversion (u : ℝ) :
    let v := u+π/3
    let p : List (ℝ×ℝ) := [(v,0),(u,π),(v,π)]
    adiabaticity (evolve u (ground u) p) (finishAngle u p)=0 ∧
      adiabaticity (ground u) v=3/4 ∧ protocolVariation u p=π := by
  dsimp only
  have hp : 0<π/3 := by positivity
  simp only [evolve,finishAngle,protocolVariation,hold_zero,ground,hold_pi]
  unfold adiabaticity ground
  rw [meridian_inner,meridian_inner]
  have h1 : 2*u-(2*(u+π/3)-(u+π))-(u+π/3+π) = -π := by ring
  have h2 : u+π-(u+π/3+π)=-(π/3) := by ring
  rw [h1,h2,Real.cos_neg,Real.cos_pi,Real.cos_neg,Real.cos_pi_div_three]
  have ha : |u+π/3-u|=π/3 := by rw [show u+π/3-u=π/3 by ring,abs_of_nonneg hp.le]
  have hb : |u-(u+π/3)|=π/3 := by rw [show u-(u+π/3)=-(π/3) by ring,abs_neg,abs_of_nonneg hp.le]
  rw [ha,hb]
  constructor
  · norm_num
  · constructor
    · norm_num
    · ring

end OttoBloch
#print axioms OttoBloch.vec_zero
#print axioms OttoBloch.vec_one
#print axioms OttoBloch.vec_two
#print axioms OttoBloch.inner_coordinates
#print axioms OttoBloch.meridian_unit
#print axioms OttoBloch.meridian_inner
#print axioms OttoBloch.ground_unit
#print axioms OttoBloch.meridian_angle
#print axioms OttoBloch.rotY_inner
#print axioms OttoBloch.rotZ_inner
#print axioms OttoBloch.rotY_norm
#print axioms OttoBloch.rotZ_norm
#print axioms OttoBloch.rotY_meridian
#print axioms OttoBloch.rotZ_meridian_zero
#print axioms OttoBloch.rotZ_zero
#print axioms OttoBloch.rotY_cancel
#print axioms OttoBloch.rotZ_pi_meridian
#print axioms OttoBloch.hold_norm
#print axioms OttoBloch.hold_inner
#print axioms OttoBloch.hold_ground
#print axioms OttoBloch.hold_angle
#print axioms OttoBloch.hold_zero
#print axioms OttoBloch.hold_pi
#print axioms OttoBloch.meridian_period
#print axioms OttoBloch.hold_pi_error
#print axioms OttoBloch.evolve_norm
#print axioms OttoBloch.protocol_angle_bound
#print axioms OttoBloch.adiabaticity_angle
#print axioms OttoBloch.protocol_probability_bound
#print axioms OttoBloch.nextError_abs
#print axioms OttoBloch.signHold_actual
#print axioms OttoBloch.attainingProtocol_angles
#print axioms OttoBloch.attaining_variation
#print axioms OttoBloch.attaining_endpoint
#print axioms OttoBloch.finalError_abs
#print axioms OttoBloch.attaining_actual_state
#print axioms OttoBloch.exact_attaining_protocol
#print axioms OttoBloch.pathVariation_append
#print axioms OttoBloch.pathEnd_append
#print axioms OttoBloch.roundTrips_end
#print axioms OttoBloch.roundTrips_variation
#print axioms OttoBloch.roundTrips_bounded
#print axioms OttoBloch.exact_budget_path
#print axioms OttoBloch.actual_sharp_variation_budget
#print axioms OttoBloch.protocolVariation_nonneg
#print axioms OttoBloch.finite_budget_universal_lower
#print axioms OttoBloch.finite_budget_exact_optimum
#print axioms OttoBloch.quench_probability
#print axioms OttoBloch.explicit_three_jump_inversion
