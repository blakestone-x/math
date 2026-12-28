import PhaseSums

/-! Periodic sums under arbitrary invertible integer steps. -/
namespace Pixel

def periodic (D : Int) (f : Int → Int) : Prop := ∀ u, f (u+D) = f u

def unitStep (D h : Int) : Prop := ∃ r s : Int, r*h + s*D = 1

theorem periodic_multiples {D : Int} {f : Int → Int} (p : periodic D f)
    (u k : Int) : f (u+k*D) = f u := by
  apply int_all (P := fun i => f (u+i*D) = f u) _ _ k
  · simp
  intro i
  dsimp only
  rw [Int.add_mul,Int.one_mul,← Int.add_assoc,p]

theorem periodic_product {D : Int} {f : Int → Int} (p : periodic D f) (h : Int) :
    periodic D (fun x => f (x*h)) := by
  intro x
  dsimp only
  rw [Int.add_mul,Int.mul_comm D h,periodic_multiples p]

theorem coprime_periods {D h : Int} (step : unitStep D h)
    {f : Int → Int} (p : periodic D f) (q : periodic h f) (x y : Int) :
    f x = f y := by
  obtain ⟨r,s,e⟩ := step
  have eq : periodic 1 f := by
    intro u
    rw [← e,← Int.add_assoc,periodic_multiples p,periodic_multiples q]
  rw [show x = y+(x-y)*1 by rw [Int.mul_one]; omega,periodic_multiples eq]

theorem total_const (n : Nat) (c : Int) :
    total n (fun _ => c) = (n : Int)*c := by
  induction n with
  | zero => simp [total]
  | succ n ih => rw [total,ih,Int.natCast_succ,Int.add_mul,Int.one_mul]

theorem total_mul (n : Nat) (a : Int) (f : Int → Int) :
    total n (fun u => a*f u) = a * total n f := by
  induction n with
  | zero => simp [total]
  | succ n ih => simp only [total,ih,Int.mul_add]

theorem total_flip (n m : Nat) (f : Int → Int → Int) :
    total n (fun u => total m (fun v => f u v)) =
      total m (fun v => total n (fun u => f u v)) := by
  induction n with
  | zero => simp [total,total_const]
  | succ n ih =>
    simp only [total, ih, total_add]

theorem total_periodic {D : Int} (hd : 0 < D) {f : Int → Int}
    (p : periodic D f) {h : Int} (step : unitStep D h) (x : Int) :
    total D.toNat (fun j => f (x+j*h)) = total D.toNat f := by
  let S (u : Int) := total D.toNat (fun j => f (u+j*h))
  have ps : periodic D S := by
    intro i
    unfold S
    apply total_eq
    intro j _ _
    rw [Int.add_right_comm,p]
  have qs : periodic h S := by
    intro i
    have pp : periodic D (fun j => f (i+j*h)) := by
      intro j
      dsimp only
      rw [Int.add_mul,Int.mul_comm D h,← Int.add_assoc,periodic_multiples p]
    unfold S
    rw [← total_shift hd (f := fun j => f (i+j*h)) pp 1]
    apply total_eq
    intro j _ _
    rw [Int.add_mul,Int.one_mul]
    congr 1
    omega
  have t : total D.toNat S = total D.toNat (fun _ => S x) := by
    exact total_eq (fun u _ _ => coprime_periods step ps qs u x)
  have e : total D.toNat S = total D.toNat (fun _ => total D.toNat f) := by
    unfold S
    rw [total_flip]
    exact total_eq (fun j _ _ => total_shift hd p _)
  rw [total_const,Int.toNat_of_nonneg (by omega : 0 ≤ D)] at e t
  exact Int.eq_of_mul_eq_mul_left (by omega : D ≠ 0) (t.symm.trans e)

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  rw [← Int.natAbs_mul_self]
  omega

theorem total_square_nonneg (n : Nat) (f : Int → Int) :
    0 ≤ total n (fun u => f u * f u) := by
  induction n with
  | zero => exact Int.le_refl _
  | succ n ih =>
    rw [total]
    exact Int.add_nonneg ih (square_nonneg _)

theorem cauchy (n : Nat) (g : Int → Int) :
    total n g * total n g ≤ (n : Int)*total n (fun u => g u * g u) := by
  by_cases hn : n = 0
  · rw [hn,total]; simp
  let d : Int := n
  let S := total n g
  have eq (u : Int) : (d*g u-S)*(d*g u-S) =
      d*(d*(g u * g u)) - (d*(S*(g u)) + d*(S*(g u))) + S*S := by
    simp only [Int.mul_sub,Int.sub_mul,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
    omega
  have h := total_square_nonneg n (fun u => d*g u-S)
  simp only [eq,total_add,total_sub,total_mul,total_const] at h
  apply Int.le_of_mul_le_mul_left _ (by omega : (0 : Int) < d)
  change d*(S*S) ≤ d*(d*total n (fun u => g u*g u))
  rw [Int.mul_left_comm S (n : Int) S] at h
  change 0 ≤ d*(d*total n (fun u => g u*g u)) - (d*(S*S) + d*(S*S)) + d*(S*S) at h
  omega

end Pixel
