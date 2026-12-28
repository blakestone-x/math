import Std

/-! Binomial rows in the Laguerre recovery formula. All sequences here
    are integer numerators. Only the first k+1 entries affect row k. -/
namespace Pixel

abbrev Seq := Nat → Int

def tail (d : Seq) : Seq := fun j => d (j+1)

def row (z : Int) : Nat → Seq → Int
  | 0, d => d 0
  | k+1, d => row z k d + z * row z k (tail d)

def transform (z : Int) (d : Seq) : Seq := fun k => row z k d

def choose : Nat → Nat → Int
  | _, 0 => 1
  | 0, _+1 => 0
  | k+1, j+1 => choose k j + choose k (j+1)

def through : Nat → Seq → Int
  | 0, d => d 0
  | k+1, d => through k d + d (k+1)

theorem choose_past {k j : Nat} (h : k < j) : choose k j = 0 := by
  induction k generalizing j with
  | zero => cases j with
    | zero => omega
    | succ j => rfl
  | succ k ih =>
    cases j with
    | zero => omega
    | succ j => rw [choose,ih (by omega),ih (by omega)]; rfl

theorem through_succ (k : Nat) (d : Seq) : through (k+1) d = d 0 + through k (tail d) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [through,ih]
    change _ + d (k+1+1) = d 0 + (through k (tail d) + d (k+1+1))
    rw [Int.add_assoc]

theorem through_add (k : Nat) (d e : Seq) :
    through k (fun j => d j + e j) = through k d + through k e := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [through,ih]; omega

theorem through_scale (k : Nat) (a : Int) (d : Seq) :
    through k (fun j => a*d j) = a*through k d := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [through,ih,Int.mul_add]

def terms (z : Int) (k : Nat) (d : Seq) : Seq := fun j => choose k j * z^j * d j

theorem through_drop (k : Nat) (z : Int) (d : Seq) :
    through k (terms z k d) = terms z k d 0 + through k (tail (terms z k d)) := by
  rw [← through_succ,through]
  have h : terms z k d (k+1) = 0 := by simp [terms,choose_past (Nat.lt_succ_self k)]
  rw [h,Int.add_zero]

theorem terms_step (z : Int) (k : Nat) (d : Seq) :
    tail (terms z (k+1) d) =
      fun j => tail (terms z k d) j + z*terms z k (tail d) j := by
  funext j
  simp only [tail, terms, choose, Int.pow_succ,Int.add_mul,Int.mul_add,Int.mul_assoc,
    Int.mul_left_comm,Int.mul_comm]
  omega

theorem row_formula (z : Int) (k : Nat) (d : Seq) :
    row z k d = through k (fun j => choose k j * z^j * d j) := by
  change _ = through k (terms z k d)
  induction k generalizing d with
  | zero => simp [row,through,terms,choose]
  | succ k ih =>
    rw [row,ih,ih,through_drop k z d,through_succ,terms_step,
      through_add,through_scale]
    rw [show terms z (k+1) d 0 = terms z k d 0 by simp [terms,choose]]
    omega

theorem row_sub (z : Int) (k : Nat) (d e : Seq) :
    row z k (fun j => d j - e j) = row z k d - row z k e := by
  induction k generalizing d e with
  | zero => rfl
  | succ k ih =>
    simp only [row, show tail (fun j => d j - e j) =
      (fun j => tail d j - tail e j) from rfl,ih,Int.mul_sub]
    omega

theorem row_scale (z a : Int) (k : Nat) (d : Seq) :
    row z k (fun j => a*d j) = a*row z k d := by
  induction k generalizing d with
  | zero => rfl
  | succ k ih =>
    simp only [row, show tail (fun j => a*d j) =
      (fun j => a*tail d j) from rfl,ih,Int.mul_add]
    rw [Int.mul_left_comm z a]

theorem binomial_inverse (z : Int) (k : Nat) (d : Seq) :
    row (-1) k (transform z d) = (-z)^k * d k := by
  induction k generalizing d with
  | zero => simp [row,transform]
  | succ k ih =>
    have h : (fun j => transform z d j - tail (transform z d) j) =
        fun j => (-z)*transform z (tail d) j := by
      funext j
      simp only [tail,transform,row,Int.neg_mul]
      omega
    rw [row, Int.neg_one_mul,←Int.sub_eq_add_neg,←row_sub,h,row_scale,ih]
    simp only [tail,Int.pow_succ,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]

theorem inverse_increment (k : Nat) (d : Seq) :
    row (-1) k (transform (-2) d) = 2^k * d k := by
  simpa using binomial_inverse (-2) k d

theorem perturbation (k : Nat) (d e : Seq) (M : Nat)
    (h : ∀ j ≤ k, (d j-e j).natAbs ≤ M) :
    (row (-2) k d - row (-2) k e).natAbs ≤ 3^k * M := by
  induction k generalizing d e with
  | zero => simpa [row] using h 0 (by omega)
  | succ k ih =>
    have a := ih d e (fun j l => h j (by omega))
    have b := ih (tail d) (tail e) (fun j l => h (j+1) (by omega))
    rw [row,row,Nat.pow_succ, Nat.mul_right_comm (3^k) 3 M]
    omega

theorem alternating_extremum (k : Nat) (a : Int) :
    row (-2) k (fun j => (-1)^j * a) = 3^k * a := by
  induction k generalizing a with
  | zero => simp [row]
  | succ k ih =>
    have e : tail (fun j => (-1)^j * a) = fun j => (-1)^j * (-a) := by
      funext j
      simp [tail,Int.pow_succ,Int.mul_assoc,Int.neg_mul,Int.mul_neg]
    rw [row,e,ih,ih,Int.pow_succ,Int.mul_right_comm (3^k) 3 a,Int.mul_neg]
    omega

end Pixel
