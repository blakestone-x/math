import Error
namespace MIS

inductive State | A | B | C deriving DecidableEq

def stateWeight (t : Triple ℝ) : State→ℝ
  | .A => t.a
  | .B => t.b
  | .C => t.c

def assignmentWeight : List (Triple ℝ) → List State → ℝ
  | [],[] => 1
  | t::ts,s::ss => stateWeight t s * assignmentWeight ts ss
  | _,_ => 0

theorem state_bound (E : ℝ) (x y : Triple ℝ) (h : TripleBound E x y) (s : State) :
    Bound E (stateWeight x s) (stateWeight y s) := by
  cases s
  · exact h.1
  · exact h.2.1
  · exact h.2.2

theorem assignment_bound (E : ℝ) (hE : 1≤E) (xs : List Child)
    (h : ∀c∈xs, TripleBound (E^c.size) c.exact c.rounded) (ss : List State) :
    Bound (budget E xs) (assignmentWeight (xs.map Child.exact) ss)
      (assignmentWeight (xs.map Child.rounded) ss) := by
  induction xs generalizing ss with
  | nil => cases ss <;> simp [budget,assignmentWeight,Bound]
  | cons c cs ih =>
    cases ss with
    | nil => exact bound_zero _
    | cons s ss =>
      simp only [List.map_cons,assignmentWeight,budget_cons]
      exact bound_mul (pow_nonneg (by linarith) _) (budget_nonneg E (by linarith) cs)
        (state_bound _ _ _ (h c List.mem_cons_self) s)
        (ih (fun d hd => h d (List.mem_cons_of_mem c hd)) ss)

def assignmentMass (ts : List (Triple ℝ)) (ws : List (List State)) : ℝ :=
    (ws.map (assignmentWeight ts)).sum

theorem mass_bound (E : ℝ) (hE : 1≤E) (xs : List Child)
    (h : ∀c∈xs, TripleBound (E^c.size) c.exact c.rounded) (ws : List (List State)) :
    Bound (budget E xs) (assignmentMass (xs.map Child.exact) ws)
      (assignmentMass (xs.map Child.rounded) ws) := by
  induction ws with
  | nil => exact bound_zero _
  | cons w ws ih =>
    exact bound_add (assignment_bound E hE xs h w) ih

theorem mass_filter_le (ts : List (Triple ℝ)) (ws : List (List State)) (pred : List State→Bool)
    (h : ∀w∈ws,0≤assignmentWeight ts w) :
    assignmentMass ts (ws.filter pred)≤assignmentMass ts ws := by
  induction ws with
  | nil => rfl
  | cons w ws ih =>
    have hw := h w List.mem_cons_self
    have ht := ih (fun u hu => h u (List.mem_cons_of_mem w hu))
    cases he : pred w
    · simp [assignmentMass,he] at ht ⊢
      linarith
    · simp [assignmentMass,he] at ht ⊢
      linarith

/- Conditional state CDFs under any finite allowed assignment list, and
   any selected subset of those assignments. No cancellation, arbitrary
   prior sibling constraints and exact zero preservation included. -/
theorem arbitrary_cdf_error (δ : ℝ) (hδ : 0≤δ) (xs : List Child)
    (h : ∀c∈xs,TripleBound ((1+δ)^c.size) c.exact c.rounded)
    (ws : List (List State)) (pred : List State→Bool) (N : ℕ)
    (hs : (xs.map Child.size).sum≤N) (hN : (N:ℝ)*δ≤1/2)
    (hden : 0<assignmentMass (xs.map Child.exact) ws) :
    |assignmentMass (xs.map Child.rounded) (ws.filter pred) /
       assignmentMass (xs.map Child.rounded) ws -
      assignmentMass (xs.map Child.exact) (ws.filter pred) /
       assignmentMass (xs.map Child.exact) ws|≤2*N*δ := by
  let E := 1+δ
  have hE : 1≤E := by dsimp [E]; linarith
  have hb := mass_bound E hE xs h ws
  have ha := mass_bound E hE xs h (ws.filter pred)
  have hbudget : 1≤budget E xs := by unfold budget; exact one_le_pow₀ hE
  have hle := mass_filter_le (xs.map Child.exact) ws pred
    (fun w _ => (assignment_bound E hE xs h w).1)
  have hLE := mass_filter_le (xs.map Child.rounded) ws pred
    (fun w _ => (assignment_bound E hE xs h w).1.trans (assignment_bound E hE xs h w).2.1)
  have he := cdf_error hbudget hden ha hb hle hLE
  have hs' : (↑((xs.map Child.size).sum):ℝ)≤(N:ℝ) := by exact_mod_cast hs
  have hsmall : (↑((xs.map Child.size).sum):ℝ)*δ≤1/2 :=
    (mul_le_mul_of_nonneg_right hs' hδ).trans hN
  have hacc := accumulated_error δ hδ ((xs.map Child.size).sum) hsmall
  exact he.trans (hacc.trans (by nlinarith [mul_le_mul_of_nonneg_right hs' hδ]))

/- Exact normalized mantissa rounding. For input scale>0 and normalized
   mantissa x≥1, round up using b fractional bits. Renormalizing the
   overflow does not change this numeric value. -/
noncomputable def roundedMantissa (b : ℕ) (x : ℝ) : ℝ :=
    (Int.ceil ((2:ℝ)^b*x):ℝ)/(2:ℝ)^b

theorem upward_round_relative (b : ℕ) (x : ℝ) (hx : 1≤x) :
    Bound (1+1/(2:ℝ)^b) x (roundedMantissa b x) := by
  have hp : 0<(2:ℝ)^b := by positivity
  have hc1 := Int.le_ceil ((2:ℝ)^b*x)
  have hc2 := Int.ceil_lt_add_one ((2:ℝ)^b*x)
  unfold roundedMantissa Bound
  refine ⟨by linarith,?_,?_⟩
  · apply (le_div_iff₀ hp).2
    rw [mul_comm]
    exact hc1
  · apply (div_le_iff₀ hp).2
    have he : (1+1/(2:ℝ)^b)*x*(2:ℝ)^b=(2:ℝ)^b*x+x := by field_simp
    rw [he]
    linarith

theorem scaled_upward_round_relative (b : ℕ) (x scale : ℝ)
    (hx : 1≤x) (hs : 0<scale) :
    Bound (1+1/(2:ℝ)^b) (scale*x) (scale*roundedMantissa b x) := by
  obtain ⟨h1,h2,h3⟩ := upward_round_relative b x hx
  exact ⟨mul_nonneg hs.le h1,mul_le_mul_of_nonneg_left h2 hs.le,
    (mul_le_mul_of_nonneg_left h3 hs.le).trans (by ring_nf; exact le_rfl)⟩

end MIS

#print axioms MIS.state_bound
#print axioms MIS.assignment_bound
#print axioms MIS.mass_bound
#print axioms MIS.mass_filter_le
#print axioms MIS.arbitrary_cdf_error
#print axioms MIS.upward_round_relative
#print axioms MIS.scaled_upward_round_relative

