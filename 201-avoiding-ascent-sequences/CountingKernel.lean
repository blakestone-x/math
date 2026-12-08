import CountingTree
import Lean

/-! Denominator-cleared counting kernel, coefficientwise over an arbitrary commutative ring. -/
open Lean Grind
namespace A202062.Counting

abbrev Label := Nat × Nat × Bool
variable {R : Type} [CommRing R]

private def sigma (f : α → R) : List α → R
  | [] => 0
  | a :: l => f a + sigma f l

private theorem sigma_append (f : α → R) (l m : List α) :
    sigma f (l ++ m) = sigma f l + sigma f m := by
  induction l with
  | nil => simp only [List.nil_append, sigma]; grind
  | cons a l ih => simp only [List.cons_append, sigma, ih]; grind

private theorem sigma_map (f : β → R) (g : α → β) (l : List α) :
    sigma f (l.map g) = sigma (fun a => f (g a)) l := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [sigma, ih]

private theorem sigma_range_succ (f : Nat → R) (n : Nat) :
    sigma f (List.range (n+1)) = sigma f (List.range n) + f n := by
  rw [List.range_succ, sigma_append]
  simp [sigma, Semiring.add_zero]

private theorem sigma_congr {l : List α} {f g : α → R} (h : ∀ a ∈ l, f a = g a) :
    sigma f l = sigma g l := by
  induction l with
  | nil => rfl
  | cons a l ih => rw [sigma, sigma, h a (by simp), ih (fun b hb => h b (by simp [hb]))]

private theorem sigma_flatMap (f : β → R) (g : α → List β) (l : List α) :
    sigma f (l.flatMap g) = sigma (fun a => sigma f (g a)) l := by
  induction l with
  | nil => rfl
  | cons a l ih => rw [List.flatMap_cons, sigma_append, ih]; rfl

private theorem sigma_scale (r : R) (f : α → R) (l : List α) :
    sigma (fun a => r * f a) l = r * sigma f l := by
  induction l with
  | nil => simp [sigma, Semiring.mul_zero]
  | cons a l ih =>
    simp only [sigma, ih]
    grind

private theorem sigma_zero (l : List α) : sigma (fun _ => (0 : R)) l = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [sigma, ih, Semiring.add_zero]

def wt (x y : R) (q : Label) : R := x^q.1 * y^q.2.1
def wlow (x y : R) (q : Label) : R := if q.2.2 then 0 else wt x y q
def whigh (x y : R) (q : Label) : R := if q.2.2 then wt x y q else 0

def evalF (l : List Label) (x y : R) : R := sigma (wt x y) l
def evalL (l : List Label) (x y : R) : R := sigma (wlow x y) l
def evalH (l : List Label) (x y : R) : R := sigma (whigh x y) l

theorem split_eval (l : List Label) (x y : R) :
    evalF l x y = evalL l x y + evalH l x y := by
  induction l with
  | nil => simp [evalF, evalL, evalH, sigma, Semiring.add_zero]
  | cons q l ih =>
    cases h : q.2.2 <;> simp only [evalF, evalL, evalH, sigma, wlow, whigh, h, Bool.false_eq_true,
      if_false, if_true] <;> change evalF l x y = _ at ih <;> grind [evalF, evalL, evalH]

private def geomL (x : R) (a : Nat) : R :=
  sigma (fun i => x^(i+1)) (List.range a)

private theorem geomL_identity (x : R) (a : Nat) :
    (1-x) * geomL x a = x * (1 - x^a) := by
  induction a with
  | zero => simp [geomL, sigma, Semiring.pow_zero]; grind
  | succ a ih =>
    have h : geomL x (a+1) = geomL x a + x^(a+1) := sigma_range_succ _ _
    rw [h]
    simp only [Semiring.pow_succ] at *
    grind

private def geomH (x y : R) (s : Nat) : R :=
  sigma (fun j => x^j * y^(s-j)) (List.range s)

private theorem geomH_succ (x y : R) (s : Nat) :
    geomH x y (s+1) = y * geomH x y s + x^s * y := by
  unfold geomH
  rw [sigma_range_succ, ← sigma_scale]
  have he := sigma_congr (l := List.range s)
    (f := fun j => x^j*y^(s+1-j)) (g := fun j => y*(x^j*y^(s-j))) (by
      intro j hj
      have hj' := List.mem_range.mp hj
      have h : s+1-j = (s-j)+1 := by omega
      change x^j*y^(s+1-j) = y*(x^j*y^(s-j))
      rw [h, Semiring.pow_succ]
      grind)
  rw [he]
  have he : s+1-s = 1 := by omega
  rw [he, Semiring.pow_one]

private theorem geomH_identity (x y : R) (s : Nat) :
    (y-x) * geomH x y s = y * (y^s - x^s) := by
  induction s with
  | zero => simp [geomH, sigma, Semiring.pow_zero]; grind
  | succ s ih =>
    rw [geomH_succ]
    simp only [Semiring.pow_succ] at *
    grind

private theorem one_pow' (a : Nat) : (1 : R)^a = 1 := by
  induction a with
  | zero => exact Semiring.pow_zero _
  | succ a ih => rw [Semiring.pow_succ, ih]; grind

