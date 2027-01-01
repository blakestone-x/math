import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

open scoped BigOperators
namespace OSI

noncomputable def g (α x : ℝ) := (α+x)^2/x
noncomputable def loss (α x y : ℝ) := y*x/(α+x)^2
noncomputable def u (α β d p : ℝ) := min α (d*β/p)
noncomputable def D (α β d p : ℝ) := loss α (u α β d p) (β/p)
noncomputable def F (α β d t : ℝ) :=
  β/α * (if t   ≤   1/(4*d) then Real.sqrt (d/t)-d else 1/(4*t))

theorem u_pos {α β d p : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d) (hp : 0<p) :
    0<u α β d p := by unfold u; exact lt_min ha (by positivity)
theorem tangent {α x z : ℝ} (hx : 0<x) (hz : 0<z) :
    g α x  ≥  g α z + (1-α^2/z^2)*(x-z) := by
  have h : g α x - (g α z + (1-α^2/z^2)*(x-z)) =
      α^2*(x-z)^2/(x*z^2) := by
    unfold g; field_simp; ring
  have h' : 0   ≤   α^2*(x-z)^2/(x*z^2) := by positivity
  linarith
theorem tangent_slope {α z : ℝ} (hz : 0<z) (ha : z  ≤  α) : 1-α^2/z^2  ≤  0 := by
  have h : z^2  ≤  α^2 := by nlinarith
  have h' : 1  ≤  α^2/z^2 := (le_div_iff₀ (by positivity)).2 (by linarith)
  linarith
theorem failure_g {α x y t : ℝ} (ha : 0<α) (hx : 0  ≤  x) (ht : 0<t)
    (h : t  ≤  loss α x y) : 0<x ∧ t*g α x  ≤  y := by
  have hx' : 0<x := by
    by_contra! hn
    have E : x=0 := le_antisymm hn hx
    simp [loss,E] at h
    linarith
  have h1 := (le_div_iff₀ (show 0<(α+x)^2 by positivity)).1 h
  refine ⟨hx',?_⟩
  unfold g
  rw [←mul_div_assoc,div_le_iff₀ hx']
  exact h1

-- The actual finite conditional Jensen step, without normalized-law assumptions.
theorem two_budget {ι : Type*} (s : Finset ι) (w x y : ι→ℝ)
    {α β d t : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d) (ht : 0<t)
    (hw : ∀ i∈s, 0  ≤  w i) (hx : ∀ i∈s, 0  ≤  x i ∧ x i  ≤  α)
    (hfail : ∀ i∈s, t  ≤  loss α (x i) (y i))
    (hX : (∑ i∈s,w i*x i)  ≤  d*β)
    (hY : (∑ i∈s,w i*y i)  ≤  β)
    (hp : 0<∑ i∈s,w i) :
    t  ≤  D α β d (∑ i∈s,w i) := by
  let p := ∑ i∈s,w i
  let z := u α β d p
  have hz : 0<z := u_pos ha hb hd hp
  have hzA : z  ≤  α := min_le_left .. 
  have hzP : z  ≤  d*β/p := min_le_right ..
  have hslope := tangent_slope hz hzA
  have hS : (∑ i∈s,w i*x i)  ≤  p*z := by
    have hSA : (∑ i∈s,w i*x i) ≤ p*α := by
      calc
        _  ≤  ∑ i∈s,w i*α := Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hx i hi).2 (hw i hi)
        _ = p*α := by rw [Finset.sum_mul]
    unfold z u
    by_cases h : α ≤ d*β/p
    · rwa [min_eq_left h]
    · rw [min_eq_right (le_of_not_ge h)]
      have E : p*(d*β/p)=d*β := by
        calc
          _ = d*β*(p/p) := by ring
          _ = _ := by rw [div_self (show p≠0 from hp.ne'),mul_one]
      rwa [E]
  have hpoint : ∀ i∈s, t*(g α z +(1-α^2/z^2)*(x i-z))   ≤   y i := by
    intro i hi
    obtain ⟨hxp,hyp⟩ := failure_g ha (hx i hi).1 ht (hfail i hi)
    exact (mul_le_mul_of_nonneg_left (tangent hxp hz) ht.le).trans hyp
  have H : t*(p*g α z +(1-α^2/z^2)*((∑ i∈s,w i*x i)-p*z))   ≤   β := by
    calc
      _ = ∑ i∈s,w i*(t*(g α z +(1-α^2/z^2)*(x i-z))) := by
        let c := 1-α^2/z^2
        change t*(p*g α z+c*((∑ i∈s,w i*x i)-p*z)) = _
        calc
          _ = (∑ i∈s,w i)*(t*g α z) + (∑ i∈s,w i*x i)*(t*c) -
                (∑ i∈s,w i)*(t*c*z) := by dsimp [p]; ring
          _ = ∑ i∈s,(w i*(t*g α z)+(w i*x i)*(t*c)-w i*(t*c*z)) := by
            rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_mul,Finset.sum_mul,Finset.sum_mul]
          _ = _ := Finset.sum_congr rfl fun i _ => by dsimp [c]; ring
      _   ≤   ∑ i∈s,w i*y i := Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hpoint i hi) (hw i hi)
      _   ≤   β := hY
  have H' : t*(p*g α z)  ≤  β := by
    have hh : 0  ≤  (1-α^2/z^2)*((∑ i∈s,w i*x i)-p*z) :=
      mul_nonneg_of_nonpos_of_nonpos hslope (sub_nonpos.mpr hS)
    exact (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right hh) ht.le).trans H
  unfold g at H'
  change t  ≤  loss α z (β/p)
  unfold loss
  apply (le_div_iff₀ (by positivity : 0<(α+z)^2)).2
  have h' : t*(p*(α+z)^2)  ≤  β*z := by
    have He : t*(p*((α+z)^2/z)) = t*(p*(α+z)^2)/z := by ring
    rw [He] at H'
    exact (div_le_iff₀ hz).1 H'
  apply (le_of_mul_le_mul_right _ hp)
  have He : β/p*z*p=β*z := by
    calc
      _ = β*z*(p/p) := by ring
      _ = _ := by rw [div_self (show p≠0 from hp.ne'),mul_one]
  rw [He]
  convert h' using 1 ; ring

theorem D_small {α β d p : ℝ} (ha : 0<α) (hb : 0<β) (_hd : 0<d) (hp : 0<p)
    (h : p  ≤  d*β/α) : D α β d p=β/(4*α*p) := by
  have h1 : α  ≤  d*β/p := (le_div_iff₀ hp).2 (by
    have := (le_div_iff₀ ha).1 h
    nlinarith)
  unfold D u loss
  rw [min_eq_left h1]
  field_simp
  ring

theorem D_large {α β d p : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d) (hp : 0<p)
    (h : d*β/α  ≤  p) : D α β d p=d*β^2/(α*p+d*β)^2 := by
  have h1 : d*β/p  ≤  α := (div_le_iff₀ hp).2 (by
    have := (div_le_iff₀ ha).1 h
    nlinarith)
  unfold D u loss
  rw [min_eq_right h1]
  have h2 : α+d*β/p ≠ 0 := by positivity
  field_simp

end OSI

#print axioms OSI.u_pos
#print axioms OSI.tangent
#print axioms OSI.tangent_slope
#print axioms OSI.failure_g
#print axioms OSI.two_budget
#print axioms OSI.D_small
#print axioms OSI.D_large
