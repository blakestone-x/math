import Laguerre

/-! The finite Gram calculation for Laguerre polynomials, after the
    exponential moments are inserted. No infinite sums or integrals. -/
namespace Pixel

def moments (i j : Nat) : Int := choose (i+j) i

theorem choose_diag (k : Nat) : choose k k = 1 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [choose,ih,choose_past (Nat.lt_succ_self k)]; rfl

theorem moments_left (j : Nat) : moments 0 j = 1 := by
  simp [moments,choose]

theorem moments_right (i : Nat) : moments i 0 = 1 := by
  simp [moments,choose_diag]

theorem moments_pascal (i j : Nat) :
    moments (i+1) (j+1) = moments i (j+1) + moments (i+1) j := by
  unfold moments
  rw [← Nat.add_assoc (i+1) j 1,choose]
  rw [show i+1+j = i+(j+1) by omega]

theorem transformed_moment (k i : Nat) :
    row (-1) (k+1) (moments (i+1)) =
      row (-1) (k+1) (moments i) - row (-1) k (moments i) := by
  have e : (fun j => moments (i+1) j - tail (moments (i+1)) j) =
      fun j => moments i j - tail (moments i) j - moments i j := by
    funext j
    simp only [tail, moments_pascal]
    omega
  rw [row,Int.neg_one_mul,← Int.sub_eq_add_neg,← row_sub,e,row_sub,row_sub,row]
  rw [Int.neg_one_mul]
  omega

def gram (m n : Nat) := row (-1) m (fun i => row (-1) n (moments i))

theorem gram_step (m n : Nat) : gram (m+1) (n+1) = gram m n := by
  have e : (fun i => row (-1) (n+1) (moments i) -
       tail (fun j => row (-1) (n+1) (moments j)) i) =
       fun i => row (-1) n (moments i) := by
    funext i
    simp only [tail, transformed_moment]
    omega
  unfold gram
  rw [row,Int.neg_one_mul,← Int.sub_eq_add_neg,← row_sub,e]

theorem row_ones (m : Nat) : row (-1) (m+1) (fun _ => 1) = 0 := by
  rw [row,Int.neg_one_mul]
  change row (-1) m (fun _ => 1) + -row (-1) m (fun _ => 1) = 0
  omega

theorem gram_orthogonal (m n : Nat) : gram m n = if m = n then 1 else 0 := by
  induction m generalizing n with
  | zero =>
    cases n with
    | zero => rfl
    | succ n =>
      change row (-1) (n+1) (moments 0) = _
      rw [show moments 0 = (fun _ => 1) from funext moments_left,row_ones]
      simp
  | succ m ih =>
    cases n with
    | zero =>
      change row (-1) (m+1) (fun i => moments i 0) = _
      simp only [moments_right,row_ones]
      simp
    | succ n => rw [gram_step,ih]; simp

theorem orthogonal_sum (m n : Nat) :
    through m (fun i => choose m i * (-1)^i *
      through n (fun j => choose n j * (-1)^j * choose (i+j) i)) =
      if m = n then 1 else 0 := by
  rw [← gram_orthogonal]
  unfold gram
  simp only [row_formula,moments]

end Pixel