private theorem low_step_point (q : Label) (x y : R) :
    (1-x) * evalL (step q) x y = x * (wt 1 y q - wt x y q) := by
  obtain ⟨a,s,h⟩ := q
  have hh : sigma (fun j : Nat => wlow x y (a+(j+1),s+1-(j+1),true)) (List.range s) = 0 := by
    simpa only [wlow, if_true] using (sigma_zero (R := R) (List.range s))
  have hr : sigma (fun i : Nat => wlow x y (i+1,s,false)) (List.range a) = y^s * geomL x a := by
    unfold geomL
    rw [← sigma_scale]
    apply sigma_congr
    intro i _
    simp only [wlow, Bool.false_eq_true, if_false, wt]
    grind
  simp only [evalL, step, sigma_append, sigma, sigma_map, wlow, wt, if_true,
    Bool.false_eq_true, if_false, one_pow'] at *
  grind [geomL_identity]

private theorem high_step_point (q : Label) (x y : R) :
    (y-x) * evalH (step q) x y =
      (y-x) * (whigh x y q + y*wlow x y q) + x*y * (wt x y q - wt x x q) := by
  obtain ⟨a,s,h⟩ := q
  have hl : sigma (fun i : Nat => whigh x y (i+1,s,false)) (List.range a) = 0 := by
    simpa only [whigh, Bool.false_eq_true, if_false] using (sigma_zero (R := R) (List.range a))
  have hr : sigma (fun j : Nat => whigh x y (a+(j+1),s+1-(j+1),true)) (List.range s) =
      x^(a+1) * geomH x y s := by
    unfold geomH
    rw [← sigma_scale]
    apply sigma_congr
    intro j _
    have he : s+1-(j+1) = s-j := by omega
    have he' : a+(j+1) = (a+1)+j := by omega
    simp only [whigh, if_true, wt, he, he', Semiring.pow_add]
    grind
  simp only [evalH, step, sigma_append, sigma, sigma_map]
  rw [hl, hr]
  cases h <;> simp only [wlow, whigh, Bool.false_eq_true, if_false, if_true, wt, Nat.add_zero] <;>
    simp only [Semiring.pow_succ] at * <;> grind [geomH_identity]

theorem low_step (l : List Label) (x y : R) :
    (1-x) * evalL (l.flatMap step) x y = x * (evalF l 1 y - evalF l x y) := by
  simp only [evalL, sigma_flatMap]
  induction l with
  | nil => simp [sigma, evalF]; grind
  | cons q l ih =>
    simp only [sigma, evalF] at *
    change (1-x) * (evalL (step q) x y + sigma (fun a => evalL (step a) x y) l) =
      x * ((wt 1 y q + sigma (wt 1 y) l) - (wt x y q + sigma (wt x y) l))
    have hp := low_step_point q x y
    change (1-x) * sigma (wlow x y) (step q) = _ at hp
    change (1-x) * (sigma (wlow x y) (step q) +
      sigma (fun a => sigma (wlow x y) (step a)) l) = _
    grind

theorem high_step (l : List Label) (x y : R) :
    (y-x) * evalH (l.flatMap step) x y =
    (y-x) * (evalH l x y + y*evalL l x y) + x*y * (evalF l x y - evalF l x x) := by
  simp only [evalH, sigma_flatMap]
  induction l with
  | nil => simp [sigma, evalF, evalL]; grind
  | cons q l ih =>
    simp only [sigma, evalF, evalL] at *
    change (y-x) * (evalH (step q) x y + sigma (fun a => evalH (step a) x y) l) =
      (y-x) * (whigh x y q + sigma (whigh x y) l + y*(wlow x y q + sigma (wlow x y) l)) +
      x*y * ((wt x y q + sigma (wt x y) l) - (wt x x q + sigma (wt x x) l))
    have hp := high_step_point q x y
    change (y-x) * sigma (whigh x y) (step q) = _ at hp
    change (y-x) * (sigma (whigh x y) (step q) +
      sigma (fun a => sigma (whigh x y) (step a)) l) = _
    grind


/-- Zero in all nonpositive degrees; index `n` means word length `n`. -/
def coeffEval (e : List Label → R → R → R) (n : Int) (x y : R) : R :=
  match n.toNat with
  | 0 => 0
  | k+1 => e (levels k) x y

def FC (n : Int) (x y : R) := coeffEval evalF n x y
def LC (n : Int) (x y : R) := coeffEval evalL n x y
def HC (n : Int) (x y : R) := coeffEval evalH n x y
def seed (n : Int) (y : R) : R := if n = 1 then y else 0

private theorem coeffEval_nonpos (e : List Label → R → R → R) {n : Int} (h : n ≤ 0) (x y : R) :
    coeffEval e n x y = 0 := by
  have hz : n.toNat = 0 := by omega
  simp [coeffEval, hz]

private theorem coeffEval_succ (e : List Label → R → R → R) (k : Nat) (x y : R) :
    coeffEval e ((k : Int)+1) x y = e (levels k) x y := by
  have h : ((k : Int)+1).toNat = k+1 := by omega
  simp [coeffEval, h]

theorem split_coeff (n : Int) (x y : R) : FC n x y = LC n x y + HC n x y := by
  unfold FC LC HC coeffEval
  split
  · grind
  · exact split_eval _ _ _

theorem low_coeff (n : Int) (x y : R) :
    (1-x) * LC n x y = x * (FC (n-1) 1 y - FC (n-1) x y) := by
  unfold LC FC
  by_cases hn : n ≤ 0
  · rw [coeffEval_nonpos _ hn, coeffEval_nonpos _ (by omega : n-1 ≤ 0),
      coeffEval_nonpos _ (by omega : n-1 ≤ 0)]
    grind
  by_cases h₁ : n = 1
  · subst n
    simp only [coeffEval, evalL, levels, sigma, wlow, if_true, Int.reduceSub, Int.toNat]
    grind
  · let k := (n-2).toNat
    have h₀ : n-1 = (k : Int)+1 := by dsimp [k]; omega
    have h₂ : n = ((k+1 : Nat) : Int)+1 := by omega
    rw [h₀,h₂,coeffEval_succ, coeffEval_succ, coeffEval_succ, levels]
    exact low_step _ _ _

theorem high_coeff (n : Int) (x y : R) :
    (y-x) * HC n x y =
      (y-x) * (seed n y + HC (n-1) x y + y*LC (n-1) x y) +
      x*y * (FC (n-1) x y - FC (n-1) x x) := by
  unfold HC LC FC seed
  by_cases hn : n ≤ 0
  · rw [coeffEval_nonpos _ hn, if_neg (by omega : n ≠ 1)]
    simp only [coeffEval_nonpos _ (by omega : n-1 ≤ 0)]
    grind
  by_cases h₁ : n = 1
  · subst n
    simp only [coeffEval, evalH, levels, sigma, whigh, wt, if_true,
      Int.reduceSub, Int.toNat, Semiring.pow_zero, Semiring.pow_one]
    grind
  · let k := (n-2).toNat
    have h₀ : n-1 = (k : Int)+1 := by dsimp [k]; omega
    have h₂ : n = ((k+1 : Nat) : Int)+1 := by omega
    rw [if_neg h₁, h₀,h₂, coeffEval_succ, coeffEval_succ, coeffEval_succ, coeffEval_succ, coeffEval_succ, levels]
    have h := high_step (levels k) x y
    grind

/-- Coefficients of the polynomial kernel
`z²xy² + (1-(1-z)x)((1-z)-zx)y - (1-z)x(1-(1-z)x)` in powers of z. -/
def k0 (x y : R) : R := (1-x)*(y-x)
def k1 (x y : R) : R := (x^2+x-1)*y + x-2*x^2
def k2 (x y : R) : R := x*y^2 - x*(1+x)*y + x^2

theorem kernel_expansion (z x y : R) :
    k0 x y + z*k1 x y + z^2*k2 x y =
      z^2*x*y^2 + (1-(1-z)*x)*((1-z)-z*x)*y - (1-z)*x*(1-(1-z)*x) := by
  unfold k0 k1 k2
  grind

/-- The manuscript's complete two-catalytic-variable equation, for every coefficient. -/
theorem counting_kernel (n : Int) (x y : R) :
    k0 x y * FC n x y + k1 x y * FC (n-1) x y + k2 x y * FC (n-2) x y =
      (1-x)*(y-x)*seed n y
      + x*(y-x) * FC (n-1) 1 y
      + (y-1)*x*(y-x) * FC (n-2) 1 y
      - x*y*(1-x) * FC (n-1) x x := by
  have hF := split_coeff n x y
  have hF' := split_coeff (n-1) x y
  have hL := low_coeff n x y
  have hL' := low_coeff (n-1) x y
  have hH := high_coeff n x y
  rw [show n-1-1 = n-2 by omega] at hL'
  unfold k0 k1 k2
  have hlin : (1-x)*(y-x)*FC n x y =
    (1-x)*(y-x)*seed n y + (1-x)*(y-x)*FC (n-1) x y +
    (y-x)*((1-x)*LC n x y + (y-1)*((1-x)*LC (n-1) x y)) +
    (1-x)*x*y*(FC (n-1) x y - FC (n-1) x x) := by grind
  rw [hL,hL'] at hlin
  grind

private theorem wt_ones (q : Label) : wt (1 : R) 1 q = 1 := by
  simp [wt, one_pow']; grind

private theorem evalF_ones_int (l : List Label) : evalF l (1 : Int) 1 = (l.length : Int) := by
  induction l with
  | nil => rfl
  | cons q l ih =>
    change wt (1 : Int) 1 q + evalF l 1 1 = _
    rw [wt_ones, ih]
    simp [Int.add_comm]

/-- Specializing the catalytic variables to 1 recovers the actual word count. -/
theorem counting_specialization (n : Nat) : FC ((n : Int)+1) (1 : Int) 1 = count (n+1) := by
  rw [FC, coeffEval_succ, evalF_ones_int, count_eq_levels_length]

#print axioms counting_kernel
#print axioms counting_specialization

end A202062.Counting
