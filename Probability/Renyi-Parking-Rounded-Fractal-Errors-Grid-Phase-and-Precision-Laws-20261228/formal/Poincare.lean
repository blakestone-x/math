import Cycle

/-! A dimension-one discrete Poincaré estimate without Fourier analysis. -/
namespace Pixel

def energy (D : Int) (f : Int → Int) := total D.toNat (fun u => f u * f u)

def changeBy (h : Int) (f : Int → Int) (u : Int) := f (u+h) - f u

theorem periodic_change {D : Int} {f : Int → Int} (p : periodic D f) (h : Int) :
    periodic D (changeBy h f) := by
  intro x
  unfold changeBy
  rw [Int.add_right_comm,p,p]

theorem periodic_square {D : Int} {f : Int → Int} (p : periodic D f) :
    periodic D (fun u => f u * f u) := by
  intro u
  dsimp only
  rw [p]

theorem telescoping (k : Nat) (x h : Int) (f : Int → Int) :
    total k (fun j => changeBy h f (x+j*h)) = f (x+(k : Int)*h) - f x := by
  induction k with
  | zero => simp [total]
  | succ k ih =>
    rw [total,ih,Int.natCast_succ,Int.add_mul,Int.one_mul,← Int.add_assoc]
    unfold changeBy
    omega

theorem partial_energy (k n : Nat) (h : k ≤ n) (f : Int → Int) :
    total k (fun x => f x * f x) ≤ total n (fun x => f x * f x) := by
  induction n with
  | zero => rw [show k = 0 by omega]; exact Int.le_refl _
  | succ n ih =>
    by_cases hn : k ≤ n
    · have e := ih hn
      have p := square_nonneg (f n)
      rw [show total (n+1) (fun x => f x * f x) =
          total n (fun x => f x * f x)+f n*f n from rfl]
      omega
    · rw [show k=n+1 by omega]; exact Int.le_refl _

theorem oscillation {D h : Int} (hd : 0 < D) (step : unitStep D h)
    {f : Int → Int} (p : periodic D f) (x : Int) (k : Nat) (hk : k ≤ D.toNat) :
    (f (x+(k : Int)*h) - f x)*(f (x+(k : Int)*h) - f x) ≤
      D*energy D (changeBy h f) := by
  let g (j : Int) := changeBy h f (x+j*h)
  rw [← telescoping]
  apply Int.le_trans (cauchy k g)
  have e := partial_energy k D.toNat hk g
  have a := total_periodic hd (periodic_square (periodic_change p h)) step x
  change total D.toNat (fun j => g j * g j) = energy D (changeBy h f) at a
  rw [a] at e
  exact Int.mul_le_mul (by omega) e (total_square_nonneg _ g) (by omega)

theorem local_poincare {D h : Int} (hd : 0 < D) (step : unitStep D h)
    {f : Int → Int} (p : periodic D f) (cent : total D.toNat f = 0) (x : Int) :
    f x * f x ≤ D * energy D (changeBy h f) := by
  let g (j : Int) := f (x+j*h) - f x
  have cg := cauchy D.toNat g
  have tg : total D.toNat g = 0 - D*f x := by
    unfold g
    rw [total_sub,total_const,Int.toNat_of_nonneg (by omega : 0 ≤ D),
      total_periodic hd p step x,cent]
  let u := D * energy D (changeBy h f)
  have eq : total D.toNat (fun t => g t*g t) ≤ total D.toNat (fun _ => u) := by
    apply total_le
    intro i h₁ h₂
    have hi := oscillation hd step p x i.toNat (by omega)
    rw [Int.toNat_of_nonneg h₁] at hi
    exact hi
  rw [total_const,Int.toNat_of_nonneg (by omega : 0 ≤ D)] at eq
  rw [tg,Int.toNat_of_nonneg (by omega : 0 ≤ D)] at cg
  have final := Int.le_trans cg (Int.mul_le_mul_of_nonneg_left eq (by omega : 0 ≤ D))
  have e : (0-D*f x)*(0-D*f x) = D*(D*(f x*f x)) := by
    simp only [Int.zero_sub,Int.neg_mul,Int.mul_neg,Int.neg_neg,Int.mul_assoc,
      Int.mul_left_comm,Int.mul_comm]
  rw [e] at final
  exact Int.le_of_mul_le_mul_left (Int.le_of_mul_le_mul_left final hd) hd

theorem poincare {D h : Int} (hd : 0 < D) (step : unitStep D h)
    {f : Int → Int} (p : periodic D f) (cent : total D.toNat f = 0) :
    energy D f ≤ D*(D*energy D (changeBy h f)) := by
  have h₁ := total_le (n := D.toNat) (f := fun x => f x*f x)
    (g := fun _ => D * energy D (changeBy h f))
    (fun x _ _ => local_poincare hd step p cent x)
  rw [total_const, Int.toNat_of_nonneg (by omega : 0 ≤ D)] at h₁
  exact h₁

end Pixel
