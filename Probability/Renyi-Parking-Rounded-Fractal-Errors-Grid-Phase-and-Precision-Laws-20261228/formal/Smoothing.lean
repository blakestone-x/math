import Discrepancy

/-! Dimension-free prefactor once a quadratic number of steps have been used. -/
namespace Pixel

theorem one_max {P Q : Int} (hp : 0 ≤ P) (hq : 0 ≤ Q)
    (f : Int → Int) (x h : Int) :
    ∃ y, advance P Q h f x * advance P Q h f x ≤ (P+Q)*(P+Q)*(f y*f y) := by
  let a := f x
  let b := f (x+h)
  have k := local_energy a b P Q
  have nn := Int.mul_nonneg (Int.mul_nonneg hp hq) (square_nonneg (b-a))
  by_cases e : a*a ≤ b*b
  · refine ⟨x+h, ?_⟩
    change (Q*a+P*b)*(Q*a+P*b) ≤ (P+Q)*(P+Q)*(b*b)
    rw [k,Int.mul_assoc (P+Q) (P+Q),Int.add_mul P Q (b*b)]
    have hw : Q*(a*a)+P*(b*b) ≤ P*(b*b)+Q*(b*b) := by
      have ht := Int.mul_le_mul_of_nonneg_left e hq
      omega
    have u := Int.mul_le_mul_of_nonneg_left hw (show 0 ≤ P+Q by omega)
    omega
  · refine ⟨x, ?_⟩
    change (Q*a+P*b)*(Q*a+P*b) ≤ (P+Q)*(P+Q)*(a*a)
    rw [k,Int.mul_assoc (P+Q) (P+Q),Int.add_mul P Q (a*a)]
    have hw : Q*(a*a)+P*(b*b) ≤ P*(a*a)+Q*(a*a) := by
      have ht := Int.mul_le_mul_of_nonneg_left (show b*b ≤ a*a by omega) hp
      omega
    have u := Int.mul_le_mul_of_nonneg_left hw (show 0 ≤ P+Q by omega)
    omega

theorem step_smoothing {D P Q h : Int} (hd : 0 < D) (hp : 0 ≤ P)
    (hq : 0 ≤ Q) (step : unitStep D h)
    {f : Int → Int} (p : periodic D f) (cent : total D.toNat f = 0)
    (x : Int) (n : Nat) :
    let m := (P+Q)*(P+Q)
    ∃ y : Int,
      P*Q*((n : Int)+1)*(advance P Q h f x * advance P Q h f x) +
        m*(D*energy D (advance P Q h f)) ≤
      m*(P*Q*(n : Int)*(f y*f y)+m*(D*energy D f)) := by
  obtain ⟨y,hy⟩ := one_max hp hq f x h
  refine ⟨y,?_⟩
  have em := local_poincare hd step p cent y
  have l := Int.mul_nonneg hp hq
  have z := Int.mul_le_mul_of_nonneg_left hy (Int.mul_nonneg l (show 0 ≤ (n:Int)+1 by omega))
  have a := Int.mul_le_mul_of_nonneg_left em (Int.mul_nonneg l (square_nonneg (P+Q)))
  rw [dissipation hd p]
  generalize P+Q = M at z a ⊢
  simp only [Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul,Int.mul_one,
     Int.mul_assoc,Int.mul_left_comm, Int.mul_comm] at z a ⊢
  omega

theorem smoothing {D P Q : Int} (hd : 0 < D) (hp : 0 ≤ P)
    (hq : 0 ≤ Q) (hs : List Int) (steps : ∀ h ∈ hs, unitStep D h)
    {f : Int → Int} (p : periodic D f) (cent : total D.toNat f = 0)
    (x : Int) :
    let m := (P+Q)*(P+Q)
    P*Q*(hs.length : Int)*(walk P Q hs f x * walk P Q hs f x) +
      m*(D*energy D (walk P Q hs f)) ≤
      m^(hs.length+1)*(D*energy D f) := by
  dsimp only
  induction hs generalizing x with
  | nil => simp [walk, Int.pow_succ]
  | cons h hs ih =>
    have per := walk_periodic p P Q hs
    have tz : total D.toNat (walk P Q hs f) = 0 := by
      rw [walk_total hd p,cent,Int.mul_zero]
    obtain ⟨y,yb⟩ := step_smoothing hd hp hq (steps h (by simp)) per tz x hs.length
    have lift := Int.mul_le_mul_of_nonneg_left
      (ih (fun j e => steps j (List.mem_cons_of_mem _ e)) y) (square_nonneg (P+Q))
    rw [List.length_cons,Int.natCast_succ,walk,Int.pow_succ _ (hs.length+1),
        Int.mul_comm (_^(hs.length+1)),Int.mul_assoc _ (_^(hs.length+1))]
    exact Int.le_trans yb lift

end Pixel
