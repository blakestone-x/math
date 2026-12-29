import Mathlib.Tactic

open Finset
namespace ParkingLaw

variable {K : Type*} [Fintype K] [DecidableEq K]

def mass (m : K → ℝ) : ℝ := ∑ k, m k

def choiceMass (s : ℝ) (m : K → ℝ) : Option K → ℝ
  | none => s
  | some k => m k

def selected (new : K) : Option K → K
  | none => new
  | some k => k

def updateMass (new : K) (a : ℝ) (m : K → ℝ) (o : Option K) : K → ℝ :=
  fun k => m k + if k=selected new o then a else 0

noncomputable def updateWeight (s : ℝ) (m : K → ℝ) (o : Option K) : ℝ :=
  choiceMass s m o / (s+mass m)

theorem update_total (new : K) (a : ℝ) (m : K → ℝ) (o : Option K) :
    mass (updateMass new a m o)=mass m+a := by
  unfold mass updateMass
  rw [sum_add_distrib]
  simp

omit [Fintype K] in
theorem update_nonnegative (new : K) (a : ℝ) (m : K → ℝ) (o : Option K)
    (ha : 0 ≤ a) (hm : ∀ k, 0 ≤ m k) :
    ∀ k, 0 ≤ updateMass new a m o k := by
  intro k
  unfold updateMass
  split <;> linarith [hm k]

omit [DecidableEq K] in
theorem choice_normalized (s : ℝ) (m : K → ℝ) (hs : 0 < s) (hm : ∀ k,0 ≤ m k) :
    ∑ o : Option K, updateWeight s m o=1 := by
  have h : 0 < s+mass m := by unfold mass; linarith [sum_nonneg (s:=univ) (fun k _ => hm k)]
  unfold updateWeight
  rw [← sum_div, Fintype.sum_option]
  change (s+∑ k,m k)/(s+mass m)=1
  exact div_self h.ne'

omit [DecidableEq K] in
theorem choice_nonnegative (s : ℝ) (m : K → ℝ) (hs : 0 < s) (hm : ∀ k,0 ≤ m k) (o : Option K) :
    0 ≤ updateWeight s m o := by
  apply div_nonneg
  · cases o with
    | none => exact hs.le
    | some k => exact hm k
  · unfold mass
    linarith [sum_nonneg (s:=univ) (fun k _ => hm k)]

def lucky : Option K → Bool
  | none => true
  | some _ => false

noncomputable def luckyFactor (s M : ℝ) (b : Bool) : ℝ :=
  if b then s/(s+M) else M/(s+M)

omit [DecidableEq K] in
theorem one_step_lucky (s : ℝ) (m : K → ℝ) (b : Bool) :
    ∑ o : Option K, (if lucky o=b then updateWeight s m o else 0)=luckyFactor s (mass m) b := by
  cases b
  · rw [Fintype.sum_option]
    simp [lucky,updateWeight,choiceMass,luckyFactor,mass, sum_div]
  · rw [Fintype.sum_option]
    simp [lucky,updateWeight,choiceMass,luckyFactor]

/-- Exact law of a specified lucky bit sequence, summed over every membership path. -/
noncomputable def luckyLaw (s : ℝ) (m : K → ℝ)
    (steps : List (K × ℝ × Bool)) : ℝ :=
  match steps with
  | [] => 1
  | (new,a,b)::tail =>
    ∑ o : Option K, if lucky o=b then
      updateWeight s m o * luckyLaw s (updateMass new a m o) tail else 0

noncomputable def independentLaw (s M : ℝ) (steps : List (K × ℝ × Bool)) : ℝ :=
  match steps with
  | [] => 1
  | (_,a,b)::tail => luckyFactor s M b * independentLaw s (M+a) tail

