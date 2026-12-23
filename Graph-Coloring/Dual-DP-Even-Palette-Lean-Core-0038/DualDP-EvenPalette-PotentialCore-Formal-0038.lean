import Std

namespace DualDP

/-- Extension potential, capped at h. The palette is 2*h. -/
def potential (h : Nat) : Nat → Nat → Int
  | 0, _ => 1
  | k+1, d => if d < h then
      (d : Int) * potential h k d + (2*(h : Int)-2*(d : Int)) * potential h k (d+1)
    else (h : Int)^(k+1)

theorem potential_cap (h k d : Nat) (hd : h ≤ d) :
    potential h k d = (h : Int)^k := by
  cases k with
  | zero => simp [potential]
  | succ k => simp [potential, Nat.not_lt.mpr hd]

theorem potential_nonneg (h k d : Nat) : 0 ≤ potential h k d := by
  induction k generalizing d with
  | zero => simp [potential]
  | succ k ih =>
    unfold potential
    split
    next hd =>
      have h₁ : (0 : Int) ≤ (d : Int) := by omega
      have h₂ : (0 : Int) ≤ 2*(h : Int)-2*(d : Int) := by omega
      exact Int.add_nonneg (Int.mul_nonneg h₁ (ih d)) (Int.mul_nonneg h₂ (ih (d+1)))
    next hd => exact Int.pow_nonneg (by omega)

theorem potential_step (h k d : Nat) (hd : d ≤ h) :
    potential h (k+1) d =
      (d : Int) * potential h k d + (2*(h : Int)-2*(d : Int)) * potential h k (d+1) := by
  by_cases hlt : d < h
  · simp [potential, hlt]
  · have heq : d = h := by omega
    subst d
    rw [potential_cap h (k+1) h (Nat.le_refl h), potential_cap h k h (Nat.le_refl h)]
    simp [Int.pow_succ, Int.mul_comm]

theorem potential_adj (h k d : Nat) :
    potential h k (d+1) ≤ potential h k d := by
  induction k generalizing d with
  | zero => simp [potential]
  | succ k ih =>
    by_cases hd : d < h
    · rw [potential_step h k d (by omega), potential_step h k (d+1) (by omega)]
      have H₁ := Int.mul_le_mul_of_nonneg_left (ih d) (show (0 : Int) ≤ (d : Int) by omega)
      have H₂ := Int.mul_le_mul_of_nonneg_left (ih (d+1)) (show (0 : Int) ≤ 2*(h : Int)-2*((d+1 : Nat) : Int) by omega)
      have H₃ : 0 ≤ potential h k (d+1) := potential_nonneg h k (d+1)
      simp only [Int.ofNat_add, Int.ofNat_one] at *
      simp only [Int.mul_add, Int.add_mul, Int.sub_mul, Int.mul_one, Int.one_mul] at *
      omega
    · rw [potential_cap h (k+1) d (by omega), potential_cap h (k+1) (d+1) (by omega)]
      exact Int.le_refl _


theorem potential_anti (h k d e : Nat) (hde : d ≤ e) :
    potential h k e ≤ potential h k d := by
  induction e with
  | zero =>
    have he : d = 0 := by omega
    subst d
    exact Int.le_refl _
  | succ e ih =>
    by_cases he : d ≤ e
    · exact Int.le_trans (potential_adj h k e) (ih he)
    · have heq : d = e+1 := by omega
      subst d
      exact Int.le_refl _

theorem potential_step_bound (h k d : Nat) :
    (d : Int) * potential h k d + (2*(h : Int)-2*(d : Int)) * potential h k (d+1) ≤
      potential h (k+1) d := by
  by_cases hd : d ≤ h
  · rw [potential_step h k d hd]
    exact Int.le_refl _
  · rw [potential_cap h (k+1) d (by omega), potential_cap h k d (by omega), potential_cap h k (d+1) (by omega)]
    have H := Int.mul_le_mul_of_nonneg_right (show 2*(h : Int) - (d : Int) ≤ (h : Int) by omega)
      (Int.pow_nonneg (m := k) (show (0:Int) ≤ (h : Int) by omega))
    rw [Int.pow_succ, Int.mul_comm ((h:Int)^k)]
    simp only [Int.sub_mul, Int.mul_assoc] at H ⊢
    omega


/-- Pairwise correction in the average extension argument. -/
def corr (g : Nat → Int) (d e : Nat) : Int := ((d : Int)-(e : Int))*g (d+1)

