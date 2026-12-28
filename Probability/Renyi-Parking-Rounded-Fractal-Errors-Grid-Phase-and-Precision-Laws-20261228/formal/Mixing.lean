import Poincare

/-! Quantitative mixing on the integer grid. Each independent digit
    adds h with mass P or zero with mass Q. The step h may differ
    from digit to digit and is assumed invertible modulo the grid. -/
namespace Pixel

def advance (P Q h : Int) (f : Int → Int) (x : Int) := Q*f x + P*f (x+h)

def walk (P Q : Int) : List Int → (Int → Int) → (Int → Int)
  | [], f => f
  | h::hs, f => advance P Q h (walk P Q hs f)

def contraction (D P Q : Int) : Int := (P+Q)*(P+Q)*(D*D)-P*Q

theorem advance_periodic {D : Int} {f : Int → Int}
    (p : periodic D f) (P Q h : Int) : periodic D (advance P Q h f) := by
  intro i
  unfold advance
  rw [Int.add_right_comm i D h, p, p]

theorem advance_total {D : Int} (hd : 0 < D) {f : Int → Int}
    (p : periodic D f) (P Q h : Int) :
    total D.toNat (advance P Q h f) = (P+Q)*total D.toNat f := by
  unfold advance
  rw [total_add,total_mul,total_mul,total_shift hd p,Int.add_mul,Int.add_comm]

theorem walk_periodic {D : Int} {f : Int → Int}
    (p : periodic D f) (P Q : Int) (hs : List Int) :
    periodic D (walk P Q hs f) := by
  induction hs with
  | nil => exact p
  | cons h hs ih => exact advance_periodic ih _ _ _

theorem walk_total {D : Int} (hd : 0 < D) {f : Int → Int}
    (p : periodic D f) (P Q : Int) (hs : List Int) :
    total D.toNat (walk P Q hs f) = (P+Q)^hs.length*total D.toNat f := by
  induction hs with
  | nil => simp [walk]
  | cons h hs ih =>
    rw [walk,advance_total hd (walk_periodic p _ _ _),ih,List.length_cons,
      Int.pow_succ,Int.mul_comm ((P+Q)^hs.length) (P+Q), Int.mul_assoc]

theorem local_energy (a b P Q : Int) :
    (Q*a+P*b)*(Q*a+P*b) =
      (P+Q)*(Q*(a*a)+P*(b*b)) - P*Q*((b-a)*(b-a)) := by
  simp only [Int.mul_add,Int.add_mul,Int.sub_mul,Int.mul_sub,
    Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  omega

theorem dissipation {D : Int} (hd : 0 < D) {f : Int → Int}
    (p : periodic D f) (P Q h : Int) :
    energy D (advance P Q h f) =
      (P+Q)*((P+Q)*energy D f) - P*Q*energy D (changeBy h f) := by
  have loc : (fun x => advance P Q h f x * advance P Q h f x) =
      fun x => (P+Q)*advance P Q h (fun y => f y*f y) x -
        P*Q*(changeBy h f x*changeBy h f x) := by
    funext x
    exact local_energy _ _ _ _
  unfold energy
  rw [loc,total_sub,total_mul,total_mul D.toNat (P*Q),
    advance_total hd (periodic_square p)]

theorem step_contraction {D P Q h : Int} (hd : 0 < D) (hp : 0 ≤ P)
    (hq : 0 ≤ Q) (step : unitStep D h)
    {f : Int → Int} (p : periodic D f) (cent : total D.toNat f = 0) :
    D*D*energy D (advance P Q h f) ≤ contraction D P Q * energy D f := by
  rw [dissipation hd p]
  have d := Int.mul_le_mul_of_nonneg_left (poincare hd step p cent) (Int.mul_nonneg hp hq)
  rw [contraction]
  simp only [Int.mul_sub,Int.sub_mul,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm] at d ⊢
  omega

theorem contraction_nonneg {D P Q : Int} (hd : 0 < D) (hp : 0 ≤ P)
    (hq : 0 ≤ Q) : 0 ≤ contraction D P Q := by
  let M := P+Q
  have a : P*Q ≤ M*M := Int.mul_le_mul (by omega) (by omega) hq (by omega)
  have b : 1*1 ≤ D*D := Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
  have c := Int.mul_le_mul_of_nonneg_left b (square_nonneg M)
  simp only [Int.one_mul,Int.mul_one] at c
  change 0 ≤ M*M*(D*D)-P*Q
  omega

theorem iterate_contraction {D P Q : Int} (hd : 0 < D) (hp : 0 ≤ P)
    (hq : 0 ≤ Q) (hs : List Int) (steps : ∀ h ∈ hs, unitStep D h)
    {f : Int → Int} (p : periodic D f) (cent : total D.toNat f = 0) :
    (D*D)^hs.length*energy D (walk P Q hs f) ≤
      contraction D P Q ^ hs.length * energy D f := by
  induction hs with
  | nil => exact Int.le_refl _
  | cons h hs ih =>
    have per := walk_periodic p P Q hs
    have tz : total D.toNat (walk P Q hs f) = 0 := by
      rw [walk_total hd p,cent,Int.mul_zero]
    have a := step_contraction hd hp hq (steps h (by simp)) per tz
    have b := ih (fun i hi => steps i (by simp [hi]))
    have nn (n : Nat) : 0 ≤ (D*D)^n := by
      induction n with
      | zero => simp
      | succ n ih => rw [Int.pow_succ]; exact Int.mul_nonneg ih (square_nonneg D)
    have e := Int.mul_le_mul_of_nonneg_left a (nn hs.length)
    have k := Int.mul_le_mul_of_nonneg_left b (contraction_nonneg hd hp hq)
    rw [List.length_cons, Int.pow_succ, Int.pow_succ, walk,
        Int.mul_comm (contraction D P Q ^ hs.length) (contraction D P Q), Int.mul_assoc, Int.mul_assoc (contraction D P Q)]
    rw [Int.mul_left_comm ((D*D)^hs.length) (contraction D P Q)] at e
    exact Int.le_trans e k

end Pixel