theorem lucky_independent (s : ℝ) (steps : List (K × ℝ × Bool)) :
    ∀ m : K → ℝ, luckyLaw s m steps=independentLaw s (mass m) steps := by
  induction steps with
  | nil => intro m; rfl
  | cons step tail ih =>
    obtain ⟨new,a,b⟩ := step
    intro m
    simp only [luckyLaw,independentLaw,ih,update_total]
    have h : (∑ o : Option K, if lucky o=b then updateWeight s m o * independentLaw s (mass m+a) tail else 0) =
      (∑ o : Option K, if lucky o=b then updateWeight s m o else 0) * independentLaw s (mass m+a) tail := by
      rw [sum_mul]
      apply sum_congr rfl
      intro o _
      split <;> simp_all
    rw [h,one_step_lucky]

/-- All membership paths have total weight one. -/
noncomputable def totalLaw (s : ℝ) (m : K → ℝ) (steps : List (K × ℝ)) : ℝ :=
  match steps with
  | [] => 1
  | (new,a)::tail =>
    ∑ o : Option K, updateWeight s m o * totalLaw s (updateMass new a m o) tail

theorem total_normalized (s : ℝ) (hs : 0 < s) (steps : List (K × ℝ))
    (ha : ∀ p ∈ steps, 0 ≤ p.2) :
    ∀ m : K → ℝ, (∀ k, 0 ≤ m k) → totalLaw s m steps=1 := by
  induction steps with
  | nil => intro m hm; rfl
  | cons p tail ih =>
    obtain ⟨new,a⟩ := p
    intro m hm
    have ha' : 0 ≤ a := ha (new,a) (by simp)
    have hat : ∀ p ∈ tail, 0 ≤ p.2 := fun p hp => ha p (by simp [hp])
    simp only [totalLaw]
    have he : ∀ o, totalLaw s (updateMass new a m o) tail=1 :=
      fun o => ih hat _ (update_nonnegative new a m o ha' hm)
    simp_rw [he,mul_one]
    exact choice_normalized s m hs hm

/-- Weight and inverse-volume multipliers on a single membership chamber. -/
noncomputable def pathProb (s : ℝ) (m : K → ℝ) (steps : List (K × ℝ × Option K)) : ℝ :=
  match steps with
  | [] => 1
  | (new,a,o)::tail => updateWeight s m o * pathProb s (updateMass new a m o) tail

noncomputable def chamberVolume (s : ℝ) (m : K → ℝ) (steps : List (K × ℝ × Option K)) : ℝ :=
  match steps with
  | [] => 1
  | (new,a,o)::tail => choiceMass s m o * chamberVolume s (updateMass new a m o) tail

noncomputable def rectangleVolume (s M : ℝ) (steps : List (K × ℝ × Option K)) : ℝ :=
  match steps with
  | [] => 1
  | (_,a,_)::tail => (s+M)*rectangleVolume s (M+a) tail

theorem path_weight_telescopes (s : ℝ) (hs : 0 < s) (steps : List (K × ℝ × Option K))
    (ha : ∀ p ∈ steps, 0 ≤ p.2.1) :
    ∀ m : K → ℝ, (∀ k,0 ≤ m k) →
      pathProb s m steps * rectangleVolume s (mass m) steps=chamberVolume s m steps := by
  induction steps with
  | nil => intro m hm; simp [pathProb,rectangleVolume,chamberVolume]
  | cons p tail ih =>
    obtain ⟨new,a,o⟩ := p
    intro m hm
    have ha' : 0 ≤ a := ha (new,a,o) (by simp)
    have hat : ∀ p ∈ tail, 0 ≤ p.2.1 := fun p hp => ha p (by simp [hp])
    have h := ih hat (updateMass new a m o) (update_nonnegative new a m o ha' hm)
    rw [update_total] at h
    simp only [pathProb,rectangleVolume,chamberVolume,updateWeight]
    have ht : s+mass m≠0 := by
      unfold mass
      have hh := sum_nonneg (s:=univ) (fun k _ => hm k)
      linarith
    calc
      _ = (choiceMass s m o / (s+mass m)*(s+mass m))*
        (pathProb s (updateMass new a m o) tail*rectangleVolume s (mass m+a) tail) := by ring
      _ = _ := by rw [div_mul_cancel₀ _ ht,h]

omit [Fintype K] [DecidableEq K] in
theorem rectangle_positive (s : ℝ) (hs : 0 < s) (steps : List (K × ℝ × Option K))
    (ha : ∀ p ∈ steps, 0 ≤ p.2.1) :
    ∀ M ≥ 0, 0 < rectangleVolume s M steps := by
  induction steps with
  | nil => intro M hM; norm_num [rectangleVolume]
  | cons p tail ih =>
    obtain ⟨new,a,o⟩ := p
    intro M hM
    have ha' : 0 ≤ a := ha (new,a,o) (by simp)
    have hat : ∀ p ∈ tail, 0 ≤ p.2.1 := fun p hp => ha p (by simp [hp])
    exact mul_pos (by linarith) (ih hat (M+a) (by linarith))

theorem constant_chamber_density (s : ℝ) (hs : 0 < s) (steps : List (K × ℝ × Option K))
    (ha : ∀ p ∈ steps, 0 ≤ p.2.1) (m : K → ℝ) (hm : ∀ k,0 ≤ m k)
    (hvol : chamberVolume s m steps≠0) :
    pathProb s m steps / chamberVolume s m steps =
      1 / rectangleVolume s (mass m) steps := by
  have h := path_weight_telescopes s hs steps ha m hm
  have hM : 0 ≤ mass m := sum_nonneg (s:=univ) (fun k _ => hm k)
  have hR := rectangle_positive s hs steps ha (mass m) hM
  apply (div_eq_div_iff hvol hR.ne').mpr
  simpa using h

/-- A joining car's own offset, plus its earlier founder's anchor; no anchor for trailer. -/
def chamberMatrix {n : ℕ} (founder : Fin n → Option (Fin n)) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j => if i=j then 1 else if founder i=some j then 1 else 0

theorem chamber_jacobian {n : ℕ} (founder : Fin n → Option (Fin n))
    (h : ∀ i j, founder i=some j → j < i) :
    (chamberMatrix founder).det=1 := by
  have htri : (chamberMatrix founder).BlockTriangular (OrderDual.toDual : Fin n → (Fin n)ᵒᵈ) := by
    intro i j hij
    change i < j at hij
    have hn : i≠j := ne_of_lt hij
    have hf : founder i≠some j := fun he => (not_lt_of_ge hij.le) (h i j he)
    simp [chamberMatrix,hn,hf]
  rw [Matrix.det_of_lowerTriangular _ htri]
  simp [chamberMatrix]

theorem chamber_affine_map {n : ℕ} (founder : Fin n → Option (Fin n))
    (h : ∀ i j, founder i=some j → j < i)
    (p : Fin n → ℝ) (i : Fin n) :
    (chamberMatrix founder).mulVec p i = p i + (match founder i with | none => 0 | some j => p j) := by
  classical
  unfold Matrix.mulVec dotProduct
  have hh : ∀ j, chamberMatrix founder i j*p j =
      (if j=i then p j else 0)+(if founder i=some j then p j else 0) := by
    intro j
    by_cases hij : i=j
    · subst j
      have hf : founder i≠some i := fun he => (lt_irrefl i) (h i i he)
      simp [chamberMatrix,hf]
    · simp [chamberMatrix,hij,Ne.symm hij,ite_mul]
  simp_rw [hh,sum_add_distrib]
  simp
  cases founder i <;> simp

end ParkingLaw

#print axioms ParkingLaw.update_total
#print axioms ParkingLaw.update_nonnegative
#print axioms ParkingLaw.choice_normalized
#print axioms ParkingLaw.choice_nonnegative
#print axioms ParkingLaw.one_step_lucky
#print axioms ParkingLaw.lucky_independent
#print axioms ParkingLaw.total_normalized
#print axioms ParkingLaw.path_weight_telescopes
#print axioms ParkingLaw.rectangle_positive
#print axioms ParkingLaw.constant_chamber_density
#print axioms ParkingLaw.chamber_jacobian
#print axioms ParkingLaw.chamber_affine_map