theorem corr_pair_nonpos (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d) (d e : Nat) :
    corr g d e + corr g e d ≤ 0 := by
  by_cases hde : d ≤ e
  · have H := Int.mul_nonpos_of_nonpos_of_nonneg
      (show (d:Int)-(e:Int) ≤ 0 by omega)
      (show 0 ≤ g (d+1)-g (e+1) by have H' := hg (d+1) (e+1) (by omega); omega)
    unfold corr
    simp only [Int.mul_sub, Int.sub_mul] at H ⊢
    omega
  · have H := Int.mul_nonpos_of_nonpos_of_nonneg
      (show (e:Int)-(d:Int) ≤ 0 by omega)
      (show 0 ≤ g (e+1)-g (d+1) by have H' := hg (e+1) (d+1) (by omega); omega)
    unfold corr
    simp only [Int.mul_sub, Int.sub_mul] at H ⊢
    omega

def rowSum (g : Nat → Int) (d : Nat) : List Nat → Int
  | [] => 0
  | e::es => corr g d e + rowSum g d es

def colSum (g : Nat → Int) (e : Nat) : List Nat → Int
  | [] => 0
  | d::ds => corr g d e + colSum g e ds

def doubleSum (g : Nat → Int) : List Nat → List Nat → Int
  | [], _ => 0
  | d::ds, es => rowSum g d es + doubleSum g ds es

theorem doubleSum_cons_right (g : Nat → Int) (ds es : List Nat) (e : Nat) :
    doubleSum g ds (e::es) = colSum g e ds + doubleSum g ds es := by
  induction ds with
  | nil => simp [doubleSum, colSum]
  | cons d ds ih =>
    simp only [doubleSum, rowSum, colSum, ih]
    omega

theorem row_col_nonpos (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d) (d : Nat) (ds : List Nat) :
    rowSum g d ds + colSum g d ds ≤ 0 := by
  induction ds with
  | nil => simp [rowSum, colSum]
  | cons e ds ih =>
    simp only [rowSum, colSum]
    have H := corr_pair_nonpos g hg d e
    omega

theorem total_correction_nonpos (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d) (ds : List Nat) :
    doubleSum g ds ds ≤ 0 := by
  induction ds with
  | nil => simp [doubleSum]
  | cons d ds ih =>
    rw [doubleSum, rowSum, doubleSum_cons_right]
    have H := row_col_nonpos g hg d ds
    simp [corr] -- rewrite the diagonal contribution
    omega


/-- Equation (3) in the even-palette proof, including its signed-coefficient
    extension inequality. Parameter b counts allowed first choices whose
    matched label was already forbidden at the next vertex. -/
theorem local_update_bound (h k d w b : Nat) (hb : b ≤ d) :
    (2*(h:Int)-(w:Int)-(b:Int))*potential h k (d+1) + (b:Int)*potential h k d
      ≤ potential h (k+1) d + corr (potential h k) d w := by
  have M := Int.mul_le_mul_of_nonneg_right (show (b:Int) ≤ (d:Int) by omega)
    (show 0 ≤ potential h k d - potential h k (d+1) by have H := potential_adj h k d; omega)
  have P := potential_step_bound h k d
  unfold corr
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc] at M P ⊢
  omega


def sumF (f : Nat → Int) : List Nat → Int
  | [] => 0
  | d::ds => f d + sumF f ds

def sumColumns (g : Nat → Int) (ds : List Nat) : List Nat → Int
  | [] => 0
  | w::ws => colSum g w ds + sumColumns g ds ws

theorem sumColumns_eq_double (g : Nat → Int) (ds es : List Nat) :
    sumColumns g ds es = doubleSum g ds es := by
  induction es with
  | nil =>
    induction ds with
    | nil => simp [sumColumns, doubleSum]
    | cons d ds ih => simp [sumColumns, doubleSum, rowSum] at ih ⊢; exact ih
  | cons e es ih =>
    rw [sumColumns, ih, doubleSum_cons_right]

theorem sum_first_bounds (f g : Nat → Int) (allDS ds : List Nat)
    (C K S : Int)
    (H : ∀ w ∈ ds, (K-1)*C ≤ S - f w + colSum g w allDS) :
    (ds.length:Int)*((K-1)*C) ≤ (ds.length:Int)*S-sumF f ds+sumColumns g allDS ds := by
  induction ds with
  | nil => simp [sumF, sumColumns]
  | cons w ws ih =>
    have Hw := H w (by simp)
    have Hws := ih (fun w' hw' => H w' (List.mem_cons_of_mem w hw'))
    simp only [List.length_cons, Int.ofNat_succ, Int.add_mul, Int.one_mul, sumF, sumColumns]
    omega

/-- Averaging lemma for the induction step, integer-scaled (no fractions).
    The assumption consists of precisely the one-first-vertex bounds from
    the manuscript, with the diagonal correction already zero. -/
theorem averaging_bound (f g : Nat → Int) (ds : List Nat) (C : Int)
    (hlen : 2 ≤ ds.length)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d)
    (H : ∀ w ∈ ds, ((ds.length:Int)-1)*C ≤
      sumF f ds - f w + colSum g w ds) :
    (ds.length:Int)*C ≤ sumF f ds := by
  have HS := sum_first_bounds f g ds ds C (ds.length:Int) (sumF f ds) H
  rw [sumColumns_eq_double] at HS
  have HC := total_correction_nonpos g hg ds
  have HM : ((ds.length:Int)-1)*((ds.length:Int)*C) ≤
      ((ds.length:Int)-1)*sumF f ds := by
    rw [← Int.mul_assoc, Int.mul_comm ((ds.length:Int)-1) (ds.length:Int), Int.mul_assoc]
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul] at HS ⊢
    omega
  exact Int.le_of_mul_le_mul_left HM (by omega)

end DualDP





#print axioms DualDP.potential_nonneg
#print axioms DualDP.potential_adj
#print axioms DualDP.potential_anti
#print axioms DualDP.potential_step_bound
#print axioms DualDP.corr_pair_nonpos
#print axioms DualDP.total_correction_nonpos
#print axioms DualDP.local_update_bound
#print axioms DualDP.averaging_bound
